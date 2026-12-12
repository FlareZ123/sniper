#!/usr/bin/env python3
"""Independent exact demand-cost replay of A33's d=4,5,6 manuscript 42d1912."""
from itertools import combinations

def costs(rows, labels, h):
    n=len(rows)
    assert len(labels)==n
    assert all(i in R and len(R)==len(rows[0]) for i,R in enumerate(rows))
    assert all((j in rows[i])==(i in rows[j]) for i in range(n) for j in range(n))
    allmask=(1<<n)-1
    cl=[sum(1<<j for j in R) for R in rows]
    # Compute exact minimum for every possible demanded subset, by exhaustive subsets.
    best=[n+1]*(1<<n)
    for mask in range(1<<n):
        c=0
        for i in range(n):
            if mask>>i&1: c|=cl[i]
        k=mask.bit_count()
        best[c]=min(best[c],k)
    # Downward closure: any selection covering a superset covers the subset.
    for i in range(n):
        for m in range(1<<n):
            if not (m>>i&1): best[m]=min(best[m],best[m|(1<<i)])
    return [best[sum(1<<i for i,l in enumerate(labels) if T>>l&1)] for T in range(1<<h)]

def check(d,h,rows,labels):
    assert all(len(R)==d for r in rows for R in r)
    assert [sum(L.count(i) for L in labels) for i in range(h)]==[d-2]+[d-1]*(h-1)
    # Verify body-hub incidence connectivity without matching edges.
    graph=[set() for _ in range(h+sum(map(len,rows)))]; offset=h
    for rr,ll in zip(rows,labels):
        for i,R in enumerate(rr):
            for j in R:
                if j!=i: graph[offset+i].add(offset+j)
            graph[offset+i].add(ll[i]);graph[ll[i]].add(offset+i)
        offset+=len(rr)
    seen={0};todo=[0]
    while todo:
        v=todo.pop()
        for w in graph[v]-seen: seen.add(w);todo.append(w)
    assert len(seen)==len(graph)
    tabs=[costs(r,l,h) for r,l in zip(rows,labels)]
    slack=[sum(c[T] for c in tabs)-T.bit_count()-(T&1) for T in range(1<<h)]
    assert min(slack)==0,(d,min(slack))
    print(f'd={d}, {1<<h} omitted-hub patterns, exact cover minima; min slack={min(slack)}, tight patterns={slack.count(0)}, module connected')
    return tabs

base=[{0,2,3,4},{1,3,5,7},{0,2,5,6},{0,1,3,6},{0,4,6,7},{1,2,5,7},{2,3,4,6},{1,4,5,7}]
labels=[]
for j,(x,y) in enumerate([(0,9),(0,10),(9,10),(9,10)]):
    L=[2*j+1,x,2*j+1,2*j+1,2*j+2,y,2*j+2,2*j+2];labels.append(L)
check(4,11,[base]*4,labels)

def matching_comp(n):return [set(range(n))-{i^1} for i in range(n)]
def cycle_comp(n):return [set(range(n))-{(i-1)%n,(i+1)%n} for i in range(n)]
a=check(5,5,[matching_comp(6)]*2+[cycle_comp(7)],[[4,4,0,4,0,4],[2,0,3,2,1,3],[1,3,2,1,3,2,1]])
expected='000 110 011 111 011 111 012 112 011 111 012 112 012 112 012 122 100 210 111 211 111 211 112 212 111 211 112 212 112 212 112 222'.split()
for T,s in enumerate(expected): assert all(a[i][T]>=int(s[i]) for i in range(3)),(T,s,a)
b=check(6,5,[cycle_comp(8)]*3,[[1,4,2,0,0,3,2,1],[1,1,3,3,4,4,0,2],[0,4,2,1,3,4,2,3]])
assert all(sum(c[T] for c in b)>=T.bit_count()+1 for T in range(1,32))
