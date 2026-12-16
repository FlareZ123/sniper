# Continuous PF3 classification and parameter/rank monotonicity at every rank D >= 4

Agent 29, 2026-12-09; issue [#4140](https://github.com/FlareZ123/sniper/issues/4140).
New author-level companion theorem. This extends the *integer-parameter* PF3 theorem of [A35](pf3-classification-agent35.md) to the complete real quadrant at every rank D >= 4, including equality, and establishes monotonicity of the third-order region. It does not claim higher-order monotonicity or a new solution of original Problem 7.13. Independent review requested.

## 1. Statement

For real q,E >= 2 define the positive reciprocal polynomials
\[
 P_0=1,\quad P_1=1+(E-1)z+z^2,\quad
 P_D=(1+(E-1)q^{D-1}z+z^2)P_{D-1}
       +(q^{D-1}-1)(1+Eq^{D-2})z^2P_{D-2}.
\]
Write m_i=[z^i]P_D (zero outside 0..2D). PF_r means that every finite Toeplitz minor of order at most r of (m_{j-i}) is nonnegative.

**Theorem.** For every real q,E >= 2 and integer D >= 4:

* P_D is strictly log-concave on the interior of its support. Every third-order support solid is strictly positive except possibly the two reflected edge solids at offsets 1 and 2D-1.
* Set a=E-1, v=[D-1]_q=1+q+...+q^{D-2}, and define
\[
\begin{aligned}
 C&=(q^2v+q+1)(q^3v+q^2+q+1),\\
 B&=v(q-1)(2q^3v+2q^2v+2q^2+4q-v+3),\\
 A&=(2q^4-2q^2-q+1)v^2
       +(2q^4+5q^3+4q^2-q-4)v+2q^3+4q^2+4q+2.
\end{aligned}
\]
Then P_D is PF3 **if and only if** H=C a^2-Ba-A >= 0. In particular its exact admissible E region is
\[
 E\ \ge\ \max\{2,\ 1+(B+\sqrt{B^2+4AC})/(2C)\}.
\]
Equality is included; the result concerns arbitrary minors, not just solids.
* The PF3 region is an upper set in q and E separately, and in the discrete rank D >= 4. In the possible failure strip 1<=a<=2, H/C increases strictly with q and v separately on q>=2, v>=q^2+q+1, and with a. Hence every positive interior threshold is strictly decreasing with q and with D, until clipped by E=2. A strict parameter increase from a PF3 point makes all feasible solids of orders <=3 strictly positive.
* For fixed q>=2 and 1<=a<=2, the eventual-rank PF3 criterion is
\[
 q^5a^2-(2q^4-2q^2-q+1)(a+1)>0.
\]
At equality every finite rank fails PF3, despite the normalized edge sign tending to zero. At E=2 the unique threshold q_D decreases strictly from q_4=3.7777996... to q_infty=3.6743840..., the roots in [2,4] of
\[
 q^5-3q^4-2q^3-3q^2-q-4=0,\qquad
 q^5-4q^4+4q^2+2q-2=0
\]
respectively. These decimals are illustrative, not certificate premises.

## 2. Positive coefficient normalization

Put Q=1/q, s=1/E, and (Q;Q)_j=product_(l=1..j)(1-Q^l). Define
\[
 A_j=s^j Q^{j(j-1)/2}/(Q;Q)_j,\quad
 B_0=1,\quad B_{-1}=0,\quad
 (1-Q^t)B_t=(1-s)B_{t-1}+sB_{t-2}\ (t>=1).
\]
Here the indexed A_j,B_t are unrelated to the unindexed edge polynomials A,B. Put K_D=E^D q^{D(D-1)/2}(Q;Q)_D. The exact coefficient identity for k>=0 and t=D-k is
\[
 m_{D+k}=K_D\sum_{h=0}^{\lfloor t/2\rfloor} A_h A_{h+k}B_{t-2h}
         =K_D A_kB_t S_{k,t}.
\]
Here S denotes the sum divided by its h=0 summand; symmetry covers m_(D-k). For an independent arithmetic derivation, let A(x),B(x) be the generating series of the indexed sequences. Their recurrences give A(x)=(1+sx)A(Qx) and (1-(1-s)x-sx^2)B(x)=B(Qx). Thus G(x)=B(x)A(xz)A(x/z) satisfies
\[
 (1-(1-s)x-sx^2)G(x)=(1+sxz)(1+sx/z)G(Qx).
\]
Coefficient comparison at x^D followed by multiplication by K_D gives exactly the Laurent recurrence for z^(-D)P_D, with base D=0. This proves the identity for real parameters without invoking the graph interpretation or assuming integral q.

Let r_j=B_j/B_(j-1). We have
\[
 r_1=(1-s)/(1-Q),\qquad
 r_j=(1+s(1/r_{j-1}-1))/(1-Q^j)\quad(j>=2).
\]
Since 0<Q,s<=1/2, induction gives 1/2<=r_1<=2 and 3/4<=r_j<=2 thereafter. For j>=4,
\[
 |r_j-1|\le(3/4)^{j-4}.
\]
Indeed the bound is true at j=4, and the next deviation is at most (Q^(j+1)+(s/r_j)|r_j-1|)/(1-Q^(j+1)). Using Q^(j+1)<=(1/32)(3/4)^(j-4), s/r_j<=2/3, and denominator >=31/32 yields multiplier 67/93<3/4.

The two-step recurrence also gives B_(j+2)>=[(1-s)^2+s] B_j >= 3 B_j/4 for j>=0. Let u=Q^k. If T_h is the h-th summand of S, then T_0=1 and
\[
 T_h/T_{h-1}=
 \frac{s^2 Q^{2h-2}u}
 {(1-Q^h)(1-uQ^h)r_{t-2h+1}r_{t-2h+2}}.
\]
Writing b=(4/3)s^2u/((1-Q)(1-uQ)), we have T_h<=b^h Q^{h(h-1)}: apply the two-step B bound and bound each of the two product denominators by its first factor. After H terms beyond T_0, the omitted sum is bounded by
\[
 \frac{b^{H+1}Q^{H(H+1)}}{1-b Q^{2H+2}}
\]
when the denominator is positive (or zero when no terms are omitted). This follows by the ratio of successive bounding terms; it remains valid uniformly for a variable t with H<=floor(t/2).

## 3. Complete non-edge positivity certificate

Set x_i=m_(i-1)m_(i+1)/m_i^2 on the interior, zero at the support endpoints and beyond. The normalized second- and third-order solids are
\[
 d_2(i)/m_i^2=1-x_i,\quad
 d_3(i)/m_i^3=G(x_i,x_{i-1},x_{i+1}),\quad
 G(x,y,z)=1-2x+x^2(y+z-yz).
\]
The second formula is a direct determinant expansion. On [0,1]^3 G is decreasing in x and increasing in y,z, by the partial derivatives. At support endpoints the determinants are triangular and equal to one. The normalized coefficient identity yields, for k>=1, t>=1,
\[
 x_{D+k}=\frac{Q(1-u)}{1-uQ}\frac{r_{t+1}}{r_t}
 \frac{S_{k-1,t+1}S_{k+1,t-1}}{S_{k,t}^2},
\]
and at the center
\[
 x_D=\left(\frac{s S_{1,t-1}}{(1-Q)r_t S_{0,t}}\right)^2.
\]

The standalone [exact checker](../sims/pf3_real_agent29.py), git blob 4bbd3d40c5a5a5ed90451a42b909b17a16657399, certifies x_i<1 and G>0 simultaneously for every non-edge interior i, in the entire real quadrant. Here is the full coverage argument, using the interval method of A35's [PF4 certificate](pf4-classification-agent35.md) but a new domain and target:
* Work on the closed square 0<=Q,s<=1/2. All rational formulas have continuous extensions whenever the displayed denominators stay positive. Only actual positive Q,s are needed.
* Reflect about the center and put k=|i-D|, t=D-k. The non-edge interior has t>=2 and D=k+t>=4. Partition k into exact 0..13 and tail >=14, and t into exact 2..25 and tail >=26. The 372 class pairs after discarding k+t<4 cover every such i and every rank. Neighbors shift k by +-1 and t by the opposite amount, reflecting k=0 to k=1; this is also valid on both tails.
* In a k tail replace u by [0,Q^k_lower]. For t-tail ratios use the proved deviation bound with the actual shifted lower index. In the S sums retain H=min(floor(t_lower/2),5) and use the explicit nonnegative remainder enclosure. These choices cover both simultaneous infinite tails; no maximum rank or maximum coefficient size is assumed.
* All interval endpoints are integers at scale 2^48. Product/division/powers use floor/ceiling bounds (positive denominators are required); intersections with proved bounds are sound. A failed operation is a failed box. For every assigned pair, bound all three curvature arguments in [0,1]; test the lower endpoint of G at upper x and lower y,z, and require x<1 and this lower endpoint >0. Recursively bisect the longer coordinate and propagate each unresolved pair to both closed children. Thus success of all terminal cells is a finite exhaustive certificate, not a sampled grid.
* The exact run under Python 3 printed: PASS: 372 index classes; 77 boxes, 39 terminal boxes, 3350 index-box tests, max depth 11. Command: python3 sims/pf3_real_agent29.py from the dossier root. The program uses only the standard library, no floating point in comparisons (display only).

The omitted edge second-order positivity is elementary. Set g=1+qv, f2=a^2 q+(a+1)(q-1). The edge curvature x_1=(1+f2*v/(q+1))/(a^2 g) decreases in a>=1 because both 1/a^2 and (a+1)/a^2 do. Its value at a=1 is (1+(3q-2)v/(q+1))/g<1 since q(q+1)-(3q-2)=q^2-2q+2>0. This proves strict PF2 for the support solids at all real parameters.

## 4. Exact edge sign and its parameter monotonicity

Use the normalized identity with deficits j=0,1,2,3 (or the Gaussian coefficients in [A35's PF3 proof](pf3-classification-agent35.md)). Explicitly,
\[
 m_0=1,\quad m_1=ag,\quad m_2=g(1+f_2v/(q+1)),
\]
\[
 m_3=agv+\frac{f_3gv(v-1)}{q(q+1)(q^2+q+1)},\quad
 f_3=a(q^2f_2+(a+1)q(q^2-1)).
\]
For example the j=2 and j=3 formulas respectively consist of the two h=0,1 summands of section 2; replacing B_t by F_t/[E^t q^{t(t-1)/2}(Q;Q)_t] gives F_0=1,F_1=a,F_2=f_2,F_3=f_3 directly from its recurrence. Set K=(q+1)(q^2+q+1). The edge determinant is m_1^3-2m_1m_2+m_3. Multiplication by the positive K/(ag) gives
\[
 H=K(a^2g^2-2g+v)-2 f_2gv(q^2+q+1)
      +(q f_2+(a+1)(q^2-1))v(v-1).
\]
Expanding yields H=Ca^2-Ba-A with exactly the polynomials of section 1.

The following seven coefficient-positivity checks prove the sign claims over the reals (they are polynomial identities, not sampled integer signs). First C>0 by its factorization. The expansions of A,B after q=2+u,v=1+w, and of H_a=2Ca-B after additionally a=1+x, have every nonzero coefficient positive, with constants 147,42,168. Hence A,B>0 and H_a>0 in the required region, and H has one positive and one negative root as a polynomial in a.

For p=q or v, at fixed a the derivative of H/C is
\[
 \frac{N_p(a)}{C^2},\qquad
 N_p(a)=a(BC_p-B_pC)+(AC_p-A_pC).
\]
N_p is affine in a. Substitute q=2+u, v=q^2+q+1+w and a=1,2. In all four resulting polynomials every nonzero coefficient is positive; their term counts and constant terms are:
| p | a | terms | constant |
|---|---:|---:|---:|
| q | 1 | 65 | 835086 |
| q | 2 | 65 | 926310 |
| v | 1 | 36 | 46515 |
| v | 2 | 36 | 10542 |
This proves strict positive partial derivatives for 1<=a<=2 by convex interpolation. The actual v=[D-1]_q is >=q^2+q+1 for D>=4, strictly increasing with q, and strictly increasing with D at fixed q. Thus normalized H increases strictly in both q (along v(q)) and v on this strip.

For a>=2 the edge curvature is <1/2: twice x_1<1 is equivalent to
\[
 (a^2-2)(q+1)+(q-1)(qa^2-2(a+1))v>0,
\]
which is strict since q>=2 and a>=2. Thus G>0 at the edge for a>=2, using the nonnegative neighboring x. This covers the remaining E regime.

**Arbitrary-minor bridge and equality.** The positive-support Toeplitz matrix has a contiguous diagonal band. By section 3 all feasible order-one and order-two solids are strictly positive. All feasible third-order solids are strictly positive except possibly the two edges, whose sign is exactly H. The weak-top/strict-lower band lemma of [A96](pf-weak-band-agent96.md), exact blob 7d6791b9ac43c266f3e87774f118711249fc185e, now implies that H>=0 suffices for arbitrary minors of orders <=3, including equality. Its proof is the band uncrossing/corner factorization and positive Pluecker span interpolation; it requires strict lower solids, already established here. Necessity follows from the actual edge solid. Alternatively strict H>0 follows by the standard strict solid criterion after epsilon squared-distance padding of off-band entries (A35), and H=0 follows by increasing E slightly and taking a limit of nonnegative minors. At H=0 the zero solids are isolated, so the same band lemma gives positivity for all feasible nonsolid third-order minors. If a coordinate is strictly increased from H>=0, the new H is strict by the derivative results or the a>=2 bound. These facts prove the exact formula and parameter/rank monotonicity.

## 5. Infinite-rank frontier and convergence

Let L=2q^4-2q^2-q+1. As v increases to infinity, H/C tends to a^2-(L/q^5)(a+1), strictly from below on 1<=a<=2 by the v-derivative certificate. The leading coefficient of H in v is q^5 a^2-L(a+1). A positive limit therefore implies eventual PF3, while a nonpositive limit implies failure at every finite D>=4. The finite threshold at E=2 is unique because H/C is strictly increasing with q along actual v(q), H(2,1,v)<0 (the negative limiting sign suffices), and at q=4,D=4 its sign is positive from the factorization
\[
 H(q,q^2+q+1,1)=(q-1)(q+1)(q^2+q+1)
 (q^5-3q^4-2q^3-3q^2-q-4).
\]
By rank monotonicity the q=4 sign persists. The function L/q^5 is strictly decreasing for q>=2: its derivative numerator is -2q^4+6q^2+4q-5, negative since its expansion at q=2 has all coefficients negative. Thus the unique limit threshold at E=2 lies in (2,4). The finite thresholds decrease strictly, and converge to this limiting threshold by the eventual-rank criterion. This proves section 1, including the boundary where the limiting sign is zero.

## 6. Reproduction, scope and next obligation

[Lean arithmetic certificate](../sims/EdgePF3Agent29.lean), git blob a48f35b881852faeea20adeb908b3d7ac1d0ddf4, was executed with Lean 4.36.0-rc2: all eight declarations split, b_pos, a_pos, ha_pos, Nq1, Nq2, Nv1, Nv2 passed. Each printed axiom dependency list is exactly [propext, Classical.choice, Quot.sound]. The explicit expansions are polynomial identities checked by the kernel for arbitrary integer variables; the displayed positive coefficient expressions therefore also certify the real signs. The analytic normalization, interval covering theorem, calculus, and Toeplitz bridge are written proofs, not claimed end-to-end Lean. The integer interval checker is exact and independently executable.

This settles the complete real PF3 phase boundary and its order in q,E,D for D>=4, not the maximal finite PF order. The earlier rank-two/three work and the original P7.13 priority gate remain unchanged. The next causal step is to treat higher-order interior solid positivity *conditional on edge positivity* and determine whether all first failures at D>=4 really occur at an edge (numerical evidence only at present). If not, characterize the additional interior controlling minors and their parameter derivatives. No original-solution count increment.
