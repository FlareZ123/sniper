"""Literal finite tables for the one-active-good tagged contraction lemma.

These are actual-position complement profiles.  The distinguished binary
zero position is always selected and never toggled, so it changes the common
Fourier normalization but not any table checked here.  General scalar
monomials are recorded as the four marked shift exponents, without reducing
them to a special tuple of projection values.
"""

E = (4, 5, 8, 12)
U = tuple(g for g in range(4, 16) if g not in E)


def hit(w, g):
    return (w & g).bit_count() % 2


def profile(base_Q, start, d):
    Q = set(base_Q) ^ {g for g in U if hit(start, g)}
    assert len(Q) + sum(d) == 3
    maximum = []
    for w in range(16):
        q = Q ^ {g for g in U if hit(w, g)}
        z = tuple(1-a if hit(w, g) else a for g, a in zip(E, d))
        gap = len(q) + sum(z) - 3
        assert gap >= 0, (base_Q, start, d, w, gap)
        if gap == 0:
            assert len(q) >= 3
            if len(q) == 3:
                maximum.append((start ^ w, tuple(sorted(q)), z))
    return maximum


def check():
    zero = (0, 0, 0, 0)
    saturation = profile((6, 7, 10), 0, zero)
    assert [(w, z) for w, _, z in saturation] == [(0, zero), (2, zero)]
    assert all(not hit(w, g) for w, _, _ in saturation for g in E)

    # Each transfer coefficient is normalized by this actual zero-shift row.
    for Q in ((9, 10, 11), (13, 14, 15), (6, 9, 15), (7, 10, 13)):
        assert profile(Q, 0, zero) == [(0, Q, zero)]

    transfers = (
        ((9, 10, 11), (-1, 0, 0, 1),
         [(0, (-1, 0, 0, 1)), (8, (-1, 0, 1, 0))]),
        ((9, 10, 11), (-1, 1, 0, 0), [(0, (-1, 1, 0, 0))]),
        ((9, 10, 11), (0, -1, 1, 0),
         [(0, (0, -1, 1, 0)), (8, (0, -1, 0, 1))]),
        ((6, 9, 15), (0, 1, -1, 0), [(0, (0, 1, -1, 0))]),
        ((7, 10, 13), (0, 1, 0, -1), [(0, (0, 1, 0, -1))]),
    )
    for Q, d, wanted in transfers:
        actual = profile(Q, 0, d)
        assert [(w, z) for w, _, z in actual] == wanted
        for _, q, _ in actual:
            assert profile(q, 0, zero) == [(0, q, zero)]

    terminal = (
        (0, (0, 1, -1, 0), [(0, (0, 1, -1, 0))]),
        (0, (1, 0, -1, 0),
         [(0, (1, 0, -1, 0)), (5, (0, 0, -1, 1)),
          (7, (0, 0, -1, 1))]),
        (5, (0, 1, -1, 0),
         [(5, (0, 1, -1, 0)), (7, (0, 1, -1, 0))]),
    )
    for start, d, wanted in terminal:
        actual = profile((6, 7, 9), start, d)
        assert [(w, z) for w, _, z in actual] == wanted
        # Only type 8 needs a positive mass; all other shifts are 0 or 1.
        assert all(z[2] == -1 and all(z[j] in (0, 1) for j in (0, 1, 3))
                   for _, _, z in actual)
    print("PASS: saturation, five transfers, four baselines, general-scalar terminal")


if __name__ == "__main__":
    check()
