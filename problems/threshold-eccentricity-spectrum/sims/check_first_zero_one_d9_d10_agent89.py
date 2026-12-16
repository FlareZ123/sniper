"""Exact endpoint arithmetic for D=9,10; no zero-run/graph enumeration."""

from fractions import Fraction


def endpoint_rows(D):
    rows = []
    for b in range(1, D - 2):
        for bp in range(b + 1, D - 2):
            for hp in range(b + 2, D - bp - 1):
                for h in range(max(hp + 1, bp + 2), D - b - 1):
                    den = (bp - b) * h * (hp - 1) - b * (bp + 1) * (h - hp)
                    if den <= 0:
                        continue
                    t = Fraction(2 * h * hp * (bp - b), den)
                    if t.denominator == 1 and t >= 5:
                        rows.append((b, h, bp, hp, int(t)))
    return rows


assert endpoint_rows(9) == [
    (1, 6, 2, 3, 12), (1, 5, 3, 3, 5), (1, 6, 3, 3, 6),
]
assert endpoint_rows(10) == [
    (1, 6, 2, 3, 12), (1, 7, 2, 3, 21),
    (1, 5, 3, 3, 5), (1, 6, 3, 3, 6), (1, 7, 3, 3, 7),
    (2, 6, 3, 4, 24), (2, 6, 4, 4, 6),
]

counts = {"interval": 0, "sign": 0, "noninteger": 0, "small_residual": 0,
          "negative_minimum": 0, "modulus": 0}
for D in (9, 10):
    for b, h, bp, hp, t in endpoint_rows(D):
        if max(b, bp) >= min(D - h, D - hp):
            counts["interval"] += 1
            continue
        denominator = t * (b + 1) - hp * (t - 2 - 4 * b)
        if denominator <= 0:
            counts["sign"] += 1
            continue
        W = 2 * D + 1
        required_T = Fraction(2 * b * hp * W**2 * (t + 2), denominator)
        if required_T.denominator != 1:
            assert (b, h, bp, hp, t) == (1, 5, 3, 3, 5)
            assert required_T == (Fraction(15162, 13) if D == 9 else Fraction(18522, 13))
            counts["noninteger"] += 1
            continue
        rhs = int(required_T) - (t + 2) * D * W
        q = lambda z: 8 * z**2 + t * (4 * z - 1)
        if D == 9:
            assert (b, h, bp, hp, t) == (1, 6, 2, 3, 12)
            assert D - b - h == 2  # d=f=1, with no remaining choice
            qs = (q(8), q(7), q(6))
            assert qs == (884, 716, 564) and rhs == 2660
            residual = rhs - sum(qs)
            assert residual == 496 and 0 < residual < min(qs)
            counts["small_residual"] += 1
        elif t == 6:
            assert (b, h, bp, hp) == (1, 6, 3, 3)
            assert rhs == 84 and q(h) == 426 and rhs < q(h)
            counts["negative_minimum"] += 1
        else:
            modulus = 4 if t == 12 else 8
            assert (t, rhs, modulus) in ((12, 3234, 4), (24, 6006, 8))
            # Every coefficient of q(z) is divisible by this modulus.
            assert 8 % modulus == (4 * t) % modulus == t % modulus == 0
            assert rhs % modulus != 0
            counts["modulus"] += 1

assert counts == {"interval": 3, "sign": 1, "noninteger": 2,
                  "small_residual": 1, "negative_minimum": 1, "modulus": 2}
print("FIRST_ZERO_ONE_D_NINE_ENDPOINT_TABLE_PASS", len(endpoint_rows(9)))
print("FIRST_ZERO_ONE_D_TEN_ENDPOINT_TABLE_PASS", len(endpoint_rows(10)))
print("FIRST_ZERO_ONE_D_NINE_TEN_ALL_EXCLUSIONS_PASS", counts)
