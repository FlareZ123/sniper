#!/usr/bin/env python3
"""Exact local OO-charge relaxation for the last two-separator profiles.
Standard library only. Proof: surplus-eta2-classification-agent51.md, section 13.
"""
from functools import lru_cache
from itertools import combinations_with_replacement

@lru_cache(None)
def local(k):
    # k distinct hard centers; one reserved direction omitted.
    return min(
        4*sum(max(0,p-2) for p in ps)
        +(6*(d-4)+2*sum(p>=2 for p in ps) if d>=4 else 0)
        for d in range(3,7)
        for ps in combinations_with_replacement(range(k+1),d-1)
        if sum(ps)==k)

@lru_cache(None)
def shared(k1,k2,h,direct=False):
    # Reserved row 1 may serve type 2 only, and conversely.
    # h centers must avoid both. At most one reserved direction is direct.
    k=k1+k2+h
    best=100
    for p1 in range(k2+1):
        for p2 in range(k1+1):
            x=k-p1-p2
            for d in range(3,7):
                for ps in combinations_with_replacement(range(x+1),d-2):
                    if sum(ps)!=x:continue
                    for dr in range(3 if direct else 1):
                        j=sum(p>=2 for p in ps)+(p1>=1 or dr==1)+(p2>=1 or dr==2)
                        w=(8*max(0,p1-2) if dr==1 else 4*max(0,p1-1))
                        w+=(8*max(0,p2-2) if dr==2 else 4*max(0,p2-1))
                        w+=4*sum(max(0,p-2) for p in ps)
                        if d>=4:w+=6*(d-4)+2*j
                        best=min(best,w)
    return best

def profiles(d1,d2,s,c):
    out=[]
    for k1 in range(c+1):
        for k2 in range(c-k1+1):
            h=c-k1-k2
            if s==0 and h:continue
            if (d1>=3 and k1>1) or (d2>=3 and k2>1):continue
            if k1>=7 or k2>=7:continue
            for h1 in range(h+1):
                h2=h-h1
                if s<2 and h2:continue
                w=(d1-s)*local(k1+h)+(d2-s)*local(k2+h)
                if s>=1:w+=shared(k1,k2,h2,s==1)
                if s==2:w+=shared(k1,k2,h1)
                if w<=16:out.append((w,k1,k2,h1,h2))
    return out

if __name__=="__main__":
    assert [local(k) for k in range(13)]==[0,0,0,0,0,4,6,10,14,18,22,26,30]
    expected={(2,2,0):{9:4,10:3},(2,2,1):{8:23,9:3},(3,2,1):{},(3,2,2):{}}
    for (d1,d2,s),counts in expected.items():
        r=d1+d2-s
        for c in range(max(8,(13+r+1)//2),13):
            ps=profiles(d1,d2,s,c)
            print((d1,d2,s,c),len(ps),ps)
            assert len(ps)==counts.get(c,0)
    print("PASS")
