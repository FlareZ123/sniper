#!/usr/bin/env python3
"""Independent exact enumeration of the integer private/leaf optimizer.
The optimizer is proved analytically; this compares against all small allocations.
"""
from fractions import Fraction as Q
from math import floor,ceil,prod

def compositions(n,k):
    if k==1:
        yield (n,);return
    for first in range(n+1):
        for tail in compositions(n-first,k-1):yield (first,)+tail

def loss(s,N,m,H,D,L):
    # Set missing-triangle weight r=1; homogeneity removes its actual value.
    return (H-Q(D,s))*prod((Q(s-x,s) for x in L),start=Q(1))

def optimized(s,N,m,H):
    real=(m*s*H-m*s+N)/(m+1)
    candidates={max(0,min(N,d)) for d in (floor(real),ceil(real))}
    out=[]
    for D in candidates:
        q,z=divmod(N-D,m)
        L=(q+1,)*z+(q,)*(m-z)
        out.append((loss(s,N,m,H,D,L),D,L))
    return max(out)

def main():
    cases=allocations=0
    for s in range(1,10):
        for N in range(s+1):
            for m in range(1,5):
                for step in range(5):
                    H=Q(N,s)+Q(step,4)*(1-Q(N,s))
                    exact=None
                    for block in compositions(N,m+1):
                        D,L=block[0],block[1:]
                        v=loss(s,N,m,H,D,L)
                        allocations+=1
                        if exact is None or v>exact:exact=v
                    candidate=optimized(s,N,m,H)
                    assert candidate[0]==exact,(s,N,m,H,candidate,exact)
                    cases+=1
    print('PASS exact private/leaf optimizer:',cases,'parameter cases;',allocations,'literal allocations')

if __name__=='__main__':main()
