#!/usr/bin/env python3
"""Exact arithmetic diagnostics for fork compression and the 29/4 threshold.
The proof is analytic; these tests check constants, cut identities, and sampled
integer parameters, rather than certify the continuous argument by sampling.
"""
from fractions import Fraction as Q
from random import Random

c=Q(21,58); N0=Q(29,4); M0=N0/2; v=M0/3-1
assert 4*M0*M0/9+2*v-4*v**3/(N0-1-2*v)-(N0-1)==Q(1,1344)
assert c*(Q(35,9)-Q(944,867))-1==Q(695,50286)>0
assert c*M0>1
assert (4*c-1)*N0-3==Q(1,4)>0
assert Q(16)+1-5/c>0
assert Q(8)*6/9-1/c>0

rng=Random(49)
count=0
for _ in range(100000):
    r=rng.randrange(2,10000); n=rng.randrange((29*r+3)//4,10*r+1)
    l=rng.randrange(1,r); H=r-l
    b=rng.randrange(n//2+1,n-1); m=b-l
    t=rng.randrange((m+2)//3,m//2+1); s=m-t
    if t<H: continue
    A=Q(0)
    if t<2*H:
        e=t-H
        if e: A=H*e-Q(2*e*(e-1)**2,n-3*e-1)
    assert 2*s*t+2*A>H*(n-H)
    count+=1

for _ in range(10000):
    p,q=rng.randrange(1,100),rng.randrange(1,100)
    n=p+q+rng.randrange(3,400)
    f=lambda z:z*(n-z)
    assert f(p+1)+f(q+1)-f(p+q+1)==n-1+2*p*q
    assert f(p)+f(q)-f(p+q-1)==n-1+2*(p-1)*(q-1)
    K=rng.randrange(1,min(p,q)+1)
    a=p+q-1
    assert f(1)+sum(f(a-j+2)-f(a-j+1) for j in range(1,K))==K*(n-K)-2*(K-1)*(p+q-K)
print('PASS exact constants,', count, 'integer parameter diagnostics and 10000 cut identities')
