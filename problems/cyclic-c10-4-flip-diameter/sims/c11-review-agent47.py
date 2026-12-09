#!/usr/bin/env python3
"""Independent maximal-clique / deletion-core certificate for C(11,4).

Python 3.10+, stdlib. Run without -O (assertions are certificate checks).
"""
from collections import Counter, deque
from itertools import combinations
from math import comb

N = 11
K = comb(N - 4, 2)
TRIPLES = [t for t in combinations(range(N), 3)
           if all((b-a) % N not in (1, N-1) for a,b in combinations(t,2))]
M = len(TRIPLES)
FULL = (1 << M) - 1

def indices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit

def incompatible(a, b):
    # A cyclic alternation needs six distinct vertices, and the sorted union
    # must alternate membership at each of its six consecutive positions.
    if set(a) & set(b):
        return False
    membership = [x in a for x in sorted(a+b)]
    return all(membership[i] != membership[(i+1) % 6] for i in range(6))

compatible = [sum(1 << j for j,b in enumerate(TRIPLES)
                  if i != j and not incompatible(a,b))
              for i,a in enumerate(TRIPLES)]

# Bron-Kerbosch with pivot. P = eligible extensions, X = extensions already
# processed. Each maximal clique is emitted once. No target-size pruning.
maximal_sizes = Counter()
vertices = []

def bk(R, P, X):
    if not (P | X):
        size = R.bit_count()
        maximal_sizes[size] += 1
        if size == K:
            vertices.append(R)
        return
    pivot = max(indices(P | X), key=lambda u: (P & compatible[u]).bit_count())
    choices = P & ~compatible[pivot]
    for v in indices(choices):
        b = 1 << v
        bk(R | b, P & compatible[v], X & compatible[v])
        P ^= b
        X |= b

bk(0, FULL, 0)
vertices.sort()
assert max(maximal_sizes) == K
assert len(vertices) == len(set(vertices)) == 96426
print('eligible triples:', M, 'clique size:', K, 'maximal size histogram:', sorted(maximal_sizes.items()), flush=True)

# Construct edges from shared K-1 deletion cores, independently of the
# original candidate's conflict-count neighbor generator. Verify exchange
# alternation directly. Store only first owner; separately remember cores
# whose group already has two owners, and fail if a third ever occurs.
owner = {}
paired = set()
adj = [[] for _ in vertices]
for i,t in enumerate(vertices):
    for u in indices(t):
        core = t ^ (1 << u)
        j = owner.get(core)
        if j is None:
            owner[core] = i
        else:
            assert core not in paired
            paired.add(core)
            rem = (vertices[j] ^ core).bit_length() - 1
            assert incompatible(TRIPLES[rem], TRIPLES[u])
            adj[i].append(j)
            adj[j].append(i)
assert len(paired) == 392447
assert sum(map(len,adj)) == 2*len(paired)
assert all(len(a)==len(set(a)) for a in adj)
print('vertices:', len(vertices), 'edges:',len(paired), 'distinct deletion cores:', len(owner), flush=True)
del owner, paired
idx = {t:i for i,t in enumerate(vertices)}
fan = [sum(1 << j for j,t in enumerate(TRIPLES) if v in t) for v in range(N)]
assert all(f.bit_count()==K and f in idx for f in fan)

def bfs(s):
    d = [-1]*len(vertices)
    d[s] = 0
    q = deque([s])
    while q:
        a = q.popleft()
        for b in adj[a]:
            if d[b] < 0:
                d[b] = d[a]+1
                q.append(b)
    return d

# All fan-distance claims are directly checked for v=0 by BFS, then
# transported to every v using the graph's cyclic rotation automorphism.
f0 = bfs(idx[fan[0]])
assert all(d == K-(t & fan[0]).bit_count() for d,t in zip(f0,vertices))
print('fan BFS histogram:', sorted(Counter(f0).items()), flush=True)
upper = 2*K - (6*K + N-1)//N
assert upper == 30
print('diameter upper:', upper, flush=True)

source = 449646816182782132225
sink = 139420708022620715520880
s, t = idx[source], idx[sink]
# Two radius-14 balls are disjoint and have no connecting edge iff distance
# is >=30. A meeting of the radius-15 balls proves distance <=30 independently.
def ball(s, radius):
    visited = {s}
    front = {s}
    counts = [1]
    for _ in range(radius):
        front = {v for u in front for v in adj[u]} - visited
        visited.update(front)
        counts.append(len(front))
    return visited, front, counts

A, Fa, counts_a = ball(s, 14)
B, Fb, counts_b = ball(t, 14)
assert not (A & B)
assert not any(v in B for u in Fa for v in adj[u])
A15 = {v for u in Fa for v in adj[u]} - A
B15 = {v for u in Fb for v in adj[u]} - B
meet = A15 & B15
assert meet
print('source layers 0..15:', counts_a+[len(A15)])
print('sink layers 0..15:', counts_b+[len(B15)])
print('radius-15 boundary meetings:',len(meet),'witness distance:',30)
print('source triples:', [TRIPLES[j] for j in indices(source)])
print('sink triples:', [TRIPLES[j] for j in indices(sink)])
