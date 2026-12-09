"""Integer-only finite necessary conditions in the edge-equality theorem."""
from itertools import combinations, permutations
from math import comb

def key(i, j, u, v):
    return (*sorted((i, j)), *sorted((u, v)))

def propagate(k, R, matchings):
    D = {}
    rows = []
    for p in matchings:
        exits = [R[i][p[i]] for i in range(k)]
        E = sum(exits)
        if E > 3:
            return None
        if E == 3:
            for i, j in combinations(range(k), 2):
                value = int(not exits[i] and not exits[j])
                z = key(i, j, p[i], p[j])
                if z in D and D[z] != value:
                    return None
                D[z] = value
        for i in range(k):
            target = k - 1 - (k - 4) * exits[i] - E
            rows.append((target, tuple(key(i, j, p[i], p[j])
                                      for j in range(k) if j != i)))
    changed = True
    while changed:
        changed = False
        for target, row in rows:
            U = [z for z in row if z not in D]
            remaining = target - sum(D[z] for z in row if z in D)
            if not 0 <= remaining <= len(U):
                return None
            if U and remaining in (0, len(U)):
                for z in U:
                    D[z] = int(remaining > 0)
                changed = True
    return D

def signed_triple_value(i, j, u, v):
    a, b, p = 0 not in (i, j), 1 not in (i, j), 0 in (u, v)
    return int(a == b and a != p)

def check():
    for k in (5, 6, 7):
        matchings = list(permutations(range(k)))
        tested = survivors = 0
        for a, b in ((3, 0), (2, 1)):
            cover = tuple((i, j) for i in range(k) for j in range(k)
                          if i < a or j < b)
            holes = len(cover) - (4*k - 8)
            if holes < 0:
                continue
            for missing in combinations(cover, holes):
                occupied = set(cover) - set(missing)
                R = tuple(tuple(int((i, j) in occupied) for j in range(k))
                          for i in range(k))
                tested += 1
                D = propagate(k, R, matchings)
                if D is None:
                    continue
                survivors += 1
                assert (k, a, b, missing) == (6, 2, 1, ()), (k,a,b,missing)
                assert len(D) == comb(k, 2)**2
                assert all(value == signed_triple_value(*z)
                           for z, value in D.items())
        assert survivors == int(k == 6)
        print(f'k={k}: {tested} labeled matrices, {survivors} surviving; exact PASS', flush=True)

if __name__ == '__main__':
    check()
