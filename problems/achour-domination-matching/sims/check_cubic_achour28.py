"""Exact local certificate and constructive verification for Achour's bound.
No external libraries. Global lower bounds follow from disjoint edge blocks,
not from a finite-size search over all maximal matchings.
"""
from itertools import combinations

B = [(9 + j // 3, j) for j in range(9)] + [
    (3, 1), (1, 6), (6, 2), (2, 4), (0, 7), (7, 5), (5, 8), (8, 0)]
M5 = [(3, 1), (2, 4), (0, 7), (5, 8), (6, 11)]
M4 = [(9, 0), (10, 4), (11, 6), (7, 5)]

def norm(e):
    return tuple(sorted(e))

def touch(e, f):
    return e[0] in f or e[1] in f

def local_certificate(ports):
    ext = B + [(p, 12 + j) for j, p in enumerate(ports)]
    masks = [(1 << a) | (1 << b) for a, b in ext]
    seen = 0
    for k in range(5):
        for choice in combinations(masks, k):
            seen += 1
            u = 0
            for e in choice:
                u |= e
            assert not all(u & e for e in masks[:17])
    return seen

def graph_certificate(n, edges, centers, matching, degree):
    edges = [norm(e) for e in edges]
    assert len(set(edges)) == len(edges)
    adj = [set() for _ in range(n)]
    for a, b in edges:
        assert 0 <= a < b < n
        adj[a].add(b)
        adj[b].add(a)
    assert max(map(len, adj)) == degree
    visited, stack = {0}, [0]
    while stack:
        for w in adj[stack.pop()] - visited:
            visited.add(w)
            stack.append(w)
    assert len(visited) == n
    neighborhoods = [v for c in centers for v in ({c} | adj[c])]
    assert sorted(neighborhoods) == list(range(n))
    assert len(centers) * (degree + 1) == n
    assert all(not (adj[c] & set(centers)) for c in centers)
    matching = [norm(e) for e in matching]
    assert set(matching) <= set(edges)
    covered = {v for e in matching for v in e}
    assert len(covered) == 2 * len(matching)
    assert all(a in covered or b in covered for a, b in edges)
    return adj

def translate(edges, offset):
    return [(offset + a, offset + b) for a, b in edges]

def check_a124():
    blocks = [translate(B, 12*b) + [(12*b+3, 37 if b < 2 else 38)] for b in range(3)]
    hub = [(36, 37), (36, 38), (36, 39)]
    edges = sum(blocks, []) + hub
    matching = sum([translate(M5, 12*b) for b in range(3)], []) + [(36, 39)]
    centers = [12*b+c for b in range(3) for c in (9,10,11)] + [36]
    graph_certificate(40, edges, centers, matching, 3)
    for block in blocks:
        assert all(not touch(e,f) for e in block[:17] for f in edges if f not in block)
    assert all(not touch(hub[-1],f) for f in edges if f not in hub)
    assert len(matching) == 3*5+1 == 16
    return len(edges)

def check_family(t):
    assert t >= 1
    m = 6*t
    # Hub group g: 12 vertices, 0..2 centers, 3..5 special leaves,
    # 6..11 free leaves. This agrees with the prose's cyclic free-leaf list.
    def free(b):
        return 12*m + 12*(b//6) + 6 + b%6
    branches = [translate(B,12*b) + [(12*b+3,free(b)),(12*b+4,free((b+1)%m))]
                for b in range(m)]
    H = [(k,3+k) for k in range(3)] + [(3,4),(4,5),(5,3)] + [(j//2,6+j) for j in range(6)]
    hubs = [translate(H,12*m+12*g) for g in range(t)]
    blocks = branches+hubs
    edges = sum(blocks,[])
    matching = sum([translate(M4,12*b)+[(12*b+3,free(b))] for b in range(m)],[])
    matching += sum([translate([(3,4),(2,5)],12*m+12*g) for g in range(t)],[])
    centers = [12*b+c for b in range(m) for c in (9,10,11)]
    centers += [12*m+12*g+c for g in range(t) for c in range(3)]
    n = 84*t
    adj = graph_certificate(n,edges,centers,matching,3)
    assert all(len(a)==3 for a in adj)
    for block in branches:
        assert all(not touch(e,f) for e in block[:17] for f in edges if f not in block)
    for block in hubs:
        assert all(not touch(e,f) for e in block[:3] for f in edges if f not in block)
        assert all(sum(touch(e,f) for e in block[:3]) <= 2 for f in block)
    assert len(edges) == 126*t
    assert len(centers) == 21*t
    assert len(matching) == 5*m+2*t == 32*t
    assert len(matching) - (3*len(centers)+1)//2 == t//2
    return n,len(edges),len(centers),len(matching)

if __name__ == '__main__':
    assert local_certificate([3]) == 4048
    assert local_certificate([3,4]) == 5036
    print('one-port 4048; two-port 5036 exact edge-subset checks PASS')
    print('A124:',check_a124(),'edges; exact 40,57,10,16 PASS')
    for t in range(1,9):
        print('t=',t,check_family(t),'PASS')
