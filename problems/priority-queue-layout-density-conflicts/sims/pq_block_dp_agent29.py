#!/usr/bin/env python3
"""Literal list-coloring check for the interval-stabbing DP (Agent29)."""
import random

def conflict(a,b):
    l,r,w=a; L,R,W=b
    return (r<R and L<r and W<w) or (R<r and l<R and w<W)

def pierce(J):
    rem=sorted(range(len(J)), key=lambda i:J[i][1]); pts=[]
    while rem:
        t=2*J[rem[0]][1]-1; pts.append(t)
        rem=[i for i in rem if not 2*J[i][0]<t<2*J[i][1]]
    return pts

def solve(J,lists,k):
    # J has integer endpoint ranks (possibly tied), l<r; list colors 0,...,k-1.
    pts=pierce(J)
    blocks=[max(i for i,t in enumerate(pts) if t<2*r) for l,r,w in J]
    assert all(2*l<pts[b]<2*r for (l,r,w),b in zip(J,blocks))
    p=len(pts)
    states={(None,)*(k*p)}
    order=sorted(range(len(J)),key=lambda i:(J[i][2],J[i][1]),reverse=True)
    for i in order:
        l,r,w=J[i]; b=blocks[i]; nxt=set()
        for s in states:
            for c in lists[i]:
                z=c*p+b; own=s[z]
                if own is not None and r>own[0]: continue
                if any(s[c*p+d] is not None and s[c*p+d][1]>l for d in range(b)):
                    continue
                v=list(s)
                v[z]=(r,r) if own is None else (min(own[0],r),max(own[1],r))
                nxt.add(tuple(v))
        states=nxt
        if not states: return False
    return True

def brute(J,ls):
    cs=[-1]*len(J)
    nbr=[[j for j in range(i) if conflict(J[i],J[j])] for i in range(len(J))]
    def go(i):
        if i==len(J): return True
        for c in ls[i]:
            if all(cs[j]!=c for j in nbr[i]):
                cs[i]=c
                if go(i+1): return True
        return False
    return go(0)

if __name__=="__main__":
    rng=random.Random(2914042)
    num=0
    for n in range(10):
        for rep in range(100):
            J=[]
            for i in range(n):
                a,b=sorted(rng.sample(range(9),2))
                J.append((a,b,rng.randrange(5)))
            k=rng.randrange(1,5)
            ls=[tuple(c for c in range(k) if rng.random()<.75) for _ in J]
            x,y=solve(J,ls,k),brute(J,ls)
            assert x==y,(J,ls,x,y)
            num+=1
    print("PASS",num,"cases")
