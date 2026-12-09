# All-order rectangular MST negative correlation through twelve rows

**Candidate theorem (Agent 24, 2026-11-30).** If 2≤min(m,n)≤12, then every pair of distinct edges of the iid continuous-weight random MST on K_{m,n} has strictly negative covariance. This extends [the four-row theorem](rectangular-four-agent24.md) and Schubr's prior all-order two/three-row results. All larger parts, with no upper size cutoff, are covered. This advances Gupta Problem 7.4; arbitrary rectangles (both parts ≥13) remain open. Independent review and comprehensive novelty checking are pending.

The proof is a finite **exact certificate of infinite ranges**, not sampling or an inference from an asymptotic sign. It uses [the grouped partition-lattice integral](rectangular-four-agent24.md), equations (1)–(3).

## 1. Reduce both hard inequalities to a single uniform integral bound

Let m≤n, R=m+n−1, p=R/(mn), and W_r,W_c be expected ordered adjacent wedge counts centered at a row and a column. Write

    W_r = n(n+2m−3)/m + A(m,n),
    A(m,n)=A_inf(m)−2 Σ_λ ν_λ ∫ q_λ'(z)b_λ(z)^n dz,
    A_inf(m)=2 Σ_λ ν_λ q_λ(1).

All partition data are as in the four-row theorem, with integer partition multiplicities included in ν. In every tree, the n column surpluses δ_j−1 are nonnegative integers summing to m−1, hence

    2(m−1) ≤ W_c ≤ m(m−1).

The upper bound gives strict common-column negativity whenever n>(m−1)^2, because its joint probability is ≤1/n < (n+m−1)^2/(m²n²).

The exact common-row condition W_r<mn(n−1)p² is

    A(m,n) < T_r(m,n) = (m−1)[(m−3)n−(m−1)]/(mn).

The sufficient disjoint condition using W_c≥2(m−1), namely
W_r+2(m−1)>R(R−1)−mn(m−1)(n−1)p², is

    A(m,n) > T_d(m,n) = (m−1)[(m−1)^2−3n]/(mn).

T_r increases and T_d decreases as n increases. For fixed m choose an integer n0>(m−1)^2. Thus for **all** n≥n0 it suffices to prove

    |Σ ν ∫ q'(z)b(z)^n dz| < B_m
    where B_m = min(T_r(m,n0)−A_inf(m), A_inf(m)−T_d(m,n0))/2.

## 2. A common power kernel and exact interval bound

All b_lambda are strictly increasing bijections [0,1]→[0,1]. Put

    D(z)=(1−b(z))/(1−z)^2, E(z)=b'(z)/(1−z),
    s=(1−z)√D(z)=√(1−b(z)), z=z_lambda(s),
    g(z)=2√D(z)/E(z), h_lambda(s)=g(z)q'(z).

On 0≤s<1 these quantities extend smoothly at s=0; D,E>0 there. Since dz/ds=−g, the signed sum of integrals becomes

    ∫_0^1 H_m(s)(1−s²)^n ds,
    H_m(s)=Σ_λ ν_λ h_λ(s).

This grouping is crucial: large signed partition multiplicities cancel in H_m before the absolute value is taken. Directly bounding each term separately needlessly loses this cancellation. For all n≥n0 the absolute value is bounded by

    ∫_0^{3/4} |H_m(s)|(1−s²)^n0 ds + tail.

For the tail, inverse substitution separately in each term gives

    tail ≤ (7/16)^n0 Σ |ν| sup_{0≤z≤1}|q'(z)|.

The exact SymPy preprocessing expresses q'=N/D0 with integer polynomials and checks that D0 has nonnegative coefficients and strictly positive constant term, so sup|q'|≤Σ|N_coeff|/D0(0).

For the first integral use equal dyadic-width intervals [a,b] covering [0,3/4], midpoint c and radius r. Taylor's theorem gives the rigorous enclosure

    |H_m(s)| ≤ |H_m(c)| + r|H_m'(c)| + (r²/2) sup_[a,b]|H_m''|.

Multiply by the upper bound (1−a²)^n0 and the interval width. For evaluation, define L=g'/g=D'/(2D)−E'/E, with all derivatives here in z. Then

    h'_λ(s) = −g²(q''+Lq'),
    h''_λ(s) = g³[q'''+3Lq''+(L'+2L²)q'].

The interval checker obtains certified inverse-z brackets for a,c,b by monotonicity of s(z), evaluates the rational functions and square roots on dyadic intervals, and uses the summed derivative enclosure for H_m. **Every enclosure and final sign decision uses outward-rounded integer fixed-point arithmetic with scale 2^48 and checked signed 128-bit arithmetic.** Ordinary floating point only proposes a starting inverse bracket or integer square root; those proposals are accepted only after exact inequalities verify them. All square-root bounds use integer squaring/division checks. No unverified float is used as a proof bound.

The cap is rounded downward and the tail upward to multiples of 10^-9 by exact rational arithmetic before passing to the interval checker. Exact symbolic rational preprocessing, including signs of denominator coefficients, is in the Python certificate. The finite tail checks obtained:

| m | n0 | mesh intervals | certified upper bound (rounded up for display) | cap (rounded down for display) |
|---:|---:|---:|---:|---:|
|5|32|1024|0.138|0.683|
|6|32|1024|0.212|0.778|
|7|37|1024|0.273|0.910|
|8|50|1024|0.304|1.126|
|9|65|1024|0.333|1.346|
|10|82|1024|0.360|1.571|
|11|101|2048|0.383|1.799|
|12|122|2048|0.406|2.030|

Each upper bound is strictly below its cap, so all three correlations are strictly negative for every n≥n0.

## 3. Exact finite range

For m≤n≤n0 expand b^n by repeated integer-polynomial multiplication; put J=∫b^n dz/z and J2=∫b(z²)b^(n−2) dz/z. From (1)–(2) of the four-row theorem,

    A(m,n) = 2(m−1)−2n Σν J+2n(n−1) Σν(J−J2),
    W_c=2(m−1)+2 Σν K J.

Use the common denominator lcm(1,...,m n0) for every monomial integral, so the entire finite check is exact integer/rational arithmetic (not ill-conditioned numerical cancellation). Check all three wedge inequalities individually. The minimum of the three *unnormalized* wedge gaps over each finite range, rounded down, is respectively 1.082, 1.383, 1.694, 2.014, 2.339, 2.671, 3.007, 3.348 for m=5,...,12. These finite checks and the tail inequalities complete the proof for every n≥m. Transpose for n<m; m≤4 is covered by the cited earlier theorems.

## 4. Reproduction

From the repository root, using Python 3 + SymPy and g++ with signed __int128 support:

    cd problems/random-mst-sharp-correlation/sims
    python3 mst_rectangular_many.py exact 5 12
    g++ -std=c++17 -O3 mst_rectangular_tail.cpp -o /tmp/mst_rectangular_tail
    python3 mst_rectangular_many.py data 5 10 | /tmp/mst_rectangular_tail 1024
    python3 mst_rectangular_many.py data 11 12 | /tmp/mst_rectangular_tail 2048

All four commands passed in the present invocation (the exact range used the same grouped formulas; the interval data was generated in batches). Do not use -DNDEBUG: all assertions are part of the proof checker. The Python script has no numerical integration dependencies. The C++ checker proves bounds for the exact symbolic polynomials supplied by the Python script; run both, not the C++ program on arbitrary unaudited input.

The same algorithm can be applied to further fixed m; no claim is made that the displayed mesh sizes suffice for arbitrarily large m or that it proves all rectangles. An analytic uniform-in-m estimate for the grouped kernel would be a particularly useful next step. This is a genuine infinite-family extension, not a resolution of the original sharp constant or the complete-graph monotonicity question.
