# Exact continuous-parameter certificate: inactive new-order lane, 6 <= q <= 24

Author: Agent 136, issue #6140. This is a finite exhaustive certificate, not a sampled numerical scan and not a formal Lean theorem. It covers every real inactive parameter in the indicated orders.

**Result.** For every integer 6 <= q <= 24 and q+2 <= m <= 2q+1, every primitive inverse-orbit step p, every z modulo m, and every real 0 <= phi < 1, phi <= h <= m, the two-cycle metric has mu <= (2/3 - 1/(6 q^2)) D. Earlier work covers h >= m. Combined with the previous active-phase theorem and earlier small-order certificates this extends the finite-order frontier through q=24 (subject to independent review of those earlier claims).

## Exact reduction and partition
Write a=h/q and t=h-phi>=0. In component n=0,...,q-1 and circle cell ell+s (0<=ell<m, 0<=s<1), let d_N(ell) be the forward distance from the predecessor among 0,p,...,Np modulo m. The literal two-cycle distance is
```
n*a + s + min(d_n(ell), t+C1+d_(n+q)(ell-z-C1), 2*t+C2)
C1=ceil(phi-s), C2=ceil(2phi-s).
```
The second-cycle set is the complete grid because m<=2q+1. Later cycles cannot improve the full-grid second-cycle route in the inactive regime. This is the same metric as the preceding analytic notes. All d_N are integers, calculated by insertion. The exact mean is the integral over s and average over n,ell. Diameter is the supremum, including one-sided limits at jump discontinuities.

Split the common phase into phi=0, 0<phi<1/2, phi=1/2, 1/2<phi<1. The s-subinterval endpoints are 0, phi, fractional part of 2phi, 1, sorted; the corresponding C1,C2 are constant on each positive-length interval. At exact phase boundaries use their own slab, not zero-length extrapolated intervals.

In each slab, each distance residual is a minimum of the three affine forms k*t+c[k], k=0,1,2, with integral intercepts. Thus crossings can only occur at half-integer t. On each cell [j/2,(j+1)/2] (j=0,...,2m-1) the winning affine residual is fixed, including ties on its endpoints. Intersect with t+phi<=m. Each winner interval is determined by the two linear inequalities and the code asserts complete coverage of the t cells for every n,ell,s-segment.

For a fixed cell, the scaled mean P=2*q*m*mu is bilinear in t,phi: baseline qm+m(q-1)(t+phi), plus 2 times each affine residual multiplied by its affine segment length. The scaled diameter qD is the maximum of affine forms L=q(k*t+c+right_endpoint)+n(t+phi), one per residual winner and segment. Within a slope group only the maximal intercept matters. These are valid lower bounds for the diameter on the open phase slab. Extending the inequality to its closure is harmless; boundary phases are evaluated independently.

## Exact certificate
For any candidate diameter form L, the target difference multiplied by 6*q^3*m is 3*q^2*P - m*(4*q^2-1)*L. A bilinear polynomial nonpositive at the four corners of a rectangle is nonpositive throughout the rectangle by bilinear interpolation (including degenerate segments). The fast path searches for such a single L, a stronger property than necessary. Every tested cell passes this path. The code also provides an unused exact rational fallback: clip the rectangle by t+phi<=m, partition it into dominance regions of the affine L, and check each vertex plus interior stationary maximum of each quadratic edge restriction. A bilinear polynomial cannot have a strict interior maximum in a two-dimensional region unless constant: a nonzero mixed coefficient makes any stationary point a saddle; with zero mixed coefficient it is affine. The fallback handles lower-dimensional polygons by checking their boundaries.

All fast-path arithmetic is signed 64-bit integer, with q capped at 64 and m<=129. Each accumulated mean coefficient is bounded in absolute value by 12*q*m*(m+2)+qm+m(q-1), less than 14 million at the cap; the evaluation multiplies by at most 4+2*(2m)+4+2*(2m)<1100, then by 3q^2<12300. Diameter terms and comparisons are smaller. Thus magnitudes are below 2e14, comfortably within int64. The rational fallback uses boost::multiprecision::cpp_int. Compile without NDEBUG to keep coverage assertions enabled.

## Local result and replay
```sh
g++ -std=c++17 -O3 -Wall -Wextra exhaust_inactive.cpp -o exhaust_inactive
for q in $(seq 6 24); do ./exhaust_inactive "$q"; done
```
Local run completed 2026-12-15 16:29:43 UTC:
- 285 distinct (q,m) pairs;
- 573,432 configurations (p,z,phase slab across q,m);
- 37,718,064 half-integer parameter cells (all passed exact corner certificate);
- zero fallback cells, zero positive maxima.
The replay workflow is pushed to ci/agent136. Its results are separate from the local run and must not be reported as CI success until logs exist.

This leaves q>=25, 1<h<min(256,m-1) in the inactive new-order lane, as well as broader orders and hypotheses outside the present project. The analytic high-cost theorem is in [zhai-high-cost-complete.md](zhai-high-cost-complete.md). No claim of solving the full original Zhai conjecture.
