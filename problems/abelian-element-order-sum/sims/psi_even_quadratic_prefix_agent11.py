#!/usr/bin/env python3
"""Exact prefix exclusion for h=2m, k=2, with suffix feasibility compression."""
from collections import Counter
from time import perf_counter
import sys

Q_PAIRS=((2,2),(1,1),(1,0))

def can_finish(h,g,j,last,gap):
    """Can a word known through j<h end at h with last gap g?"""
    d=max(gap,j+1-last)
    r=h-last-g
    return d<=g and r>=0 and (r+g-1)//g<=r//d

def solve(h,extra=2):
    assert h>=6 and h%2==0 and 1<=extra<h//2
    m=h//2; J=m+extra
    counts=Counter();wit=[];start=perf_counter()
    for g in range(3,h):
        if not can_finish(h,g,2,1,2):continue
        for q1,q2 in Q_PAIRS:
            H=[1,0,2];S=[1,0,1];Es=[(2,-1)]
            marks=[1]
            def rec(j,last,gap,al,ag,bl,bg):
                counts['nodes']+=1
                if j==J+1:
                    counts['survivors']+=1
                    if len(wit)<5:wit.append((g,q1,q2,tuple(marks),tuple(S),tuple(Es)))
                    return
                n=h+j
                ca=n-al>=ag;cb=n-bl>=bg
                v0=1-sum(e*H[j-i] for i,e in Es)
                if j<=m:
                    a=sum(S[i]*S[j-i] for i in range(1,j))+(q1 if j==m else 0)
                else:
                    a=sum(S[i]*S[j-i] for i in range(j-m,m+1))+q1*S[j-m]+(q2 if j==2*m else 0)
                for bit in (0,1):
                    if bit and not (gap<=j-last<=g):continue
                    newlast=j if bit else last
                    newgap=j-last if bit else gap
                    if not can_finish(h,g,j,newlast,newgap):continue
                    v=v0-bit
                    if j<=m:
                        if (v-a)&1:opts=((0,1,1),(1,0,-1))
                        else:opts=((0,0,0),(1,1,0))
                    else:
                        e=v-a
                        opts=((0,0,0),(1,1,0)) if e==0 else ((0,1,1),) if e==1 else ((1,0,-1),) if e==-1 else ()
                    if bit:marks.append(j)
                    for aa,bb,e in opts:
                        if aa and not ca or bb and not cb:continue
                        hj=v-e
                        if j<=m:
                            sj=(hj-a)//2
                            if j==m and sj==0:continue
                            S.append(sj)
                            if j==m:counts['inner']+=1
                        H.append(hj)
                        if e:Es.append((j,e))
                        rec(j+1,newlast,newgap,n if aa else al,n-al if aa else ag,n if bb else bl,n-bl if bb else bg)
                        if e:Es.pop()
                        H.pop()
                        if j<=m:S.pop()
                    if bit:marks.pop()
            rec(3,1,2,h+2,g+2,h,g)
    print('H',h,'J',J,dict(counts),'secs',round(perf_counter()-start,3),flush=True)
    if wit:print('WITNESSES',wit,flush=True)
    return counts,wit

if __name__=='__main__':
    for h in map(int,sys.argv[1:] or range(18,122,2)):
        counts,wit=solve(h)
        assert counts['survivors']==0, (h,wit)
