#!/usr/bin/env python3
"""Exact five-vertex unflagged localizing-square certificate verifier."""
from itertools import combinations,permutations
from pathlib import Path
import sys

def edges(n):return list(combinations(range(n),2))
def digits(x,n):
    out=[]
    for _ in range(n):out.append(x%3);x//=3
    assert x==0
    return tuple(out)
def code(es):return sum(c*3**i for i,c in enumerate(es))
def maps(n,kind):
    e=edges(n);idx={p:i for i,p in enumerate(e)}
    ps=[p for p in permutations(range(n)) if kind==0 or (kind==1 and set(p[:2])=={0,1}) or (kind==2 and p[0]==0)]
    cs=list(permutations(range(3))) if kind==0 else [(0,1,2),(0,2,1)]
    ep=[[idx[tuple(sorted((p[i],p[j])))] for i,j in e] for p in ps]
    total=3**len(e);mp=[-1]*total;reps=[]
    for x in range(total):
        if mp[x]>=0:continue
        es=digits(x,len(e))
        if kind==1 and es[0]==0:continue
        orbit={code([cp[es[j]] for j in p]) for p in ep for cp in cs};assert min(orbit)==x
        for y in orbit:assert mp[y]<0;mp[y]=len(reps)
        reps.append(x)
    assert all(mp[x]>=0 or (kind==1 and x%3==0) for x in range(total))
    return mp,reps

def verify(path):
    lines=Path(path).read_text().splitlines();P,Q=map(int,lines[0].split());assert 0<P<Q and 8*P>Q
    W={};keys=['pair','local','vertex','triple0','triple9','triple3','triple12','triple21'];S={k:[] for k in keys}
    for line in lines[1:]:
        tag,k,w,*q=line.split();w=int(w);assert w>0
        if tag=='w':
            k=int(k);assert 0<=k<166 and k not in W and not q;W[k]=w
        else:
            assert tag=='s' and k in S;q=list(map(int,q));assert len(q)==(9 if k in ('pair','local') else 27) and any(q);S[k].append((w,q))
    fm,fr=maps(5,0);pm,pr=maps(4,1);vm,vr=maps(4,2)
    assert (len(fr),len(fm),len(pr),len(vr))==(142,59049,81,85)
    C={k:sum(w*max(abs(v) for v in q)**2 for w,q in s) for k,s in S.items()};D=None
    def square(k,x,y):return sum(2*w*q[x]*q[y] for w,q in S[k])
    for r in fr:
        d=dict(zip(edges(5),digits(r,10)))
        def c(i,j):return d[tuple(sorted((i,j)))]
        def root(p,k,mp):
            t=mp[code([(c(p[i],p[j])-k)%3 for i,j in edges(len(p))])];assert t>=0;return t
        score=0
        for z in range(5):
            U=[v for v in range(5) if v!=z]
            for i,j in combinations(U,2):
                p=[i,j]+[v for v in U if v not in (i,j)]
                for k in range(3):
                    if c(i,j)!=k:score+=W.get(root(p,k,pm),0)*(P-Q*int(c(i,z)==k==c(j,z)))
            for i in U:
                p=[i]+[v for v in U if v!=i]
                for k in range(3):score+=W.get(len(pr)+root(p,k,vm),0)*(P-Q*int(c(i,z)==k))
        for i,j in permutations(range(5),2):
            V=[v for v in range(5) if v not in (i,j)]
            for cp in permutations(range(3)):
                if cp[c(i,j)]!=0:continue
                f=lambda v:3*cp[c(i,v)]+cp[c(j,v)]
                for z in V:
                    u,v=[w for w in V if w!=z];x,y=f(u),f(v)
                    score-=square('pair',x,y)
                    score+=(P-Q*int(f(z)==4))*square('local',x,y)
        for p in permutations(range(5),3):
            u,v=[w for w in range(5) if w not in p];es=[c(p[i],p[j]) for i,j in edges(3)];cs=list(dict.fromkeys(es));mines=tuple(cs.index(k) for k in es)
            for cp in permutations(range(3)):
                if tuple(cp[k] for k in es)!=mines:continue
                f=lambda w:sum(cp[c(p[i],w)]*3**i for i in range(3));score-=square('triple'+str(code(mines)),f(u),f(v))
        for i in range(5):
            U=[v for v in range(5) if v!=i]
            for j in U[1:]:
                p=(U[0],j);q=tuple(v for v in U if v not in p)
                for cp in permutations(range(3)):
                    def f(p):
                        x,y=sorted(cp[c(i,v)] for v in p);return 3*(3*x+y)+cp[c(*p)]
                    score-=square('vertex',f(p),f(q))
        assert score>0,(r,score);D=score if D is None else min(D,score)
    T=2*C['pair']+2*sum(v for k,v in C.items() if k.startswith('triple'))+8*C['vertex']+9*Q*C['local'];N=5+120*T//D
    print('FIVE:',P,Q,'orbits',len(fr),'labeled',len(fm),'weights',len(W),'squares',sum(map(len,S.values())),'margin',D,'correction T',T,'n>=',N)
    return P,Q,N
if __name__=='__main__':
    from verify_high41 import verify_high
    from verify_psd41 import verify_exceptional
    P,Q,N=verify(sys.argv[1]);H=verify_high(sys.argv[2]);_,E,g=verify_exceptional(sys.argv[3],P,Q)
    N=max(N,H,1+4*g*(4*Q-5*P)//E)
    print('CERTIFIED: n=2a+m+1>=',N,'m=ceil(2Pa/(Q-P))+3, 1<=m<=a; asymptotic upper',2*Q,'/',Q-P)
