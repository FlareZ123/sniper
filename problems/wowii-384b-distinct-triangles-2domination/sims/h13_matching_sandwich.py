"""Exact h=13,m=3 single residual profile (0,0,1,1,3,2) exclusion.
Standard library only. See ../im-results/h13-m3-matching-sandwich-agent3.md.
"""
from itertools import combinations
from collections import Counter

H = 13
W = set(range(7))
A, B = set(range(4)), set(range(4, 7))
P = set(range(7, 13))
Z, T = 0, 4
PARTNERS = {(7, 8), (9, 10), (11, 12)}
UNITS = [{v} for v in range(7)] + [set(p) for p in sorted(PARTNERS)]
FIVE = [set().union(*u) for u in combinations(UNITS, 5)]
assert len(FIVE) == 252

def edges(U):
    return set(combinations(sorted(U), 2))

def graph(E):
    N = [set() for _ in range(H)]
    for u, v in E:
        assert u != v
        N[u].add(v)
        N[v].add(u)
    return N

def tri(N, v):
    return sum(y in N[x] for x, y in combinations(N[v], 2)) + (v in P)

def packing(N):
    return any(all(len(N[v] - S) >= (2 if v in W else 1) for v in S) for S in FIVE)

def ranks(N):
    return all(t >= r for t, r in zip(sorted(tri(N, v) for v in range(H)), range(2, 15)))

def main():
    totals = [Counter(), Counter()]
    for omit in (1, 3):
        fixed = {(0, 1), (0, 2), (0, 5), (0, 6), (4, 5)} | {(v, 4) for v in (1, 2, 3) if v != omit}
        var = sorted(edges({1, 2, 3}) | {(u, v) for u in (1, 2, 3) for v in (5, 6)} | {(5, 6)})
        assert len(var) == 10
        for mask in range(1 << len(var)):
            E = fixed | {e for i, e in enumerate(var) if mask >> i & 1}
            N = graph(E)
            if any(len(N[v] & B) < len(N[v] & A) for v in A):
                continue
            if any(len(N[v] & A) <= len(N[v] & B) for v in B):
                continue
            ties = [v for v in A if len(N[v] & A) == len(N[v] & B)]
            if any(v not in N[u] for u, v in combinations(ties, 2)):
                continue
            if min(tri(N, Z), tri(N, T)) < 2 or tri(N, Z) == tri(N, T):
                continue
            base = E | PARTNERS
            for mode in (0, 1):
                if mode == 0:
                    lo = base
                    hi = lo | {(u, v) for u in (1, 2, 3) for v in (7, 9, 11)} | {(u, v) for u in (1, 2, 3, 5, 6) for v in (10, 12)} | edges({8, 10, 12})
                    assert len(hi - lo) == 22
                else:
                    if len(N[omit] & B) != 1 or len(N[omit] & A) > 1:
                        continue
                    lo = base | {(omit, 11), (omit, 12)}
                    hi = lo | {(u, v) for u in (1, 2, 3) if u != omit for v in (7, 9)} | {(u, v) for u in (1, 2, 3, 5, 6) if u != omit for v in (10, 11, 12)} | edges({8, 10, 11, 12})
                    assert len(hi - lo) == 21
                totals[mode]['skeletons'] += 1
                if packing(graph(lo)):
                    totals[mode]['packing'] += 1
                elif not ranks(graph(hi)):
                    totals[mode]['rank'] += 1
                else:
                    raise AssertionError((omit, mask, mode))
    assert totals == [Counter(skeletons=150, packing=6, rank=144), Counter(skeletons=56, packing=45, rank=11)]
    for i, counts in enumerate(totals):
        print(f'mode={i}: {dict(counts)}')
    print('PASS: all 206 sandwich cases; h=13, m=3, residual profile (0,0,1,1,3,2) excluded')

if __name__ == '__main__':
    main()
