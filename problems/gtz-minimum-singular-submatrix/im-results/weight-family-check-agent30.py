"""Exact all-weight certificates for rational six-frames, no dependencies."""
from itertools import combinations
from math import gcd
from functools import reduce

TRIPLES = list(combinations(range(6), 3))


def det(M):
    """Integer Bareiss determinant, including zero pivots."""
    A = [list(r) for r in M]
    n = len(A)
    prev, sign = 1, 1
    for k in range(n - 1):
        pivot = next((i for i in range(k, n) if A[i][k]), None)
        if pivot is None:
            return 0
        if pivot != k:
            A[k], A[pivot] = A[pivot], A[k]
            sign = -sign
        p = A[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                value = p * A[i][j] - A[i][k] * A[k][j]
                q, r = divmod(value, prev)
                assert r == 0
                A[i][j] = q
        prev = p
    return sign * A[-1][-1]


def candidate_rays():
    J = TRIPLES[0]
    forms = [tuple(int(i == j) for i in range(6)) for j in range(6)]
    forms += [tuple(int(i in J) - int(i in K) for i in range(6))
              for K in TRIPLES if K != J]
    rays = set()
    count = 0
    for E in combinations(forms, 5):
        x = tuple((-1)**j * det([r[:j] + r[j+1:] for r in E])
                  for j in range(6))
        if min(x) < 0 < max(x) or not any(x):
            continue
        if max(x) <= 0:
            x = tuple(-v for v in x)
        g = reduce(gcd, x)
        rays.add(tuple(v // g for v in x))
        count += 1
    assert count == 35994 and len(rays) == 241
    return sorted(rays)


def psd(M):
    for k in range(1, 4):
        for I in combinations(range(3), k):
            if det([[M[i][j] for j in I] for i in I]) < 0:
                return False
    return True


def cov(W, a):
    return [[sum(t*v[i]*v[j] for t,v in zip(a,W))
             for j in range(3)] for i in range(3)]


def difference(W, J, r):
    a = [sum(r)*int(i in J) - r[i] for i in range(6)]
    return cov(W, a)


def certify(W, rays):
    """Return maximal certifying family; empty is NOT a GTZ counterexample.

    W is any integer 6 x 3 array; rational inputs may first be multiplied by
    a common positive denominator, an invariant transformation.
    """
    fails = []
    for J in TRIPLES:
        perm = tuple(J) + tuple(i for i in range(6) if i not in J)
        bad = set()
        for r in rays:
            a = [0]*6
            for i,j in enumerate(perm):
                a[j] = r[i]
            if not psd(difference(W, J, a)):
                s = sum(a[i] for i in J)
                bad.add(sum(1 << k for k,K in enumerate(TRIPLES)
                            if sum(a[i] for i in K) > s))
        fails.append(bad)
    F = (1 << len(TRIPLES)) - 1
    while True:
        rem = sum(1 << j for j,bad in enumerate(fails)
                  if (F >> j) & 1 and any(not (F & m) for m in bad))
        if rem == 0:
            return [J for j,J in enumerate(TRIPLES) if (F >> j) & 1]
        F &= ~rem


def main():
    rays = candidate_rays()
    print('universal rays:',len(rays),flush=True)
    # Rational golden-ratio approximation in reference basis coordinates.
    W = [(100,0,0),(0,100,0),(0,0,100),(-100,62,62),
         (62,-100,62),(62,62,-100)]
    F = certify(W, rays)
    print('icosahedral approximation family:',F)
    assert len(F) == 10
    # Failure of the max-weight-family sufficient method; NOT a GTZ failure.
    W = [(231,-789,569),(372,-772,-515),(374,-926,-49),
         (-588,606,536),(54,922,383),(-642,275,-716)]
    assert not certify(W, rays)
    print('exact empty-family limitation confirmed')
    # Exact limitation of max volume plus one exchange.
    W = [(100,0,0),(0,100,0),(0,0,100),(85,85,85),
         (90,90,-27),(85,85,85)]
    J0 = TRIPLES[0]
    d0 = abs(det([W[j] for j in J0]))
    assert all(abs(det([W[j] for j in J])) <= d0 for J in TRIPLES)
    good = [J for J in TRIPLES if psd(difference(W,J,[1]*6))]
    assert good and all(len(set(J)&set(J0)) <= 1 for J in good)
    print('max-volume plus single exchange fails, actual good triples:',good)

if __name__ == '__main__':
    main()
