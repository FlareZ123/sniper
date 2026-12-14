#!/usr/bin/env python3
"""A143: nullity-sensitive symmetric rank correction bound.
Requires A61 invariant61.py. Counts all Lagrangians over F2.
"""
from functools import lru_cache as cache
from invariant61 import gaussian, invariant, inv_range, orth_order, sp_order, restriction as old_restriction
from math import prod

@cache(None)
def rank_count(a,j,u):
    # Maps F2^a -> F2^j of rank u: choose kernel, then embed quotient.
    if not 0<=u<=min(a,j): return 0
    return gaussian(a,u)*prod((1<<j)-(1<<i) for i in range(u))

@cache(None)
def rank_update_total(m,a,j):
    # Sum invariant-Lagrangian upper bounds over all correction lifts.
    # Group by nullity interval; E=ker H, E'=ker H*=ker(H+I)
    # are disjoint a-spaces. Restrictions on E,E' are independent.
    total=0
    for u in range(min(a,j)+1):
        for v in range(u,min(a,j)+1):
            lo=a-u
            hi=min(m,a+j-u-v)
            mult=rank_count(a,j,u)*rank_count(a,j,v)*(1 if u==v else 2)
            total+=mult*inv_range(m,lo,hi)
    return total << (2*(m-a)*j)

@cache(None)
def correction(m,a,j):
    s=rank_update_total(m,a,j)
    # Each rank-j nonalternating form has exactly |O(j)| ordered
    # factorizations; each coordinate has 2^m lifts. Alternating
    # rank-j forms (j even) have exactly |Sp(j)| factorizations.
    den=1<<(m*j)
    ans=s//(den*orth_order(j))
    if j%2==0: ans+=s//(den*sp_order(j))
    return ans

@cache(None)
def exact_a(m,c,a):
    total=prod((1<<i)+1 for i in range(1,m+1))
    s=invariant(m,a)
    for j in range(1,c+1):
        s+=correction(m,a,j)
        if s>=total:return total
    return s

@cache(None)
def restriction(m,c,lo,hi):
    lo=max(0,lo); hi=min(m,hi)
    if lo>hi or c<0:return 0
    if c>=m:return prod((1<<i)+1 for i in range(1,m+1))
    return min(old_restriction(m,c,lo,hi),max(exact_a(m,c,a) for a in range(lo,hi+1)))

if __name__=="__main__":
    for m in (10,20,30,40,50):
        for a in (m//4,m//2,3*m//4,m):
            print(m,a,[(j,old_restriction(m,j,a,a).bit_length(),restriction(m,j,a,a).bit_length()) for j in (1,2,3,4)])
