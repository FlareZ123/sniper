"""Exact pair-graph checks for the prime-power sharp family.

Python 3 standard library only. The alphabet is a list of total maps,
indexed by states 0,...,r+t-1. Test synchronization by backwards
reachability to the diagonal in the unordered pair graph.
"""
from itertools import combinations


def sync(maps, n):
    pairs = list(combinations(range(n), 2))
    rev = {p: [] for p in pairs}
    reached = set()
    todo = []
    for p in pairs:
        for f in maps:
            x, y = f[p[0]], f[p[1]]
            if x == y:
                if p not in reached:
                    reached.add(p)
                    todo.append(p)
            else:
                q = (min(x, y), max(x, y))
                rev[q].append(p)
    while todo:
        for p in rev[todo.pop()]:
            if p not in reached:
                reached.add(p)
                todo.append(p)
    return len(reached) == len(pairs)


def family(p, k, t):
    r = p**k
    assert r >= 3 and k >= 1 and t >= 0
    n = r + t
    d = p**(k - 1)
    s, z = (0, 1) if k == 1 else (d, 0)
    c = list(range(r)) + [s] * t
    g = [(x + 1) % r for x in c]
    maps = [g]
    for j in range(k - 1):
        def h(x):
            if p == 2 and j == 0:
                return x | 1
            if p == 2 and j == 1 and x % 2 == 1:
                return x
            place = p**j
            digit = (x // place) % p
            if p > 2 and j == 0:
                return x - 1 if digit == 2 else x
            return x - digit * place
        maps.append([h(x) for x in c])
    chain = [s] + list(range(r, n)) + [z]
    for x, y in zip(chain, chain[1:]):
        f = list(range(n))
        f[x] = y
        maps.append(f)
    assert len(maps) == t + k + 1
    return maps


def main():
    cases = deletions = 0
    for p in (2, 3, 5, 7, 11, 13):
        for k in range(1, 8):
            if not 3 <= p**k <= 64:
                continue
            for t in range(9):
                n = p**k + t
                maps = family(p, k, t)
                assert sync(maps, n), (p, k, t, 'not synchronizing')
                for i in range(len(maps)):
                    assert not sync(maps[:i] + maps[i+1:], n), (p, k, t, i)
                    deletions += 1
                cases += 1
    print(f'PASS: {cases} families, {deletions} single-letter deletions')


if __name__ == '__main__':
    main()
