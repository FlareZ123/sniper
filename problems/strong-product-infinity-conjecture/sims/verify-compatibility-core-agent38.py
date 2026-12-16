#!/usr/bin/env python3
from collections import deque
from itertools import combinations
def bfs(G,s):
    ds=[-1]*len(G);ds[s]=0;q=deque([s])
    while q:
        u=q.popleft()
        for v in G[u]:
            if ds[v]<0:ds[v]=ds[u]+1;q.append(v)
    assert min(ds)>=0
    return ds
def cycle_union(lengths):
    B=[set() for _ in range(sum(lengths))];o=0
    for n in lengths:
        for i in range(n):
            a,b=o+i,o+(i+1)%n;B[a].add(b);B[b].add(a)
        o+=n
    return B
def build(B):
    n=len(B);odd3=[]
    for i in range(n):
        reach={i}
        for _ in range(3):reach={v for u in reach for v in B[u]}
        odd3.append(reach|B[i])
    sets=[(i,) for i in range(n)]+[(i,j) for i in range(n) for j in range(i+1,n) if j not in odd3[i]]
    G=[set() for _ in range(n+len(sets))]
    def edge(u,v):G[u].add(v);G[v].add(u)
    for j,I in enumerate(sets):
        for i in I:edge(i,n+j)
    for i,I in enumerate(sets):
        for j in range(i+1,len(sets)):
            if all(v not in B[u] for u in I for v in sets[j]):edge(n+i,n+j)
    return G
def check(lengths):
    B=cycle_union(lengths);n=len(B);G=build(B)
    ds=[bfs(G,i) for i in range(len(G))]
    for i,j in combinations(range(len(G)),2):
        far=ds[i][j]>3
        assert far==(i<n and j<n and j in B[i])
        if far:assert all(min(a,b)<=2 for a,b in zip(ds[i],ds[j]))
    assert all(max(row)>2 for row in ds)
    assert all(not (B[i]&B[j]) for i in range(n) for j in B[i])
    return len(G)*(len(G)-1)//2
def subdivide(G,n,a,b):
    out=[set() for _ in G];lab=list(range(n))+[-1]*(len(G)-n)
    def add(u,v):out[u].add(v);out[v].add(u)
    for i,j in combinations(range(len(G)),2):
        if j not in G[i]:continue
        l=a if i<n else b;u=i
        for _ in range(l-1):
            v=len(out);out.append(set());lab.append(i if i<n else -1);add(u,v);u=v
        add(u,j)
    return out,lab
def weighted(lengths,a,b):
    B=cycle_union(lengths);n=len(B)
    G,lab=subdivide(build(B),n,a,b)
    d=2*a+b//2;p=2*a+(3*b)//2
    for u in range(len(G)):
        row=bfs(G,u)
        for v in range(u+1,len(G)):
            if row[v]>p:assert lab[u]>=0 and lab[v]>=0 and lab[v] in B[lab[u]]
    rows=[bfs(G,u) for u in range(n)]
    for u,v in combinations(range(n),2):
        if v in B[u]:
            assert rows[u][v]==2*a+2*b
            assert all(min(x,y)<=d for x,y in zip(rows[u],rows[v]))
    return len(G)*(len(G)-1)//2
if __name__=='__main__':
    total=sum(check(lengths) for lengths in [(13,),(15,),(17,),(19,),(21,),(9,9),(11,11),(9,4,4),(4,4,4,4)])
    print('9 unweighted cases;',total,'metric pairs')
    total=0
    for lengths in [(13,),(9,4,4)]:
        for a,b in [(1,1),(2,1),(3,1),(2,2),(3,2)]:
            total+=weighted(lengths,a,b);print(lengths,a,b,total,flush=True)
    print('10 weighted cases;',total,'metric pairs')
