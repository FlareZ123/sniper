#!/usr/bin/env python3
"""Exact diagnostics for phase-grouping invariance in high-density near-full rank."""
from itertools import product
from functools import lru_cache
from collections import Counter
from weighted_profile_agent8 import profile

def conv(p,q,R):
    out=Counter()
    for i,x in p.items():
        for j,y in q.items():
            if i+j<=R:out[i+j]+=x*y
    return dict(out)

@lru_cache(None)
def group_sum(N,g,mark,R):
    out=Counter()
    for a in product(range(N),repeat=g):
        out.update(profile(a+(() if mark<0 else (mark,)),N,R))
    return dict(out)

def phase_profile(N,k,a,group,R):
    out={0:1}
    for j in range(k):
        out=conv(out,group_sum(N,1,a if j==group else -1,R),R)
    return out

def check():
    n=0
    for N in range(2,9):
        for k in range(2,6):
            R=4*N+3
            total=Counter()
            for a in range(N):
                base=phase_profile(N,k,a,0,R)
                for g in range(k):
                    assert phase_profile(N,k,a,g,R)==base
                    n+=R+1
                total.update(phase_profile(N,k,a,(a*a+a+1)%k,R))
            fixed={0:1}
            fixed=conv(fixed,group_sum(N,2,-1,R),R)
            for j in range(1,k):fixed=conv(fixed,group_sum(N,1,-1,R),R)
            assert dict(total)==fixed
    print('near-full phase identity:',n,'exact coefficient comparisons; 28 total profiles')
if __name__=='__main__':check()
