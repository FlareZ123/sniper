from collections import Counter
from itertools import product


def check(d, J, S, b, c):
    """Full semidirect-product conjugacy enumeration, not the affine formula."""
    A = range(1 << d)
    P = list(product(A, range(2)))
    H = list(product(P, range(2)))
    identity = ((0, 0), 0)

    def mul(p, q):
        v, e = p
        w, f = q
        return (v ^ (J(w) if e else w) ^ (b if e and f else 0), e ^ f)

    def sigma(p):
        v, e = p
        return (S(v) ^ (c if e else 0), e)

    def ext(p, q):
        h, e = p
        k, f = q
        return (mul(h, sigma(k) if e else k), e ^ f)

    assert all(sigma(sigma(p)) == p for p in P)
    assert all(sigma(mul(p, q)) == mul(sigma(p), sigma(q)) for p in P for q in P)
    inv = {}
    for g in H:
        (v, e), f = g
        h = ((J(v ^ b) if e else v), e)
        ginv = (sigma(h) if f else h, f)
        assert ext(g, ginv) == ext(ginv, g) == identity
        inv[g] = ginv
    fixed = sum(sigma(p) == p for p in P)
    outside = {g for g in H if g[1] and ext(g, g) == identity}
    unseen = outside.copy()
    sizes = Counter()
    while unseen:
        x = min(unseen)
        orbit = {ext(ext(g, x), inv[g]) for g in H}
        assert orbit <= unseen
        unseen -= orbit
        sizes[len(orbit)] += 1
    classes = sum(sizes.values())
    assert 4 * (classes - 1) <= fixed * fixed
    return len(P), fixed, classes, dict(sorted(sizes.items()))


def jordan(r, v):
    for i in range(r):
        v ^= ((v >> (2 * i + 1)) & 1) << (2 * i)
    return v


if __name__ == '__main__':
    for r in (1, 2, 3):
        J = lambda v: jordan(r, v)
        original = check(2*r, J, J, 0, 0)
        improved = check(2*r+1, J, J, 1 << (2*r), 1 << (2*r))
        assert original[1:3] == (2**(r+1), 2**(2*r-1)+2**(r-1)+1)
        assert improved[1:3] == (2**(r+1), 2**(2*r)+1)
        print('split inner', r, original)
        print('nonsplit outer', r, improved)
