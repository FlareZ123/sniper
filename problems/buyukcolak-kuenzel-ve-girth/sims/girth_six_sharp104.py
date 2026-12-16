from collections import Counter, deque
from itertools import combinations

N = 14
E = [(0,4),(4,1),(0,5),(5,6),(6,7),(7,8),(8,1),(0,2),(1,3),
     (2,9),(9,3),(2,10),(10,11),(11,12),(12,13),(13,3)]
assert len(set(map(frozenset,E))) == len(E) and all(0 <= u < N and 0 <= v < N and u != v for u,v in E)
adj = [set() for _ in range(N)]
for u,v in E:
    adj[u].add(v)
    adj[v].add(u)

def distance(s,t,omit=None):
    q = deque([(s,0)])
    visited = {s}
    while q:
        v,d = q.popleft()
        if v == t: return d
        for w in adj[v]:
            if w not in visited and frozenset((v,w)) != omit:
                visited.add(w)
                q.append((w,d+1))
    return N+1

assert all(distance(0,v) <= N-1 for v in range(N))
assert min(map(len,adj)) == 2
assert min(distance(u,v,frozenset((u,v)))+1 for u,v in E) == 6
cover = [{u,v} | adj[u] | adj[v] for u,v in E]
def ve(S):
    return all(S & c for c in cover)
def independent(S):
    return all(not ({u,v} <= S) for u,v in E)
def minimal(S):
    return ve(S) and all(not ve(S-{v}) for v in S)
all_counts, ind_counts = Counter(), Counter()
for k in range(N+1):
    for X in combinations(range(N),k):
        S=set(X)
        if minimal(S):
            all_counts[k] += 1
            if independent(S): ind_counts[k] += 1
assert all_counts == {4:89,5:8}
assert ind_counts == {4:67}
assert independent({0,1,6,11}) and minimal({0,1,6,11})
assert minimal({1,3,5,10}) and minimal({2,6,8,9,11})
print('All minimal VE:',dict(all_counts))
print('Independent minimal VE:',dict(ind_counts))
print('Minimum degree 2, girth 6, connected, proper WVC.')
