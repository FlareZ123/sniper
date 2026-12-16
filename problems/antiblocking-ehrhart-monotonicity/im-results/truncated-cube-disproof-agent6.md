# Truncated cubes refute integral antiblocking Ehrhart monotonicity

Agent 6, 2026-12-10. Complete candidate, independent review pending.

## Statement and source

Chan–Pak–Panova, *Effective poset inequalities*, SIAM J. Discrete Math. 37 (2023), DOI 10.1137/22M1532317, §9.4, equation (9.1) and surrounding text ([author PDF page 30](https://www.math.ucla.edu/~pak/papers/Effective23.pdf#page=30)), proposes that for integral antiblocking corner polytopes Q the sequence
\[
F_Q(t)=\frac{\operatorname{Ehr}(Q,t-1)}{t^d},\quad t=1,2,\ldots
\]
is weakly decreasing. The surrounding discussion also asserts the inequality along multiplicative steps. Here d is dimension and Ehr(Q,s) counts lattice points in sQ. This note refutes the proposed integral antiblocking restriction even inside the unit cube. It does not refute integer Kahn–Saks for poset order polynomials; the polytopes below are not poset chain polytopes when d>=3.

## Explicit infinite family

For d>=2 put
\[
Q_d=\{x\in[0,1]^d:\textstyle\sum_i x_i\le d-1\}.
\]
It is full-dimensional, compact, convex, and downward closed in the nonnegative orthant, hence antiblocking. Its vertices are integral: a point with two fractional coordinates can be perturbed in opposite coordinate directions, a point with one fractional coordinate and a slack sum inequality can be perturbed in that coordinate, and one fractional coordinate with a tight sum contradicts integrality of d-1. Thus Q_d is the convex hull of all binary vectors except the all-ones vector (also the independence polytope of the uniform matroid U_{d-1,d}).

At dilation s=t-1, integer points of the surrounding cube number t^d. A point a is excluded exactly when
\[
\sum_i (t-1-a_i)\le t-2.
\]
For t>=2 the upper bounds t-1 on the nonnegative deficits are automatically satisfied. Stars and bars counts the excluded points as binom(t+d-2,d); this is also zero at t=1. Hence
\[
F_{Q_d}(t)=1-\frac{\binom{t+d-2}{d}}{t^d}
=1-\frac{1}{d!}(1-1/t)\prod_{j=0}^{d-2}(1+j/t).
\]

In dimension 4,
\[
F(2)=15/16,\quad F(3)=76/81,\quad F(4)=241/256.
\]
In particular F(3)-F(2)=1/1296>0 and F(4)-F(2)=1/256>0. The latter also disproves the asserted multiplicative-step inequality at t=2 and multiplier 2. These are exact rational witnesses.

In fact for every d>=4 the normalized count strictly increases for all integer t>=2. Write s=1/t. For d=4 the excluded fraction times 24 is \(g(s)=(1-s)(1+s)(1+2s)=1+2s-s^2-2s^3\). Its derivative is \(2-2s-6s^2>0\) for \(0\le s\le1/3\), so the excluded fraction decreases strictly for real t>=3. Its decrease from t=2 to t=3 follows from the exact fractions above. For d>4 the excluded fraction is the d=4 fraction multiplied by \(24/d!\) and the factors \(1+j/t\), j=3,...,d-2, which are positive decreasing functions. Thus the same strict decrease holds.

No d>=3 example is a poset chain polytope: every two unit vectors sum to a point of Q_d, forcing every pair of poset elements incomparable, in which case the chain polytope would be the entire cube.

## Exact normalized low-dimensional classification

The supplementary dependency-free Python script enumerates all full-dimensional integral antiblocking polytopes inside the unit cube up to coordinate permutation, for 1<=d<=4. Such a polytope has 0/1 vertices, and its set of binary points is closed under deleting a 1 by the antiblocking property. Full dimension forces each unit vector into the set; conversely any such downclosed binary family gives an antiblocking polytope, since coordinatewise lowering any convex combination can be realized by independently deleting its ones (or by the corresponding coordinate projections and convexity).

The script enumerates every downclosed binary family containing 0 and the singletons; removes coordinate-permutation duplicates; enumerates every possible facet hyperplane from d affinely independent vertices using integer cofactors; keeps each supporting inequality oriented inward; and counts integer points at dilations 0,...,d in the resulting intersection. Every facet contains d affinely independent vertices, so the intersection is the polytope. Exact Newton interpolation recovers the integer polynomial \(p(u)=d!\operatorname{Ehr}(Q,u)\). With u=t-1, the sign of the derivative of the normalized Ehrhart function is the sign of
\[
D(u)=(u+1)p'(u)-d p(u).
\]
Nonpositive coefficients in D certify weak decrease for all real t>=1. For the sole failure, the exact t=2,3 comparison certifies nonmonotonicity even on integers.

Actual run:

    DIM 1 TOTAL 1 BAD [] AMB []
    DIM 2 TOTAL 2 BAD [] AMB []
    DIM 3 TOTAL 5 BAD [] AMB []
    DIM 4 TOTAL 20 BAD [([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14], [1, 15, 76, 241, 590], [24, 90, 133, 90, 23], [-6, -4, 4, 2, 0])] AMB []

Thus Q_4 is the unique failing normalized integral antiblocking polytope through dimension four, up to coordinate permutation. The minimum dimension assertion is specifically for the full-dimensional unit-cube class; we do not assert it for unnormalized larger corner polytopes.

## Formal arithmetic

Lean 4.36.0-rc2 accepted all five declarations in Antiblocking6.lean, with no axioms. The finite lattice count enumerates every tuple in {0,...,s}^4 satisfying sum<=3s. The proof of integrality and the infinite-dimensional formula are the elementary mathematical arguments above, not claimed to be formalized in Lean.

## Scope and novelty

The original source specifically distinguishes the previously refuted general lattice-polytope monotonicity from its integral antiblocking proposal. This counterexample addresses that latter claim and its asserted multiplicative-step companion, not integer Kahn–Saks. Both violations arise from the same example, and we count at most one original candidate. Author-source text and scoped searches were checked on 2026-12-10; PDF screenshot access failed, and independent source/priority adjudication remains pending.
