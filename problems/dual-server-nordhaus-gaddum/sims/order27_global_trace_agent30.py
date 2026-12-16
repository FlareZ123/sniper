#!/usr/bin/env python3
"""Exploratory exact global-spectrum and intersecting-trace bounds."""
import sys, json
import residual_witness_agent23 as E
import intersection_spectrum_agent23 as U
import stratified_frontier_agent1 as B
from colored_domination_frontier import global_degree_lower,global_reference
from math import comb
from fractions import Fraction as Q

def global_rows(n=27,b=8,A=9,t=4):
    out=[]
    for l in range(2,n-1):
        if B.paircase(n,0,0,l,A):
            print('PAIR_STOP',l,flush=True);break
        d0=global_degree_lower(n,b,A,l,t)
        if d0==n:continue
        if U.interleave(n,b,(d0,l),A,t) is not None or U.monochrome(n,b,t,l,(d0,l),A):continue
        for d in range(d0,n):
            if B.dense(n,0,0,d,A) or B.low(n,0,0,d,l,A) or B.hybrid(n,0,d,l,A) or global_reference(n,b,l,d,A,t):continue
            if E.spectrum(n,b,t,A,(d,l)):continue
            out.append((d,l))
        E.clear()
    return out

def cap(d,l,r,s,n=27,b=8,A=9,g=4):
    return max(y for y in range(n-d+1) if E.cost(n,b,g,(d,l),0,(),0,0,r,s,0,y)<=A-d)

if __name__=='__main__':
    rows=global_rows()
    print('GLOBAL_ROWS',json.dumps(rows),flush=True)
    for d,l in rows:
        if d>9:continue
        r=d//2;s=d-r
        ca=cap(d,l,r,s);cb=cap(d,l,s,r)
        # A trace of size l is a conservative maximum under uniform full splits.
        score=(27-d-1)*(Q(comb(r,l) if r>=l else 0,comb(d,l))/(ca+1)+Q(comb(s,l) if s>=l else 0,comb(d,l))/(cb+1))
        print('UNIFORM',d,l,ca,cb,str(score),flush=True)
