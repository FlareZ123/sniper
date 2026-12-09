#!/usr/bin/env python3
"""Exact scalar certificate for weak enumerative choosability of K_{2*m}.
The permanent inequality and disjoint-event recurrence are proved in the manuscript.
No list assignments are sampled or enumerated.
"""
from fractions import Fraction as Q
from math import factorial as fac, ceil

def matching_bound(r):
    n=2*r
    values=[]
    for h in range(2*r*r-n+1):
        k=n+h
        v=Q(r**n*fac(k),k**k)
        if h:
            v*=Q(h**h,fac(h))*Q(r,r-1)**h
        values.append(v)
    return min(values)

def check():
    D={1:1}
    for r in range(2,8):
        b=matching_bound(r)
        D[r]=max(fac(r),ceil(b))
        if r>=6: assert D[r]>=r**r
        print('all-disjoint',r,'bound',D[r],flush=True)
    L={1:[1,1]}
    for m in range(2,10):
        row=[]
        for d in range(m):
            A=min(L[m-1][d:]);s=m-d
            B=ceil(Q(m,m-1)**d*A)
            row.append(min(fac(m)+s*B,max(s,d+1)*B))
        row.append(D[m] if m<8 else m**m)
        assert min(row)>=fac(m)
        L[m]=row
        print('m',m,':',*row,flush=True)
    assert all(L[9][d]>=fac(9-d)*9**d for d in range(10))
    print('PASS: weak lower bound for m<=9; stronger factorial-power induction starts at m=9')
if __name__=='__main__':check()
