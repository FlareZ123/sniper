#!/usr/bin/env python3
"""Exact lower bound n >= 1730 via colored KK + joint clique hull."""
from bisect import bisect_left
from itertools import combinations
from fractions import Fraction as F
from math import comb,isqrt

S=10**14
A={3:F(5196152,10**6),4:F(-14911689,10**6),5:F(32387016,10**6),6:F(-59859945,10**6)}

def bound(e,c,upper):
    z=isqrt(e*S*S);lo=F(z,S);hi=F(z+(z*z<e*S*S),S)
    return sum(a*c[k]/(e**(k//2)*((lo if ((a>=0)==upper) else hi) if k%2 else 1)) for k,a in A.items())

for r in range(2,7):
    assert bound(comb(r,2),{k:comb(r,k) for k in range(3,7)},True)<=1

def cap_table(r,k,M):
    C=[0];j=k-1
    while len(C)<=M:
        for x in sorted(combinations(range(j),k-1),key=lambda a:sum(1<<i for i in a)):
            x=x+(j,);s={i%r for i in x}
            if len(s)!=k:continue
            C.append(C[-1]+sum(i%r not in s for i in range(x[0])))
            if len(C)>M:return C
        j+=1

C=cap_table(6,5,1730)
assert C[1729]==867 and C[1730]==869
for b in range(1,C[1729]+1):
    n=bisect_left(C,b)
    c={3:3*n,4:3*b+1,5:n,6:b}
    assert bound(b+3,c,False)>1,(n,b)
print('PASS: n>=1730;',C[1729],'integer b cases')
