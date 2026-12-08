"""Exact incidence/matching checks for the balanced-clique theorem (Agent 38)."""
from itertools import combinations, product
from collections import Counter


def matching(L, R, adj):
    owner = {}
    def augment(u, seen):
        for v in adj[u]:
            if v in seen:
                continue
            seen.add(v)
            if v not in owner or augment(owner[v], seen):
                owner[v] = u
                return True
        return False
    return sum(augment(u, set()) for u in L)


def check(cliques):
    C = [frozenset(c) for c in cliques]
    V = sorted(set.union(*(set(c) for c in C)))
    assert len(set(map(len, C))) == 1
    N = {u: set() for u in V}
    coverage = Counter()
    inc = Counter(u for c in C for u in c)
    for c in C:
        for u, v in combinations(sorted(c), 2):
            N[u].add(v)
            N[v].add(u)
            coverage[u, v] += 1
    assert len(set(coverage.values())) == 1
    a = next(iter(coverage.values()))
    assert len(set(inc.values())) == 1
    degree = next(iter(inc.values())) - a
    assert degree > 0
    for c in C:
        assert len({len(N[u] & c) for u in V if u not in c}) <= 1
    pairs = edges = 0
    for x, y in combinations(V, 2):
        X = N[x] - N[y] - {y}
        Y = N[y] - N[x] - {x}
        assert len(X) == len(Y)
        dl, dr = Counter(), Counter()
        B = {u: set() for u in X}
        for c in C:
            if x in c or y in c:
                continue
            L, R = sorted(c & X), sorted(c & Y)
            assert len(L) == len(R)
            for u, v in zip(L, R):
                assert v in N[u] and u != v
                dl[u] += 1
                dr[v] += 1
                B[u].add(v)
                edges += 1
        assert all(dl[u] == degree for u in X)
        assert all(dr[v] == degree for v in Y)
        assert matching(sorted(X), sorted(Y), B) == len(X)
        pairs += 1
    return len(V), pairs, edges


def prime_net(p, S):
    return [[(x, (s*x+b) % p) for x in range(p)] if s != p
            else [(b, y) for y in range(p)] for s in S for b in range(p)]


def field_mul(a, b, p, c):
    a0, a1 = a % p, a // p
    b0, b1 = b % p, b // p
    v = a1*b1
    return ((a0*b0+c*v) % p) + p*((a0*b1+a1*b0+(v if p == 2 else 0)) % p)


def field_add(a, b, p):
    return (a+b) % p + p*((a//p+b//p) % p)


def extension_net(p, c, S):
    q = p*p
    return [[(x, field_add(field_mul(s, x, p, c), b, p)) for x in range(q)]
            if s != q else [(b, y) for y in range(q)] for s in S for b in range(q)]


def cyclic_latin(n):
    return [[(a, b) for a, b in product(range(n), repeat=2)
             if ((a, b, (a+b) % n)[i] == j)] for i in range(3) for j in range(n)]


def triangular(n):
    return [[e for e in combinations(range(n), 2) if i in e] for i in range(n)]


def perfect_matchings(V):
    if not V:
        yield ()
        return
    u, *R = V
    for v in R:
        for M in perfect_matchings([w for w in R if w != v]):
            yield ((u, v),) + M


def steiner_blocks(m):
    P = range(1, 2**m)
    B = sorted({tuple(sorted((a, b, a^b))) for a, b in combinations(P, 2)})
    return [[b for b in B if p in b] for p in P]


def main():
    geometries = []
    for p in (2, 3, 5):
        for t in range(2, p+2):
            for S in combinations(range(p+1), t):
                geometries.append(prime_net(p, S))
    for S in ((0,1), (0,1,2), (0,1,2,4), (0,1,2,3,4)):
        geometries.append(extension_net(2, 1, S))
    for S in ((0,1), (0,1,3), (0,1,3,4), (0,1,2,3,4,5), tuple(range(10))):
        geometries.append(extension_net(3, 2, S))
    for n in (4, 6, 8, 9):
        geometries.append(cyclic_latin(n))
    for n in (5, 6, 9):
        geometries.append(triangular(n))
    for n in (6, 8):
        geometries.append(list(perfect_matchings(list(range(n)))))
    geometries.append(steiner_blocks(4))
    geometries.append(list(product(*[[(i,j) for j in range(3)] for i in range(4)])))
    out = [check(g) for g in geometries]
    print(f'PASS: {len(out)} clique systems, {sum(x[1] for x in out)} endpoint pairs, '
          f'{sum(x[2] for x in out)} literal matching edges')


if __name__ == '__main__':
    main()
