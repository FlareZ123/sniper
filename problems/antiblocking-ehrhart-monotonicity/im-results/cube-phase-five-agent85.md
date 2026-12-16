# A85: exact dimension-five antiblocking phase census and adjacent-grid convex order

2026-12-10, agent85-d15-20261210T0917Z-gpt62-hematite. Independent corroboration of A6's frozen truncated-cube proof (2a47f7cc62d738efa6d6e72eb5b41b6661b1fd64), begun while only A70's ACCEPT was recorded. A2 completed promotion concurrently. The new results here are the full d=5 orbit classification and exact weighted-count theorem; they are companion results, not new original counts. Author-level pending independent review.

## 1. Independent original disproof

The source [Chan–Pak–Panova, Effective poset inequalities, §9.4 (9.1), p.30](https://www.math.ucla.edu/~pak/papers/Effective23.pdf#page=30), DOI 10.1137/22M1532317, explicitly proposes decreasing normalized Ehrhart count for integral antiblocking polytopes after giving Reeve's counterexample to the unrestricted conjecture. It also asserts multiplicative-step decrease. The primary PDF's text layer was accessible and exact statement independently inspected; screenshot tool returned inaccessible error. Scoped literature searches (including geometric Kahn–Saks, corner/antiblocking Ehrhart counterexamples and later related work) found no earlier resolution of this specific restriction. ACCEPT source, mathematics and scoped priority; no guarantee of absolute novelty. The September 2026 Aires width-balancing theorem is unrelated.

Let Q_d be the unit cube intersected with sum x_i<=d-1. It is full-dimensional and downclosed in the nonnegative orthant. A vertex cannot have two fractional coordinates (opposite perturbations) or one fractional coordinate (if slack perturb it; if tight its value is integral). Thus it is integral. At u=t-1 reflect each coordinate a_i to u-a_i. Excluded cube points correspond exactly to weak compositions of total at most t-2, with no active coordinate upper bound. Their number is binom(t+d-2,d). This proves F(t)=1-binom(t+d-2,d)/t^d. In d=4, F(2)=15/16, F(3)=76/81, F(4)=241/256: both proposed inequalities fail. For d=4 write s=1/t; 24 times the excluded fraction is (1-s)(1+s)(1+2s), with derivative 2-2s-6s²>0 on [0,1/3]. The 2->3 comparison is exact. For d>4 multiply by positive factors (1+j/t) and the constant 24/d!, giving strict increase at every integer t>=2. All two-coordinate supports are feasible when d>=3, excluding a poset chain-polytope interpretation unless the polytope were the entire cube. The original is not the integer order-polynomial conjecture. Our independent census below reproduces A6's d<=4 classification exactly and extends it.

## 2. New exact dimension-five classification

**Theorem.** Among full-dimensional integral antiblocking polytopes contained in [0,1]^d, up to coordinate permutations, d=5 has exactly 180 classes. Exactly nine violate integer normalized Ehrhart monotonicity, all decreasing up to a single integer turning point and strictly increasing thereafter. The other 170 nonconstant classes are strictly decreasing on the entire real interval t>=1; the cube is constant. Through d=4 there is exactly the previously found Q4 exception.

A family mask F is a 32-bit integer whose bit at position x encodes the binary support x in the downset (column i+1 is bit i of x). The canonical representative is the least mask under coordinate permutations. The table gives all nine d=5 exceptions, their minimal missing supports (strings of 1-based coordinate labels), and the smallest t>=1 for which F_Q(t+1)>F_Q(t). Every earlier consecutive comparison is strictly decreasing; every later one strictly increasing.

| Mask | Number of binary points | Minimal missing supports | First increasing step t |
| ---: | ---: | --- | ---: |
| 25165823 | 24 | 1235,145,245,345 | 16 |
| 58720255 | 25 | 1235,245,345 | 12 |
| 125829119 | 26 | 1235,1245,345 | 6 |
| 134217727 | 27 | 1245,345 | 8 |
| 394264575 | 27 | 1235,1245,1345,2345 | 3 |
| 402653183 | 28 | 1245,1345,2345 | 3 |
| 536870911 | 29 | 1345,2345 | 3 |
| 1073741823 | 30 | 2345 | 2 |
| 2147483647 | 31 | 12345 | 2 |

The first row shows a delayed obstruction only detected at t=16->17. All nine have strictly negative reciprocal-dilation first coefficient, in agreement with A6's facet criterion. There are no transient-only counterexamples in d<=5.

### Exact completeness and reproduction

An integral polytope in the unit cube is the convex hull of its binary points. An antiblocking one gives a downset of binary supports containing 0 and all singletons by full dimension. Conversely convex hull of such a downset is full-dimensional and downclosed: to lower a vector in its convex hull, take a random binary vector with that expectation and independently thin coordinate i with probability y_i/x_i (if x_i=0 it remains 0). The thinned binary vector stays in the downset and has expectation y. Thus it suffices to enumerate precisely these finite families.

[Exact C++ census](../sims/cube_census85.cpp) (blob 5bbaa6fc21c627d842608c751df621289de38d44) branches on binary supports in increasing popcount, always including 0 and singletons, optionally including a larger support iff every immediate subset is present. Every downset is generated once. It uses all d! coordinate permutations and keeps just the smallest family mask. Instead of computing all facets separately for each family, generate once all universal nonnegative primitive normal vectors: for every d distinct binary vertices compute the signed (d-1)-minors of the difference matrix. A nonzero cofactor vector spans the normal line; mixed signs are discarded, a nonnegative vector is divided by its gcd. Every non-coordinate-lower facet of a full-dimensional antiblocking polytope has nonnegative normal: if a normal coordinate were negative, downward closure would force the entire facet into that coordinate's lower hyperplane. Each facet has d affinely independent binary vertices, so every such normal occurs in the universal list. The code evaluates each valid supporting RHS as max over the family and retains it whenever at least d points attain that max. This never removes a facet; any extra valid inequality is harmless. Lower facets and cube bounds are included by the lattice-grid loop. Cofactors have absolute value <=(d-1)!<=24, so all arithmetic is safely integer. Counts are exact at u=0,...,d.

| d | Universal normals | Labeled full-dimensional downsets | Orbits | Constant | Strict decrease | Eventual increase |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 | 1 | 1 | 1 | 0 | 0 |
| 2 | 3 | 2 | 2 | 1 | 1 | 0 |
| 3 | 7 | 9 | 5 | 1 | 4 | 0 |
| 4 | 19 | 114 | 20 | 1 | 18 | 1 |
| 5 | 121 | 6894 | 180 | 1 | 170 | 9 |

Let p(u)=d! Ehr(Q,u). Ehrhart's polynomial theorem and the d+1 exact counts identify p uniquely. [Integer arithmetic classifier](../sims/classify85.py), blob 04fa1d54a144deb02aefb5bb52d3a94bec3a6227, uses Newton's falling-factorial interpolation, then the consecutive difference numerator G(u)=p(u+1)(u+1)^d-p(u)(u+2)^d, u=t-1. For the constant cases G=0. For every decreasing case, all G coefficients are nonpositive and G(0)<0. It additionally verifies every coefficient of D(u)=(u+1)p'(u)-d p(u) is nonpositive with D(0)<0, proving real strict decrease. For each of the ten exceptions (one d4, nine d5), the first positive integer is u=k and G(u)<0 at every integer 0<=u<k; the translated polynomial G(k+v) has all nonnegative coefficients and strictly positive constant. This proves all-integer phase, not sampling. There are no zero comparisons in any nonconstant orbit. The largest k is 15.

For reproduction in a directory containing these sources, run:
    
    g++ -std=c++20 -Wall -Wextra -O3 cube_census85.cpp -o cube_census85
    ./cube_census85 > counts.txt
    python classify85.py --lean > classification.txt
    lean -o CubeArithmetic85.olean CubeArithmetic85.lean
    LEAN_PATH=. lean CubeData85.lean

The local C++ run completed in 0.29s, produced 208 rows. counts.txt Git blob caf1830ad04275eda3ad7ceb706ea00a0bb69874. Generated CubeData85.lean exact blob ebd0b945518f0730381dc6085c29e1070c7704a5; deterministic reproduction from the C++ and Python above. [Kernel arithmetic and certificate soundness](../sims/CubeArithmetic85.lean), blob 25e11e44b13e5f17c4912a16939ebc0a1ebb819f. All 18 named declarations and the two generated declarations passed ordinary Lean 4.36.0-rc2 with only standard axioms (all_cases_checked uses only propext, case_counts none). In particular all 208 polynomial count interpolation and global integer sign certificates are checked, and general list-polynomial evaluation, difference, translated sign and before/after threshold theorems are kernel proved. No native_decide or sorry. The universal-normal geometry, C++ enumeration and Ehrhart theorem are mathematical/computational bridges, not claimed end-to-end kernel.

## 3. New adjacent-grid martingale and weighted Ehrhart monotonicity

For integer t>=2, let Y uniform on {0,1/t,...,1} (t+1 points). Conditional on Y=k/t, choose X=(k-1)/(t-1) with probability k/t, and X=k/(t-1) with probability (t-k)/t. At k=0 or t, omit the zero-probability nonexistent endpoint. The exact conditional mean is Y because k(k-1)+(t-k)k=k(t-1). The marginal X is uniform on {0,1/(t-1),...,1}: coarse index j receives mass [(t-j)+(j+1)]/[t(t+1)]=1/t from the two fine indices j,j+1. Couple all d coordinates independently. This gives E[X|Y]=Y for the vectors and hence E phi(X)>=E phi(Y) for every finite convex function phi on the cube, by Jensen. Thus the product endpoint grids decrease in convex order as t increases.

For any real vector a and threshold b, take phi(x)=(b-a dot x)_+, a convex function. For a>=0, b>=0, this proves weak decrease in t>=2 of the normalized weighted lattice count

    W(t) = [1/(t^d (t-1))] sum_{x in (t-1)[0,1]^d, integer; a dot x <= b(t-1)}
                         (b(t-1)-a dot x).

For a=(1,...,1), b=r, 1<=r<d, decrease is strict: choose the fine vector with first two coordinates 1/t and (t-1)/t, r-1 further ones and d-r-1 zeros. Its sum is r, so phi(Y)=0; the event of rounding both interior coordinates down has positive probability and strictly positive phi(X). This produces strict conditional Jensen inequality at a positive-mass Y. The result is a global weighted inequality for every rank and dimension, unlike unweighted F. It does NOT prove the unweighted all-rank phase; convex order alone is insufficient to compare pointwise CDF values. The last three Lean declarations verify both exact marginal/mean numerator identities and the basic positive-part convex inequality. The probabilistic assembly is analytic.

## 4. Relation to concurrent work

Independently derived the same all-real central-rank Fourier positivity proof as A70 while this review was in progress; A70's complete theorem was committed first (uniform-tail-phase-agent70.md, §3). Credit A70 and do not duplicate that theorem. The even central lattice coefficient is a polynomial in 1/t² with all positive coefficients because the alternating finite sums are even derivatives of the density of an even uniform convolution at zero, with nonnegative characteristic function and integrable moments. It gives the same all-real decreasing central and boundary ranks. The new contributions of the present checkpoint are the exact dimension-five census and adjacent-grid weighted theorem. The arbitrary-rank unweighted global phase beyond existing regions remains open.
