#!/usr/bin/env python3
"""Near-critical signed-transversal exclusion (A19), exact integer test.
Input/output: b c s d b0 b1 c0 c1 s0 s1 fb fc m0 m1 fu.
Proof: im-results/c106-transversal-agent19.md. No claim for other profiles.
"""
import sys
from collections import Counter

def exclusion(r,p=53):
    b,c,s,d,b0,b1,c0,c1,s0,s1,fb,fc,m0,m1,fu=r
    if fb or fc or fu or not (b0 and b1): return None
    u=2*p-s; m=m0+m1; h=p-b-c+m
    e=s-p-b-m+1; ell=s-2*b-c+1
    if not 0<=e<=2: return None
    if min(m,b,u)<(2 if e==0 else e+3): return None
    if e==2 and p<53: return None
    if b+m-1+2*e>=p: return None
    if b<(e+1)*(e+2) or u-e<=2*e+3 or c<=e: return None
    if b+u+e-1>=2*p or b+u-1-3*e<=e: return None
    if not all(b-v-e>h and u-v-e>h and b+u-2*(v+e)>2*h+2 for v in range(1,e+2)): return None
    if d>ell+(1,2,5)[e]:return e
    return None

def main():
    counts=Counter(); n=0
    for line in sys.stdin:
        r=tuple(map(int,line.split())); assert len(r)==15
        n+=1; e=exclusion(r)
        if e is None: print(*r)
        else: counts[e]+=1
    print('input',n,'excluded',sum(counts.values()),'remaining',n-sum(counts.values()),'by e',dict(sorted(counts.items())),file=sys.stderr)
if __name__=='__main__':main()
