"""Exact necessary-rotation reachability obstruction for the icosahedron.
No external dependencies. States are tuples of lexicographic local cycle ranks.
"""
from itertools import permutations
from collections import deque, Counter

R = ((1,5,11,7,8),(0,8,2,6,5),(1,8,9,3,6),(2,9,10,4,6),
     (3,10,11,5,6),(4,11,0,1,6),(5,1,2,3,4),(11,10,9,8,0),
     (7,9,2,1,0),(8,7,10,3,2),(9,7,11,4,3),(5,4,10,7,0))
n = len(R)
assert all(len(row)==5 and len(set(row))==5 and u not in row for u,row in enumerate(R))
assert all(u in R[v] for u,row in enumerate(R) for v in row)
seen = {0}
for _ in range(n):
    seen |= {v for u in seen for v in R[u]}
assert len(seen)==n
D = [(u,v) for u,row in enumerate(R) for v in row]
idx = {d:i for i,d in enumerate(D)}
E = [(u,v) for u,v in D if u<v]
assert len(D)==60 and len(E)==30
P = tuple((0,)+p for p in permutations(range(1,5)))
assert len(P)==24
# Input dart (v,u) goes to (u,w), successor w in local rotation.
T = tuple(tuple(tuple(idx[u,R[u][p[(p.index(a)+1)%5]]] for a in range(5))
                for p in P) for u in range(n))
head = tuple((v,R[v].index(u)) for u,v in D)

def faces(s):
    nxt = [T[v][s[v]][a] for v,a in head]
    visited = 0
    f = 0
    for i in range(60):
        if (visited>>i)&1:
            continue
        f += 1
        while not ((visited>>i)&1):
            visited |= 1<<i
            i = nxt[i]
    assert visited==(1<<60)-1
    return f

# Deletion comparison tests equality of the remaining cyclic order.
def delete_cycle(p,a):
    q = tuple(i for i in p if i!=a)
    j = q.index(min(q))
    return q[j:]+q[:j]
M = tuple(tuple(tuple(t for t,q in enumerate(P) if delete_cycle(q,a)==delete_cycle(p,a))
                for a in range(5)) for p in P)
assert all(len(x)==4 for row in M for x in row)
edge_info = [(u,v,R[u].index(v),R[v].index(u)) for u,v in E]
start=(0,)*n; target=(23,)*n
assert faces(start)==faces(target)==20
# Euler: capped neighborhood genus h=(20-f)/2; h<=1 requires f>=18.
good = {start}; rejected = {}; queue = deque([start]); hist = Counter({20:1})
while queue:
    s=queue.popleft()
    for u,v,a,b in edge_info:
        t=list(s)
        for p in M[s[u]][a]:
            t[u]=p
            for q in M[s[v]][b]:
                t[v]=q; x=tuple(t)
                if x in good or x in rejected:
                    continue
                f=faces(x)
                if f>=18:
                    assert f in (18,20)
                    good.add(x); queue.append(x); hist[f]+=1
                else:
                    rejected[x]=f
assert target not in good
assert len(good)==801 and len(rejected)==198621
assert Counter(rejected.values())=={16:198621}
assert Counter(sum(x!=0 for x in s) for s in good)=={0:1,1:180,2:270,3:260,4:90}
assert all(23 not in s for s in good)
print('reachable states:',len(good),'faces:',sorted(hist.items()))
print('distinct rejected boundary states:',len(rejected),'faces:',sorted(Counter(rejected.values()).items()))
print('mirror excluded')
