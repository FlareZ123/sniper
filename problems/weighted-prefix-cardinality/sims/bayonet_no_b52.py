#!/usr/bin/env python3
"""Rank-two certificate for finite UD bayonets with b absent.
All arithmetic exact; only the finite difference-cut routine is imported.
Usage: python3 bayonet_no_b52.py [sparse|1|...|11]
11 denotes all canonical heads K>=11.
"""
from fractions import Fraction as Q
from math import comb
import sys
from bayonet_unbounded52 import fixed_witness

BIAS=tuple(map(Q,('1/100','1/10','1/4','1/3','2/5','1/2','3/5','2/3','7/10',
                 '5/7','8/11','3/4','4/5','5/6','6/7','7/8','8/9','9/10',
                 '11/12','15/16','19/20','29/30','39/40')))
GRID=[(p.numerator,p.denominator) for p in BIAS]
LIMIT=20
EXPECTED={'sparse':(187303,47),1:(117044,34),2:(106411,46),3:(94933,36),
          4:(90164,15),5:(86237,1),6:(79888,0),7:(67317,0),8:(45887,0),
          9:(22829,0),10:(14496,0),11:(12966,0)}

def certificate(K):
    sparse=K=='sparse'
    gaps=[(1-p)**2 if sparse else (1-p)**3/((2-p)**2+(1-p)**2*p) for p in BIAS]
    PA=[[a**k for k in range(LIMIT+160)] for a,b in GRID]
    PB=[[b**k for k in range(LIMIT+160)] for a,b in GRID]
    nodes=[0]*(LIMIT+1); safe_count=0; failures=[]; frontiers=[]
    def upper(k,total,M,t):
        n=k+t; cap=11*n//4-total
        for j,(a,b) in enumerate(GRID):
            w=(b-a)*PA[j][n-1]; free=PB[j][n]-M[j]*PB[j][t]; g=gaps[j]
            cap=min(cap,(free*g.denominator-g.numerator*PB[j][n])//(w*g.denominator))
        return cap
    def safe(k,total,H,M):
        nonlocal safe_count
        t=1
        while 4*comb(t,2)<22*(k+t):
            stock=comb(t,2)+H[0]*t+H[1]
            if stock*4<2*(11*(k+t)-4*total) and stock<2*upper(k,total,M,t):
                return False
            t+=1
        safe_count+=1
        return True
    def dfs(k,total,H,M,p):
        nodes[k]+=1
        if safe(k,total,H,M): return
        if k==LIMIT:
            frontiers.append(p);return
        i=k+1; A=H[0]+1; B=H[0]+H[1]; cap=upper(k,total,M,1)
        if i==1:cap=min(cap,0)
        if sparse:
            cap=min(cap,i)
            if i==2:cap=min(cap,1)
        else:
            if i<=K:cap=min(cap,i-total)
            if K<11:cap=min(cap,K+i+1)
        for c in range(cap,-1,-1):
            pp=p+[c]
            if 2*A+B<2*c:
                failures.append(pp);continue
            x=max(0,c-B//2); h=(A-x,B-2*(c-x))
            assert min(h)>=0
            M1=[b*M[j]+c*(b-a)*PA[j][i-1] for j,(a,b) in enumerate(GRID)]
            dfs(i,total+c,h,M1,pp)
    dfs(0,0,(0,0) if sparse else (0,1),[0]*len(GRID),[])
    assert not frontiers,(K,frontiers)
    assert (safe_count,len(failures))==EXPECTED[K],(K,safe_count,len(failures))
    if K==11:assert not failures and not any(nodes[12:]),nodes
    for p in failures:
        profile=p if sparse else [0,2]+[1]*(K-1)+p
        w=fixed_witness(0,profile)
        assert w is None,(K,profile,w)
    print('PASS',K,'safe',safe_count,'literal exclusions',len(failures),
          'max depth',max(i for i,n in enumerate(nodes) if n),flush=True)

if __name__=='__main__':
    keys=[('sparse' if x=='sparse' else int(x)) for x in sys.argv[1:]] or ['sparse',*range(1,12)]
    for K in keys:certificate(K)
