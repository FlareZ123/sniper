"""Exact integer diagnostics for the analytic near-interval results."""
from itertools import combinations_with_replacement
from math import ceil

def matrix(m):
    n=m+2
    g=(m+1)//2
    b=m//2
    return [[i+j if i<g else g-b+i-g+(j+b+1)%n
             for j in range(n)] for i in range(m)]

def clipped(H,D,m,r,starts):
    x=[0]*H
    for a in starts:
        for i in range(a,a+D):
            x[i]+=1
    return sum(min(v,r) for v in x)

def formula(H,D,m,r):
    a,b=divmod(H,D)
    return b*min(m,r*(a+1))+(D-b)*min(m,r*a)

def witness(H,D,m,r):
    a,b=divmod(H,D)
    starts=[i*D for i in range(a)]
    if not b:
        counts=[0]*a
        for i in range(m):
            counts[i%a]+=1
    elif m<=a*r:
        counts=[0]*(a+1)
        for i in range(m):
            counts[i%a]+=1
        starts.append(H-D)
    elif m<=(a+1)*r:
        starts.append(H-D)
        left=m-(a-1)*r
        counts=[r]*(a-1)+[r,left-r]
    else:
        starts.append(H-D)
        counts=[r]*(a+1)
        counts[0]+=m-(a+1)*r
    return [s for s,c in zip(starts,counts) for _ in range(c)]

def run():
    for m in range(1,101):
        A=matrix(m)
        n=m+2
        t=n+(m+1)//2-1
        assert set(sum(A,[]))==set(range(t))
        assert all(len(set(row))==n and max(row)-min(row)<=n for row in A)
        assert all(len(set(col))==m and max(col)-min(col)<=m for col in zip(*A))
    cases=multisets=0
    for H in range(1,10):
        for D in range(1,H+1):
            for m in range(1,7):
                starts=list(combinations_with_replacement(range(H-D+1),m))
                for r in range(1,m+1):
                    best=max(clipped(H,D,m,r,s) for s in starts)
                    assert best==formula(H,D,m,r)
                    w=witness(H,D,m,r)
                    assert len(w)==m
                    assert clipped(H,D,m,r,w)==best
                    cases+=1
                    multisets+=len(starts)
    print("PASS 100 matrices,",cases,"interval parameter tuples,",multisets,"multiset evaluations")
if __name__=="__main__":
    run()
