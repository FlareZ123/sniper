"""Independent exact replay of the shifted-forest certificate.

This checker deliberately does not import verify_shift23.py. It verifies the
four compressed data files, the complete 100-band cover, every integer fiber
using independent Fraction extrema, the variance-budget margin, and the exact
logarithmic comparison used by the one-sided analytic kernel.
"""
from fractions import Fraction as Q
from math import comb
from pathlib import Path
import gzip
import hashlib
import json

HERE = Path(__file__).resolve().parent
SCALE = 10**11
BANDS = [
    (Q(1, 5), Q(3, 10), Q(8, 5)),
    (Q(3, 10), Q(3, 5), Q(17, 10)),
    (Q(3, 5), Q(13, 20), Q(19, 10)),
    (Q(13, 20), Q(3, 4), Q(39, 20)),
    (Q(3, 4), Q(4, 3), Q(2)),
]
FILES = [
    (2, 6, "5376bf0e431f211251b73259544fa6413c35678174db724fc5fb75e17b72dbf2"),
    (7, 11, "066a04de94444ad982f6ca5c807659a41e4ebe33b4d1282c00c28b235508a80e"),
    (12, 16, "e9e064933f7f36a3d12d7e400d4160a4602fa73edd0c759522bd8f8f6e010109"),
    (17, 21, "5c1aef39cbaa5647165b9f24698d561d3c44e067f21aef4eec518eb530f3347c"),
]


def require(condition, detail):
    if not condition:
        raise AssertionError(detail)


def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def read_rows():
    rows = []
    for first, last, expected_sha in FILES:
        blob = (HERE / f"certs_{first}_{last}.json.gz").read_bytes()
        require(hashlib.sha256(blob).hexdigest() == expected_sha, ("sha256", first))
        part = json.loads(gzip.decompress(blob))
        require(all(first <= row[0] <= last for row in part), ("rank range", first))
        rows.extend(part)
    return rows


def unpack(row):
    require(len(row) == 11 and all(type(x) is int for x in row), "row shape")
    j, ln, ld, hn, hd, gn, gd, wn, an, bn, cn = row
    require(min(ln, ld, hn, hd, gn, gd) > 0, ("positive endpoints", j, row))
    return (
        j, Q(ln, ld), Q(hn, hd), Q(gn, gd),
        Q(wn, SCALE), Q(an, SCALE), Q(bn, SCALE), Q(cn, SCALE),
    )


def check_fiber_box(row):
    j, lo, hi, gamma, weight, aa, bb, cc = unpack(row)
    require(2 <= j <= 21 and 0 < lo < hi and 0 <= weight <= 1 and cc >= 0,
            ("box bounds", j, lo, hi))
    margin = aa - cc * gamma * hi * (j - 1) * (1 + hi) / (2 + hi)
    require(margin > 0, ("variance margin", j, lo, hi, margin))

    for k in range(7 * j - 3):
        delta = (Q(choose(k, j)) - weight * choose(k, j - 1)
                 - (1 - weight) * choose(k, j + 1))

        def h(r):
            return r**j / (1 + r)**k

        # The minimum of delta*h is at an endpoint when delta>=0; when
        # delta<0 it is at the maximum of h, whose only interior critical
        # point (if k>j) is r=j/(k-j).
        lhs_candidates = [delta * h(lo), delta * h(hi)]
        if delta < 0 and k > j:
            peak = Q(j, k - j)
            if lo < peak < hi:
                lhs_candidates.append(delta * h(peak))
        lhs_min = min(lhs_candidates)

        def x(r):
            return (k - j + 1) * r - (j - 1)

        xl, xu = x(lo), x(hi)
        rhs_candidates = [aa + bb * xl - cc * xl * xl,
                          aa + bb * xu - cc * xu * xu]
        # Q(x)=A+Bx-Cx^2 is concave, so its maximum is at an endpoint
        # or at the vertex B/(2C).
        if cc > 0:
            vertex = bb / (2 * cc)
            if min(xl, xu) < vertex < max(xl, xu):
                rhs_candidates.append(aa + bb * vertex - cc * vertex * vertex)
        rhs_max = max(rhs_candidates)
        require(lhs_min >= rhs_max, ("fiber inequality", j, lo, hi, k,
                                     lhs_min, rhs_max))
    return margin


def main():
    rows = read_rows()
    position = 0
    margins = []
    fibers = 0
    for j in range(2, 22):
        for band, (lo, hi, gamma) in enumerate(BANDS):
            cursor = lo
            while cursor < hi:
                require(position < len(rows), ("missing row", j, band, cursor))
                row = rows[position]
                rank, left, right, cap, *_ = unpack(row)
                require(rank == j and left == cursor and left < right <= hi
                        and cap == gamma,
                        ("cover gap/overlap/cap", j, band, cursor, row))
                margins.append(check_fiber_box(row))
                fibers += 7 * j - 3
                cursor = right
                position += 1
            require(cursor == hi, ("incomplete band", j, band, cursor, hi))
    require(position == len(rows) == 699, ("row count", position, len(rows)))

    # Exact integer form of the middle-integral sign used to prove h(L)>=h(T).
    require(2**400 * 107**107 * 200**200 * 3**93 < 307**307 * 7**93,
            "logarithmic comparison")

    # Exact endpoint identities for the concave-in-C variance margin.
    for j in (12, 13, 14):
        lower = Q(307, 200) * j - Q(5, 4)
        top = 2 * j + 1
        m = Q(8, 5) * j
        M = Q(7, 4) * (j - 1)
        require((top - m) * (m - lower) - Q(3, 5) * m
                == Q(13, 500) * j * j - Q(79, 200) * j + Q(5, 4),
                ("lower endpoint identity", j))
        require((top - M) * (M - lower) - Q(3, 5) * M
                == Q(43, 800) * j * j - Q(467, 800) * j - Q(13, 40),
                ("upper endpoint identity", j))

    print(f"INDEPENDENT PASS: {position} boxes, 100 complete bands, "
          f"{fibers} integer fibers")
    print(f"minimum exact variance margin: {min(margins)}")


if __name__ == "__main__":
    main()
