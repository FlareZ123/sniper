"""Exact finite arithmetic for the six-representative/two-face deletion lemma.

No graph search, floating-point arithmetic, or solver. All sizes are <= 2^6.
Each opposite-row equality is one cylinder (or empty). A non-switch-fixing
cylinder has a nonzero required representative pattern. We may enlarge an
empty equality to any such cylinder. Condition independently on its complement
in each of the two groups. We use weights b^(q-popcount(x)), b in {1,2}.
"""
from functools import lru_cache
from fractions import Fraction
from itertools import product


def subsets(a):
    s = a
    while True:
        yield s
        if s == 0:
            return
        s = (s - 1) & a


def cylinders(a):
    # Permute the a visible bits so the required ones are the first w bits.
    # Flip the switch coordinate if necessary, so a fixed switch is 0.
    for w in range(a + 1):
        p = (1 << w) - 1
        yield p, True
        if w:
            yield p, False


@lru_cache(None)
def group(q, a, p, active, b):
    A = (1 << a) - 1
    dom = [(x, s, b**(q - x.bit_count()))
           for x in range(1 << q) for s in (0, 1)
           if not (x & A == p and (not active or s == 0))]
    total = sum(w for x, s, w in dom)
    zero = sum(w for x, s, w in dom if x == 0)
    caps = []
    for B in range(1 << q):
        cap = 0
        for pp in subsets(B):
            v = [sum(w for x, s, w in dom if x & B == pp and s == t)
                 for t in (0, 1)]
            cap = max(cap, *v)
            if pp:
                cap = max(cap, sum(v))
        caps.append(cap)
    return total, zero, tuple(caps)


def bound(h, q1, a1, p1, ac1, q2, a2, p2, ac2, b1, b2):
    m = q1 + q2
    M = (1 << m) - 1
    mask1 = (1 << q1) - 1
    A = (1 << a1) - 1 | (((1 << a2) - 1) << q1)
    t1, z1, C1 = group(q1, a1, p1, ac1, b1)
    t2, z2, C2 = group(q2, a2, p2, ac2, b2)
    C = [C1[B & mask1] * C2[B >> q1] for B in range(1 << m)]
    # First m rows omit the representative carrying their own old label.
    # Each optional omission is a bit of A and may be used on at most one row.
    dp = {0: 0}
    for j in range(h):
        own = 1 << j if j < m else 0
        nxt = {}
        for used, score in dp.items():
            for E in subsets(A & ~(own | used)):
                nn = used | E
                val = score + C[M & ~(own | E)]
                nxt[nn] = max(nxt.get(nn, -1), val)
        dp = nxt
    return max(dp.values()) + z1*z2, t1*t2


def certify(h=13, m=6):
    worst = Fraction(0)
    total = 0
    for q1 in range(m//2 + 1):
        q2 = m - q1
        for a1 in range(q1 + 1):
            for a2 in range(q2 + 1):
                for (p1, ac1), (p2, ac2) in product(cylinders(a1), cylinders(a2)):
                    total += 1
                    case = q1, a1, p1, ac1, q2, a2, p2, ac2
                    options = [Fraction(*bound(h, *case, b1, b2))
                               for b1, b2 in product((1, 2), repeat=2)]
                    best = min(options)
                    assert best < 1, (case, best)
                    worst = max(worst, best)
    assert (total, worst) == (674, Fraction(76, 81))
    print(f"two faces: {total} symmetry classes; worst best union bound {worst} < 1")


if __name__ == '__main__':
    certify()
    # r>=3 biased union bound. The numerator includes the zero-representative event.
    for k, r, m in [(17, 3, 5), (17, 4, 4)]:
        n = (k+r-4)*2**m + m*2**(m-1) + 4*3**m + 2**(m+r)
        d = 3**m*2**r
        assert n < d
        print(f"{r} faces: {n}/{d} < 1")
