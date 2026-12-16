#!/usr/bin/env python3
"""Exact rational certificate for zero-free arbitrary caterpillars at i/phi."""
from fractions import Fraction as Q

def p(x): return (Q(x),Q(x))
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def neg(a): return (-a[1],-a[0])
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    z=[x*y for x in a for y in b]
    return min(z),max(z)
def div(a,b):
    assert b[0]>0
    return mul(a,(1/b[1],1/b[0]))
def absmax(a): return max(abs(a[0]),abs(a[1]))
def norm2(a,b): return absmax(a)**2+absmax(b)**2

# t=(sqrt(5)-1)/2 solves t^2+t=1.  Bracket exactly by monotonicity.
t=(Q(618033,10**6),Q(618034,10**6))
assert t[0]**2+t[0]<1<t[1]**2+t[1]
cx,cy,r=Q(9,5),Q(3,10),Q(13,10)
D=cx*cx+cy*cy-r*r
assert D==Q(41,25)>0
assert (1-cx)**2+cy*cy<r*r
# z_k = u+i v = i*t/(1+i*t)^k.
u,v=p(0),t
den=sub(p(2),t)
# Strict upper bounds for |1-c+z_k*conj(c)/D| and |z_k|.
rows=[(79,62),(44,53),(37,45),(57,39),(80,33),(96,28),(105,24)]
for k,(a,b) in enumerate(rows):
    A,B=Q(a,100),Q(b,100)
    ex=add(p(1-cx),div(add(mul(p(cx),u),mul(p(cy),v)),p(D)))
    ey=add(p(-cy),div(sub(mul(p(cx),v),mul(p(cy),u)),p(D)))
    assert norm2(ex,ey)<A*A and norm2(u,v)<B*B
    assert A+B*r/D<r
    print(k,A,B,A+B*r/D)
    u,v=div(add(u,mul(t,v)),den),div(sub(v,mul(t,u)),den)
assert norm2(u,v)<Q(1,5)**2
# Tail: |z_k| decreases and |r'| >= |c|-r > 13/25.
assert (1-cx)**2+cy*cy<Q(86,100)**2
assert cx*cx+cy*cy>(r+Q(13,25))**2
assert Q(86,100)+Q(1,5)/Q(13,25)<r
print('PASS: all k>=0, exact invariant disk, radius',r)
