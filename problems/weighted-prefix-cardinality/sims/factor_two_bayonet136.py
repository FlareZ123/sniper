#!/usr/bin/env python3
"""Exact factor-two credit-protected bayonet certificate (Agent136).
Inherits A52's 56 literal exclusions, rational biases and pressure.
No solver or floating-point arithmetic is used by this new stock replay.
"""
from collections import Counter
from math import comb
from bayonet_unbounded52 import PROFILES, BIAS, pressure

LIMIT=18
GRID=[(p.numerator,p.denominator) for p in BIAS]
assert len(PROFILES)==56 and len(GRID)==18
GAPS=[pressure(p) for p in BIAS]
PA=[[a**n for n in range(200)] for a,b in GRID]
PB=[[b**n for n in range(200)] for a,b in GRID]
CAP=[[((g.denominator-g.numerator)*p)//g.denominator for p in powers]
     for g,powers in zip(GAPS,PB)]
WGT=[[(b-a)*pa[n] for n in range(199)] for (a,b),pa in zip(GRID,PA)]

def upper(k,total,M,t):
    n=k+t
    return min(11*n//4-total,
               *((CAP[j][n]-M[j]*PB[j][t])//WGT[j][n-1]
                 for j in range(len(GRID))))

def safe(k,total,H,M):
    t=1
    while 4*comb(t,2)<22*(k+t):
        if H[2]+t*H[1]+comb(t,2)<2*upper(k,total,M,t):
            return False
        t+=1
    return True

def run(B):
    assert B in (0,1)
    nodes=Counter()
    terminals=Counter()
    def dfs(k,total,H,M,p,credit):
        assert credit>=-B and H[0]==1 and min(H)>=0
        nodes[k]+=1
        if safe(k,total,H,M):
            terminals[k]+=1
            return
        assert k<LIMIT, ('UNRESOLVED_FRONTIER',p,H,credit)
        i=k+1
        cap=upper(k,total,M,1)
        if not k:
            cap=min(cap,0)
        if B==0:  # m=0, so exactly i possible source pairs at this depth
            cap=min(cap,i)
        A,V,W=H[1]+1,H[2]+H[1],H[3]+H[2]
        for c in range(cap,-1,-1):
            pp=p+[c]
            if any(len(pp)>=len(f) and all(x>=y for x,y in zip(pp,f))
                   for f in PROFILES):
                continue
            x=max(0,c-(V+W//2)//2,(2*c-V-credit-B+2)//3)
            z=min(2*(c-x),W//2,credit+x+B)
            y=2*(c-x)-z
            assert 0<=x<=min(c,A) and 0<=y<=V and 0<=2*z<=W, (
                'FAILED_ALLOCATION', B, pp, H, credit, (x,y,z))
            assert 2*x+y+z==2*c
            nxt=[1,A-x,V-y,W-2*z]
            M1=[b*M[j]+c*(b-a)*PA[j][i-1]
                for j,(a,b) in enumerate(GRID)]
            dfs(i,total+c,nxt,M1,pp,credit+x-z)
    dfs(0,0,[1,0,0,0],[0]*len(GRID),[],0)
    expected=([1,1,3,9,28,107,665,4211,21879,66335,90698,61297,13528,1484]
              if B==0 else
              [1,1,3,9,28,137,974,5655,26741,77670,71614,37197,16555,555])
    assert [nodes[i] for i in range(14)]==expected
    assert sum(nodes.values())==sum(expected)
    assert sum(terminals.values())==(232683 if B==0 else 215100)
    print('FACTOR_TWO_CERTIFICATE',B,'nodes',expected,
          'total',sum(expected),'safe',sum(terminals.values()),
          'terminal_depths',sorted(terminals.items()),flush=True)

if __name__=='__main__':
    run(0)
    run(1)
