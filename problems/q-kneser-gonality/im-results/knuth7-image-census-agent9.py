"""Exact Knuth-binary image-group census, k=7."""
from itertools import combinations
from collections import Counter

def mul(a,b,k=7,p=0b10000011):
    s=0
    while b:
        if b&1:s^=a
        b>>=1;a<<=1
        if a>>k:a^=p
    return s

sq=[mul(x,x) for x in range(128)]
tr=[]
for x in range(128):
    t=y=x
    for _ in range(6): y=sq[y];t^=y
    assert t in (0,1)
    tr.append(t)
M=[[mul(x,y)^sq[(y if tr[x] else 0)^(x if tr[y] else 0)] for y in range(128)] for x in range(128)]
assert all(len(set(M[x]))==128 for x in range(1,128))
bits=[[1<<v for v in row] for row in M]

def subspaces(k):
    for piv in combinations(range(7),k):
        free=[(i,j) for i,p in enumerate(piv) for j in range(p+1,7) if j not in piv]
        for x in range(1<<len(free)):
            rows=[1<<p for p in piv]
            for i,(r,j) in enumerate(free):
                if x>>i&1:rows[r]|=1<<j
            span=[0]
            for r in rows: span += [v^r for v in span]
            yield span[1:]

for k,target in [(4,{1:11111,3:700}),(3,{1:11069,3:742})]:
    freq=Counter()
    for A in subspaces(k):
        groups=Counter(sum(bits[x][a] for a in A) for x in range(1,128))
        freq[max(groups.values())]+=1
    assert dict(freq)==target
    print(k,freq)
