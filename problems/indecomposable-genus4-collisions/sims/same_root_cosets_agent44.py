"""Exact diagnostics for same-root theta-collision relation codes.
The theorem is analytic; these finite checks are not a premise.
"""
from collections import Counter
from itertools import product
from functools import reduce
from operator import xor
from math import comb

def poly(t):
    n,w=10*t,6*t
    return tuple((comb(n,j)-sum((-1)**i*comb(w,i)*comb(n-w,j-i)
           for i in range(max(0,j-(n-w)),min(j,w)+1)))//4
           for j in range(n+1))

def cols(t,variant):
    return [1]*(3*t)+[2]*(3*t)+[3]*((3+variant)*t)+[0]*((1-variant)*t)

def rw(c):
    return tuple(sum((u&v).bit_count()%2 for v in c) for u in range(4))

def brute(c):
    return Counter(sum(bits) for bits in product((0,1),repeat=len(c))
        if reduce(xor,(v for v,b in zip(c,bits) if b),0)==2)

for t in range(1,21):
    n,k=10*t,10*t-2
    a,b=cols(t,0),cols(t,1)
    assert rw(a)==(0,6*t,6*t,6*t)
    assert rw(b)==(0,7*t,7*t,6*t)
    p=poly(t)
    assert min(p)>=0 and p[0]==0 and p[1]==3*t and p[2]==12*t*t
    assert sum(p)==2**k and sum(i*v for i,v in enumerate(p))==n*2**(k-1)
    assert 3*t+12*t*t<2**(k-1) and 120*t*t<2**k
    assert 2**(k-2)*(n-1)>max(4,3*t)
    if t<=2:
        assert brute(a)==brute(b)==Counter({j:x for j,x in enumerate(p) if x})
    if t==1:
        print('t=1 weight histogram:',[(j,x) for j,x in enumerate(p) if x])
        print('t=1 common lattice rank:',2*sum(j*x for j,x in enumerate(p)))
print('PASS: 20 parameter identities and two independent exhaustive coset checks')
