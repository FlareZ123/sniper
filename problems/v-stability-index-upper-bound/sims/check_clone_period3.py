#!/usr/bin/env python3
"""Exact saturation-boundary checks for the all-shared clone theorem.

An independent private-count DP computes the optimal pure count for each
mixed total, optionally requiring one marked clone. It uses no period shift
or aggregate exclusive formula. Finite tests are diagnostics, not the proof.
"""
from itertools import product
from math import gcd
from random import Random

def comps(n, k):
    if k == 1:
        yield (n,)
        return
    for i in range(n + 1):
        for tail in comps(n-i, k-1):
            yield (i,) + tail

def private_dp(b, a, marked=None):
    out = {0:0}
    for i, cap in enumerate(b):
        nxt = {}
        for z, p in out.items():
            for h in range(int(i==marked), cap+1):
                k = z+h
                v = p+(cap-h)//a
                if v > nxt.get(k,-1): nxt[k]=v
        out=nxt
    return out

def capacity(A, d, w, dp):
    ans=-1
    for z, p in dp.items():
        if all(x>=z*y for x,y in zip(A,w)):
            ans=max(ans,z+p+sum((x-z*y)//d for x,y in zip(A,w)))
    return ans

def audit(d,e,w,t,p,slack):
    a=d//e; L=d//gcd(d,e,*w); R=L-a+t*(a-1)
    b=tuple(a*x+a-1 for x in p)
    assert sum(b)==R
    A=tuple(R*x+y for x,y in zip(w,slack))
    dp=private_dp(b,a)
    c=capacity(A,d,w,dp)
    ordinary_score=max(R-l+sum((l*x+y)//d for x,y in zip(w,slack))+
                       min(sum(p),l//a) for l in range(R+1))
    assert c==ordinary_score
    if c!=R: return 0,0,0
    # Shared augments use unchanged private DP; exclusive augments increase
    # exactly one scaled coordinate. Direct DP permits z>R automatically.
    aug=[]; terminal=0
    for j in range(len(w)):
        A1=tuple(x+int(i==j) for i,x in enumerate(A))
        aug.append((A1,b,dp))
    for j in range(t):
        b1=tuple(x+int(i==j) for i,x in enumerate(b))
        aug.append((A,b1,private_dp(b1,a)))
    if any(capacity(A1,d,w,dp1)!=R+1 for A1,_,dp1 in aug): return 1,0,0
    # Every marked clone can be required simultaneously across all separate
    # augmentation representations (not necessarily identical representations).
    checks=0
    for A1,b1,_ in aug:
        for h in range(t):
            assert capacity(A1,d,w,private_dp(b1,a,h))==R+1, (d,e,w,t,p,slack,b1,h)
            checks+=1
    # Count the genuinely delicate terminal cases: for the exclusive aug,
    # after restricting l to [0,L-1], the sole maximum is l=L-1.
    vals=[R-l+sum((l*x+y)//d for x,y in zip(w,slack))+(l+1)//a for l in range(L)]
    if [l for l,x in enumerate(vals) if x==R+1]==[L-1]:
        assert all(y>=x for x,y in zip(w,slack))
        terminal=1
    return 1,checks,terminal

def main():
    total=boundary=socles=checks=terminal=0
    def run(d,e,w,t,p,s):
        nonlocal total,boundary,socles,checks,terminal
        total+=1
        a,b,c=audit(d,e,w,t,p,s)
        boundary+=a; socles+=int(b>0); checks+=b; terminal+=c
    # Complete positive shared compositions through d=6, m up to 4,
    # two and three clones, all slack vectors and quotient distributions.
    for d in range(2,7):
        for e in range(1,d):
            if d%e: continue
            for m in range(1,min(4,d-e)+1):
                for w0 in comps(d-e-m,m):
                    w=tuple(x+1 for x in w0); L=d//gcd(d,e,*w); a=d//e
                    for t in (2,3):
                        for p in comps(L//a-1,t):
                            for s in product(range(d),repeat=m): run(d,e,w,t,p,s)
    # Larger m, t and periods: exact seeded checks on 1200 parameter vectors.
    rng=Random(3112026)
    for _ in range(1200):
        d=rng.randrange(4,26); e=rng.choice([x for x in range(1,d) if d%x==0]); a=d//e
        m=rng.randrange(1,min(7,d-e)+1); t=rng.randrange(2,6)
        cuts=sorted(rng.sample(range(1,d-e),m-1)); w=tuple(y-x for x,y in zip([0]+cuts,cuts+[d-e]))
        L=d//gcd(d,e,*w); p=[0]*t
        for _ in range(L//a-1): p[rng.randrange(t)]+=1
        s=tuple(rng.randrange(d) for _ in range(m)); run(d,e,w,t,tuple(p),s)
    print(f'PASS {total} parameter vectors; {boundary} ordinary saturation cases; {socles} socles; {checks} marked augmentation checks; {terminal} terminal-only cases')
if __name__=='__main__': main()
