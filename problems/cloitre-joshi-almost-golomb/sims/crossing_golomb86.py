#!/usr/bin/env python3
"""Literal greedy-run diagnostic for the crossing-zone lower bound.
Tests exact formulas and offset separation, not the asymptotic proof.
Uses only the run-endpoint generator from periodic_golomb86.py.
"""
from periodic_golomb86 import GreedyRuns, golomb
import sys


def test(r):
    G=golomb(r)
    M=G[r-1]
    a=GreedyRuns(r)
    a.through_value(r)
    groups={}
    for v in range(3,r):
        groups.setdefault(G[v],[]).append(v)
    cases=[]
    for g in range((7*M+7)//8,15*M//16):
        m,s=divmod(r,g)
        if not (g<=3*s<=2*g and g in groups and g+1 in groups):
            continue
        T=a.starts[groups[g+1][0]]
        if min(g*len(groups[g]),(g+1)*len(groups[g+1]))<r:
            continue
        for j in range((m+2)//3,2*m//3+1):
            # Finite-order margin checks; the proof establishes these eventually.
            if not (4*(s-j)>=g and s>=m and j>=4 and m-j>=4):
                continue
            n=T-1+(g+1)*j
            if n-2*g+1-T<0 or n+4*g+4-T>=r:
                continue
            cases.append((g,m,s,j,n))
    if not cases:
        return M,0,0,0,0,0
    a.through_index(max(r*(n+g+1) for g,m,s,j,n in cases)+r)
    centers=gaps=offsets=0
    for g,m,s,j,n0 in cases:
        h=s-j
        for n in range(n0,n0+g+1):
            alpha=n-n0
            assert a.L(n)==m+(alpha<h), (r,g,j,n)
            delta=a.starts[n+g+1]-a.starts[n]-r
            assert delta in (m-j,m-j-1)
            q0,q1=a.a(r*n),a.a(r*(n+1))
            k=q1-q0
            assert k in (m,m+1), (r,g,j,n,k)
            assert all(a.L(w) in (g,g+1) for w in range(q0,q1+1)), (r,g,j,n)
            last=a.a(r*(n+1)-1)
            lens=[a.L(w) for w in range(q0+1,last)]
            assert m-2<=len(lens)<=m
            assert abs(lens.count(g)-(m-j))<=12, (r,g,j,n,lens)
            centers+=1
            gaps+=len(lens)
        seq=[a.a(r*n)-a.starts[n] for n in range(n0,n0+h+1)]
        assert all(y-x in (-1,0) for x,y in zip(seq,seq[1:]))
        assert 12*len(set(seq))>=g
        offsets+=len(set(seq))
    return M,len({g for g,*_ in cases}),len(cases),centers,gaps,offsets


if __name__=='__main__':
    for r in map(int,sys.argv[1:] or [997,1601,2048]):
        print(r,*test(r),flush=True)
