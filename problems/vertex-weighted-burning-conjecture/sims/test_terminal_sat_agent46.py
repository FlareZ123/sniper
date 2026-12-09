#!/usr/bin/env python3
"""Independent literal-interval DP against generated Tseitin circuit on finite cases."""
import random
from terminal_sat_agent46 import Solver

def evaluate(k, known, samples, seed=4607):
    s=Solver(k,known); M,S,N=s.M,s.S,s.N
    goals={(z,x,rev):s.A(z,x,rev) for z in range(N) for x in range(S+1) for rev in range(2)}
    gates=list(s.cnf.gates.items());rng=random.Random(seed)
    masks=range(1<<(M-1)) if samples>=1<<(M-1) else [rng.randrange(1<<(M-1)) for _ in range(samples)]
    for mask in masks:
        cuts=[0]+[i for i in range(1,M) if mask>>(i-1)&1]+[M,S]
        v=[False]*(s.cnf.n+1);v[1]=True
        for i in range(1,M):v[s.cut[0][i]]=bool(mask>>(i-1)&1)
        def lit(a):return v[a] if a>0 else not v[-a]
        for operands,g in gates:v[g]=all(lit(a) for a in operands)
        for rev in range(2):
            cc=[S-x for x in reversed(cuts)] if rev else cuts
            n=len(cc)-1
            # Direct computation of reachable first-uncovered position. The
            # farthest-reaching choice is unnecessary here: enumerate centers.
            # Restrict centers to the target prefix, not to the full word.
            for m in range(1,n+1):
                ends=[0]*N
                balls=[]
                for r in range(k):
                    intervals=[]
                    for i in range(m):
                        lo=i;hi=i+1
                        while lo>0 and cc[i+1]-cc[lo]<=r:lo-=1
                        while hi<m and cc[hi]-cc[i]<=r:hi+=1
                        intervals.append((lo,hi))
                    balls.append(intervals)
                for z in range(1,N):
                    best=0
                    for r in range(k):
                        if not z>>r&1:continue
                        p=ends[z^(1<<r)];best=max(best,p)
                        for lo,hi in balls[r]:
                            if lo<=p:best=max(best,hi)
                    ends[z]=best
                for x in range(cc[m], (cc[m+1] if m<n else S+1)):
                    for z in range(N):
                        assert lit(goals[z,x,rev])==(ends[z]>=m),(k,known,mask,rev,z,x,m,ends[z])
    print('PASS',k,known,'masks',len(masks),'gates',len(gates),flush=True)
if __name__=='__main__':
    evaluate(3,0,1<<7);evaluate(4,0,400);evaluate(4,3,400);evaluate(5,4,150);evaluate(6,5,50)
