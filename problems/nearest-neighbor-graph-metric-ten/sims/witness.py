from collections import deque
from functools import lru_cache

N=10
E=[(i,j) for j in range(1,N) for i in range(j)]
F=(1<<N)-1
base={tuple(map(int,e)) for e in '01 08 12 17 23 26 28 34 36 37 45 49 56 59'.split()}
masks=[31380138960002,33039112016449,33562120163905,33595376945729]
def distances(edges):
    a=[set() for _ in range(N)]
    for i,j in edges:a[i].add(j);a[j].add(i)
    ds=[]
    for r in range(N):
        d={r:0};q=deque([r])
        while q:
            v=q.popleft()
            for u in a[v]:
                if u not in d:d[u]=d[v]+1;q.append(u)
        assert len(d)==N
        ds.append(d)
    return ds
def maxima(edges):
    d=distances(edges)
    @lru_cache(None)
    def nn(r,v,S):
        if not S:return d[v][r]
        u=[j for j in range(N) if S>>j&1]
        k=min(d[v][j] for j in u)
        return k+max(nn(r,j,S^(1<<j)) for j in u if d[v][j]==k)
    @lru_cache(None)
    def tsp(v,S):
        if not S:return d[v][0]
        return min(d[v][j]+tsp(j,S^(1<<j)) for j in range(N) if S>>j&1)
    return max(nn(r,r,F^(1<<r)) for r in range(N)),tsp(0,F^1)
for extra in [set(),{(4,6)},{(3,5)},{(4,6),(3,5)}]:
    edges=base|extra;d=distances(edges);v=0;S=set(range(1,N));order=[0];legs=[]
    while S:
        w=min(S,key=lambda j:(d[v][j],j));legs.append(d[v][w]);order.append(w);S.remove(w);v=w
    legs.append(d[v][0])
    assert order==list(range(N)) and legs==[1,1,1,1,1,1,2,3,4,5]
    cycle=[0,8,2,6,5,9,4,3,7,1,0]
    assert all(tuple(sorted((u,v))) in edges for u,v in zip(cycle,cycle[1:]))
    assert maxima(edges)==(20,10)
for mask in masks:
    assert maxima({e for k,e in enumerate(E) if mask>>k&1})==(20,10)
print('All four explicit labeled and canonical witnesses: NN 20, optimum 10.')
