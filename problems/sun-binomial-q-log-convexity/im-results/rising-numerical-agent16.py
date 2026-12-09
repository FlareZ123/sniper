"""Exact finite base certificate for the numerical rising-binomial theorem."""
from math import comb

def C(n,i):
    return comb(2*n-i,n-i) if 0<=i<=n else 0

D=[sum(C(n-1,i)*C(n+1,i) for i in range(n))-sum(C(n,i)**2 for i in range(n+1)) for n in range(1,41)]
assert min(D)==1 and D[:6]==[1,4,23,169,1454,13908]
assert 3*4**6>2*7**2*8**2
print("40 exact positive base differences; analytic tail starts at n=41.")
