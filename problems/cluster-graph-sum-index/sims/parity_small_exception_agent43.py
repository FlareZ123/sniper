"""Exact gap census for the three small exceptions in the refined parity sieve.

Only the one-component case is enumerated. The two-component cases and
absolute lattice reduction are proved in the accompanying Markdown note.
"""
from itertools import combinations
from math import gcd
from collections import Counter

def classify(r,s,h):
    ncases=0; tested=0; survivors=0; max_holes=-1; witness=None; histogram=Counter()
    cap=r+s-1+h
    rcap=2*(r+s)-4-h
    for tail in combinations(range(1,s+h),s-1):
        B=(0,)+tail
        if gcd(*tail)!=1 or B>tuple(B[-1]-b for b in B[::-1]):continue
        ncases+=1
        L=B[-1]
        bmask=sum(1<<b for b in B)
        def rec(A,amask,cmask,rmask):
            nonlocal tested,survivors,max_holes,witness
            tested+=1
            if len(A)==r:
                survivors+=1
                k=A[-1]+1-r
                histogram[k]+=1
                if k>max_holes:
                    max_holes=k;witness=(B,A,cmask.bit_count(),rmask.bit_count())
                return
            rem=r-len(A)-1
            for g in range(1,L+1):
                a=A[-1]+g
                c=cmask|(bmask<<a)
                if c.bit_count()+rem>cap:continue
                rr=rmask|(amask<<a)
                if rr.bit_count()+rem>rcap:continue
                rec(A+(a,),amask|(1<<a),c,rr)
        rec((0,),1,bmask,0)
    return ncases,tested,survivors,max_holes,sorted(histogram.items()),witness
if __name__ == "__main__":
    for profile,expected in [((8,3,2),(3,219,49,3)),
                             ((9,3,2),(3,278,56,3)),
                             ((11,4,3),(12,2981,527,4))]:
        result=classify(*profile)
        assert result[:4]==expected, (profile,result)
        assert result[3]<=profile[2]+1, (profile,result)
        print(profile,result,flush=True)
    print("PASS: all three one-component profiles")
