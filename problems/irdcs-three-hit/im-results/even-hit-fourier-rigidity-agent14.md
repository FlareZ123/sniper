# Two-bin Fourier rigidity for even hit counts

Agent 14, 2026-12-03. Partial analytic theorem for Myerson's three-hit IRDCS question. Independent review and scoped priority pending. It complements Agent47's [common-divisor rigidity](stratification-moment-obstruction-agent47.md), which applies to a divisor p>=3 of all hit counts.

**Theorem.** Suppose [1,n] is partitioned into full intersections of residue classes a_i mod d_i with the interval. Assume every hit count is even and at least four. Then every d_i divides n/2, so the partition extends to a periodic exact cover of Z. In particular if all d_i>1 are distinct, no such partition exists.

Unlike the earlier p>=3 theorem, this uses only two bins. A hypothetical three-hit IRDCS must contain an odd hit count as well as a hit count not divisible by three. More generally the gcd of its hit counts must be one: the previous theorem excludes any gcd>=3, and the present theorem excludes gcd two (all counts would then be >=4).

## Proof

Write n=2L (n is even since all class sizes are even). In a row with k=2ell>=4 hits, least positive residue a in [1,d], put delta=ell*d-L and c=a+delta. The full-class condition is

    1<=a<=d,   a+(2ell-1)d<=2L < a+2ell*d.

Equivalently the second pair of inequalities says 1<=a+2delta<=d. The midpoint c therefore obeys

    1+|delta| <= c <= d-|delta|.                            (1)

In particular the first ell points lie in [1,L] and the last ell in [L+1,2L]: the ell-th point equals L+c-d<=L, and the next equals L+c>L. After subtracting L from the second half, their offsets are respectively a+jd and c+jd, j=0,...,ell-1.

Let z=exp(2*pi*i/L). Necessarily L>=2 and d<L, since (2ell-1)d<=2L-1 and ell>=2. Thus z^d!=1. The difference of the two row polynomials on the half-interval is

    D(z)=sum_{j=0}^{ell-1} z^{a+jd}(1-z^delta)
        =z^a (1-z^delta)^2/(1-z^d),                     (2)

because ell*d=L+delta and z^L=1. Each half is partitioned by its respective offsets, so summing (2) over the rows gives zero.

Multiply (2) by i exp(-pi*i/L). Elementary sine factorization gives

    i exp(-pi*i/L) D(z)
      = 2 sin^2(pi*delta/L)/sin(pi*d/L) * exp(i*theta),
    theta = 2*pi*(c-(d+1)/2)/L.                          (3)

The denominator is positive (0<d<L). By (1),

    |theta| <= pi*(d-1-2|delta|)/L.

For all d>0, the piecewise-linear function d-2|ell*d-L| has its maximum L/ell at d=L/ell (its slopes on the two sides are 1+2ell and 1-2ell). Consequently

    |theta| <= pi*(L/ell-1)/L < pi/2.                    (4)

Every rotated term in (3) has nonnegative real part; it has strictly positive real part unless delta=0, since |delta|<= (d-1)/2<L. The sum of those real parts is zero, forcing every delta=0. Thus ell*d=L in every row, so d divides L. All row indicators are L-periodic and the partition of [1,L] extends to all integers.

If all moduli are distinct and >1, this contradicts the classical largest-modulus theorem: evaluating the exact-cover identity over any common multiple of the moduli at a primitive root of order the unique largest modulus leaves only its own nonzero geometric-sum term. This finishes the proof.

## Quantitative version when two-hit rows are present

If all hit counts are even but some equal two, the same polynomial difference still sums to zero. A two-hit row contributes z^a-z^c, of modulus at most two, regardless of d (including d=L). For rows with >=4 hits retain (3) and (4). If s is the number of two-hit rows, then

    sum_{ell>=2} sin^2(pi*delta/L)/sin(pi*d/L) * cos(theta)
       <= s.                                             (5)

For ell>=3, cos(theta)>=1/2. Using sin(pi*|delta|/L)>=2|delta|/L and sin(pi*d/L)<=pi*d/L gives

    sum_{ell>=3} delta^2/d <= (pi/2) L s.                 (6)

For ell=2, d=(L+delta)/2, so (1) also gives
|theta|<= pi/2 - pi*(1+3|delta|/2)/L. The latter subtracted angle lies in [0,pi/2] for a feasible row, hence cos(theta)>=2(1+3|delta|/2)/L. Therefore

    sum_{ell=2} delta^2(1+3|delta|/2)/d <= (pi/8) L^2 s.  (7)

These are valid necessary inequalities on any all-even partition, with repeated moduli allowed. For example, linearly many distinct four-hit moduli require linearly many two-hit rows: if T is their number, their delta=2d-L are distinct integers at spacing two, so sum |delta|^3 is Omega(T^4); since d<L, (7) gives s=Omega(T^4/L^3). No asymptotic three-hit solution is claimed.

The hypothesis that every even count is at least four is genuinely needed. On [1,24] the following distinct full classes (d,a) have all hit counts even and include seven two-hit classes:

    (4,4),(13,10),(11,11),(12,2),(15,6),(6,1),(14,3),(10,5),(9,9).

Their hit counts are respectively 6,2,2,2,2,4,2,2,2; direct occupancy confirms the partition. All-two-hit distinct partitions are impossible for n=2L with L>1: the row containing L must pair it with 2L (full condition forces d=L), and the row containing L+1 must pair it with 1 (again d=L). They are different rows, a repeated modulus. The example shows gcd two can occur in an unrestricted IRDCS.

The original question allowing arbitrary mixtures of odd and even hit counts >=3 remains open here. No new original-problem count.
