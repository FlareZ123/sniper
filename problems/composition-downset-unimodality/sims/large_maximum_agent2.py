"""Exact replay of the dominant-maximum composition-ideal theorem."""
from fractions import Fraction
import random


def rank(w):
    """Independent greedy first-letter recurrence; interval convolution by differences."""
    w = tuple(w)
    t = [[1] for _ in range(len(w) + 1)]
    wt = 0
    for i in range(len(w) - 1, -1, -1):
        wt += w[i]
        d = [0] * (wt + 2)
        d[0] = 1
        d[1] = -1
        lo = 0
        for j in range(i, len(w)):
            hi = w[j]
            if hi <= lo:
                continue
            for s, c in enumerate(t[j + 1]):
                d[s + lo + 1] += c
                d[s + hi + 1] -= c
            lo = hi
        cur = 0
        out = []
        for c in d[:-1]:
            cur += c
            out.append(cur)
        t[i] = out
    return t[0]


def comps(n):
    if n == 0:
        yield ()
    else:
        for a in range(1, n + 1):
            for v in comps(n - a):
                yield (a,) + v


def blocks(n, count):
    if count == 1:
        for w in comps(n):
            yield (w,)
    else:
        for i in range(n + 1):
            for w in comps(i):
                for rest in blocks(n - i, count - 1):
                    yield (w,) + rest


def host(L, m):
    return tuple(a for i, block in enumerate(L) for a in ((m,) if i else ()) + block)


def mode(f):
    return f.index(max(f))


def check_unimodal(f):
    p = mode(f)
    assert all(f[i] <= f[i + 1] for i in range(p))
    assert all(f[i] >= f[i + 1] for i in range(p, len(f) - 1))
    return p


def root(L, m):
    k = len(L) - 1
    hs = [rank(v) for v in L]
    return Fraction(k * (m + 2) + 1, 2) + sum(
        Fraction(2 * sum(i * c for i, c in enumerate(h)) - 1, 2 * sum(h)) for h in hs
    )


def ceil(x):
    return -((-x.numerator) // x.denominator)


def conv(a, b):
    z = [0] * (len(a) + len(b) - 1)
    for i, u in enumerate(a):
        for j, v in enumerate(b):
            z[i + j] += u * v
    return z


def at(f, i):
    return f[i] if 0 <= i < len(f) else 0


def central_k2(L):
    h = [rank(w) for w in L]
    p = conv(conv(h[0], h[1]), h[2])
    r = [conv(h[i], h[j]) for i in range(3) for j in range(i + 1, 3)]
    for n in range(len(p) + 1):
        assert 2 * at(p, n) - 4 * at(p, n - 1) <= sum(at(z, n) - at(z, n - 1) for z in r)


def main():
    exact = [0, 0, 0]
    for k in (1, 2):
        for W in range(8):
            for L in blocks(W, k + 1):
                r = max((x for w in L for x in w), default=0)
                base = max(r + 1, W + (k == 2))
                if k == 2:
                    central_k2(L)
                for m in {base, base + 1, 2 * base + 1}:
                    f = rank(host(L, m))
                    check_unimodal(f)
                    exact[k] += 1
    rng = random.Random(20261202)
    large = [0] * 8
    exact3 = 0
    mode_checks = 0
    near = 0
    for _ in range(900):
        k = rng.randrange(3, 8)
        L = tuple(tuple(rng.randrange(1, 7) for _ in range(rng.randrange(4))) for _ in range(k + 1))
        W = sum(map(sum, L))
        m = 5 * W + 50 + rng.randrange(2)
        f = rank(host(L, m))
        p = check_unimodal(f)
        large[k] += 1
        a = root(L, m)
        if k == 3:
            assert p == ceil(a) - 1, (L, m, p, a)
            exact3 += 1
        else:
            assert abs(Fraction(p) - a) <= 2, (L, m, p, a)
            if p == ceil(a) - 1 or (a.denominator == 1 and p == a):
                mode_checks += 1
            else:
                near += 1
    prefix = 0
    for _ in range(1500):
        w = tuple(rng.randrange(1, 31) for _ in range(rng.randrange(1, 14)))
        f = rank(w)
        assert all(f[n] >= f[n - 1] for n in range(1, max(w) + 1))
        prefix += 1
    print('explicit k=1,2', exact[1:], 'large profiles k=3..7', large[3:],
          'exact k=3 modes', exact3, 'k>=4 rounding agreement', mode_checks,
          'finite-m near cases', near, 'prefix injection', prefix, 'PASS')


if __name__ == '__main__':
    main()
