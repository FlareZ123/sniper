#!/usr/bin/env python3
"""Exact arithmetic for near-full-layer 110r cutoff (Agent25, issue #4021)."""
from fractions import Fraction as Q
from math import comb

def log_unit_bounds(x,n=16):
    assert 1 <= x <= 2
    z=(x-1)/(x+1)
    s=2*sum((z**(2*i+1)/Q(2*i+1) for i in range(n)),Q(0))
    return s,s+2*z**(2*n+1)/((2*n+1)*(1-z*z))

def log_bounds(x):
    x=Q(x); assert x>0
    k=0
    while x>2: x/=2; k+=1
    while x<1: x*=2; k-=1
    lo,hi=log_unit_bounds(x)
    a,b=log_unit_bounds(Q(2))
    if k>=0: return lo+k*a,hi+k*b
    return lo+k*b,hi+k*a

def entropy_gap_lower(c,a):
    c,a,lam=Q(c),Q(a),Q(204,35)
    terms=[(c,c),(a,a),(-(c-a),c-a),(-2*(lam+a),lam+a),(2*lam,lam)]
    ans=Q(0)
    for v,x in terms:
        lo,hi=log_bounds(x)
        ans+=v*(lo if v>=0 else hi)
    return ans

def finite_compare(r,k):
    M=110*r
    B0=204*(r-1)+70    # U=B0/35, valid in the at-most and exact cases
    if M*35**2>=B0**2+3*35**2: return True
    L=(B0+34)//35
    B=comb(L+k-1,k)**2
    C=comb(M,k)
    if 2*k<=r:
        return (M-4*k)*C>M*B
    z=M-k+1
    powz=z**r
    numerator=(M-4*k)*powz-M*(2*k+1)*r**(r-k)*(z+r)**k
    return numerator>0 and numerator*C>M*powz*B

def main():
    for r in range(2,5000):
        ks={r-1,r-2,199*r//200,99*r//100,98*r//100,97*r//100,r//2}
        assert any(finite_compare(r,k) for k in sorted(ks,reverse=True) if k>=1),r
    assert entropy_gap_lower(110,Q(2487,2500))>Q(1,300)
    assert log_bounds(2*(110*5000+1))[1]<Q(5000,300)
    assert log_bounds(108)[0]>Q(9,2)
    assert entropy_gap_lower(Q(219,2),Q(399,400))>Q(1,1000)
    print("PASS 4998 finite radii and four rational tail comparisons")
if __name__=="__main__":
    main()
