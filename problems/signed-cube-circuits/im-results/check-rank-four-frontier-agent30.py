#!/usr/bin/env python3
"""Finite integer checks used in the rank-three/rank-four support theorem."""
from fractions import Fraction as Q
from math import comb


def ceilq(x):
    return -(-x.numerator // x.denominator)


def center_options(n,u,q):
    if q < 0:
        return []
    m=comb(u,2)-q
    assert m>0
    low=max(1, ceilq(Q(u,2)+1-Q(2*q,u)),
            ceilq(Q(m,u)+Q(3,2)-Q(3*q,m)))
    return [p for p in range(low,min(n,u)+1) if (p-3)*(u-p)<=q]


def main():
    rank3=rank4=peel=0
    for n in range(15,36):
        for s in range(n//2+1):
            u=n+s-3; q=s*(s-1)+2
            ps=center_options(n,u,q)
            if ps:
                assert s<=4 and ps==[min(n,u)],(n,s,ps)
                # Any two distinct candidate center neighborhoods intersect
                # in <=2; extras in two bases contribute <=2 max(0,u-n).
                assert u-1>2+2*max(0,u-n)
            rank3+=1
    for n in range(27,48):
        W=4*n-5
        cap=(n+1)//2
        Bcap=(n*n-(n//cap)*cap*cap-(n%cap)**2)//2
        for s in range(n-2):
            u=n+s-4; q=s*(s-2)
            ps=center_options(n,u,q)
            rank4+=1
            if not ps:continue
            for p in range(min(ps),n+1):
                B=W+2*(n+s)-3*p
                assert B<Bcap,(n,s,p,B,Bcap)
                assert p>n-cap-1 or p*(n-p)>B,(n,s,p,B)
                peel+=1
    for n in (4,5):
        for s in range(1,(4*n-6)//2-n+1):
            assert s*(2-s)>=0
    print(f'PASS: {rank3} rank-three center cases, {rank4} rank-four basis cases, {peel} exact peeling inequalities')

if __name__=='__main__':main()
