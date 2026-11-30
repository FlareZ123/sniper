"""Exact checking of projected covering inequalities and rainbow obstructions.

Run: python projection_cuts.py
Uses explicit size-71 support fixtures; no heuristic or third-party solver needed.
"""
from collections import Counter
from itertools import combinations, product
from pathlib import Path

P = (1, 3, 9, 27, 81)
N = [
    {v + (b - v // p % 3) * p for p in P for b in range(3) if b != v // p % 3}
    for v in range(243)
]


def cube_parities():
    for axes in combinations(range(5), 3):
        rest = [i for i in range(5) if i not in axes]
        for symbols in product(list(combinations(range(3), 2)), repeat=3):
            for fixed in product(range(3), repeat=2):
                base = sum(P[i] * a for i, a in zip(rest, fixed))
                classes = [[], []]
                for bits in product(range(2), repeat=3):
                    v = base + sum(P[i] * ab[b] for i, ab, b in zip(axes, symbols, bits))
                    classes[sum(bits) % 2].append(v)
                yield classes
                yield classes[::-1]


CUBES = list(cube_parities())
assert len(CUBES) == 4860


def slacks(m):
    return [3 * m[v] + sum(m[u] for u in N[v]) - 3 for v in range(243)]


def cube_violations(m, s):
    counts = Counter()
    for k, w in CUBES:
        M = sum(m[v] for v in k)
        S = sum(s[v] for v in w)
        counts["four_a"] += S < 2 * M - 6
        counts["four_b"] += S < 3 * M - 12
        for ws in combinations(w, 3):
            counts["three"] += sum(s[v] for v in ws) < M - 3
    return counts


def rainbow_reduce(A, triples):
    """Return contradiction witness or fixed-point equivalence map."""
    parent = {v: v for v in A}
    merges = []
    def find(v):
        while parent[v] != v:
            parent[v] = parent[parent[v]]
            v = parent[v]
        return v
    while True:
        pairs = {}
        changed = False
        for tri in triples:
            a = sorted(find(v) for v in tri)
            if len(set(a)) != 3:
                return False, merges, sorted(tri)
            for i in range(3):
                pair = tuple(a[:i] + a[i+1:])
                third = a[i]
                if pair in pairs:
                    b, c = find(pairs[pair]), find(third)
                    if b != c:
                        parent[c] = b
                        merges.append((b, c, pair))
                        changed = True
                        break
                else:
                    pairs[pair] = third
            if changed:
                break
        if not changed:
            return True, merges, {v: find(v) for v in A}


def clique4(A, triples):
    edges = {tuple(sorted(e)) for t in triples for e in combinations(t, 2)}
    adj = {v: {w for w in A if tuple(sorted((v, w))) in edges} for v in A}
    return {
        tuple(sorted((a, b, c, d)))
        for a, b in edges
        for c, d in combinations(adj[a] & adj[b], 2)
        if tuple(sorted((c, d))) in edges
    }


def main():
    path = Path(__file__).resolve().parent.parent / "im-results" / "projection-supports.txt"
    totals = Counter()
    print("seed minimum-margin tight three-cut four-a four-b K4 merges")
    for line in path.read_text().splitlines():
        seed, data = line.split(":")
        A = set(map(int, data.split(",")))
        assert len(A) == 71 and all(0 <= v < 243 for v in A)
        m = [int(v in A) for v in range(243)]
        s = slacks(m)
        assert min(s) >= 0 and sum(s) == 194
        margin = min(sum(v // p % 3 == a for v in A) for p in P for a in range(3))
        cuts = cube_violations(m, s)
        triples = [N[v] & A for v in range(243) if v not in A and len(N[v] & A) == 3]
        k4 = clique4(A, triples)
        ok, merges, witness = rainbow_reduce(A, triples)
        assert not ok, (seed, witness)
        print(seed, margin, len(triples), cuts["three"], cuts["four_a"], cuts["four_b"], len(k4), len(merges))
        if seed == "17":
            assert cuts == Counter({"three": 2, "four_a": 1, "four_b": 0})
            assert {29, 50, 59, 74} in [set(k) for k in k4]
            assert [N[v] & A for v in (32, 47, 56)] == [
                {29,50,59}, {29,50,74}, {29,59,74}
            ]
        else:
            totals["fixtures"] += 1
            totals["margin"] += margin >= 22
            totals["cube_pass"] += not any(cuts.values())
            totals["rainbow_fail"] += not ok
            totals["no_K4"] += not k4
    assert totals == Counter(fixtures=12, margin=11, cube_pass=9, rainbow_fail=12, no_K4=3), totals
    print(totals)


if __name__ == "__main__":
    main()
