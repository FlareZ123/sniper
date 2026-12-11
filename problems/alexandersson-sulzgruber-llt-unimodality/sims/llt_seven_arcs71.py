"""Literal selected-edge enumeration for the two seven-arc LLT witnesses."""
from itertools import combinations, permutations
from collections import Counter

CASES = (
    (7, ((1,0),(2,0),(4,0),(5,0),(3,2),(3,6),(6,5)), (1,3,4,2,6,5,0),
     (0,0,0,16,14,18,10,2)),
    (8, ((0,1),(2,0),(1,4),(2,3),(5,4),(6,4),(7,4)), (2,0,1,3,5,6,7,4),
     (0,0,0,48,24,36,24,6)),
)


def count(n, arcs, topo):
    assert sorted(topo) == list(range(n))
    assert len(set(arcs)) == 7
    assert all(topo.index(u) < topo.index(v) for u, v in arcs)
    out = Counter()
    checked = 0
    for a in combinations(range(n), 2):
        for b in combinations(set(range(n)) - set(a), 3):
            rest = set(range(n)) - set(a) - set(b)
            for middle in permutations(rest):
                blocks = (a,) + tuple((v,) for v in middle) + (b,)
                rank = {v: i for i, block in enumerate(blocks) for v in block}
                for mask in range(1 << len(arcs)):
                    checked += 1
                    selected = [e for j, e in enumerate(arcs) if (mask >> j) & 1]
                    if any(rank[u] > rank[v] for u, v in selected):
                        continue
                    if any(sum(not any(v == w and rank[u] == rank[v]
                                       for u, v in selected) for w in block) != 1
                           for block in blocks):
                        continue
                    out[len(selected)] += 1
    return tuple(out[j] for j in range(8)), checked


if __name__ == '__main__':
    for n, arcs, topo, expected in CASES:
        got, checked = count(n, arcs, topo)
        assert got == expected, (got, expected)
        print(f'n={n}: {checked} partition/subset pairs, {got}, PASS')
