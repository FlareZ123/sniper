#!/usr/bin/env python3
"""Integer certificate for exact g(1,11)=2160 and its unique last offset.

No semigroup dynamic program or floating point is used. The companion proof
establishes closure, unbounded-generator inclusion, and the analytic tail.
Recovered from the full pre-disconnection tool read; whitespace is normalized.
"""

from math import gcd


def require(condition, description):
    if not condition:
        raise ArithmeticError(description)


def power_shift(b):
    return b**11 - 1


EXTENSIONS = [
    (6,23),(8,3),(9,23),(12,2),(13,9),(16,3),(18,23),
    (24,1),(25,1),(26,1),(27,1),(29,1),(31,1),(32,2),
    (35,1),(36,1),(39,1),(41,4),(47,1),(50,1),(52,1),
    (55,1),(59,1),(62,1),(64,2),(71,1),(75,1),(78,1),
    (82,1),(87,1),(93,1),(98,1),(105,1),(110,1),(118,1),
    (124,1),(133,1),(141,1),(150,1),(156,1),(167,1),
]


def check_table(rows, maximum, max_h):
    previous = -1
    endpoints = []
    for lo, hi, j in rows:
        h, vj = divmod(7702*j, 2049)
        require(lo == previous+1 and lo <= hi, "consecutive residue intervals")
        require(vj <= lo and h <= max_h, "nonnegative exchange coefficients")
        value = 89*j-h+hi-vj
        require(value <= maximum, "affine cost bound")
        endpoints.append(value)
        previous = hi
    require(previous == 2048 and max(endpoints) == maximum, "full residue bound")


def main():
    P = power_shift
    D, a, b = 23, 89, 7702
    F = a*b-a-b
    X = 22*P(5)
    require(gcd(a,b) == 1 and F == 677687, "two-generator core")
    require(P(2) == D*a and P(3) == D*b, "core generators")
    require(P(4) == D*a*2049, "fourth-base shortcut")
    require(P(5) % D == 21 and gcd(P(5),D) == 1, "canonical residues")
    require(P(5) > F, "canonical carry belongs to core")
    require(P(6) % D == 0 and P(6)//D > F, "sixth-base inclusion")
    require(X == 1074218728 and X+D*F == 1089805529, "canonical maximum")
    require(P(7) > X+D*F, "all higher generators belong to canonical monoid")

    # Three complete blocks of length 2049, with unique maximum in the last.
    require([88+q+2048 for q in range(3)] == [2136,2137,2138], "short maxima")
    check_table([(0,1554,0),(1555,2048,1)],1554,3)
    require(20_000_000//(89*2049) == 109, "small-range quotient")
    require(88+109+1554 == 1751 < 2138, "strict bound outside short region")
    u = 88*7702+89*6146
    require(u == 1224770 and u < 2_000_000, "unique normalized extremum")

    # Three intervals give the cheaper seed needed by the infinite tail.
    check_table([(0,1060,0),(1061,1554,2),(1555,2048,1)],1060,7)
    L,R,B = 2_000_000,20_000_000,1257
    require(L > F and L-88*7702 >= 89*7*2049, "seed feasibility")
    require(B == 88+109+1060, "seed length")
    for base, copies in EXTENSIONS:
        x, remainder = divmod(P(base),D)
        require(remainder == 0, "normalized extension generator")
        require(copies > 0 and x <= R-L+1, "interval overlap")
        R += copies*x
        B += copies
    require(len(EXTENSIONS) == 41 and sum(q for _,q in EXTENSIONS) == 125,
            "extension count")
    require(R == 257120831496304028264858 and B == 1382, "final normalized seed")
    A = X+D*L
    width = D*R-A+1
    require(A == 1120218728, "ordinary seed left endpoint")
    require(width == 5913779124414991529873007 and width >= 176**11,
            "ordinary seed width")
    require(B+22 == 1404 and B+22+220 == 1624 and B+22+300 == 1704 < 2160,
            "strict analytic tail costs")
    require(22*11**220 > (446*11**6+1)*10**220, "220-step ascent")

    # Forced lower bound; only bases 2 through 6 can occur.
    s = X+D*u
    require(s == 1102388438 and s < P(7), "extremal offset and base cutoff")
    require([P(base)%D for base in range(2,7)] == [0,0,0,21,0],
            "only base 5 is nonzero modulo 23")
    require(s//P(5) == 22 and s%23 == (22*P(5))%23, "forced 22 copies")
    remaining = s-22*P(5)
    require(remaining == D*u and remaining < P(6), "remove base 6")
    require(u//7702 == 159 and (u-88*7702)%89 == 0 and 88+89 > 159,
            "forced 88 copies of normalized 7702")
    require((u-88*7702)//89 == 6146 and divmod(6146,2049) == (2,2048),
            "optimal remaining shortcut")
    require(22*P(5)+88*P(3)+2*P(4)+2048*P(2) == s, "attaining representation")
    require(22+88+2+2048 == 2160, "exact attaining length")
    print("PASS: exact g(1,11)=2160, unique last unstable offset 1102388438")
    print("Finite arithmetic: two small-range and three seed residue intervals; 41 extensions")
    print(f"Normalized seed 1257 -> {B}; ordinary seed A={A}, length 1404")
    print(f"Ordinary seed width {width}; analytic tail bounds 1624 and 1704")
    print("The manuscript supplies all-generator inclusion and the infinite analytic bridge.")


if __name__ == "__main__":
    main()
