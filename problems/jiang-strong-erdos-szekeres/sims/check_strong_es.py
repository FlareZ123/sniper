"""Exact arithmetic certificate for the long-monotone-subset sampling bound."""
from math import comb
from fractions import Fraction

def bound(k, L):
    assert 2 <= k <= L
    n = (L-1)**2+1
    pnum, pden = comb(L,k), comb(n,k)
    t = (pden+pnum-1)//pnum
    b = 2*n*(n-1).bit_length()+1
    return n, b, t, b*t, comb((k-1)**2+1,k)

for k in (88,100,128,200):
    L=5*k//4
    n,b,t,m,B=bound(k,L)
    assert m<B
    if k==88:
        assert 10*m < 9*B
    print('k=',k,'L=',L,'n=',n,'b=',b,'m/B=',float(Fraction(m,B)))

# Integer comparisons are the certificate; floats are for display only.
