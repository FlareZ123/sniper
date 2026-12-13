#!/usr/bin/env python3
"""Exact greedy a_r DFAO and bad-profile SCCs. Requires sympy for rational algebra.
Run python profile_dimension29.py 2 3 ... 25
"""
from collections import Counter
import sympy as sp

def prefix(r,N):
    a=[0,1,2,2]+([2] if r>=3 else [])
    v=3
    while len(a)<=N+1:
        S=sum(a[max(0,v-r+1):v+1])
        assert S==len(a),(r,v,S,len(a))
        a.append(v)
        L=a[v+1]-(a[v+1-r] if v+1-r>=0 else 0)
        assert 1<=L<=r
        a.extend([v]*(L-1));v+=1
    return a

def machine(r):
    # A2's exact seven-block inverse-run DFAO, not a fitted machine.
    B=3*r;N=r+5
    a=prefix(r,r*N+B+3);d=[y-x for x,y in zip(a,a[1:])]
    def raw(n):
        return n if n<N else bytes(d[j] if j>=0 else 0 for j in range(n-B,n+B+1))
    def childblocks(w):
        def L(j):return sum(w[j-r+1+B:j+B+1])
        out=[]
        for c in range(-3,4):
            lens={j:L(c+j) for j in range(1-r,2*r)}
            assert all(1<=x<=r for x in lens.values())
            hneg=[];hpos=[]
            for j in range(-1,-r,-1):hneg.extend([j]*lens[j])
            for j in range(2*r):hpos.extend([j]*lens[j])
            h=hneg[::-1]+hpos;z=len(hneg)
            W=[sum(h[z+t-r+1:z+t+1]) for t in range(r+lens[0])]
            assert W[0]<=0 and W[-1]>=r and all(y>x for x,y in zip(W,W[1:]))
            E=[max(j for j,x in enumerate(W) if x<=i) for i in range(r+1)]
            out.extend(y-x for x,y in zip(E,E[1:]))
        assert len(out)==7*r and set(out)<={0,1}
        return bytes(out)
    Q=[0];num={0:0};trans=[];out=[]
    for w in Q:
        if isinstance(w,int):
            out.append(d[w]);children=[raw(r*w+i) for i in range(r)]
        else:
            out.append(w[B]);b=childblocks(w);children=[b[i:i+2*B+1] for i in range(r)]
        row=[]
        for c in children:
            if c not in num:num[c]=len(Q);Q.append(c)
            row.append(num[c])
        trans.append(row)
    part=out[:]
    while True:
        names={};p=[]
        for q in range(len(Q)):
            key=(part[q],tuple(part[t] for t in trans[q]))
            if key not in names:names[key]=len(names)
            p.append(names[key])
        if p==part:break
        part=p
    K=max(part)+1;T=[None]*K;O=[None]*K
    for q,c in enumerate(part):T[c]=[part[t] for t in trans[q]];O[c]=out[q]
    assert part[0]==0 and T[0][0]==0
    # Finite independent literal diagnostic, not used as unbounded proof.
    a=prefix(r,100000);d=[y-x for x,y in zip(a,a[1:])];st=[0]*100001
    for n in range(1,len(st)):st[n]=T[st[n//r]][n%r]
    assert all(O[st[n]]==d[n] for n in range(len(st)))
    return T,O,len(Q)

def sccs(T,vertices=None):
    V=set(range(len(T))) if vertices is None else set(vertices)
    seen=set();order=[]
    for q in V:
        if q in seen:continue
        seen.add(q);stack=[(q,iter(t for t in T[q] if t in V))]
        while stack:
            v,it=stack[-1]
            try:t=next(it)
            except StopIteration:order.append(v);stack.pop();continue
            if t not in seen:seen.add(t);stack.append((t,iter(u for u in T[t] if u in V)))
    rev={q:[] for q in V}
    for q in V:
        for t in T[q]:
            if t in V:rev[t].append(q)
    comps=[];seen=set()
    for q in reversed(order):
        if q in seen:continue
        C=[];stack=[q];seen.add(q)
        while stack:
            v=stack.pop();C.append(v)
            for t in rev[v]:
                if t not in seen:seen.add(t);stack.append(t)
        comps.append(sorted(C))
    return comps

def analyze(r,T,O):
    comps=sccs(T);cid={q:i for i,C in enumerate(comps) for q in C}
    succ=[set(cid[t] for q in C for t in T[q] if cid[t]!=i) for i,C in enumerate(comps)]
    values=[None]*len(comps);closed=[]
    for i,C in enumerate(comps):
        if succ[i]:continue
        k=len(C);M=sp.Matrix(k,k,lambda x,y:T[C[y]].count(C[x])-(r if x==y else 0))
        M[k-1,:]=sp.ones(1,k);b=sp.zeros(k,1);b[k-1]=1
        pi=M.inv()*b
        v=sum(pi[j]*O[q] for j,q in enumerate(C))
        values[i]={v};closed.append((k,str(v)))
    for i in reversed(range(len(comps))):
        if values[i] is None:values[i]=set().union(*(values[j] for j in succ[i]))
    bad={q for q in range(len(T)) if len(values[cid[q]])>1}
    pos=set(T[0][1:]);todo=list(pos)
    for q in todo:
        for t in T[q]:
            if t not in pos:pos.add(t);todo.append(t)
    bad &= pos
    polys=Counter();cycles=[];factors=set()
    for C in sccs(T,bad):
        if len(C)==1 and C[0] not in T[C[0]]:continue
        M=sp.Matrix(len(C),len(C),lambda i,j:T[C[i]].count(C[j]))
        p=M.charpoly().as_expr();poly=sp.factor(p);polys[str(poly)]+=1
        factors.update(f for f,k in sp.factor_list(p)[1])
        roots=sp.Poly(p).intervals(eps=sp.Rational(1,10**9))
        hi=max(float((x+y)/2) for (x,y),m in roots)
        cycles.append((hi,len(C),str(poly)))
    cycles.sort(reverse=True)
    # Exact largest positive root of the square-free product of all SCC factors.
    x=sp.Symbol('lambda');product=sp.Poly(sp.prod(factors) if factors else x-1,x)
    intervals=product.intervals(eps=sp.Rational(1,10**9))
    largest=max((a,b) for (a,b),m in intervals)
    dominant=[str(f) for f in factors if sp.Poly(f,x).count_roots(*largest)>0]
    if largest==(1,1) and not dominant:dominant=['lambda - 1']
    assert len(dominant)==1,(largest,dominant)
    print('EXACT',r,'lambda factor',dominant[0],'isolation',tuple(map(str,largest)),flush=True)
    print('r',r,'states',len(T),'closed',closed,'bad',len(bad),'cycles',len(cycles),'top',cycles[:3],flush=True)
    return {'r':r,'states':len(T),'closed':closed,'bad':len(bad),'cyclic_polys':dict(polys),'top':cycles[:3],'lambda_factor':dominant[0],'lambda_interval':list(map(str,largest))}

if __name__=='__main__':
    import sys,json
    results=[]
    for r in map(int,sys.argv[1:]):
        T,O,N=machine(r);print('raw',r,N,flush=True)
        results.append(analyze(r,T,O))
    print(json.dumps(results,indent=2))
