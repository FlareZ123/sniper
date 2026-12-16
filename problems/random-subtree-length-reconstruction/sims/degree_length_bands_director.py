"""Exact degree-length band inversion on labelled subsets of planted paths."""
import itertools
import random
from collections import Counter, defaultdict


def clean(p):
    return {k: v for k, v in p.items() if v}


def add(p, q, scale=1):
    r = Counter(p)
    for k, v in q.items():
        r[k] += scale*v
    return clean(r)


def mul(p, q):
    r = Counter()
    for (a, b), c in p.items():
        for (u, v), w in q.items():
            r[a+u, b+v] += c*w
    return clean(r)


def shift(p, k):
    return {(i, j+k): v for (i, j), v in p.items()}


def factor(rad):
    p = Counter()
    for mask in range(1 << len(rad)):
        selected = [a for i, a in enumerate(rad) if mask >> i & 1]
        p[len(selected), max(selected, default=0)] += 1
    return dict(p)


def direct(types, sites, d):
    items = [(i, s) for i, ss in enumerate(sites) for s in ss]
    labels = [(j, s, a) for j, (i, s) in enumerate(items) for a in types[i]]
    R, H = Counter(), Counter()
    for mask in range(1 << len(labels)):
        vals, pos = {}, []
        for k, (j, s, a) in enumerate(labels):
            if mask >> k & 1:
                vals[j] = max(vals.get(j, 0), a)
                pos.append(s)
        n, total = len(pos), sum(vals.values())
        R[n, total] += 1
        if n:
            H[n, total+max(pos)] += 1
            H[n, total+d-min(pos)] += 1
    return dict(R), dict(H)


def invert(types, sites, d, expect=True):
    counts = tuple(map(len, sites))
    weights = [len(rad) for rad in types]
    lens = [max(rad) for rad in types]
    factors = list(map(factor, types))
    zero = (0,)*len(types)
    R, H = direct(types, sites, d)
    D = add(add(shift(R, d), shift(R, d)), {(0, 0): 2}, -1)
    D = add(D, H, -1)
    products, groups = {}, defaultdict(list)
    for m in itertools.product(*(range(c+1) for c in counts)):
        w = sum(a*b for a, b in zip(m, weights))
        L = sum(a*b for a, b in zip(m, lens))
        P = {(0, 0): 1}
        for i, k in enumerate(m):
            for _ in range(k):
                P = mul(P, factors[i])
        products[m] = P
        groups[w].append((L, m))
    assert products[counts] == R
    C = {}
    for w in sorted(groups, reverse=True):
        candidates = sorted(groups[w])
        assert all(b-a > d for (a, _), (b, _) in zip(candidates, candidates[1:]))
        high = {exp: v for (deg, exp), v in D.items() if deg == w}
        for L, m in candidates:
            cm = {e-L: v for e, v in high.items() if L <= e <= L+d}
            if cm:
                C[m] = cm
                D = add(D, mul(products[m], {(0, e): v for e, v in cm.items()}), -1)
        assert not any(deg == w for deg, exp in D)
    assert not D
    # Compare exact signed endpoint atoms from direct positions.
    expected = defaultdict(Counter)
    xs = sorted({0, d, *[s for ss in sites for s in ss],
                 *[d-s for ss in sites for s in ss]})
    for a, b in zip(xs, xs[1:]):
        if a == b:
            continue
        pos = (a+b)/2
        for vec in (tuple(sum(s < pos for s in ss) for ss in sites),
                    tuple(sum(d-s < pos for s in ss) for ss in sites)):
            expected[vec][b] += 1
            expected[vec][a] -= 1
    assert C == {m: clean(cm) for m, cm in expected.items() if clean(cm)}
    # Recover unordered products as an interval step function.
    breaks = sorted({0, d/2, *[e for cm in C.values() for e in cm if 0 < e < d/2]})
    prev = [zero, zero]
    left = [[] for _ in types]
    right = [[] for _ in types]
    for a, b in zip(breaks, breaks[1:]):
        x = (a+b)/2
        pair = []
        for m, cm in C.items():
            n = -sum(v for e, v in cm.items() if e < x)
            assert n >= 0
            pair += [m]*n
        assert len(pair) == 2
        if any(min(u, v) > 0 for u, v in zip(*pair)):
            assert not expect
            return False
        perms = set(itertools.permutations(pair))
        good = [p for p in perms if all(all(u <= v for u, v in zip(old, new))
                                        for old, new in zip(prev, p))]
        assert good and (prev == [zero, zero] or len(good) == 1)
        new = list(sorted(good)[0])
        for i in range(len(types)):
            left[i] += [a]*(new[0][i]-prev[0][i])
            right[i] += [d-a]*(new[1][i]-prev[1][i])
        prev = new
    recovered = [sorted(left[i]+right[i]+[d/2]*(counts[i]-len(left[i])-len(right[i])))
                 for i in range(len(types))]
    assert (recovered == [sorted(ss) for ss in sites] or
            recovered == [sorted(d-s for s in ss) for ss in sites])
    return True


def main():
    assert invert([(1,20,20),(1,40,40),(1,80,80),(1,160,160)],
                  [[1],[3],[6],[9]], 10)
    rng = random.Random(20261203)
    for i in range(30):
        d = rng.randrange(6,15)
        types = [(1,20*4**j,20*4**j) if j%2 == 0 else (20*4**j,20*4**j)
                 for j in range(3)]
        if i%2 == 0:
            types.append((0,))
        sites = []
        for rad in types:
            c, half = rng.randrange(1,3), rng.randrange(2)
            vals = [rng.randrange(d//2+1) for _ in range(c)]
            sites.append(vals if half == 0 else [d-v for v in vals])
        assert invert(types, sites, d)
    assert not invert([(20,20)], [[1,8]], 10, expect=False)
    print("Strict example + 30 exact cases PASS; split repeated factor detected")


if __name__ == "__main__":
    main()
