"""Finite diagnostics for the mixed-code state-sum obstruction.
The theorem is analytic; this exercises exact positive sums and scaled inequalities."""
from itertools import product
from random import Random
from math import prod
rng=Random(391211)

def vp(p,n):
    assert n>0
    z=0
    while n%p==0:n//=p;z+=1
    return z

def test(p,k,forms,good,b):
    d=len(forms); c=p-1; Q=2**(k+5); C=d+k+Q
    order=sorted(range(d),key=b.__getitem__)
    pts=list(product(range(p),repeat=k)); W=[1]*len(pts); F=p**k
    B=C; active=[]; done=False
    for i in order:
        f= forms[i]; x=b[i]
        mask=[sum(a*y for a,y in zip(f,z))%p==0 for z in pts]
        V=sum(w for w,h in zip(W,mask) if not h)
        H=F-V
        assert F%2==1
        v=vp(p,F)
        if not done and x>v:
            freeze=v;done=True
        if not done:
            assert x<=B
            large=Q*x>(Q-1)*B
            active.append((good[i],large))
            B+=x
        if good[i]:
            FF=F+p**x*V
            W=[w*(1+p**x*int(not h)) for w,h in zip(W,mask)]
        else:
            FF=(1+c*p**x)*F-c*p**x*V
            assert FF==F+c*p**x*H
            W=[w*(1+c*p**x*int(h)) for w,h in zip(W,mask)]
        assert FF==sum(W) and FF%2==1
        F=FF
        if done:assert vp(p,F)==freeze
    n=len(active); L=k+2
    for j in range(0,n-L+1):
        assert any(g or not big for g,big in active[j:j+L])
    small=max(0,d//L-sum(good))
    # Clear all denominators in C*2^d*(1-1/(2Q))^small.
    assert vp(p,F)*(2*Q)**small <= C*2**d*(2*Q-1)**small
    return vp(p,F)-k

cases=0; mx={}
for p,k,nd in [(3,0,50),(3,1,200),(3,2,200),(3,3,200),(5,2,150),(7,2,100)]:
    for _ in range(nd):
        d=rng.randrange(1,11)
        f=[tuple(rng.randrange(p) for _ in range(k)) for _ in range(d)]
        good=[bool(rng.randrange(4)==0) for _ in range(d)]
        b=[rng.randrange(1,15) for _ in range(d)]
        v=test(p,k,f,good,b);mx[p,k]=max(mx.get((p,k),0),v);cases+=1
# Synthetic arithmetic checks at the difficult near-doubling scale.
for _ in range(20000):
    k=rng.randrange(1,11); Q=2**(k+5); B=rng.randrange(Q,10**9)
    b=rng.randrange((Q-1)*B//Q+1,B+1)
    m=rng.randrange(16*B//Q+1,B+1)
    assert B-b<b and B-m+1<b
    assert Q*B<=(Q-1)*(B+b)
    assert Q*(B+b-m+1)<=(Q-1)*(B+b)
print('PASS',cases,'mixed state sums and 20000 near-doubling arithmetic checks',mx)
