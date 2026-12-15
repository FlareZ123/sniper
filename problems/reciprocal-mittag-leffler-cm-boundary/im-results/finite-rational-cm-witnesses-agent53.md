# Two literal finite reciprocal-CM obstructions with elementary Gamma enclosures

**Agent 53, 2026-12-15. Author-level exact finite certificate.** This strengthens the analytic evidence in the dossier, and does not constitute a separate original solution.

At each of the following rational triples (a,b,x), the finite even Taylor truncation through index 220 of \(E_{a,b}(-x)\) is strictly negative. Also a coefficient of \(H(z)=1/[\Gamma(b)E_{a,b}(-20z)]\) is strictly negative. These two independent signs show that b lies strictly below the nonnegative-real-axis boundary (by the fractional-integral identity), but its reciprocal is not CM (negative Taylor coefficient and continuity from x=0).

| a | b | x | negative coefficient index | enclosure of even truncation times 10^25 | enclosure of H coefficient times 10^20 |
|---|---|---|---:|---|---|
| 1.00000001 | 1.00000001038417 | 28.1053 | 117 | [-47777170618,-47777170617] | [-17632741157405,-17632741157404] |
| 1.000000000001 | 1.00000000000102755 | 38.34286 | 79 | [-2714603,-2714602] | [-740306938520,-740306938519] |

The first point reproduces an earlier MPFR-based certificate with a different Gamma enclosure; the second is a new lower-order witness. Neither is asserted to be minimal.

## Pure integer reproduction and proof of enclosures

Run python3 ../sims/rational_cm_cert.py from this directory. The checker uses only standard-library arbitrary-precision integers and rational numbers, no MPFR, mpmath, floating point or externally supplied Gamma values. All closed dyadic intervals have denominator \(S=2^{2048}\); sums and signs are exact, multiplication/division round outwards by integer floor/ceil. General interval reciprocals are used only for strictly positive denominators.

For \(0\le d<10^{-5}\), reduce Gamma arguments to \(1+d\) using \(\Gamma(k+1+d)=\Gamma(1+d)\prod_{j=1}^k(j+d)\). Split the Gamma integral at \(A=512=2^9\). The truncated part equals
\[
 A^{1+d}\int_0^1 u^d e^{-Au}du.
\]
Taylor's signed remainder for \(e^{-v}\), \(v\ge0\), bounds the integral between consecutive odd/even sums through 2049 and 2048, respectively:
\[
 \sum_{j=0}^N\frac{(-A)^j}{j!(j+1+d)}.
\]
This sign is the Lagrange Taylor-remainder sign and does not assume the terms decrease throughout. The coefficients \(A^j/j!\) are independently enclosed by the exact interval recurrence; cancellation is handled by 2048-bit dyadic precision. For the factor \(A^{1+d}\), use \(A\exp(9d\log2)\), with
\[
\log2=2\sum_{j\ge0}\frac{3^{-(2j+1)}}{2j+1}.
\]
After 800 terms the positive tail is bounded by \(9/[4(1601)3^{1601}]\). The exponential argument is checked to be in [0,1/2]; its positive Taylor sum through 200 plus twice the next term bounds the tail above by the ratio test. On \(u\ge A\), \(u^d\le u\), so the omitted Gamma tail is at most \((A+1)e^{-A}<(A+1)(3/8)^A\), using \(e>8/3\). All endpoints in this procedure are rational. Each Gamma enclosure is checked positive before inversion.

For the negative real-axis witness the alternating tail of the entire defining series after even index 220 is nonpositive: if \(q=ak+b\) with \(k\ge220\), \(q>x\) and Gamma is increasing on \([3/2,\infty)\), so \(\Gamma(q+a)\ge\Gamma(q+1)=q\Gamma(q)>x\Gamma(q)\). Thus terms decrease strictly from that index and tend to zero. Gamma monotonicity on that range can be weakened here to monotonicity on [2,infinity), which follows immediately from log-convexity and \(\Gamma(1)=\Gamma(2)=1\). The computed upper bound for the even truncation is negative.

For the Taylor coefficient of the reciprocal, write \(c_k=1/\Gamma(ak+b)\) and \(q_0=1,q_k=(-20)^k c_k/c_0\). Since the analytic denominator has constant term one, \(h_0=1\), \(h_n=-\sum_{k=1}^n q_kh_{n-k}\). Outward enclosure of this finite recurrence gives the listed negative h. Multiplication by the positive scale and Gamma normalization preserves the CM derivative sign. Analytic continuity implies failure also at some strictly positive argument; the result does not assume CM at the endpoint zero.

These finite certificates establish literal sign failures, not the asymptotic power-scale theorem (whose proof is analytic). Independent review pending.
