"""Exact diagnostics for sharp entropy on circuit-block relation lattices."""
from itertools import product
from math import comb, prod
from random import Random
from fractions import Fraction as Q


def block(ns):
    P=prod(n+1 for n in ns)
    L=P-prod(ns)
    chains={}
    for x in product(*(range(n+1) for n in ns)):
        m=min(x); key=tuple(y-m for y in x)
        seq=chains.setdefault(key,{})
        seq[m]=prod(comb(n,y) for n,y in zip(ns,x))
    assert len(chains)==L
    a=Q(L,P)
    max_chain=max(sum(v.values()) for v in chains.values())
    peak=max(max(v.values()) for v in chains.values())
    total=4**sum(ns)
    if len(ns)>=2:
        assert Q(L*max_chain**2,total)<=Q(3,4)
        assert Q(L*max_chain**2,total)<=2/(3-a/2)
        assert Q(P*peak**2,total)<=Q(3,4)**len(ns)
        assert Q(P*peak**2,total)<=(2/(3-a))**2
    return P,L,chains


def conv(a,b):
    c={}
    for i,x in a.items():
        for j,y in b.items(): c[i+j]=c.get(i+j,0)+x*y
    return c


def exact_circuit(groups):
    data=[block(ns) for ns in groups]
    L=0; peak=0
    for choice in product(*(x[2].values() for x in data)):
        v={0:1}
        for chain in choice: v=conv(v,chain)
        L+=len(v); peak=max(peak,max(v.values()))
    k=len(groups); P=prod(x[0] for x in data); a=[Q(x[1],x[0]) for x in data]
    expect=P*(sum(prod(a[j] for j in range(k) if j!=i) for i in range(k))-(k-1)*prod(a))
    assert L==expect,(groups,L,expect)
    total=4**sum(sum(ns) for ns in groups)
    assert L*peak*peak<=total,(groups,L,peak,total)
    return Q(L*peak*peak,total)


def rational_bounds():
    for i in range(501):
        c=Q(i,1000)
        for k in range(3,7):
            for j in range(k):
                R=k-j-(k-1-j)*c
                if j<=k-1:
                    assert R*(Q(4,5)**j)*(2/(3-c/2))**(k-1-j)*2/(3-c)<=1
                if j<=k-2:
                    assert R*(Q(4,5)**j)*(2/(3-c/2))**(k-2-j)*(2/(3-c))**2<=1
    for k in range(3,101):
        assert k*Q(3,4)**(k+1)<=1
        if k>=7: assert k*Q(3,4)**k<=1


def run():
    rational_bounds(); rng=Random(26121450); checked=0; worst=(Q(0),None)
    for n1,n2,n3,n4,n5 in product(range(1,4),repeat=5):
        groups=((n1,n2),(n3,n4),(n5,))
        r=exact_circuit(groups); checked+=1
        if r>worst[0]: worst=(r,groups)
    for _ in range(350):
        k=rng.randrange(3,7)
        groups=tuple(tuple(rng.randrange(1,3) for _ in range(rng.randrange(1,4))) for _ in range(k))
        if prod(prod(n+1 for n in ns)-prod(ns) for ns in groups)>100000: continue
        r=exact_circuit(groups); checked+=1
        if r>worst[0]: worst=(r,groups)
    print('rational bounds: 501 c values, k=3..6; circuit checks:',checked,'maximum ratio:',worst,'PASS')

if __name__=='__main__': run()
