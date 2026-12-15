#!/usr/bin/env python3
"""Exact replay of the one-positive-block separated integer certificate."""
from collections import defaultdict
from math import comb, factorial, prod


def choose(n,k):
    return comb(n,k) if 0 <= k <= n else 0


def rise(x,k):
    return prod(range(x,x+k))


def cut_quotient(A,L,R,y):
    # Central interval contains the only positive row, with i,j extra zero rows.
    # Independent zero runs contribute (y)_{L-i}/(L-i)! and (y)_{R-j}/(R-j)!.
    from fractions import Fraction
    return sum(Fraction(factorial(A+L+R+1)*rise(1-y,i+j)*rise(y,L-i)*rise(y,R-j),
                        factorial(A+i+j+1)*factorial(L-i)*factorial(R-j))
               for i in range(L+1) for j in range(R+1))


def cut_full(A,L,R,x,y):
    # Independent cut enumeration via interval dynamic programming, no quotient formula.
    from fractions import Fraction
    profile = [0]*L+[A]+[0]*R
    m=len(profile)
    prefix=[1]
    for i in range(1,m+1):
        prefix.append(sum(Fraction(prefix[j]*y**(j>0)*rise(x+1,sum(profile[j:i]))*
                                   rise(1-y,i-j-1),factorial(sum(profile[j:i])+i-j))
                          for j in range(i)))
    return factorial(A+m)*prefix[-1]


def words(L,R):
    # P_A(y)=sum_s binom(A,s) times a nonnegative integer shift-word sum.
    # tuple key: (s, shifts), value: integer multiplicity independent of A.
    out=defaultdict(int)
    for h in range(L+1):
        for ell in ([0] if h==0 else range(1,h+1)):
            first=tuple(range(1,L+1)) if h==0 else (0,)+tuple(i for i in range(1,L+1) if i!=ell)
            mul=1 if h==0 else comb(h-1,ell-1)
            r=L+1-h
            for j in range(R+1):
                second=tuple(range(j))+tuple(range(r+j,r+R))
                shifts=tuple(sorted(first+second))
                assert len(shifts)==L+R and all(0<=d<=L+R for d in shifts)
                for v in range(j+1):
                    for s in range(max(ell,v),ell+v+1):
                        m=mul*comb(R,j)*choose(h,j-v)*comb(s,ell)*choose(ell,ell+v-s)
                        if m: out[s,shifts]+=m
    return out


def polynomial(coeffs,y):
    return sum(m*prod(y+d for d in shifts) for shifts,m in coeffs.items())


def main():
    count=0
    for q in range(11):
        for L in range(q+1):
            R=q-L
            ws=words(L,R)
            assert all(0<=s<=q and m>0 for (s,_),m in ws.items())
            for A in range(q+1):
                cert=defaultdict(int)
                for (s,shifts),m in ws.items():
                    cert[shifts]+=choose(A,s)*m
                for y in range(q+1):
                    p=polynomial(cert,y)
                    assert p==cut_quotient(A,L,R,y),(A,L,R,y,p)
                    if (A+y)%7==0:
                        for x in (0,1,3):
                            assert p*rise(x+1,A)==cut_full(A,L,R,x,y),(A,L,R,x,y)
                    count+=1
    print(f'PASS: {count} exact quotient evaluations; sparse direct bivariate interval-DP crosschecks; all binomial-index shift words capped by q.')


if __name__=='__main__':main()
