#!/usr/bin/env python3
"""Exhaustive checks of the common-double classification on C4 x C2^e, e <= 3.
Bit representation: low two bits are the C4 coordinate, others C2.
The code-theoretic test independently computes a kernel basis by elimination.
"""
from collections import Counter

def add(a,b):
    return ((a ^ b) & ~3) | ((a+b)&3)

def translate(mask,g):
    out=0
    while mask:
        l=mask&-mask
        x=l.bit_length()-1
        out |= 1<<add(x,g)
        mask-=l
    return out

def quotient(a):
    return (a&1) | ((a>>2)<<1)

def code_rank(s):
    pivots={}
    relations=[]
    for i,a in enumerate(s):
        x=quotient(a); w=1<<i
        while x:
            j=x.bit_length()-1
            if j not in pivots:
                pivots[j]=(x,w)
                break
            x^=pivots[j][0]; w^=pivots[j][1]
        if not x:
            relations.append(w)
    isotropic=all((x&y).bit_count()%2==0 for x in relations for y in relations)
    return len(pivots),isotropic

def check(e):
    q=4<<e
    candidates=[a for a in range(q) if a&1]
    counts=Counter()
    def rec(i,s,sums):
        if i==len(candidates):
            if not s: return
            r,iso=code_rank(s);m=len(s)
            ap=all(translate(sums,g)!=sums for g in range(1,q))
            predicted=(1<<(r+1))-(1<<(2*r-m)) if iso else (1<<(r+1))
            assert ap==iso,(e,s,ap,iso)
            assert sums.bit_count()==predicted,(e,s,predicted,sums.bit_count())
            if ap:
                assert 4*sums.bit_count()>=m*(m+2)+4
                counts['aperiodic']+=1
            counts['all']+=1
            return
        rec(i+1,s,sums)
        a=candidates[i]
        rec(i+1,s+[a],sums|translate(sums,a))
    rec(0,[],1)
    return counts

if __name__=='__main__':
    for e in range(4):
        print(f'C4 x C2^{e}: {dict(check(e))}',flush=True)
