"""Exact rational positive lifts beyond the balanced Q8 Hopf sphere."""
from verify_nonseparating_regular_agent35 import census
from itertools import combinations_with_replacement
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
import json

SEEDS=[
([0,1,-1,1,-2,0,-1,0],F(5063,21102432)),
([0,1,-1,2,-1,-1,0,-2],F(75731,126614592)),
([0,1,-2,1,-2,0,-1,1],F(4447,9739584)),
([0,0,1,-2,-2,-1,0,0],F(89459,87926800)),
([0,1,-2,-1,0,-2,-2,1],F(280,659451)),
([0,0,0,1,-2,-2,0,0],F(157,6594510)),
([0,2,-2,-2,-1,2,-2,-1],F(3931,26378040))]
SIG=(-1,1,-1,1)

def invariants(G,H,d):
    M=set(combinations_with_replacement(range(8),d));res=[]
    while M:
        m=min(M);O={};ok=True
        for k,s in H:
            p=G[k];t=tuple(sorted(p[i] for i in m));e=sum((s>>i)&1 for i in t)%2
            if t in O and O[t]!=e:ok=False
            O[t]=e
        M-=O.keys()
        if ok:res.append({t:(-1)**e for t,e in O.items()})
    return res

def add(*ps):
    A=Counter()
    for p in ps:A.update(p)
    return {m:a for m,a in A.items() if a}
def scale(p,c):return {m:c*a for m,a in p.items() if c*a}
def mul(p,q):
    A=Counter()
    for m,a in p.items():
        for n,b in q.items():A[tuple(sorted(m+n))]+=a*b
    return {m:a for m,a in A.items() if a}
def ev(p,x):
    out=0
    for m,a in p.items():
        for j in m:a*=x[j]
        out+=a
    return out

def delta(p):
    A=Counter()
    for m,a in p.items():
        for j,k in Counter(m).items():
            if k>=2:
                t=list(m);t.remove(j);t.remove(j);A[tuple(t)]+=a*k*(k-1)
    return {m:a for m,a in A.items() if a}

def profile():
    r=[{(2*i,2*i):1,(2*i+1,2*i+1):1} for i in range(4)]
    u=[{(2*i,2*i):1,(2*i+1,2*i+1):-1} for i in range(4)]
    v=[{(2*i,2*i+1):2*SIG[i]} for i in range(4)]
    S=add(*(mul(a,a) for a in r))
    t=[add(mul(r[0],r[j]),mul(r[k],r[l])) for j,k,l in [(1,2,3),(2,1,3),(3,1,2)]]
    h0=add(*(mul(a,a) for a in u),*(scale(mul(a,a),-1) for a in v))
    h1=add(*(scale(mul(a,b),2) for a,b in zip(u,v)))
    rows=[[(0,1,-1),(1,0,1),(2,3,1),(3,2,-1)],[(0,2,-1),(1,3,-1),(2,0,1),(3,1,1)],[(0,3,-1),(1,2,1),(2,1,-1),(3,0,1)]]
    h=[add(*(scale(mul(u[i],v[j]),2*s) for i,j,s in row)) for row in rows]
    return S,t,h0,h1,h

def cyc(x):
    y=[0]*8
    for i,j in enumerate((0,2,3,1)):
        y[2*j]=x[2*i];y[2*j+1]=x[2*i+1]*SIG[i]*SIG[j]
    return y
def rot(x):
    return [t for i in range(4) for t in (x[2*i]-SIG[i]*x[2*i+1],x[2*i+1]+SIG[i]*x[2*i])]

def zmap(x,p,ph,conj=False):
    y=[0]*8
    for i,j in enumerate(p):
        a,b=x[2*i],x[2*i+1]*SIG[i]*(-1 if conj else 1)
        if ph[i]:a,b=-b,a
        y[2*j],y[2*j+1]=a,b*SIG[j]
    return y
def tau(x):
    return zmap(zmap(x,(0,1,3,2),(0,1,0,0),True),(1,0,3,2),(0,1,1,0))
def atom(p,x,balanced=False):
    s=0
    for _ in range(3):
        s+=ev(p,x)+ev(p,tau(x)) if balanced else 8*ev(p,x)+ev(p,rot(x))
        x=cyc(x)
    return s

if __name__=='__main__':
    G,H=census()[35][-2:];B4=invariants(G,H,4);B6=invariants(G,H,6)
    assert len(B4)==9 and len(B6)==37
    S,t,h0,h1,h=profile()
    expect=[add(scale(S,F(3,4)),scale(h0,F(1,4))),scale(h1,F(-1,4)),scale(add(S,scale(h0,-1)),F(1,8)),t[0],scale(h[0],F(-1,4)),t[1],scale(h[1],F(1,4)),t[2],scale(h[2],F(-1,4))]
    assert B4==expect
    data=json.loads(Path(__file__).with_name('q8_balanced_polytope_agent35.json').read_text())
    assert [(F(d['p']),F(d['s'])) for d in data]==[(F(1,2),F(1)),(F(1),F(1,3))]
    targets=[(F(0),F(1),SEEDS,False)]+[(F(d['p']),F(d['s']),[(x,F(w)) for x,w in d['atoms']],True) for d in data]
    for P in B6:
        Q=delta(P);cs=[Q.get(min(B),0)*B[min(B)] for B in B4]
        assert Q==add(*(scale(B,c) for B,c in zip(B4,cs)))
        for p,s,seeds,balanced in targets:
            b=[(3+p)/4,0,(1-p)/8,F(1,2),-s/4,F(1,2),s/4,F(1,2),-s/4]
            assert all(w>0 for x,w in seeds)
            lhs=sum(c*y for c,y in zip(cs,b));rhs=sum(w*atom(P,x,balanced) for x,w in seeds)
            assert lhs==rhs,(lhs,rhs,P,p,s)
    print('PASS: 9 exact quartic profile identities and 111 rational positive sextic lift identities, 27 seeds')
