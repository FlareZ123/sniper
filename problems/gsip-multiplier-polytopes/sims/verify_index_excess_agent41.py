#!/usr/bin/env python3
"""Exact finite diagnostics for the sharp GSIP index-excess formulas.
The manuscript supplies all-order analytic proofs; no finite cutoff is assumed.
"""
from fractions import Fraction
from itertools import combinations
from math import comb, prod

def binom(n,k):
    return comb(n,k) if 0<=k<=n else 0
def V(m,c):
    if c<=0:return 0
    r=(c-1)//2
    return binom(m+r+1,m+1)+binom(m+r,m+1) if c%2 else 2*binom(m+r+1,m+1)
def E(m,c): return V(m,c)-c
def main():
    profile_checks=0
    for m in range(1,7):
        for c in range(1,11):
            k=m+c;ts=tuple(range(1,k+1))
            pprime={t:prod(t-u for u in ts if u!=t) for t in ts}
            # Verify annihilation of all moment columns exactly.
            assert all(sum(Fraction(t**(a+b),pprime[t]) for t in ts)==0 for a in range(m) for b in range(c))
            count=0
            for S in combinations(ts,m+1):
                Q=tuple(t for t in ts if t not in S)
                lam=[prod(t-u for u in Q) for t in S]
                positive=all(x>0 for x in lam) or all(x<0 for x in lam)
                parity=all((v-u-1)%2==0 for u,v in zip(S,S[1:]))
                assert positive==parity
                # Each candidate is exactly a kernel relation, positive or not.
                assert all(sum(Fraction(x*t**a,pprime[t]) for t,x in zip(S,lam))==0 for a in range(m))
                count+=positive
            assert count==V(m,c),(m,c,count,V(m,c))
            profile_checks+=1
    alloc_checks=0
    for m in range(1,21):
        for C in range(1,31):
            dp=[0]
            for n in range(1,101):
                dp.append(max(dp[n-c]+E(m,c) for c in range(1,min(n,C)+1)))
                q,r=divmod(n,C)
                assert dp[n]==q*E(m,C)+E(m,r),(m,C,n,dp[n])
                alloc_checks+=1
    print('exact Vandermonde support counts:',profile_checks,'(m,c) cases; allocation DP:',alloc_checks,'cases')
if __name__=='__main__':main()
