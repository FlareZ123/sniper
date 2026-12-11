"""Finite diagnostics for the matching-tree obstruction, not its proof.
Run: python3 check_coherent_matching105.py
All costs are distinct powers of 2 (permuted), so different edge sets have
strictly different sums. Exact enumeration of assignment permutations.
"""
from itertools import combinations, permutations
import random


def optimum(c, rows, cols):
    return min((sum(c[i][j] for i, j in zip(rows, p)), tuple(zip(rows, p)))
               for p in permutations(cols))


def check(c, rows, S, s):
    t = len(rows)
    opts = [optimum(c, tuple(x for x in rows if x != i), S) for i in rows]
    u = dict(zip(rows, (a[0] for a in opts)))
    members = set().union(*(set(a[1]) for a in opts))
    links = []
    for j in S:
        val = min(c[i][j] + u[i] for i in rows)
        endpoints = {i for i in rows if c[i][j] + u[i] == val}
        assert len(endpoints) == 2
        assert {(i,j) for i in endpoints} == {e for e in members if e[1] == j}
        links.append(endpoints)
    reached = {rows[0]}
    for _ in rows:
        for edge in links:
            if reached & edge:
                reached |= edge
    assert reached == set(rows)
    assert len(members) == 2 * len(S)
    cover = set()
    for j in set(range(s)) - set(S):
        val = min(c[i][j] + u[i] for i in rows)
        good = [i for i in rows if c[i][j] + u[i] == val]
        assert len(good) == 1
        flag = (good[0],j)
        cover.add(flag)
        _, edges = optimum(c, rows, tuple(sorted((*S,j))))
        assert set(edges) - members == {flag}
    for T in combinations(range(s), t):
        _, edges = optimum(c, rows, T)
        assert set(edges) & cover
    return len(list(combinations(range(s), t)))


def main():
    rng = random.Random(10520261211)
    trees = full = 0
    for s in range(1,7):
        m = s + 1
        for _ in range(30):
            v = list(range(m*s)); rng.shuffle(v)
            c = [[1 << v[i*s+j] for j in range(s)] for i in range(m)]
            for t in range(1,s+2):
                rows = tuple(sorted(rng.sample(range(m),t)))
                for S in combinations(range(s),t-1):
                    full += check(c,rows,S,s)
                    trees += 1
    print(f'PASS trees={trees} full_matchings={full}')


if __name__ == '__main__':
    main()
