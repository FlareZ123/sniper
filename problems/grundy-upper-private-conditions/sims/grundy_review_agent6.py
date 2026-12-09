#!/usr/bin/env python3
"""Independent exact regression for Bacsó–Brešar–Kuenzel–Rall Prop. 8.
Uses only the Python standard library. The infinite families are proved in
odd-path-review-A-agent6.md; the finite test is not their proof.
"""
from functools import lru_cache
from itertools import combinations


def neighborhoods(n, edges):
    N = [1 << i for i in range(n)]
    for i, j in edges:
        N[i] |= 1 << j
        N[j] |= 1 << i
    return tuple(N)


def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def connected(N):
    if not N:
        return False
    U = (1 << len(N)) - 1
    S = 1
    while True:
        T = S
        for i in vertices(S):
            T |= N[i]
        if T == S:
            return S == U
        S = T


def gamma_sets(N):
    n = len(N)
    U = (1 << n) - 1
    for k in range(n, -1, -1):
        Ds = []
        for subset in combinations(range(n), k):
            D = sum(1 << x for x in subset)
            touches = [row & D for row in N]
            # Domination and one private neighbor for each selected vertex.
            if all(touches) and all(1 << x in touches for x in subset):
                Ds.append(D)
        if Ds:
            return k, Ds
    assert n == 0
    return 0, [0]


def grundy(N):
    @lru_cache(None)
    def go(S):
        return max((1 + go(S | row) for row in N if S | row != S), default=0)
    return go(0)


def induced(N, X):
    xs = list(vertices(X))
    return tuple(sum(1 << j for j, v in enumerate(xs) if row & (1 << v))
                 for row in (N[u] for u in xs))


def prop8(N, D):
    n = len(N)
    U = (1 << n) - 1
    P = {x: sum(1 << v for v, row in enumerate(N) if row & D == 1 << x)
         for x in vertices(D)}
    I = [tuple(x for x, p in P.items() if p & ~row == 0) for row in N]
    # Extend I to D as well: for v=x in P_x the second condition is harmless.
    X = U & ~(D | sum(P.values()))  # private neighborhoods are disjoint
    adj = lambda x, y: x != y and bool(N[x] & (1 << y))
    one = all(len(I[u]) >= 2 and all(x in I[u] for x, p in P.items()
                                    if p & (1 << u)) for u in vertices(U ^ D))
    two = all(any(adj(j, k) for k in I[v])
              for x, p in P.items() for v in vertices(p) for j in I[v] if j != x)
    three = all(any(adj(x, j) for j in I[w]) or adj(w, x) or x not in I[w]
                for w in vertices(X) for x in vertices(D))
    four = grundy(induced(N, X)) <= D.bit_count()
    return one, two, three, four


def path(n):
    return neighborhoods(n, [(i, i+1) for i in range(n-1)])


def cycle(n):
    return neighborhoods(n, [(i, (i+1) % n) for i in range(n)])


def legal(N, seq):
    covered = 0
    for v in seq:
        if N[v] & ~covered == 0:
            return False
        covered |= N[v]
    return True


def interval_graph(m, k):
    # a_0,...,a_(m-1) occupy 0..m-1; b_i is m+i-1 (1 <= i < m).
    return neighborhoods(2*m-1, [(m+i-1, (i+j) % m) for i in range(1, m)
                               for j in range(k)])


def main():
    total = valid = bad = 0
    for n in range(1, 5):
        edges = list(combinations(range(n), 2))
        for code in range(1 << len(edges)):
            total += 1
            N = neighborhoods(n, [e for i, e in enumerate(edges) if code >> i & 1])
            if not connected(N) or len(set(N)) != n:
                continue
            valid += 1
            G, Ds = gamma_sets(N)
            if grundy(N) > G and all(all(prop8(N, D)) for D in Ds):
                bad += 1
    assert bad == 0
    print(f"orders 1-4: {total} labelled graphs, {valid} connected closed-twin-free, {bad} counterexamples")
    for n in range(3, 16, 2):
        N = path(n)
        G, Ds = gamma_sets(N)
        assert G == (n+1)//2 and Ds == [sum(1 << i for i in range(0,n,2))]
        assert grundy(N) == n-1 and all(prop8(N, Ds[0]))
    print("odd paths P3 through P15: all Gamma-sets, exact Grundy and four tests pass")
    for n in range(4, 17, 2):
        N = cycle(n)
        G, Ds = gamma_sets(N)
        assert G == n//2 and grundy(N) == n-2
        independent = [D for D in Ds if all(N[v] & D == 1 << v for v in vertices(D))]
        assert len(independent) == 2
        expected = 6 if n % 4 == 0 else 2
        assert len(Ds) == expected, (n, Ds)
        assert all(all(prop8(N,D)) for D in Ds) == (n == 4 or n % 4 == 2)
    print("even cycles C4 through C16: exact classification including all Gamma-sets passes")
    count = 0
    for k in range(2, 10):
        for m in range(2*k+1, 2*k+13):
            N = interval_graph(m,k)
            seq = [k-1] + [v for i in range(1,m-k+1) for v in (m+i-1,i+k-1)] + [m+(m-k+1)-1]
            assert len(seq) == 2*m-2*k+2 and legal(N,seq)
            assert len(set(N)) == len(N)
            assert len(set(row ^ (1 << i) for i,row in enumerate(N))) == len(N)
            count += 1
    print(f"{count} interval-family parameter pairs: legal sequence lower bound and both twin tests pass")
    # Exact independent and upper-domination tests on small interval examples.
    for m,k in [(5,2),(6,2),(7,3),(8,3),(9,4),(5,4),(6,5),(7,5)]:
        N=interval_graph(m,k)
        G, Ds=gamma_sets(N)
        assert G==m and Ds==[(1<<m)-1] and all(prop8(N,Ds[0]))
        assert grundy(N)==max(m,2*m-2*k+2)
    print("8 interval graphs: exact Gamma uniqueness, Prop. 8 and Grundy formula pass")


if __name__ == '__main__':
    main()
