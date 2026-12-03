"""Exact finite checks; SciPy only generates candidate dual weights."""
from itertools import combinations, permutations
from collections import Counter
import numpy as np
from scipy.optimize import linprog

V = [m for m in range(512) if m.bit_count() == 4]
N = [(1 << i) | sum(1 << (126 + j) for j, b in enumerate(V) if not a & b)
     for i, a in enumerate(V)]
N += [(x >> 126) | ((x & ((1 << 126) - 1)) << 126) for x in N]
ALL = (1 << 252) - 1
idx = {a: i for i, a in enumerate(V)}
patterns = []
for s in range(2):
    for c in range(9):
        for L in combinations([i for i in range(9) if i != c], 5):
            for tail in permutations(L[1:]):
                if tail[0] > tail[-1]:
                    continue
                cycle = (L[0],) + tail
                ring = sum(1 << i for i in L)
                centers = tuple(126*s + idx[(1 << c) | (ring ^ (1 << a) ^ (1 << b))]
                                for a, b in zip(cycle, cycle[1:] + cycle[:1]))
                cov = 0
                for i in centers:
                    cov |= N[i]
                assert cov.bit_count() == 25
                patterns.append((cov, centers))
assert len(patterns) == 12096

def viable(c):
    covered = c
    for n in N:
        if not n & c:
            covered |= n
    return covered == ALL

def bits(x):
    while x:
        b = x & -x
        yield b.bit_length() - 1
        x ^= b

def allowed(c):
    return [j for j, n in enumerate(N) if not n & c]

def forced_bound(c):
    avail = sum(1 << j for j in allowed(c))
    fs = set()
    for i in bits(ALL ^ c):
        options = N[i] & avail
        assert options
        if options.bit_count() == 1:
            fs.add(options.bit_length() - 1)
    covered = c
    for f in fs:
        covered |= N[f]
    return len(fs) + ((ALL ^ covered).bit_count() + 5)//6

r = patterns[0][0]
cs = [(c, vs) for c, vs in patterns if not r & c and viable(r | c)]
assert len(cs) == 996
adj = [0]*len(cs)
count = Counter()
triples = set()
for i, (a, va) in enumerate(cs):
    for j in range(i):
        b, vb = cs[j]
        if not a & b and viable(r | a | b):
            adj[i] |= 1 << j
            adj[j] |= 1 << i
            count[va[0]//126 + vb[0]//126] += 1
            triples.add(r | a | b)
assert count == {0: 2700}
tri = sum((adj[i] & adj[j] & ((1 << j)-1)).bit_count()
          for i in range(len(cs)) for j in range(i) if adj[i] >> j & 1)
assert tri == 0
assert min(map(forced_bound, triples)) == 45

perms = []
for shift in range(5):
    for reflect in [-1, 1]:
        for rem in permutations((6,7,8)):
            p = [0] + [1+(shift+reflect*i)%5 for i in range(5)] + list(rem)
            pp = [idx[sum(1 << p[j] for j in range(9) if a >> j & 1)] for a in V]
            pp += [126+i for i in pp]
            assert sum(1 << pp[i] for i in bits(r)) == r
            perms.append(pp)
pairs = {r | c for c, _ in cs}
left = set(pairs)
reps = []
while left:
    c = min(left)
    reps.append(c)
    for p in perms:
        left.discard(sum(1 << p[i] for i in bits(c)))
assert len(reps) == 41
for c in reps:
    rem = list(bits(ALL ^ c))
    avail = allowed(c)
    A = np.array([[int(N[j] >> v & 1) for j in avail] for v in rem], dtype=float)
    lp = linprog(np.ones(len(avail)), A_ub=-A, b_ub=-np.ones(len(rem)),
                 bounds=(0, None), method='highs')
    w = [max(0, int(-10000*x+1e-8)) for x in lp.ineqlin.marginals]
    # The actual scale is chosen from the exact integer column sums.
    K = max([10000] + [sum(a for v,a in zip(rem,w) if N[j] >> v & 1)
                       for j in avail])
    assert sum(w) > 44*K

witnesses = [
    (pairs, 0xfa5124a240000094480069e1a69007c50088110000000000000000000001229,
     [21,29,43,49,53,55,56,68,76,78,85,94,95,107,127,128,129,137,141,143,151,157,158,159,168,173,175,176,180,185,189,198,199,203,205,206,208,212,223,229,231,235,238,243,246]),
    (triples, 0xfa5124a243fd9e95ca608219a7355e302208200802000087000000000001229,
     [29,49,76,78,100,104,127,131,132,137,139,141,143,147,151,157,158,168,173,175,176,179,180,185,189,196,202,205,214,215,216,219,220,223,226,228,229,231,234,235,238,241,243,244,246])]
for collection,c,extra in witnesses:
    assert c in collection
    assert len(set(extra)) == len(extra) == 45
    covered = c
    for j in extra:
        assert not N[j] & c
        covered |= N[j]
    assert covered == ALL
print('PASS: 12096 patterns; 996 pairs; 2700 triples, same side; no triangles.')
print('PASS: 41 exact integer dual certificates; sharp minima 55 and 60.')
