"""Exact independent checker for the three exceptional 5-vertex word hosts.
No SAT solver or external dependency is used. Indices in witnesses are 1-based.
"""
from itertools import product, combinations, permutations

T = list(combinations(range(5), 3))
P = {t: i for i, t in enumerate(T)}
base = ((0, 1, 2), (0, 1, 3), (0, 1, 4))
cases = [
    (3, base, ["000", "020", "100", "110", "112", "122", "202", "222"]),
    (2, base + ((0, 2, 4),), ["010", "100", "101"]),
    (2, base + ((0, 2, 4), (1, 2, 4)), ["001", "011"]),
]
for h, (m, edges, red_strings) in enumerate(cases):
    R = {tuple(map(int, w)) for w in red_strings}
    bad = {sum(1 << P[tuple(sorted(p[i] for i in t))] for t in edges)
           for p in permutations(range(5))}
    witness = {}
    for u in product(range(m), repeat=5):
        mu = sum(1 << i for i, t in enumerate(T)
                 if tuple(u[j] for j in t) in R)
        assert mu not in bad, (h, u, mu)
        for i, t in enumerate(T):
            if (mu ^ (1 << i)) in bad:
                witness[tuple(u[j] for j in t)] = (u, t)
    assert set(witness) == set(product(range(m), repeat=3))
    print("case", h, "alphabet", m, "forbidden masks", len(bad),
          "words", m**5, "covered triples", len(witness))
    for w, (u, t) in sorted(witness.items()):
        print("".join(map(str, w)), "".join(map(str, u)),
              "".join(str(i + 1) for i in t))
