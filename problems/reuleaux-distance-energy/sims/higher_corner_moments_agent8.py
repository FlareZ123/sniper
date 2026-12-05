#!/usr/bin/env python3
"""Exact rational cubic-strip supercritical certificate; no numerical quadrature."""
from fractions import Fraction as Q
from math import comb, factorial

def mul(A, B):
    C = [Q(0)] * (len(A) + len(B) - 1)
    for i, x in enumerate(A):
        for j, y in enumerate(B):
            C[i+j] += x*y
    return C

def coeffs(b):
    c = (1-b*b)/2
    return [c*15*b*(7*b*b-3), c*15*(15*b*b-3), c*180*b, c*60]

def polynomial(lo, hi):
    m = [min(x,y) for x,y in zip(coeffs(lo),coeffs(hi))]
    v = [Q(0)]*6
    for k in range(4):
        r = [Q(1)]
        for j in range(1,k+1):
            r = mul(r,[Q(j),-Q(1)])
        for j in range(3,8-k):
            r = mul(r,[Q(j),Q(1)])
        for j,x in enumerate(r):
            v[j] += m[k]*x
    p = Q(157,50)
    v = mul([x*p/factorial(8) for x in v],
            [1+p*p/8,-p*p/2,p*p/2])
    v[0] -= 1
    return v

def certificate(lo,hi,N=4):
    v = polynomial(lo,hi)
    d = len(v)-1
    assert d == 7
    out=[]
    for i in range(N):
        a=[sum(v[k]*comb(k,j)*Q(i,N)**(k-j)*Q(1,N)**j
               for k in range(j,d+1)) for j in range(d+1)]
        out.extend(sum(a[k]*Q(comb(j,k),comb(d,k))
                       for k in range(j+1)) for j in range(d+1))
    assert len(out)==32 and min(out)>0
    return min(out)

if __name__ == "__main__":
    slabs=[(71,72),(72,80),(80,90),(90,94)]
    expected=[Q(3494468778445383,401408000000000000),
              Q(24938241444269,392000000000000),
              Q(822899200493,2007040000000),
              Q(9523828976619714779,100352000000000000000)]
    for (lo,hi),m in zip(slabs,expected):
        result=certificate(Q(lo,100),Q(hi,100))
        assert result==m
        print(lo,hi,32,result)
    b=Q(766,1000)
    assert 21*b**4-14*b*b+1>0 and b*b>Q(1,3)
    print("PASS 128 exact positive Bernstein coefficients and quartic sign threshold")
