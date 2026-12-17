"""Literal signed-plane projections and exact finite reduced-property bounds.
No external dependencies. The graph localization proofs are analytic.
"""
from fractions import Fraction
from itertools import product
from math import comb, isqrt, ceil


def plane_choices(code):
    return [x for x in range(4) if all(
        (code >> (2*m + ((x & mask).bit_count() & 1))) & 1
        for m, mask in enumerate((1, 2, 3)))]


def doubled(code):
    return sum(((code >> (2*m)) & 3) == 3 for m in range(3))


def K(h):
    return 2 ** (2*h//3)


def check_local():
    count = 0
    for c in range(64):
        h = doubled(c)
        n = len(plane_choices(c))
        assert n <= 2**max(0, h-1)
        assert n <= K(h)
        count += 1
    for cs in product(range(64), repeat=2):
        n = len(list(product(*(plane_choices(c) for c in cs))))
        assert n <= K(sum(map(doubled, cs)))
        count += 1
    # Exact maximum for every budget across up to 100 planes (all 64 codes
    # compressed to their exact local maximum for each doubled-mask count).
    vals = [max(len(plane_choices(c)) for c in range(64) if doubled(c)==h)
            for h in range(4)]
    assert vals == [1, 1, 2, 4]
    dp = [1]
    for r in range(1, 101):
        nxt = [0]*(3*r+1)
        for h, n in enumerate(dp):
            for j, v in enumerate(vals):
                nxt[h+j] = max(nxt[h+j], n*v)
        assert nxt == [K(h) for h in range(3*r+1)]
        dp = nxt
    return count


def finite_bound(M, a):
    """Maximized exact A82 bound; no regularity constants assumed."""
    assert M >= 4 and 1 <= a < M
    rmax = (M-1).bit_length()-1
    best = 0
    for u in range(2, isqrt(M)+1):
        B = Fraction(4*a*(u-1), u+2)
        C = max(M-a, Fraction(M+u*u, 2))
        branch = max((r+1)*M-comb(r+1, 2)*(u*u-1)
                     for r in range(1, rmax+1))
        best = max(best, ceil(max(M+B, min(2*M+B-C, branch))))
    return best


def parameters(t, ell, exceptional):
    q, N = 6*t, 16**t
    s, m = 2*q-2+ell, ell+2
    eA = m+exceptional
    eB = max(s, s-q+K(m))+exceptional
    aA, aB = N//2-1-eA, N//2-1-s-exceptional
    MA, MB = N-eA, N-eB
    assert s+exceptional < N//4-1
    assert m+1 < q and 2*q-3 > m
    assert 2*m+exceptional < N//2
    assert N-eB > 2 and s+1 < N//2-2
    assert 1 <= aA < MA and 1 <= aB < MB
    return s, MA, aA, MB, aB


def main():
    n = check_local()
    count = 0
    for t in range(2, 101):
        for ell in range(3*t-2):
            for e in (0, 1):
                parameters(t, ell, e)
                count += 1
    for t in range(2, 5):
        for ell in (0, 3*t-3):
            for e in (0, 1):
                s, MA, aA, MB, aB = parameters(t, ell, e)
                A, B = finite_bound(MA, aA), finite_bound(MB, aB)
                print(f't={t} ell={ell} exception={e}: A>={A} B>={B} total>={A+B+s}')
    assert finite_bound(253, 124) == 686
    assert finite_bound(233, 104) == 603
    assert finite_bound(250, 121) == 674
    assert finite_bound(230, 101) == 590
    print(f'PASS {n} literal local/two-plane codes, 100-plane exact budget DP, {count} parameter instances')


if __name__ == '__main__':
    main()
