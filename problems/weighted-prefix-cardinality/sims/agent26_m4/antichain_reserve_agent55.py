#!/usr/bin/env python3
"""Agent55: residual-compatible antichain reserve inequalities.
Imports A26's exact finite-domain and totalizer primitives.
Usage: g++ -O3 -std=c++17 triples.cpp -o triples
       python3 antichain_reserve_agent55.py --roots 4943 4944 4945 4952 --out reserve
       cadical --lrat --no-binary reserve/K.cnf reserve/K.lrat
       ./check_rup reserve/K.cnf reserve/K.lrat
"""
import argparse, itertools, collections, pathlib, subprocess
from saturation_replay import CNF,neg,total,info,score,mass,enc,ud,cancel,and_atom,bases
ROOTS=(4943,4944,4945,4946,4947,4952)

def combine_reserve(f,children,z,w,cap):
    # Lower thresholds of max(child sum, w*z); exact values give an extension.
    a=total(f,[c for c in children if c],cap,both=False)
    if z is False:return a
    n=max(len(a),min(w,cap));u=[f.var() for _ in range(n)]
    for i,x in enumerate(a):f.add(neg(x),u[i])
    f.add(neg(z),u[min(w,cap)-1])
    for i in range(1,n):f.add(-u[i],u[i-1])
    return u

def closure(f,F,V,X,rev,loss,budget,depth=7,reserve=True):
    W=F+V;D=tuple(w[::-1] if rev else w for w in W)
    Y={w:True for w in D[:len(F)]}|{d:X[w] for w,d in zip(V,D[len(F):])}
    R={s:f.var() for s in sorted({w[i:] for w in D for i in range(1,len(w))},key=lambda s:(len(s),s))}
    rs=lambda s:R.get(s,False)
    for u,v in itertools.combinations(D,2):
        s=cancel(u,v)
        if s is not None:f.add(neg(Y[u]),neg(Y[v]),rs(s))
    for s,z in R.items():
        for w in D:
            t=cancel(s,w)
            if t is not None:f.add(-z,neg(Y[w]),rs(t))
    cache={}
    def violations(w):
        out=[]
        for u in D:
            if u!=w:
                s=cancel(u,w)
                if s is not None:out.append(and_atom(f,Y[u],neg(rs(s)),cache))
        for s,z in R.items():
            t=cancel(s,w)
            if t is not None:out.append(and_atom(f,z,neg(rs(t)),cache))
        return out
    for w in D[len(F):]:
        extra=[Y[u] for u in D[len(F):] if u!=w and info(u)==info(w)] if info(w)[0]==1 else []
        f.add(Y[w],*extra,*violations(w))
    # Every safe omitted word may be part of a prefix antichain of additions.
    # The same R certifies UD of that enlarged code. Tree DP encodes its mass.
    if reserve:
        scale=3**(depth-7);cap=scale*budget+1
        safe={}
        for n in range(1,depth+1):
            for p in itertools.product('01',repeat=n):
                w=''.join(p)
                if w in D[:len(F)] or not ud(D[:len(F)]+(w,)):continue
                z=f.var();safe[w]=z
                f.add(Y.get(w,False),z,*violations(w))
        stock={}
        for n in range(depth,-1,-1):
            for p in itertools.product('01',repeat=n):
                w=''.join(p);z=safe.get(w,False)
                a,b=info(w);m=2**a*3**(depth-a-b)
                stock[w]=combine_reserve(f,[stock.get(w+'0',[]),stock.get(w+'1',[])],z,m,cap)
        z=total(f,[[v for v in loss for _ in range(scale)],stock['']],cap,both=False)
        if len(z)>=cap:f.add(-z[cap-1])
    else:
        # Original heavy-single-word saturation constraints.
        for n in range(1,8):
            for p in itertools.product('01',repeat=n):
                w=''.join(p)
                if mass(w)<=99 or w in D[:len(F)] or not ud(D[:len(F)]+(w,)):continue
                f.add(Y.get(w,False),*violations(w))
    return R

def encode(F,V,cuts,depth=7,addmass=False,reserve=True):
    f=CNF();X={w:f.var() for w in V}
    T=collections.defaultdict(list)
    for w in V:T[info(w)].append(X[w])
    U={}
    for t,vs in T.items():
        u=total(f,[[v] for v in vs],len(vs));U[t]=u
        if t[0]==1 and len(u)>1:f.add(-u[1]);U[t]=u[:1]
    target=261-sum(map(score,F))
    arr=[[v for v in u for _ in range(score('0'*a+'1'*b))] for (a,b),u in U.items()]
    z=total(f,arr,target);f.add(z[target-1])
    def loss(a,b):return 2**a*3**(7-a-b)-8*score('0'*a+'1'*b)
    assert all(loss(*info(w))>=0 for w in F+V)
    budget=2187-8*261-sum(loss(*info(w)) for w in F);assert budget>=0
    arr=[[v for v in u for _ in range(loss(*t))] for t,u in U.items() if loss(*t)]
    L=total(f,arr,budget+1,both=False)
    if len(L)>budget:f.add(-L[budget]);L=L[:budget]
    Rs=[closure(f,F,V,X,rev,L,budget,depth,reserve) for rev in [False,True]]
    for s,z in Rs[0].items():
        if s[::-1] in Rs[1]:f.add(-z,-Rs[1][s[::-1]])
    for R in Rs:
        for m in (6,7):
            opts=[];cache={}
            for i in range(1,6):
                j=m-i
                if not i<j<=5:continue
                a,b=R.get('0'*i,False),R.get('0'*j,False)
                opts.extend([and_atom(f,a,neg(b),cache),and_atom(f,neg(a),b,cache)])
            f.add(*opts)
    for C in cuts:f.add(*[-X[V[i]] for i in C])
    if addmass:
        for p,d in [(1,2),(3,5),(7,10),(3,4),(4,5),(1,3)]:
            scale=120;cost=lambda a,b:scale*p**a*(d-p)**b//d**(a+b)
            den=d**7;fixed=sum(p**a*(d-p)**b*d**(7-a-b) for a,b in map(info,F));B=scale*(den-fixed)//den
            arr=[[v for v in u for _ in range(cost(*t))] for t,u in U.items() if cost(*t)]
            z=total(f,arr,B+1,both=False)
            if len(z)>B:f.add(-z[B])
    return f

def main():
    p=argparse.ArgumentParser();p.add_argument('--out',default='reserve');p.add_argument('--roots',type=int,nargs='*',default=list(ROOTS));p.add_argument('--triples',default='./triples');p.add_argument('--depth',type=int,default=7);p.add_argument('--mass',action='store_true');p.add_argument('--no-reserve',action='store_true');a=p.parse_args();out=pathlib.Path(a.out);out.mkdir(exist_ok=True)
    assert a.depth>=7
    for k,F,V in bases():
        if k not in a.roots:continue
        c=subprocess.run([a.triples],input=' '.join(map(str,[len(F),len(V)]+list(map(enc,F+V)))),text=True,capture_output=True,check=True)
        cuts=[tuple(map(int,l.split())) for l in c.stdout.splitlines()]
        f=encode(F,V,cuts,a.depth,a.mass,not a.no_reserve);f.write(out/f'{k}.cnf');print(k,f.n,len(f.clauses),c.stderr.strip(),flush=True)
if __name__=='__main__':main()
