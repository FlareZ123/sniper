"""Exact exhaustive witness for sharp cubic WVC girth <=5. Standard library only."""
from collections import Counter, deque

N = 14
EDGES = [(0,2),(0,5),(0,8),(1,2),(1,3),(1,6),(2,13),
         (3,8),(3,9),(4,5),(4,10),(4,13),(5,11),(6,10),
         (6,12),(7,11),(7,12),(7,13),(8,12),(9,10),(9,11)]
assert len(EDGES) == len(set(EDGES)) == 21
adj = [set() for _ in range(N)]
for u,v in EDGES:
    assert 0 <= u < v < N
    adj[u].add(v)
    adj[v].add(u)
assert all(len(a)==3 for a in adj)

def distances(root, omit=None):
    dist={root:0}
    todo=deque([root])
    while todo:
        u=todo.popleft()
        for v in adj[u]:
            if omit == (min(u,v),max(u,v)): continue
            if v not in dist:
                dist[v]=dist[u]+1
                todo.append(v)
    return dist

assert len(distances(0)) == N
girth=min(distances(u,(u,v)).get(v,N)+1 for u,v in EDGES)
assert girth==5
assert all(v in adj[u] for u,v in zip([0,2,1,3,8],[2,1,3,8,0]))
def mask(xs):
    return sum(1<<x for x in set(xs))
covers=[mask({u,v}|adj[u]|adj[v]) for u,v in EDGES]
edge_masks=[mask([u,v]) for u,v in EDGES]
def ve(s):
    return all(s & c for c in covers)
def independent(s):
    return all(s&e != e for e in edge_masks)
def minimal(s):
    return ve(s) and all(not ve(s^(1<<i)) for i in range(N) if s>>i&1)
all_counts=Counter()
ind_counts=Counter()
for s in range(1<<N):
    if minimal(s):
        all_counts[s.bit_count()]+=1
        if independent(s):
            ind_counts[s.bit_count()]+=1
assert all_counts=={4:191,5:44,6:2}, all_counts
assert ind_counts=={4:85}, ind_counts
s4=mask([3,11,12,13])
s5=mask([5,6,10,12,13])
s6=mask([1,2,4,6,10,13])
assert independent(s4) and all(minimal(s) for s in [s4,s5,s6])
print("connected cubic; girth",girth)
print("minimal independent VE:",sorted(ind_counts.items()))
print("all minimal VE:",sorted(all_counts.items()))
