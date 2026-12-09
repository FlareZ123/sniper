#!/usr/bin/env python3
"""Small exact certificate for g(1,12)=1215 and its unique last offset.

No numerical semigroup DP, floating point, or third-party dependency is used.
The associated manuscript proves the unbounded-generator and analytic tails.
Every finite assertion needed there is checked by explicit integer arithmetic.
"""

from math import gcd


def require(value, message):
    if not value:
        raise ArithmeticError(message)


P = lambda b: b**12 - 1
D = 455
F = 9335
X = 279661045755456


def in_core(u):
    c = (4 * u) % 9
    return u >= 1168 * c


OLD_TABLE = [
    (0, 574, 0), (575, 1167, 4), (1168, 1742, 1),
    (1743, 2335, 5), (2336, 2910, 2), (2911, 3503, 6),
    (3504, 4078, 3), (4079, 4096, 7),
]

SEED_TABLE = [
    (0, 609, 0), (610, 1149, 4), (1150, 1689, 8),
    (1690, 1768, 1), (1769, 2308, 5), (2309, 2769, 16),
    (2770, 2927, 2), (2928, 3467, 6), (3468, 3928, 17),
    (3929, 4086, 3), (4087, 4096, 7),
]

EXTENSIONS = [
    (6,31),(8,4),(9,10),(11,2),(12,31),(16,2),
    (17,1),(18,1),(19,5),(22,1),(23,1),(24,3),(27,2),
    (29,1),(31,1),(32,1),(34,1),(36,1),(38,2),(41,1),
    (43,1),(46,1),(48,1),(51,1),(54,1),(57,1),(59,1),
    (62,1),(66,1),(69,1),(73,1),(76,1),(81,1),(86,1),
    (89,1),(94,1),(99,1),(103,1),(109,1),(116,1),
    (123,1),(129,1),(137,1),(144,1),(153,1),(162,1),
    (171,1),(181,1),
]


def certify_table(table, bound, max_h):
    endpoint = -1
    attained = []
    for lo, hi, j in table:
        h, residue = divmod(1168 * j, 4097)
        require(lo == endpoint + 1 and lo <= hi, "residue partition")
        require(residue <= lo and 0 <= h <= max_h, "feasible exchange")
        cost_at_hi = 9*j - h + hi - residue
        require(cost_at_hi <= bound, "affine interval cost")
        attained.append(cost_at_hi)
        endpoint = hi
    require(endpoint == 4096 and max(attained) == bound, "complete residue bound")


def main():
    # Exact canonical monoid. The manuscript gives the all-large-base step.
    require(D == 5*7*13 and gcd(9,1168) == 1, "core parameters")
    require(1168*4 % 9 == 1 and F == 9*1168-9-1168, "core residues")
    require([P(b)//D for b in (2,3,4)] == [9,1168,9*4097], "small generators")
    require(all(P(b) % D == 0 for b in (2,3,4)), "small divisibility")
    require(X == sum((p-1)*P(p) for p in (5,7,13)), "canonical maximum")
    for p in (5,7,13):
        for r in (5,7,13):
            require(P(p) % r == (-1 % r if p == r else 0), "CRT coordinates")
        carry, remainder = divmod(p*P(p), D)
        require(remainder == 0 and carry > F and in_core(carry), "additive carry")
    for b in range(2,16):
        canonical = sum(P(p) for p in (5,7,13) if b % p == 0)
        quotient, remainder = divmod(P(b)-canonical,D)
        require(remainder == 0 and in_core(quotient), "small-base membership")
    require(P(16) > X+D*F, "all higher generators")

    # The old table already works for q>=1, not only t>=8176.
    certify_table(OLD_TABLE,645,1)
    # t<4097: j=floor(t/1168) in {0,1,2,3}; these are affine ranges.
    low = [(0,1167,0),(1168,2335,1),(2336,3503,2),(3504,4096,3)]
    maxima = []
    for lo, hi, j in low:
        require(lo == 1168*j and hi < 1168*(j+1), "short exchange range")
        maxima.append(8+9*j+hi-1168*j)
    require(maxima == [1175,1184,1193,627], "short bound and unique maximum")
    require(5_000_000//(9*4097) == 135, "small-range quotient bound")
    require(8+135+645 == 788 < 1193, "all other small offsets are strict")
    require(8*1168+9*3503 == 40871, "unique normalized candidate")

    # Improved seed, with eleven affine intervals rather than a DP.
    certify_table(SEED_TABLE,609,4)
    L,R,B = 200000,5000000,752
    require(L > F and L-8*1168 >= 9*4*4097, "seed exchanges feasible")
    require(B == 8+135+609, "normalized seed length")
    for b,n in EXTENSIONS:
        generator,remainder = divmod(P(b),D)
        require(remainder == 0 and gcd(b,D) == 1, "extension generator")
        require(generator <= R-L+1 and n > 0, "overlap of translated intervals")
        R += n*generator
        B += n
    require(len(EXTENSIONS) == 48 and sum(n for _,n in EXTENSIONS) == 130,
            "extension count")
    require(R == 5541289530167775961978001 and B == 882, "normalized final interval")
    A = X+D*L
    width = D*R-A+1
    require(A == 279661136755456, "ordinary left endpoint")
    require(width == 2521286736226058401563235000 >= 192**12, "ascent seed width")
    require(B+22 == 904 and B+22+220 == 1124 and B+22+300 == 1204 < 1215,
            "strict tail bounds")
    require(24*12**220 > (446*12**6+1)*11**220, "220 analytic ascents")

    # Exact forced lower offset. No coefficient census beyond three values.
    s = X+D*40871
    require(s == 279661064351761, "extremal offset")
    remaining = s
    for p,count,cutoff in [(13,12,16),(7,6,9),(5,4,6)]:
        require(remaining < P(cutoff), "current allowed-base cutoff")
        require(remaining//P(p) == count < p, "forced coefficient range")
        require(remaining % p == (-count) % p, "forced coefficient residue")
        require([b for b in range(2,cutoff) if b%p == 0] == [p],
                "only one divisible base remains")
        require(all(P(b)%p == (p-1 if b%p==0 else 0) for b in range(2,cutoff)),
                "all allowed residues")
        remaining -= count*P(p)
    require(remaining == D*40871 and remaining < P(5), "three-coin residual")
    require(40871//1168 == 34 and 40871%9 == (8*1168)%9, "forced core coefficient")
    lengths=[]
    for j in range(3):
        c,t = 8+9*j,3503-1168*j
        require(c <= 34 and 0 <= t < 4097, "no fourth-power generator remains")
        require(c*1168+t*9 == 40871, "core representation")
        lengths.append(c+t)
    require(lengths == [3511,2352,1193], "exact residual length")
    require(12*P(13)+6*P(7)+4*P(5)+26*P(3)+1167*P(2) == s,
            "attaining positive representation")
    require(12+6+4+26+1167 == 1215, "attaining length")
    print("PASS: exact g(1,12)=1215, unique last unstable offset 279661064351761")
    print("Finite arithmetic: 8 old residue intervals, 11 improved intervals, 48 extensions")
    print(f"Normalized seed length 752 -> {B}; ordinary seed A={A}, length 904")
    print(f"Ordinary seed width {width}; analytic tail bounds 1124 and 1204")
    print("Unbounded-generator inclusion and analytic ascent/Bennett arguments are in the manuscript.")


if __name__ == '__main__':
    main()
