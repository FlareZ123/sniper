#!/usr/bin/env python3
"""Exact symbolic arithmetic for every Bernstein degree elevation N>=6."""
from collections import defaultdict
from fractions import Fraction as F
from math import comb

# Polynomials in t,y, represented by (t exponent, y exponent).
def add(p,q,scale=1):
    out=defaultdict(F,p)
    for key,value in q.items(): out[key]+=scale*value
    return {key:value for key,value in out.items() if value}

def mul(p,q):
    out=defaultdict(F)
    for (i,j),a in p.items():
        for (k,l),b in q.items(): out[(i+k,j+l)]+=a*b
    return {key:value for key,value in out.items() if value}

def power(p,n):
    out={(0,0):F(1)}
    for _ in range(n): out=mul(out,p)
    return out

u={(0,1):F(1),(1,0):F(1),(1,1):F(-1)}
r={(0,6):F(5),(0,5):F(-6)}
r=add(add(r,power(u,5),6),power(u,6),-5)

def bernstein(k):
    out=defaultdict(F)
    for (t,y),a in r.items():
        if t<=k: out[y]+=a*F(comb(k,t),comb(6,t))
    return {j:c for j,c in out.items() if c}

b0,b1,b2=map(bernstein,range(3))
assert b0=={}
assert b1=={4:F(5),5:F(-10),6:F(5)}
assert b2=={3:F(4),4:F(-3),5:F(-6),6:F(5)}

# N^6*[6(N-6)b1(-1/N)+15b2(-1/N)] as a polynomial in N.
num=defaultdict(F)
for j,c in b1.items():
    num[7-j]+=6*c*(-1)**j
    num[6-j]-=36*c*(-1)**j
for j,c in b2.items():
    num[6-j]+=15*c*(-1)**j
num={e:c for e,c in num.items() if c}
# -15(N+1)^2(2N+7).
assert num=={3:F(-30),2:F(-165),1:F(-240),0:F(-105)}
assert num=={3:-15*2,2:-15*11,1:-15*16,0:-15*7}
print("PASS: symbolic identity for all N>=6")
print("B[N,2](1,-1/N,1) = -15*(N+1)^2*(2*N+7)/(binom(N,2)*N^6) < 0")

