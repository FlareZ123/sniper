#!/usr/bin/env python3
"""Exact replay of Agent 63's cross-aware all-z two-fifths-ray exclusion.

Standard library only.  Companion cone_signed_separator63.py supplies simple
polynomial rational-function arithmetic.  The analytic matrix/folding proof
and inherited bounded-profile input are stated in the companion manuscript.
No graph enumeration, floating-point calculation, or numerical optimizer is
used by this certificate.
"""

from fractions import Fraction as Q
from cone_signed_separator63 import RF, shift


def scalar_certificate():
    z = RF((0, 1))
    X = 50 * z + 4
    a = 20 * z - 1
    b = a
    v0 = 8 * z
    d, e = 70 * z, 28 * z
    t, w, v, h = 1 / (2 * X), 1 / d, 1 / e, RF(1, 2)
    eta = 1 / (h * d + (1 - h) * e)
    Gi, Go = 1 / (1 - t - w), 1 / (1 - t - v)
    ci, co = 1 / (1 - 2 * w), 1 / (1 - 2 * v)
    c = 1 / (1 - w - v)
    L = Gi + X * ci + a * c
    D = (1 - t - w) * (w + t - 2 * t * eta / (1 + eta))
    U = (1 - 2 * t) * t / (1 + eta) + (w - t) ** 2
    row_sum = (1 - t - w) * (h + (1 - h) * w / (1 - t))
    A = row_sum - X * U
    ds = 1 / L - A
    s0 = D - U - A - 3 * ci / L ** 2
    s1 = s0 - (1 - 2 / X) * ds
    K = c ** 2 / ((Go + b * c + 2 * v0 * co) * L ** 2)
    H = a * (1 - 2 * b / X)
    s2 = s1 - K * H

    assert ((X - 4) * v0).same((a + 1) * (b + 1))
    assert H.same((20 * z - 1) * (5 * z + 3) / (25 * z + 2))
    B = 857500 * z ** 3 + 102025 * z ** 2 + 1990 * z - 76
    C = 88200 * z ** 3 + 1974 * z ** 2 - 351 * z - 4
    coefficients = (
        813075968,
        72384287744,
        -4463485925600,
        -425143041861232,
        2684211684820780,
        702009973326545800,
        12053909481337582375,
        -187487115022362890000,
        -7622277426850497293750,
        -55118571362021501250000,
        772631379637152984375000,
        16513190843746767187500000,
        112474711041082031250000000,
        279369192236203125000000000,
    )
    denominator = (4900 * z ** 2 * (20 * z - 1) * (25 * z + 2) ** 2
                   * (49 * z + 1) * (100 * z + 7) * C * B ** 2)
    assert (280 * ds - 81 * s2).same(RF(coefficients) / denominator)
    expected_shift = (
        409066809922939315078967085,
        5170309162712692132560779218,
        30154920389902169165346069009,
        107456354541896077416122427388,
        261028075105241931414055822905,
        456444543178278492672412900050,
        591110668954700910647111877375,
        574017528331578860179613760000,
        417982073585211230769975831250,
        225409305569554362953655000000,
        87505337638926359404546875000,
        23157006717760574892187500000,
        3744274210111722656250000000,
        279369192236203125000000000,
    )
    assert shift(coefficients, 1) == expected_shift
    assert all(x > 0 for x in expected_shift)
    assert all(x > 0 for x in shift((-76, 1990, 102025, 857500), 1))
    assert all(x > 0 for x in shift((-4, -351, 1974, 88200), 1))
    print("PASS: exact all-z scalar inequality 280*dstar - 81*s2 > 0")
    print("PASS: all denominator factors positive for z >= 1")


def cover_certificate():
    q = (1000, 906, 731, 541, 371, 236, 137, 71, 31, 10, 1)
    sizes = (1,) + tuple(3 * 2 ** (j - 1) for j in range(1, len(q)))
    assert len(q) == 11 and all(x > 0 for x in q)
    norm = sum(n * x * x for n, x in zip(sizes, q))
    total = sum(n * x for n, x in zip(sizes, q))
    adjacency = 2 * sum(sizes[j] * q[j - 1] * q[j]
                        for j in range(1, len(q)))
    energy = 3 * norm - adjacency
    assert (norm, total, adjacency, energy) == (
        19374694, 82732, 53054400, 5069682)
    mu = Q(81, 280)
    assert 0 < energy < mu * norm
    cutoff = mu * total * total / (mu * norm - energy)
    assert cutoff == Q(10266875736, 2774801)
    assert 50 * 73 + 4 <= cutoff < 50 * 74 + 4
    assert Q(energy) / (norm - Q(total * total, 50 * 74 + 4)) < mu
    # This one-sided threshold test is sufficient for every larger z: the
    # denominator increases strictly with X=50z+4 while energy is fixed.
    print("PASS: exact positive radius-10 cover trial excludes every z >= 74")
    print("Exact X cutoff:", cutoff)


def inherited_range_connection():
    # This is arithmetic bookkeeping, not a replay of the inherited census.
    assert 42 * 73 + 3 == 3069 < 5000
    # The inherited only-surviving X=248 cannot equal X=50z+4 at integer z.
    assert (248 - 4) % 50 != 0
    print("PASS: z <= 73 lies in inherited g <= 5000 range and misses X=248")


if __name__ == "__main__":
    scalar_certificate()
    cover_certificate()
    inherited_range_connection()
