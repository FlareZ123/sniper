#!/usr/bin/env python3
"""Literal three-step witness construction in relabelled cyclic coordinates."""
from itertools import combinations
from random import Random
from math import comb
import argparse

def gaps(B,m):
    p=sorted(B)
    return [b-a for a,b in zip(p,p[1:])]+[m+p[0]-p[-1]]

def good2(W,r,k):
    m=r*k-1
    S=set(W); S.discard(m)
    G=gaps(S,m)
    return sum(g<r for g in G)==(m not in W)

def tokens(A,r,k):
    q=r-1; m=r*k-1; A=set(A); z=m in A
    assert 3<=k<=q
    L=q*(k-1)
    h=k-1
    if not z and k==q:
        marks=[0,2*q-2]
        for i in range(q-3):marks.append(marks[-1]+q-1)
        assert len(marks)==q-1
        special=True
    else:
        count=q if z else q-1
        assert 1<=h<=count-1
        residues=[0]+list(range(h,0,-1))+list(range(h+1,count))
        marks=[0]
        for a,b in zip(residues,residues[1:]):marks.append(marks[-1]+((b-a)%q))
        special=False
    assert len(set(marks))==q-(not z) and len({p%q for p in marks})==len(marks)
    assert max(marks)<L
    widths=[1+(i in marks) for i in range(L)]
    C=[x for x in range(m) if x not in A]
    assert sum(widths)==len(C)
    if special:
        i=next(i for i,x in enumerate(C) if (C[(i+1)%len(C)]-x)%m>1)
        shift=(i-(sum(widths[:q-1])-1))%len(C)
        C=C[shift:]+C[:shift]
    W=[set() for _ in range(q)]
    pos=0
    for i,w in enumerate(widths):
        W[i%q].update(C[pos:pos+w]);pos+=w
    if not z:
        missing=next(i for i in range(q) if len(W[i])==k-1)
        W[missing].add(m)
    assert all(len(B)==k and good2(B,r,k) for B in W),(A,r,k,W)
    assert set.union(*W)==set(range(m+1))-A
    assert sum(map(len,W))==len(set.union(*W))
    for B in W:
        P={k*x%m for x in B if x!=m}
        G=gaps(P,m)
        if m in B: assert all(d%k==1 for d in G)
        else: assert sum(d%k==0 for d in G)==1 and all(d%k in (0,1) for d in G)
    return special

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--seed',type=int,default=801603);parser.add_argument('--samples',type=int,default=1000); args=parser.parse_args()
    rng=Random(args.seed);total=special=full=0
    for r in range(4,17):
        for k in range(3,min(r,11)):
            n=r*k
            if comb(n,k)<=20000: tests=combinations(range(n),k);full+=1
            else: tests=(rng.sample(range(n),k) for _ in range(args.samples))
            for A in tests:
                special+=tokens(A,r,k);total+=1
    print(f'PASS {total} targets, {full} exhaustive parameter cases, {special} borderline rim targets; seed={args.seed}')
if __name__=='__main__':main()
