"""Exact finite diagnostics of the distinct-residue determinant counting argument.
No floating point. The proof in palindrome-bands-agent99.md is unbounded.
"""
from collections import defaultdict, Counter
from fractions import Fraction
from math import gcd,isqrt


def check(X,B,J):
    # all retained bases satisfy b^2 <= 2X, J>=1, 16J<=B^2
    assert 16*J<=B*B
    bins=defaultdict(list)
    for b in range(B,min(2*B,isqrt(2*X)+1)):
        for h in range(J*b,2*J*b):
            denom=b**3
            n=(h*(b*b-1))%denom
            k=h*(b*b-1)//denom
            idx=X*n//denom
            bins[idx].append((b,h,n,k,Fraction(h%b,b)))
    pair_count=Counter()
    same_group_count=Counter()
    lifts=defaultdict(set)
    distinct=0; same=0
    for members in bins.values():
        for b,h,n,k,r in members:
            for c,l,p,z,s in members:
                assert abs(n*c**3-p*b**3)*X < b**3*c**3
                m=h*c-l*b-(k-z)*b*c
                D=h*(b*b-1)*c**3-l*(c*c-1)*b**3-(k-z)*b**3*c**3
                assert D==m*b*b*c*c-h*c**3+l*b**3
                assert m%gcd(b,c)==0
                if r!=s:
                    assert m!=0 and abs(m)<=8*J
                    distinct+=1
                    pair_count[b,c]+=1
                    lifts[b,c,m,h].add(l)
                else:
                    # No wrap: same fractional h/b, and drift below 1/2.
                    assert abs(Fraction(h,b**3)-Fraction(l,c**3))<Fraction(1,X)
                    same+=1
                    same_group_count[b,h,r]+=1
    assert all(v<=80*J*J for v in pair_count.values())
    for (b,c,m,h),ls in lifts.items():
        assert len({l%c for l in ls})==1
        assert max(ls)-min(ls)<=4*c
        assert len(ls)<=5
    for (b,h,r),count in same_group_count.items():
        q=r.denominator
        # at most J integer lifts, each at most 1+8 B^3/(X J q)
        assert count<=J+Fraction(8*B**3,X*q)
    # Bad groups with gcd >T cannot collide in the same bin across residues.
    T=6*isqrt(J)
    # ensure T>=6 sqrt(J) exactly
    while T*T<36*J:T+=1
    for members in bins.values():
        bad=[r for b,h,n,k,r in members if gcd(b,h)>T]
        assert len(set(bad))<=1
    return sum(map(len,bins.values())),distinct,same,max(pair_count.values(),default=0)


def main():
    results=[]
    for B in (8,12,16,24,32):
        for J in (1,2,4,8):
            if 16*J>B*B:continue
            for X in (B*B,8*B*B):
                results.append(check(X,B,J))
    print('configurations',len(results))
    print('frequency occurrences',sum(r[0] for r in results))
    print('ordered distinct-residue pairs',sum(r[1] for r in results))
    print('ordered equal-residue pairs',sum(r[2] for r in results))
    print('maximum distinct-residue count for fixed b,c',max(r[3] for r in results))

if __name__=='__main__':main()
