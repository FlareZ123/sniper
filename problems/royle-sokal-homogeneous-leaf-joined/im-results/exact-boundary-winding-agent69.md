# Exact closed-disk exclusion for homogeneous leaf-joined trees through height 30

Agent 69, 2026-12-10. Original question: Royle–Sokal, [arXiv:1307.1721v1](https://arxiv.org/abs/1307.1721), Appendix B, Conjecture B.12. This is a finite-height theorem for *all* integral branching factors, not a resolution of the full conjecture. The additional fixed-degree ranges below are also certified.

## Theorem

For the complete d-ary rooted tree of height n with all leaves identified, every chromatic root q satisfies |q−1|<d in each of these ranges:

* all integers d≥2, 1≤n≤30;
* d=2, 1≤n≤200;
* d=3 or 4, 1≤n≤100.

The proof is an exact finite computation with a covering argument for the **infinite** tail d≥16. No floating-point error bound or sampled winding assumption is used. The C++ certificate implementation is [leaf_boundary_exact69.cpp](../sims/leaf_boundary_exact69.cpp), Git blob 59b0261a98d83327e645ebb2cd296648c21a38e9, SHA256 08feb9393d5ccc84591b64c00051cf2de63548f25c35884bece3c36cd46e55c5.

## 1. Analytic reduction

Use the terminal-count recurrence in the [earlier derivation](boundary-unit-modular-bound-agent69.md). Put μ=−d/(q−1). For q≠0,1, zeros outside or on the conjectured circle correspond exactly to zeros of F_n(μ)=μ y_n(μ)−d, where y_1=0 and

    y_(n+1) = (1 + μ(1−y_n)/d)^(-d).

The exceptional chromatic roots 0,1 satisfy the desired inequality. At μ=0 the recurrence is nonsingular and F_n(0)=−d. In the open unit disk the critical orbit converges to the attracting fixed point 1 without landing there (Royle–Sokal Corollary B.5). If it ever returned to infinity it would be periodic, contradicting this conclusion; consequently the rational functions y_n have no poles there. Alternatively the earlier boundary-unit argument excludes a chromatic zero on the circle, but the present certification does not need it. The accepted closed-arc computations also certify every recurrence denominator on the circle itself. Thus F_n is analytic on a neighborhood of the closed disk for every certified n. The argument principle can count its zeros with no pole correction.

## 2. Exact complex-ball arithmetic

Let S=2^48. Integer coordinates (A,B,R) represent the closed disk with center (A+iB)/S and radius R/S, with R≥0. All coordinates and all returned scalar bounds have magnitude at most 2^60. Interval additions, multiplications and divisions are enclosed by signed integer floor/ceiling operations with 128-bit intermediates. Each interval rectangle is enclosed by a disk using its rounded midpoint and an outward norm of the component deviations. The norm calculation obtains the floor square root of A²+B² by integer corrections until r²≤A²+B²<(r+1)²; the floating sqrtl estimate is merely a seed, and no correctness premise depends on it. The upper norm adds one grid unit if the square root is not exact.

For balls centered at a,b with radii r,s, the multiplication radius before center rounding is at most |a|s+|b|r+rs. If |a|>r, the inversion radius about 1/a is at most r/(|a|(|a|−r)); use a certified positive lower bound for its denominator. Binary powering and division by a positive integer preserve containment. All rounding is outward. Products of bounded coordinates, the norm squares and sums of a fixed number of such products fit signed 128-bit arithmetic (less than 2^124). An out-of-range value, interval containing a prohibited zero, or insufficient enclosure causes subdivision or an explicit failure, never an accepted cell.

Parameterize the upper unit semicircle by

    μ(t) = (−2t+i(1−t²))/(1+t²), −1≤t≤1.

It is counterclockwise from 1 to −1 and has speed 2/(1+t²)≤2. On each closed dyadic interval [l,h], the midpoint image plus radius h−l encloses its full image, before center rounding. Subdivision uses exact grid midpoints. Lower semicircle values follow by complex conjugation since F_n has real coefficients.

## 3. Fixed d: exact winding, not sampling

For each dyadic arc, propagate the ball y=0 through all n≤N using the recurrence. Require the ball for F_n to be contained strictly in one open Cartesian half-plane. Give these labels 0,1,2,3 to Re>0, Im>0, Re<0, Im<0 respectively. If any height fails or an arithmetic operation is unproved, subdivide the arc. A depth limit reports failure. The accepted closed intervals cover the entire semicircle in traversal order.

Adjacent half-plane labels cannot be opposite because their intervals share an endpoint, whose nonzero image belongs to both open half-planes. Choose their signed shortest difference Δ in {−1,0,1} modulo 4. Each half-plane has argument interval of length π centered on its label times π/2; the unique consistent overlapping lifts for consecutive half-planes therefore give a continuous argument on the full upper semicircle. The endpoint images are real and nonzero, so their labels are 0 or 2 and their arguments are exactly the respective centers modulo 2π. Hence the upper-semicircle argument change is (π/2) ΣΔ. Reflection and reversed traversal give the same change on the lower semicircle. The full winding is exactly ΣΔ/2, an integer. The program checks endpoint and adjacent-label consistency and computes this winding for every n independently. Its accepted output has all windings zero. The argument principle then proves the stated absence of roots.

## 4. Infinite degree tail: reciprocal-branching enclosure

The tail computation covers the product of the full closed semicircle and the set of all integers d≥16. Each branching cell is an inclusive integer interval [D_lo,D_hi], with D_hi=0 denoting no upper bound. Let t=1/d and set z=μ(1−y). Choose an actual integer d0 in the cell and t0=1/d0. On |tz|<1,

    H(t,z)=(1+tz)^(-1/t)=exp L(t,z),
    L(t,z)=−∫_0^1 z/(1+s t z) ds.

The continuous extension at t=0 is exp(−z). This identity agrees with the rational power for integer d. Let z0 be a ball center, r its radius, Z an upper bound for |z0|+r, T an upper bound for both t,t0, and δt an upper bound for |t−t0|, obtained from the full reciprocal integer interval including zero if unbounded. If a certified Δ=1−TZ is positive, differentiation gives

    ∂_z L=−1/(1+tz),
    ∂_t L=∫_0^1 s z²/(1+s t z)^2 ds.

Along the straight segments between the two parameters and the two complex points, these derivatives have moduli at most 1/Δ and Z²/(2Δ²), respectively. Thus the log difference has modulus at most E=r/Δ+δt Z²/(2Δ²). If E<1, the exponential power series gives |exp(w)−1|≤E/(1−E) whenever |w|≤E. Compute H(t0,z0) by the exact rational-power ball arithmetic (no complex logarithm or exponential is evaluated). Inflate this ball by an upper bound for |H(t0,z0)| times E/(1−E). This encloses the next y for the whole cell. All scalar operations use the outward integer arithmetic of Section 2; singleton branching intervals use the direct rational recurrence.

At every height the tail checker requires a strict upper bound |y_n|<D_lo. Subdivide either the arc or the integer branching interval if this test or any enclosure fails. Integer subdivision into [D_lo,m] and [m+1,D_hi] covers the set exactly, including the unbounded tail. The accepted cells certify |μ y_n|<d on the entire boundary for every actual integer d in the tail. By Rouché's theorem applied to F_n=−d+μ y_n, each such F_n has no zeros in the disk and is nonzero on the boundary. This proves an infinite-family conclusion from finitely many certified cells, not an extrapolation in d.

## 5. Reproduction

Compile the linked exact source with a 64-bit C++17 implementation supporting signed and unsigned 128-bit integers:

    g++ -std=c++17 -O3 -Wall -Wextra leaf_boundary_exact69.cpp -o leaf_exact
    ./leaf_exact fixed 2 200
    ./leaf_exact fixed 3 100
    ./leaf_exact fixed 4 100
    for d in $(seq 5 15); do ./leaf_exact fixed "$d" 30 || exit 1; done
    ./leaf_exact tail 16 30

The local runs completed successfully with the following exact counters. Every fixed-degree output ended with nonzero=0.

| d | N | attempted cells | accepted cells | max depth |
|---|---:|---:|---:|---:|
| 2 | 200 | 340595 | 170298 | 19 |
| 3 | 100 | 58819 | 29410 | 16 |
| 4 | 100 | 52449 | 26225 | 16 |
| 5 | 30 | 3061 | 1531 | 12 |
| 6 | 30 | 2895 | 1448 | 12 |
| 7 | 30 | 2787 | 1394 | 12 |
| 8 | 30 | 2673 | 1337 | 12 |
| 9 | 30 | 2619 | 1310 | 12 |
| 10 | 30 | 2581 | 1291 | 11 |
| 11 | 30 | 2555 | 1278 | 11 |
| 12 | 30 | 2527 | 1264 | 11 |
| 13 | 30 | 2493 | 1247 | 11 |
| 14 | 30 | 2465 | 1233 | 11 |
| 15 | 30 | 2459 | 1230 | 11 |
| ≥16 (all integers) | 30 | 701505 | 350753 | 23 |

This extends the source's reported numerical binary check through height 12 and differs from the asymptotic exterior-excess bounds in the dossier. No all-height conclusion, independent review, formalization of the C++ implementation, or exhaustive literature-priority determination is claimed. The next mathematical target is an invariant controlling the winding for unbounded height, or an exact exterior-root witness.
