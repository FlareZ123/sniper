"""Exact high-moment rejection for perfect exact-r bases.
Requires the companion exact_sum_sieve_agent17 module.
"""
from math import comb,factorial,prod
from fractions import Fraction as F
from exact_sum_sieve_agent17 import major
Q=10**5

def upperroot(a,b,h):
    # ceil Q*(a/b)^(1/h), with integer comparisons only
    lo=0;hi=Q
    while hi**h*b<a*Q**h:hi*=2
    while hi-lo>1:
        x=(hi+lo)//2
        if x**h*b>=a*Q**h:hi=x
        else:lo=x
    return F(hi,Q)

def primary_part(N,j):
    # product of complete p-parts for primes dividing j
    u=1
    for p in range(2,j+1):
        if j%p or any(p%d==0 for d in range(2,p)):continue
        while N%p==0:u*=p;N//=p
    return u

def reject(m,r):
    N=comb(m,r);t=r-1;h=2*t
    L=N*factorial(t)*prod(range(m-t+1,m+1))-m**h
    if L<=0:return False
    U=[F(0),F(1)]
    for j in range(2,r+1):
        q=primary_part(N,j)
        U.append(upperroot((q*L+(q-1)*m**h)*(N-1)**(j-1),L**j,h))
    return major(r,U)<2

if __name__=='__main__':
    import sys
    r=int(sys.argv[1]);end=int(sys.argv[2])
    left=[m for m in range(2*r,end) if not reject(m,r)]
    print(r,len(left),max(left,default=None),left)
