#!/usr/bin/env python3
"""Enumerate all zero-defect forests in a finite path-distance universe."""
from bisect import bisect_left
import sys,time
from stack_cut_dp import data

def positions(mask):
    while mask:
        x=mask&-mask;yield x.bit_length()-1;mask^=x

def enumerate_forests(N,M):
    assert 0<=N<=M
    S=[1,3]
    while S[-1]<M+N:S.append(2*S[-1]+S[-2]+1)
    W=[0]+[2+bisect_left(S,i) for i in range(1,M+N+1)]
    G=[set()]; F=[{0}]
    for k in range(1,N+1):
        g=set(); required=0; allowed=0
        delta=[0]+[W[x]-W[abs(x-k)] for x in range(1,M+1)]
        for x in range(1,M+1):
            # Origin has the separate base contribution 2.
            if delta[x]>=(3 if x==k else 1):allowed|=1<<x
            if delta[x]>=(4 if x==k else 2):required|=1<<x
        allowed|=1<<k
        for a in range(k):
            b=k-1-a
            for l in F[a]:
                if l.bit_length()>k:continue
                lm=sum(1<<(k-x) for x in positions(l))|(1<<k)
                if lm&~allowed:continue
                for r in F[b]:
                    m=lm|(r<<k)
                    if m&~allowed or m&required!=required:continue
                    # Exact sum also detects a mandatory overlap outside universe.
                    if sum(delta[x] for x in positions(m))==2*k:g.add(m)
        G.append(g)
        f=set(g)
        for j in range(1,k//2+1):
            for x in F[j]:
                for y in F[k-j]:
                    if not x&y:f.add(x|y)
        F.append(f)
    return G,F

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 100
    M=int(sys.argv[2]) if len(sys.argv)>2 and not sys.argv[2].startswith('-') else N
    start=time.time();G,F=enumerate_forests(N,M)
    _,B2,ff=data(N+1)
    for m in range(N+1):
        actual=((1<<(m+1))-2 in F[m]);expected=2*ff[m]==B2[m]
        assert actual==expected,(m,actual,expected)
    print('PASS exact zero-defect prefixes through',N,'universe',M,'peak forests',max(map(len,F)),'sec',round(time.time()-start,3))
    if '--ordering' in sys.argv:
        for k in range(1,N+1):
            for j in range(1,k):
                for g in G[k]:
                    for h in G[j]:
                        if g&h:continue
                        gl=(g&-g).bit_length()-1;gh=g.bit_length()-1
                        hl=(h&-h).bit_length()-1;hh=h.bit_length()-1
                        assert hh<gl,(k,j,list(positions(g)),list(positions(h)))
        print('PASS disjoint tight groups ordered, finite universe only')
