"""Finite induction bases for the three-extra-bit binary Franel theorem.

All computations use integer modular arithmetic. The unbounded m tails
follow from the exact normalized-square recurrence in the manuscript;
no claim of unbounded q is made from the optional regression.
"""
from math import comb


def row(n):
    c = 1
    for k in range(n + 1):
        yield c
        if k < n:
            c, rem = divmod(c * (n - k), k + 1)
            assert rem == 0


def g(u, m, s):
    """u*(u^(2^m)-1)/2^m modulo 2^s, without huge powers."""
    h = 1 << m
    mod = 1 << (m + s)
    delta = (pow(u, h + 1, mod) - u) % mod
    assert delta % h == 0
    return delta // h


def moment(t, m, j, s):
    N = 1 << t
    mod = 1 << s
    return sum(g((-1)**k * b, m, s) * pow(2*k+1-N, j, mod)
               for k, b in enumerate(row(N-1))) % mod


def franel_delta(q, m):
    return sum(g(b, m, 3*q) for b in row((1 << q)-1)) % (1 << (3*q))


def main():
    weak = 0
    for t in (3, 4):
        for m in range(1, 2*t-2):
            for j in range(1, 1 << (2*t-4), 2):
                assert moment(t, m, j, 2*t) == 1 << (2*t-1), (t,m,j)
                weak += 1
    for m in range(1, 16):
        assert moment(8, m, 1, 18) == 1 << 15, m
    small = 0
    for q in range(4, 10):
        assert list(row((1 << q)-1)) == [comb((1 << q)-1, k) for k in range(1 << q)]
        for m in range(1, 3*q-2):
            target = ((3*(1+(1 << m))) % 8) << (3*q-3)
            assert franel_delta(q, m) == target, (q,m)
            small += 1
    extra = 0
    for q in range(10, 13):
        for m in (1, 2, 3, 4, 10, 3*q-3):
            target = ((3*(1+(1 << m))) % 8) << (3*q-3)
            assert franel_delta(q, m) == target, (q,m)
            extra += 1
    print(f'PASS: {weak} weak-moment bases, 15 high-moment bases, '
          f'{small} small-q full residue bases, {extra} larger-q regression cases')


if __name__ == '__main__':
    main()
