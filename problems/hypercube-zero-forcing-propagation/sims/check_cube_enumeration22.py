"""Exact small enumerations and integer lower-bound checks."""
from itertools import combinations
from math import comb, prod

def count(k, r):
    faces = list(combinations(range(k), r))
    idx = {s:i for i,s in enumerate(faces)}
    masks = [sum(1 << idx[s] for s in combinations(e,r))
             for e in combinations(range(k),r+1)]
    count = 0
    for family in combinations(masks, comb(k-1,r)):
        S = list(family)
        while S:
            seen = twice = 0
            for v in S:
                twice |= seen & v
                seen |= v
            once = seen & ~twice
            if not once:
                break
            S = [v for v in S if not v & once]
        if not S:
            count += 1
    return count

L = [count(6,r) for r in range(6)]
assert L == [6,1296,46608,1296,6,1]
assert prod(L) == 2818207531008
assert prod(L)**500 > 1 << (323*64)
for k in range(7,15):
    L = [(L[r] if r<len(L) else 1)*(L[r-1] if r else 1)
         for r in range(k)]
    L[0]=L[k-2]=k
    L[1]=L[k-3]=k**(k-2)
    L[k-1]=1
    if k==9:
        assert prod(L)**25 > 1 << (17*(1<<k))
    if k==14:
        assert prod(L)**125 > 1 << (86*(1<<k))
print("PASS: minimum-set enumeration and exact entropy lower bounds")

def connected(S, adj):
    todo=set(S)
    q=[todo.pop()]
    for v in q:
        for u in adj(v) & todo:
            todo.remove(u)
            q.append(u)
    return not todo

for m in range(1,4):
    k=2*m
    inputs=0
    for mask in range(1,1<<(1<<m)):
        C0={v for v in range(1<<m) if mask>>v&1}
        if not connected(C0, lambda v:{v^(1<<j) for j in range(m)}):
            continue
        inputs+=1
        C={sum(3<<(2*j) for j in range(m) if v>>j&1) for v in C0}
        for l in (2,3):
            d=k+l
            F=set()
            for c in C:
                for j in range(k):
                    x=c^(1<<j)
                    if x in F:
                        F.remove(x)
                    else:
                        F.add(x)
            for c in C:
                for j in range(k,d):
                    F.add(c^(1<<j))
            adj={u:set() for u in F}
            for v in range(1<<d):
                if v in F:
                    continue
                W={v^(1<<j) for j in range(d)}&F
                assert len(W)!=1
                if len(W)==2:
                    x,y=W
                    adj[x].add(y)
                    adj[y].add(x)
            assert connected(F,lambda v:adj[v])
            assert {v^ (1<<k) for v in F if v>>k==1}==C
    print("PASS: connected inputs",m,inputs,"both external dimensions")
