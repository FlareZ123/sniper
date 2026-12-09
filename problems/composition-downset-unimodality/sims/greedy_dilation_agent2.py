"""Exact replay of greedy interval expansion and dilation-ray results."""
from itertools import product, combinations
from random import Random
from large_maximum_agent2 import rank, check_unimodal


def conv_interval(f, lo, hi):
    if lo > hi:
        return []
    d = [0] * (len(f) + hi + 1)
    for i, u in enumerate(f):
        d[i + lo] += u
        d[i + hi + 1] -= u
    cur, out = 0, []
    for u in d[:-1]:
        cur += u
        out.append(cur)
    return out


def class_sum(w):
    N, l = sum(w), len(w)
    out = [1] + [0] * N
    center2 = N + l - 1
    for k in range(1, l + 1):
        for I in combinations(range(l), k):
            previous = -1
            F = [1]
            c2 = 0
            for i in I:
                b = max(w[previous + 1:i], default=0)
                if b >= w[i]:
                    F = []
                    break
                F = conv_interval(F, b + 1, w[i])
                c2 += b + 1 + w[i]
                previous = i
            if F:
                assert c2 <= N + k
                if k == l - 1 and I[-1] == l - 1:
                    assert c2 == center2
                for n, u in enumerate(F):
                    out[n] += u
    return out


def exact_tail(w, f):
    N, l = sum(w), len(w)
    c2 = N + l - 1
    p = c2 // 2
    assert all(f[n] <= f[n - 1] for n in range(p + 1, N + 1))
    assert all(f[n] >= (f[c2 - n] if c2 - n <= N else 0)
               for n in range(p + 1))
    assert f.index(max(f)) <= p


def main():
    exact, scaled, dominant, near = 0, 0, 0, 0
    for l in range(1, 8):
        for w in product(range(1, 5), repeat=l):
            f = rank(w)
            assert class_sum(w) == f
            exact_tail(w, f)
            exact += 1
    for l in range(3, 6):
        for w in product(range(1, 5), repeat=l):
            if 2 * max(w) >= sum(w):
                for t in (1, 3):
                    check_unimodal(rank(tuple(t * a for a in w)))
                    dominant += 1
                continue
            t = 50
            v = tuple(t * a for a in w)
            f = rank(v)
            p = check_unimodal(f)
            assert p == (sum(v) + l - 1) // 2, (w, t, p)
            scaled += 1
    rng = Random(20261202)
    random_scaled = 0
    for _ in range(1000):
        l = rng.randint(3, 12)
        w = tuple(rng.randint(1, 10) for _ in range(l))
        if 2 * max(w) >= sum(w):
            continue
        # All positive slopes, bounded perturbations, strict polygon for large t.
        t = 30
        v = tuple(t * a + rng.randint(-2, 2) for a in w)
        if 2 * max(v) >= sum(v):
            continue
        f = rank(v)
        exact_tail(v, f)
        p = check_unimodal(f)
        target = (sum(v) + l - 1) // 2
        if p != target:
            near += 1  # Finite scale is a diagnostic, not a proved cutoff.
        random_scaled += 1
    print('exact expansions/tails', exact, 'scaled exact modes', scaled,
          'dominant cases', dominant, 'random affine hosts', random_scaled,
          'finite-scale earlier modes', near, 'PASS')


if __name__ == '__main__':
    main()
