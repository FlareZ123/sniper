from fractions import Fraction
from math import comb
from collections import Counter

# Occupancy exceptional probability via DP over draws; (d,s) counts distinct
# occupied boxes and singleton boxes. Exact rational comparison to union bound.
def occupancy(n,L):
    p={(0,0):1}
    for _ in range(L):
        Q=Counter()
        for (d,s),w in p.items():
            if d<n: Q[d+1,s+1]+=w*(n-d)
            if s: Q[d,s-1]+=w*s
            if d>s: Q[d,s]+=w*(d-s)
        p=Q
    assert sum(p.values())==n**L
    return Fraction(sum(w for (d,s),w in p.items() if s<=3),n**L)
for n in range(16,161):
    k=n//8;L=2*k
    e=occupancy(n,L)
    bound=Fraction(comb(n,k+1)*(k+1)**L,n**L)
    assert e<=bound
print('PASS exact occupancy bound n=16..160')
for q in (3,5,7,9,27):
    a=Fraction(1,q-1)
    for m in range(1,151):
        A=(a+(-a)**m)/(1+a);B=(1-(-a)**m)/(1+a)
        assert A>=0 and B>=0 and A+B==1 and A-a*B==(-a)**m
        if m==1:assert A==0 and B==1
print('PASS convex moment coefficients q=3,5,7,9,27, powers 1..150')
