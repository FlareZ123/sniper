#!/usr/bin/env python3
"""Exact dominance-rectangle certificate for Class 2 gap merging."""
import itertools
import math
import sys
import time

def check(n):
    M=n*(n-1)+n*(n+1)//2
    b=2*math.factorial(n).bit_length()+M+2*(n+1)+3
    B=1<<b
    q=B+1
    powers=[q**i for i in range(n*(n+1)//2+1)]
    full=(1<<(n+1))-1
    Q={}
    for mask in range(full+1):
        v=[1]
        for j in range(2,n+1):
            W=sum(v)
            if mask>>(j-1)&1:
                v=[powers[k]*W for k in range(j)]
            else:
                tail=W
                v2=[]
                for k in range(j):
                    v2.append(W+(powers[k]-1)*tail)
                    if k<len(v):
                        tail-=v[k]
                v=v2
        Q[mask]=sum(v)
    masks={}
    transforms={}
    for r in range(1,n+2):
        tuples=list(itertools.combinations(range(n+1),r))
        masks[r]=[sum(1<<j for j in t) for t in tuples]
        index={t:i for i,t in enumerate(tuples)}
        ops=[]
        for j in range(r):
            for i in range(len(tuples)-1,-1,-1):
                t=tuples[i]
                if t[j]+1<(t[j+1] if j+1<r else n+1):
                    t2=t[:j]+(t[j]+1,)+t[j+1:]
                    ops.append((i,index[t2]))
        transforms[r]=ops
    sigmask=((1<<(b*(M+1)))-1)//(B-1)<<(b-1)
    sw=[sum(j for j in range(n+1) if m>>j&1) for m in range(full+1)]
    pq={m:Q[0]*Q[m] for m in Q}
    total=0
    for r,rs in masks.items():
        for s in range(r,n+2):
            cs=masks[s]
            A=[[pq[u|v]*powers[sw[u&v]]-Q[u]*Q[v] for v in cs] for u in rs]
            for i,j in transforms[r]:
                A[i]=[x+y for x,y in zip(A[i],A[j])]
            for row in A:
                for i,j in transforms[s]:
                    row[i]+=row[j]
            for i,row in enumerate(A):
                for j,v in enumerate(row):
                    if v<0 or v&sigmask:
                        raise AssertionError((n,r,s,rs[i],cs[j]))
            total+=len(rs)*len(cs)
    return total,b

def main():
    N=int(sys.argv[1]) if len(sys.argv)>1 else 9
    start=int(sys.argv[2]) if len(sys.argv)>2 else 2
    total=0
    for n in range(start,N+1):
        t=time.perf_counter()
        count,b=check(n)
        total+=count
        print(n,count,b,round(time.perf_counter()-t,3),flush=True)
    print("PASS",total)

if __name__=="__main__":
    main()
