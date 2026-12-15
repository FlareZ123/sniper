#!/usr/bin/env python3
"""Independent exact check of the anchorless 116-state parent tournament."""
from collections import deque
from hashlib import sha256
from itertools import combinations

Q = (2, 4, 1)
CHILDREN = ((6, 4, 0), (6, 4, 0), (24, 1, 3, 6, 14))
OFF = (0, 3, 6)
N = 11

# Reconstruct the literal substitution, rather than copying its global masks.
out = [0] * N
for i, child in enumerate(CHILDREN):
    for x, m in enumerate(child):
        out[OFF[i] + x] |= m << OFF[i]
    for j, other in enumerate(CHILDREN):
        if i != j and (Q[i] >> j) & 1:
            for x in range(len(child)):
                out[OFF[i] + x] |= ((1 << len(other)) - 1) << OFF[j]
OUT = tuple(out)

def arc(i, j):
    return (OUT[i] >> j) & 1

def transitive(t):
    a, b, c = t
    return any(arc(x, y) and arc(y, z) and arc(x, z)
               for x, y, z in ((a,b,c),(a,c,b),(b,a,c),
                               (b,c,a),(c,a,b),(c,b,a)))

def slide(s, t):
    removed, added = set(s)-set(t), set(t)-set(s)
    return len(removed) == len(added) == 1 and arc(next(iter(removed)), next(iter(added)))

def bfs(G, root):
    parent, queue = {root: None}, deque([root])
    while queue:
        x = queue.popleft()
        for y in G[x]:
            if y not in parent:
                parent[y] = x
                queue.append(y)
    paths = {}
    for y in G:
        p, x = [], y
        while x is not None:
            p.append(x)
            x = parent[x]
        paths[y] = p[::-1]
    return paths

def main():
    assert OUT == (62,60,56,2032,2016,1984,1543,71,199,391,903)
    assert all(not arc(i,i) and all(arc(i,j) ^ arc(j,i)
               for j in range(N) if i != j) for i in range(N))
    candidates = list(combinations(range(N), 3))
    states = [t for t in candidates if transitive(t)]
    assert len(candidates) == 165 and len(states) == 116
    assert len([t for t in candidates if not transitive(t)]) == 49
    G = {s: [t for t in states if t != s and slide(s,t)] for s in states}
    R = {s: [] for s in states}
    for s, ts in G.items():
        for t in ts: R[t].append(s)
    root = states[0]
    F, B = bfs(G, root), bfs(R, root)
    back = {s: list(reversed(p)) for s,p in B.items()}
    assert len(F) == len(back) == 116
    assert all(F[s][0] == root and F[s][-1] == s for s in states)
    assert all(back[s][0] == s and back[s][-1] == root for s in states)
    assert all(slide(x,y) for paths in (F,back) for p in paths.values()
               for x,y in zip(p,p[1:]))
    assert sum(map(len,G.values())) == 988

    # Cross-check the supplied five-vertex anchorless child.
    child = CHILDREN[2]
    def ca(i,j): return (child[i] >> j) & 1
    def ctrans(S):
        return all(not ((ca(a,b) and ca(b,c) and ca(c,a)) or
                        (ca(a,c) and ca(c,b) and ca(b,a)))
                   for a,b,c in combinations(S,3))
    maxima = [sum(1<<i for i in S) for S in combinations(range(5),4) if ctrans(S)]
    assert maxima == [30] and ctrans((0,1,2)) and (7 & 30) != 7
    incoming = [(s,x,y) for s in range(32) if s.bit_count()==3 and s!=7 and
                ctrans(tuple(i for i in range(5) if (s>>i)&1))
                for x in range(5) if (s>>x)&1 for y in range(5)
                if not (s>>y)&1 and ca(x,y) and (s ^ (1<<x) | (1<<y))==7]
    assert not incoming
    payload = repr((OUT,states,F,back)).encode()
    print("PASS: 165 triples = 49 cyclic + 116 transitive; 988 directed slides")
    print("PASS: root-to-all and all-to-root BFS certificates; child 7 has no incoming slide")
    print("SHA256:", sha256(payload).hexdigest())
    print("max forward/backward path edges:", max(map(lambda p:len(p)-1,F.values())),
          max(map(lambda p:len(p)-1,back.values())))

if __name__ == "__main__":
    main()
