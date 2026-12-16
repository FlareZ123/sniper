"""Exact independent Ferrers gonality checks (Python 3 + SymPy).

Run: python check-interior-agent17.py
At a fixed degree, all effective divisors are enumerated as multisets.
The reduced Laplacian's inverse gives their exact class modulo Z^(n-1).
A class has positive rank iff its union of supports is the entire graph.
"""
from itertools import combinations_with_replacement
from math import comb, lcm
from sympy import Matrix


def partitions(n, limit=None):
    if n == 0:
        yield ()
        return
    for k in range(min(n, n if limit is None else limit), 0, -1):
        for p in partitions(n-k, k):
            yield (k,) + p


def graph_signatures(rows):
    cells = [(x, y) for y, k in enumerate(rows, 1) for x in range(1, k+1)]
    n = len(cells)
    lap = [[0]*n for _ in range(n)]
    for i, (x, y) in enumerate(cells):
        for j in range(i):
            u, v = cells[j]
            if x == u or y == v:
                lap[i][i] += 1
                lap[j][j] += 1
                lap[i][j] -= 1
                lap[j][i] -= 1
    inv = Matrix(lap)[1:, 1:].inv()
    mod = [lcm(*(int(inv[i, j].q) for j in range(n-1))) for i in range(n-1)]
    sig = [(0,)*(n-1)]
    for j in range(n-1):
        sig.append(tuple(int(inv[i, j]*mod[i]) % mod[i] for i in range(n-1)))
    return cells, sig, mod


def positive_rank(data, degree):
    cells, sig, mod = data
    n = len(cells)
    target = (1 << n)-1
    seen = {}
    for chips in combinations_with_replacement(range(n), degree):
        key = tuple(sum(sig[v][i] for v in chips) % m for i, m in enumerate(mod))
        support = sum(1 << v for v in set(chips))
        union = seen.get(key, 0) | support
        if union == target:
            return tuple(cells[v] for v in chips)
        seen[key] = union
    return None


def bounds(rows):
    a, b = rows[0], len(rows)
    large, small = max(a, b), min(a, b)
    h = sum(rows)-a-b+1
    if small < 3 or h < 1:
        return None
    lower = large + min(h, small-2)-1
    upper = large+h-1
    if a > rows[1]:
        upper = min(upper, a+b+h-rows[1]-2)
    cols = tuple(sum(k >= x for k in rows) for x in range(1, a+1))
    if b > cols[1]:
        upper = min(upper, a+b+h-cols[1]-2)
    return lower, upper


def main():
    lower_checks = equal_checks = 0
    for n in range(5, 12):
        for rows in partitions(n):
            bound = bounds(rows)
            if bound is None:
                continue
            lower, upper = bound
            data = graph_signatures(rows)
            assert positive_rank(data, lower-1) is None, (rows, lower)
            lower_checks += 1
            if lower == upper:
                assert positive_rank(data, upper) is not None, (rows, upper)
                equal_checks += 1
        print(n, lower_checks, equal_checks)
    assert (lower_checks, equal_checks) == (89, 47)
    witness = positive_rank(graph_signatures((4,2,1,1)), 4)
    assert witness is not None
    print("F5 representative:", witness)
    print("PASS: 89 lower checks, 47 matching upper checks.")
    full_row_checks = 0
    for a in range(3, 7):
        for b in range(3, 7):
            rows = (a, a) + (1,)*(b-2)
            degree = a+b-3
            if comb(sum(rows)+degree-1, degree) > 300000:
                continue
            witness = positive_rank(graph_signatures(rows), degree)
            assert (witness is not None) == (b == a+1), (a, b, witness)
            full_row_checks += 1
            print("full top rows", a, b, "degree", degree, "rank-one", witness is not None)
    assert full_row_checks == 14
    print("PASS: 14 equal-top-row checks.")


if __name__ == "__main__":
    main()
