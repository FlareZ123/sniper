"""Literal power-fiber diagnostics for arbitrary linear actor/short links."""
from collections import Counter, defaultdict
from itertools import product
from math import prod
import random
from shear_code107 import Chart, span, dim, dual, vp


def fibers(p,e,n):
    ch=Chart(p,e,n)
    tab=Counter()
    for m in ch.points():
        for c,t in product(range(p**e),range(p)):
            a=ch.power((c,m,t),p**e)
            if a[1] in ch.socle:
                tab[t,c%p,ch.socle[a[1]]]+=1
    return tab


def check(p,e,ns,T,C,tables):
    d=len(ns); E={i for i,n in enumerate(ns) if n==e*(p-1)}
    J=set(range(d))-E; b={i:ns[i]-e*(p-1)-1 for i in J}
    sec={}; K=set()
    for x in T:
        t,c=x[:d],x[d:]
        sec[t]=c
        if not any(t): K.add(c)
    A=set(sec); assert len(T)==len(A)*len(K)
    CD=span(p,d,dual(p,d,list(C))); KD=span(p,d,dual(p,d,list(K)))
    # Compare against literal local semidirect-power fibers, with L=C in the socle.
    raw=sum(prod(tables[p,e,ns[i]][x[i],x[d+i],l[i]] for i in range(d)) for x in T for l in C)
    assert raw%len(C)==0
    ell=dim(p,C); q=d-ell
    H=(e*p-1)*d-ell+dim(p,K)+dim(p,C)-len(E)
    coeff={}; weights={}
    for t,c in sec.items():
        S={i for i,x in enumerate(t) if x}; I=E-S
        Dt={v for v in CD if all(v[i]==0 for i in set(range(d))-S-I) and tuple(v[i] if i in S else 0 for i in range(d)) in KD}
        ok=all(sum(v[i]*c[i] for i in S)%p==0 for v in Dt)
        coeff[t]=len(Dt)*ok; weights[t]=sum(b[i] for i in S&J)
        assert len(Dt)<=p**q
    Z=sum(coeff[t]*p**weights[t] for t in A)
    assert raw//len(C)==p**H*Z
    I=E|{i for i in J if b[i]==0}; B=0
    aplus=dim(p,A)-dim(p,{t for t in A if all(not t[i] for i in set(range(d))-I)})
    steps=0; K0=dim(p,A)+q
    while True:
        AI={t for t in A if all(not t[i] for i in set(range(d))-I)}
        Zi=sum(coeff[t]*p**weights[t] for t in AI)
        v=vp(p,Zi)
        assert v<=K0+B and B+K0<=K0*2**steps
        cand=[t for t in A-AI if sum(b[i] for i in J-I if t[i])<=v]
        if not cand:
            assert vp(p,Z)==v
            break
        t=min(cand); I|={i for i in J if t[i]}
        B=sum(b[i] for i in J&I); steps+=1
        assert steps<=aplus
    if q==0:
        zero={t for t in A if weights[t]==0}
        assert vp(p,Z)==dim(p,zero)
    if not E and len(span(p,d,list(K)+list(C)))==p**d:
        assert vp(p,Z)==dim(p,{t for t in A if weights[t]==0})
    return q==0,steps


def main():
    rng=random.Random(10720261214); tables={}
    specs=[(2,2,(2,3)),(2,2,(3,4)),(2,2,(2,3,4)),(2,2,(3,4,5)),(3,2,(4,5)),(3,2,(5,6)),(3,2,(4,5,5))]
    for p,e,ns in specs:
        for n in ns:
            if (p,e,n) not in tables: tables[p,e,n]=fibers(p,e,n)
    checked=full=maxsteps=0
    for p,e,ns in specs:
        d=len(ns)
        for j in range(40):
            while True:
                T=span(p,2*d,[[rng.randrange(p) for _ in range(2*d)] for _ in range(rng.randrange(1,2*d+1))])
                if all(any(x[i] for x in T) for i in range(d)):break
            C=span(p,d,[[rng.randrange(p) for _ in range(d)] for _ in range(rng.randrange(d+1))])
            if j%5==0:C=set(product(range(p),repeat=d))
            f,s=check(p,e,ns,T,C,tables);checked+=1;full+=f;maxsteps=max(maxsteps,s)
    print('arbitrary linear links vs literal powers:',checked,'full-socle:',full,'max cutoff enlargements:',maxsteps)

if __name__=='__main__':main()
