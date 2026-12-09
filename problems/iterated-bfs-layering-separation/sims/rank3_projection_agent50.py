"""Independent finite corroboration of the projected rank-three base lemma.

Enumerates labeled connected loopless multigraphs of degree at most three,
with positive degree at every vertex, on <=6 vertices, and on 7 vertices
with at most 8 edges. Pure degree-three horizontal cycle necessary tests
for every vertex root and midpoint root. No graph library needed.
"""
from itertools import combinations


def gen(n, edge_limit=None):
    pairs = list(combinations(range(n), 2))
    deg = [0]*n
    A = [[0]*n for _ in range(n)]
    def rec(i, m):
        if i == len(pairs):
            if any(d == 0 for d in deg):
                return
            q = [0]
            seen = {0}
            for x in q:
                for y,e in enumerate(A[x]):
                    if e and y not in seen:
                        seen.add(y)
                        q.append(y)
            if len(seen) == n:
                yield A
            return
        x,y = pairs[i]
        kmax = min(3-deg[x], 3-deg[y])
        if edge_limit is not None:
            kmax = min(kmax, edge_limit-m)
        for k in range(kmax+1):
            A[x][y] = A[y][x] = k
            deg[x] += k
            deg[y] += k
            yield from rec(i+1, m+k)
            deg[x] -= k
            deg[y] -= k
        A[x][y] = A[y][x] = 0
    yield from rec(0,0)


def roots(A):
    n = len(A)
    yield from ((x,) for x in range(n))
    yield from ((x,y) for x,y in combinations(range(n),2) if A[x][y])


def has_cycle(A, root):
    n = len(A)
    d = [-1]*n
    Q = list(root)
    for x in Q:
        d[x] = 0
    for x in Q:
        for y in range(n):
            if A[x][y] and d[y] < 0:
                d[y] = d[x]+1
                Q.append(y)
    # A pure cycle vertex has exactly one predecessor edge, two horizontal
    # edges, and no forward edges. The near-edge-root exceptional K2,3
    # fails a vertex root, so no high-rank graph is excluded by d>0.
    good = {x for x in range(n) if d[x]>0 and sum(A[x])==3
            and sum(A[x][y] for y in range(n) if d[y]<d[x])==1
            and all(not A[x][y] or d[y]<=d[x] for y in range(n))}
    R = set(good)
    while R:
        x = R.pop()
        q = [x]
        seen = {x}
        for v in q:
            for w in range(n):
                if A[v][w] and d[w]==d[x] and w not in seen:
                    seen.add(w)
                    q.append(w)
                    R.discard(w)
        if seen <= good:
            return True
    return False


def is_witness_type(A):
    # Two disjoint digons, each joined to one distinct hub;
    # the hubs are joined by a single bridge.
    n = len(A)
    if n != 6 or any(sum(row)!=3 for row in A):
        return False
    pairs = [(x,y) for x,y in combinations(range(n),2) if A[x][y]==2]
    if len(pairs)!=2 or len(set(sum((list(p) for p in pairs),[])))!=4:
        return False
    hubs = []
    for x,y in pairs:
        nx = [z for z in range(n) if z!=y and A[x][z]]
        ny = [z for z in range(n) if z!=x and A[y][z]]
        if len(nx)!=1 or nx!=ny:
            return False
        hubs.append(nx[0])
    return len(set(hubs))==2 and A[hubs[0]][hubs[1]]==1


def main():
    expected = [3,13,116,1432,23590]
    for n in range(2,8):
        total = survivors = 0
        for A in gen(n,8 if n==7 else None):
            total += 1
            if all(has_cycle(A,r) for r in roots(A)):
                survivors += 1
                assert is_witness_type(A)
        if n<=6:
            assert total == expected[n-2]
        assert survivors == (90 if n==6 else 0)
        print(n,total,survivors,flush=True)


if __name__ == '__main__':
    main()
