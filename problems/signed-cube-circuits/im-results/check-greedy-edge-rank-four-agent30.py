#!/usr/bin/env python3
"""Integer arithmetic for greedy parity-edge bound and low-rank refinements."""
from functools import lru_cache
from math import comb

@lru_cache(None)
def triangle_upper(u,p):
    if u<2 or p<2:return 0
    hi=min(comb(u,2),u*(u+2*p-4)//4)
    while 2*hi*hi>u*((2*p-9)*hi+6*comb(u,2)):
        hi-=1
    return hi

def cross_upper(p,r):
    if p<=1:return 0
    return min(min(3,p)*r,2*r+comb(p,3),r+comb(p,2)*(p-2))

@lru_cache(None)
def max_edges(u,p):
    if u<2 or p<=1:return 0
    return max(fixed_edges(u,a) for a in range(1,min(p,u)+1))

@lru_cache(None)
def fixed_edges(u,p):
    if u<2 or p<=1:return 0
    return min(triangle_upper(u,p),comb(p,2)+cross_upper(p,u-p)+max_edges(u-p,p))

def options(n,u,Q):
    if Q<0:return []
    return [p for p in range(1,min(n,u)+1) if fixed_edges(u,p)>=comb(u,2)-Q]

def main():
    rigidity=peel=rank4=0
    for n in range(15,36):
        b=3 if n==15 else 5
        for s in range((n+b-2)//2+1):
            u=n+s-3;Q=s*(s-1)+b
            ps=options(n,u,Q)
            if ps:
                assert s<=4 and ps==[min(n,u)],(n,s,ps)
                assert u-1>2+2*max(0,u-n)
            rigidity+=1
    # For n>=36 and s>=4, use the monotonic lower bounds in the proof.
    for s in range(4,20):
        u=33+s;Q=s*(s-1)+5
        assert (u**4-6*u**3+8*u**2-8*Q*u-16*Q**2-4*Q*u**2)>0
        assert 33*(s-3)>Q
    # For s>=20 the numerator is a positive polynomial in (s-20),
    # with coefficients in ascending order verified algebraically in the text.
    for n in range(22,27):
        W=4*n-5;c=(n+1)//2
        Bcap=(n*n-(n//c)*c*c-(n%c)**2)//2
        for s in range(n-2):
            ps=options(n,n+s-4,s*(s-2));rank4+=1
            if not ps:continue
            for p in range(min(ps),n+1):
                B=W+2*(n+s)-3*p
                assert B<Bcap,(n,s,p,B,Bcap)
                assert p>n-c-1 or p*(n-p)>B,(n,s,p,B)
                peel+=1
    print(f'PASS: {rigidity} rank-three cases; 16 analytic-tail checks (two inequalities each); {rank4} rank-four cases; {peel} peeling inequalities')
if __name__=='__main__':main()
