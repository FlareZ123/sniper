"""Exact minimum common matched support for shifted reflection rims."""
import math
import collections
import sys


def orders(n, s):
    R = [0] + [v for k in range(2, n, 2) for v in (k, n-k)]
    return R, [(x+s) % n for x in R]


def min_fraction(n, s):
    for k in range(1, (n-1)//2+1):
        j = (2*(s-1)*k+n-1)//n
        if j*n <= 2*(s+1)*k:
            assert j >= 1 and math.gcd(j, k) == 1
            return k, j
    raise AssertionError((n, s))


def construct(n, s):
    k, j = min_fraction(n, s)
    if j % 2:
        c = int(j*n < 2*s*k)
        y = [0] + [2*(i*j*n//(2*k))+1 for i in range(1, k)]
        z = [(c+y[i]) % n for i in range(k)]
        w = [(c+(1-2*c if i == 0 else -y[i])) % n for i in range(k)]
    else:
        l = j//2
        c = int(l*n < s*k)
        grid = [i*n//k for i in range(k)]
        forbidden = {x for y in grid for x in (y, (y-1) % n)}
        t = next(x for x in range(n) if (c-2*x) % n not in forbidden)
        z = [2*((t+(i*l*n//k)) % n) % n for i in range(k)]
        w = [(2*c-x) % n for x in z]
    W = [x for ab in zip(z, w) for x in ab]
    assert len(set(W)) == 2*k, (n, s, k, j, W)
    for i in range(k):
        u, v, u2 = z[i], w[i], z[(i+1) % k]
        assert (u+v) % n in (0, 2) or {u, v} == {0, 1}
        assert (v+u2) % n in (2*s % n, (2*s+2) % n) or {v, u2} == {s, s+1}
    return W, k, j


if __name__ == "__main__":
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 1001
    cnt = collections.Counter()
    for n in range(5, N+1, 2):
        R, _ = orders(n, 0)
        E = {frozenset((u, v)) for u, v in zip(R, R[1:]+R[:1])}
        for s in range(2, (n-1)//2+1):
            W, k, j = construct(n, s)
            for i in range(k):
                x, y, z = W[2*i], W[2*i+1], W[(2*i+2) % (2*k)]
                assert frozenset((x, y)) in E
                assert frozenset(((y-s) % n, (z-s) % n)) in E
            cnt[j % 2] += 1
    print("literal PASS", dict(cnt))
