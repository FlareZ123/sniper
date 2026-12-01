"""Independent exact base certificate for Agent 5 review B. Standard library only."""
from fractions import Fraction as F
from math import comb

def C(n, i):
    return comb(2*n-i,n-i) if 0 <= i <= n else 0

def D(n, Qinv):
    return sum(Qinv**i*(C(n-1,i)*C(n+1,i)-C(n,i)**2) for i in range(n+1))

# Replay the exact author certificate; independent analytic proof also covers all n.
a=[D(n,1) for n in range(1,41)]
assert min(a)==1 and a[:6]==[1,4,23,169,1454,13908]
# New base Q=1/3.
b=[D(n,3) for n in range(4,36)]
assert min(b)==47 and b[:6]==[47,726,9198,113067,1396923,17502410]
r=F(111,140)
assert 2*r/(1-r)**2==F(31080,841)<37
assert F(4,5)-F(1,2)*F(16,15)**3-F(2,3)*F(2,5)**2>0
n=3
x=[F(C(n,i),C(n,0)) for i in range(n+1)]
p=[F(C(n-1,i)*C(n+1,i),C(n,i)**2) for i in range(n+1)]
assert sum((2**i*x[i])**3*(p[i]-1) for i in range(n+1))==F(1,250)
print("40 author base cases, 32 new base cases, and rational constants: PASS")
