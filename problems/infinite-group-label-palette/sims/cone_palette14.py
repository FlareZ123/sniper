#!/usr/bin/env python3
"""Exact arithmetic and tree-degree certificate for the cone palette theorem.

No network, external libraries, random search, graph isomorphism tests, or
unproved prime enumeration bounds. Python 3.9+ standard library only.
"""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations_with_replacement
from math import gcd, prod

PRIMES = (2,3,5,7,11,13,17,19,23,29,31,37,41,43,47)
EXCEPT = {2,3,4,6,10,15,16}


def prime_cutoff():
    """If an integer b>=3 lacks a witness, then b < max_ratio."""
    # For 15 primes, even the all-double bound (except 2) is smaller
    # than the square root of the primorial. It stays so for m>15,
    # since every next prime p>=47 has [3p/(p-2)]^2 < p.
    assert PRIMES == tuple(x for x in range(2, 48)
                           if all(x % d for d in range(2, x)))
    R15 = 4*prod(Fraction(3*p,p-2) for p in PRIMES[1:])
    assert R15**2 < prod(PRIMES)
    assert 47**2-13*47+4 > 0  # p^2-13p+4 increases for p>=47
    max_ratio = Fraction(0)
    rows = []
    for m in range(1,15):
        pm = PRIMES[:m]
        for s in range(m):
            # s odd-part primes forbid two residues; m-s even-part
            # primes forbid one; the even part always includes 2.
            R = (4*prod(Fraction(3*p,p-2) for p in pm[1:1+s])
                   *prod(Fraction(2*p,p-1) for p in pm[1+s:]))
            # Any witness-free b has rad(b(b-1)) <= b(b-1) < b^2 < R^2;
            # each of the separate radicals is at most b < R.
            if prod(pm) >= R**2: continue
            if prod(PRIMES[1:1+s]) >= R: continue
            if prod(PRIMES[:m-s]) >= R: continue
            rows.append((m,s,R))
            max_ratio = max(max_ratio,R)
    assert max_ratio == Fraction(173645446,275)
    return max_ratio, rows


def witness(b):
    M = b if b%2 else b-1
    for k in range(3,b,2):
        if gcd(k,b)==gcd(k,b-1)==gcd(k-1,M)==1:
            return k
    return None


@lru_cache(None)
def partitions(n,k,m):
    """Exactly the weakly decreasing k-tuples in [0,m] summing to n."""
    if n == 0: return ((0,)*k,)
    if k == 0 or n > k*m: return ()
    return tuple((d,)+p for d in range(min(n,m),0,-1)
                 for p in partitions(n-d,k-1,d))


def degree_lists(a,b):
    return tuple(tuple(x+1 for x in p) for p in partitions(b-1,a,b-1))


def assignment(A,B):
    """One fixed orientation: A has background spokes, B blue spokes.

    Return (selected part, selected indices), or None. Every candidate
    uses only red spokes in one part; all base edges remain background.
    """
    a,b=len(A),len(B)
    D=[gcd(b,a-1-d) for d in A]
    E=[gcd(b-1,a-d) for d in B]
    for side,(X,Y) in enumerate(((D,E),(E,D))):
        for k in range(1,len(X)+1):
            if any(gcd(k,z)!=1 for z in Y): continue
            must=[i for i,z in enumerate(X) if gcd(k,z)!=1]
            can=[i for i,z in enumerate(X) if gcd(k-1,z)==1]
            if len(must)<=k<=len(can) and all(i in can for i in must):
                extra=[i for i in can if i not in must][:k-len(must)]
                return side,tuple(must+extra)
    return None


def literal(A,B,ans):
    """Independently recompute the 3 actual incidence counts at the cone
    and every base vertex, and check even nonadjacent cross-part pairs.
    Coordinate order is (background, red, blue).
    """
    side,selected=ans
    P=[];Q=[];hub=[0,0,0]
    for s,(D,L) in enumerate(((A,P),(B,Q))):
        for i,d in enumerate(D):
            color=1 if s==side and i in selected else 2*s
            p=[d,0,0];p[color]+=1;hub[color]+=1
            L.append(p)
    def good(p,q):
        return gcd(*(x-y for x,y in zip(p,q)))==1
    assert all(good(hub,p) for p in P+Q)
    assert all(good(p,q) for p in P for q in Q)


@lru_cache(None)
def allowed_lists(n,vals,limit):
    """All nonincreasing n-tuples in vals of sum at most limit."""
    if n==0: return ((),)
    if not vals or n*vals[0]>limit: return ()
    return tuple((d,)+p for i,d in enumerate(vals) if d<=limit
                 for p in allowed_lists(n-1,vals[:i+1],limit-d))


def forest_residual():
    count=0
    for a,b in combinations_with_replacement(sorted(EXCEPT|{1}),2):
        D=tuple(d for d in range(b+1) if gcd(b,a-1-d)>1 and gcd(a-1,b-d)>1)
        E=tuple(d for d in range(a+1) if gcd(b-1,a-d)>1 and gcd(a,b-1-d)>1)
        Aset=allowed_lists(a,D,a+b-1)
        Bset=allowed_lists(b,E,a+b-1)
        groups={}
        for B in Bset: groups.setdefault(sum(B),[]).append(B)
        for A in Aset:
            for B in groups.get(sum(A),[]):
                if sum(A)==0 or sum(A)>=sum(x>0 for x in A+B): continue
                count+=1
                ans=assignment(A,B)
                if ans is not None: literal(A,B,ans)
                else:
                    ans=assignment(B,A)
                    assert ans is not None,(a,b,A,B)
                    literal(B,A,ans)
    assert count==46
    return count


def main():
    R,rows=prime_cutoff()
    print('max_ratio=',R,'floor=',R.numerator//R.denominator,'feasible_count_pairs=',len(rows))
    lim=R.numerator//R.denominator
    missing=set();maxk=(0,0)
    for b in range(3,lim+1):
        k=witness(b)
        if k is None: missing.add(b)
        elif k>maxk[0]: maxk=(k,b)
    assert missing == EXCEPT-{2}
    print('arithmetic checked=',lim-2,'missing=',sorted(missing),'max witness=',maxk)
    count=0
    for a,b in combinations_with_replacement(sorted(EXCEPT),2):
        Aset,Bset=degree_lists(a,b),degree_lists(b,a)
        for A in Aset:
            for B in Bset:
                count+=1
                ans=assignment(A,B)
                if ans is not None: literal(A,B,ans)
                else:
                    ans=assignment(B,A)
                    assert ans is not None,(a,b,A,B)
                    literal(B,A,ans)
    assert count==84811
    print('exact degree-pair certificates=',count,'PASS')
    print('exact forest residual certificates=',forest_residual(),'PASS')

if __name__=='__main__':main()
