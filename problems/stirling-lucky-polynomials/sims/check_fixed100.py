#!/usr/bin/env python3
"""Independent integer prefix DP, rational formula and scalar certificates."""
from collections import defaultdict
from math import comb
from edge_ineq100 import pairs,n

def value(j,m):
    if j==0:return comb(2*m,m)//(m+1)
    if m<=j:return 0
    p,q=pairs[j]; z=p.subs(n,m)*4**m+q.subs(n,m)*comb(2*m,m)
    assert z.q==1
    return int(z)

def check(N=16,D=4):
    states={(D,()):1}
    for m in range(N+1):
        counts=[0]*(D+1)
        for (r,hs),v in states.items(): counts[D-r]+=v
        expected=[value(j,m) for j in range(D+1)]
        assert counts==expected,(m,counts,expected)
        print(m,len(states),counts,flush=True)
        if m==N:break
        nxt=defaultdict(int)
        for (r,hs),v in states.items():
            h=hs[0] if hs else 2*m+1
            for g in range(h):nxt[r,((g+2,)+tuple(p+2 for p in hs))[:r+1]]+=v
            if r:
                for g in range(h,2*m+1):nxt[r-1,tuple(sorted([g+1,g+2]+[p+2 if p>g else p for p in hs[1:]]))[:r]]+=v
        states=nxt
if __name__=='__main__':
    import sys;check(int(sys.argv[1]) if len(sys.argv)>1 else 16)
