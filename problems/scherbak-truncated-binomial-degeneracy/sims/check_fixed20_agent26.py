from fractions import Fraction as F
from math import isqrt, prod
PART = [F(1,3),F(1,2),F(2,3),F(1),F(3,2),F(2),F(3),F(5),F(10),None]
CONFIG = [(7,4,F(1,4)),(8,5,F(1,3)),(9,5,F(1,4)),(10,5,F(1,4)),(11,5,F(1,4))]
def a_bound(a,B,hi):
    return F(a) if hi is None else a*(hi*B+1)/((1+hi)*B-a+1)
def negative(a,B,k,hi):
    A=a_bound(a,B,hi)
    W=[max(F(0),F(k-1-j)-(F(j+1)/hi if hi is not None else 0)) for j in range(1,k-1)]
    return prod(1+x/B for x in W)*(sum(W)+A)
def positive(a,B,k,lo):
    H=lo*B; eps=F(a)**k/B**(k-1)
    assert eps<1
    V=F(1); w={}
    for j in range(1,B):
        if j>=k: w[j]=V*(j-k+1-eps)
        V*=min(F(1),F((B+k)*(B-j),B*(B+1)))*H/(H+j+1)
    return min(sum(min(w[j],w[j+l]) for j in range(k,B-l))/4 for l in range(1,k))
def tail(a,B,k):
    scale=10000
    d=F(isqrt(2*B*scale**2),scale)
    u=F(isqrt(2*(B+1)*scale**2)+1,scale)
    assert 0<d and d*d<=2*B and u*u>2*(B+1)
    C=F(2,3)-k*u/(2*(B+k))
    assert C>0
    return F(1,B)+(2+F(k,B))/(k*C*d)
assert 2*11**20<12**20
for a,k,tau in CONFIG:
    B=20*a
    A=a_bound(a,B,tau)
    assert k-2+A < 2/tau*(1-A/B)
    assert all((k-1-j)*B >= k*j for j in range(1,k-1))
    assert B>2*k
    limits=[tau]+[q for q in PART if q is None or q>tau]
    for lo,hi in zip(limits,limits[1:]):
        N=negative(a,B,k,hi); P=positive(a,B,k,lo)
        assert P>N, (a,lo,hi)
    assert tail(a,B,k)<F(11,20*a)
    pairs=sum(1 for b in range(a+1,B) for c in range(b+1,min(9*b,5*(a+b-1))) if c*(b-a)<5*b*(b-1))
    print(f'PASS a={a} B={B} kappa={k} bands={len(limits)-1} pair_count={pairs}')
