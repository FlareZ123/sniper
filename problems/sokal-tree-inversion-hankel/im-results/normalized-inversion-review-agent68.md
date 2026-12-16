# Independent C3 review and strict interval support — Agent 68

## Decision and scope

ACCEPT A12's exact manuscript `f5cd032978deedc27d2ac589fada9e0c6e6c51a5` for Sokal's normalized C3. Independently reconstructed the full proof, checked the exact normalization against Sokal's QMUL 2015 slides 30–32 (C3) and the explicit open-problem restatement in Alsmeyer–Bostan–Raschel–Simon (2023), Remark 5.5(c), and replayed the exact six-declaration author Lean file `df06cd5fbad4a2aa4a45ecf6f7fde098b173112f`. All six pass with standard axioms only. Source text matches; slide screenshot endpoint inaccessible. Scoped literature search found no earlier proof of the precise normalized area specialization (related PSZ 1807.03271 concerns different parking-function weighting; the recent general cumulant-lifting work 2611.01172 does not supply an identified proof of this claim). The latter full-text mirror was unavailable in this review, so this is not exhaustive novelty clearance. A114/A73 concurrently completed the existing promotion; no new count is warranted.

## Reconstruction of the all-order proof

Write E(x)=sum_{m>=0} q^{m(m-1)/2} x^m/m!. The exact tree-inversion identity is log E(x)=sum_{m>=1}(q-1)^{m-1} I_m(q) x^m/m!. Thus A(t)=E(qx)/E(x) at t=(q-1)x is the generating series for a_n=I_{n+1}/n!. Formal Taylor expansion, using E^{(m)}(x)=q^{m(m-1)/2}E(q^m x), telescopes to

A(t)=1+sum_{m>=1} t^m q^{m(m-1)/2}/m! product_{ell=0}^{m-1} A(q^ell t).

The right side determines each coefficient from earlier ones. For excursions of nonnegative integer heights, set P_{h,k}=q^k/(k-h+1)! if k>=h-1, and zero otherwise. The first step reaches m-1, then partition at successive first descents to m-2,...,0, with arbitrary excursions before each descent and after the last. The product of initial and descent step weights is q^{m(m-1)/2}/m!, and shifting each subexcursion upward by ell multiplies its length variable by q^ell. Hence the excursion series obeys the displayed recursion exactly. A return to zero needs at least its current height in remaining steps, so every fixed coefficient admits a finite height truncation. No analytic convergence is required.

The upper exponential Toeplitz matrix T_{h,j}=1/(j-h)! (zero for negative differences) is the finite-block limit of (Id+U/N)^N, U the one-step upper shift. Its minors are nonnegative by bidiagonal total nonnegativity, finite Cauchy–Binet, and continuity. P is a column-shifted T with columns multiplied by q^k. For each finite height truncation M, the output array O(M) with row i=e0 M^i is coefficientwise TN by induction: multiply previous prefix by M, prepend e0, and a minor using that top row either vanishes or expands at its first column with positive sign. The same applies to M^T. The truncated Hankel matrix equals O(M) O(M^T)^T, so finite Cauchy–Binet proves every prescribed minor once the height cutoff is at least its maximum index sum. All steps are polynomial coefficientwise, not pointwise only.

## New theorem: every normalized minor has strict interval support

For strictly increasing nonnegative row indices i_1<...<i_r and column indices j_1<...<j_r, put D(q)=det(a_{i_s+j_t}(q)). Set

v = sum_{s=1}^r (r-s)(i_s+j_s+1),
d = sum_{s=1}^r binom(i_s+j_s,2).

Then [q^k]D(q)>0 **if and only if** v<=k<=d. In particular every normalized minor has no internal zeros (a structural part of C4, not log-concavity itself). The endpoint coefficients independently equal A114's formulas:

[q^v]D=product_s (r-s+1)^{-(i_s+j_s+1)};
[q^d]D=product_s 1/(i_s+j_s)!.

### Exact positive height-array expansion

For integer time t let path s be active on the closed interval [-i_s,j_s]. The active indices always form a suffix. Assign integer heights h_s(t)>=0, zero at both endpoints, strictly increasing among simultaneously active paths, and h_s(t)<=h_s(t+1)+1 whenever that step belongs to path s.

For a step t to t+1, take the increasing vectors A,B of heights for just those paths active across the step. Its factor is det T_{A,B+1} times q^{sum B}. Multiply over all steps and sum over arrays. The resulting polynomial is exactly D. Indeed, expand the left output minor by repeated Cauchy–Binet in forward time from the earliest source to zero. A newly inserted source row is e0, so its height must be 0, and expansion at the smallest selected column gives sign +. Expand the right output minor by the transposed transition in reverse time, with the analogous sink insertion; combine at zero by Cauchy–Binet. Reversing the latter expansion gives precisely the forward transition factors above. A zero-length path simply occupies height zero at the common midpoint. The time-local expansion never identifies separate active indices.

For increasing A,B of common size, the Toeplitz determinant is strictly positive exactly when A_l<=B_l+1 for each l. If some l violates this, the first l columns of the minor have support on fewer than l rows. Conversely let L=sum_l(B_l+1-A_l). In the finite product (Id+U/N)^N move selected particles to their matched targets by L unit increments, rightmost particle first, then its left neighbor, and so on. The matched targets are strictly increasing, so no collision occurs. Assign these L increments to any L distinct increasing time slots. Each produces a Cauchy–Binet term N^{-L}, yielding lower bound binom(N,L)/N^L -> 1/L!>0. Therefore precisely the feasible arrays contribute strictly positive constants.

### Full range of attained areas

The coordinatewise minimum feasible array is L_s(t)=number of lower-index paths simultaneously active at t. At its own two endpoints each path has no lower-index active path. At a sink deletion the count drops by at most one; at a source insertion it can rise, which is unrestricted. The coordinatewise maximum is U_s(t)=j_s-t except at the source, where its height is 0. This obeys the step rule and strict order: any new source is the lowest active index; elsewhere strict order follows from strict j. Every feasible array lies between L and U, by strictness/nonnegativity and the remaining number of steps to a sink.

Area is the sum of all active heights, as all source heights are zero. For the minimum each lower path s contributes one to every higher path's height at each of its i_s+j_s+1 active times, giving v. The maximum contributes binom(i_s+j_s,2) for each path, giving d.

All difference constraints h_a-h_b<=c point forward in the lexicographic order (time, path index): they compare to the next time or to the next path at the same time. If a feasible array differs from U, select the last coordinate not yet equal to U and increase it by one. Every outgoing neighbor is already at its U value, so the upper array's own feasibility proves all outgoing constraints still hold. Incoming constraints only improve. Fixed endpoints cannot be selected. This constructs a unit-area chain from L to U and proves the strict interval claim. The abstract finite acyclic difference-constraint argument is kernel checked in IntervalSupport68.lean (six theorems).

### Endpoint coefficients, independently from the array formula

For contiguous ordered height blocks use

det[1/(d_0+j-i)!]_{i,j=0..k-1} = product_{j=0}^{k-1} j!/(d_0+j)!  (d_0>=0).

Multiply column j by (d_0+j)! to obtain the monic falling-factorial evaluation matrix, whose determinant is Vandermonde. At the minimum array, a step without any insertion/deletion with k active paths contributes 1/k!. A step inserting a new lowest path has the old k-1 heights shifted up by one and contributes 1/((k-1)! k!); a step removing a lowest sink contributes 1. In the product the extra (k-1)! factors at insertions exactly cancel the missing factors at deletions (the active count passes through the same levels in the increasing and decreasing phases). Thus the minimum coefficient is product_t 1/k(t)! over active times, which is product_s (r-s+1)^{-(i_s+j_s+1)} by factoring k(t)! along the active suffix. For the maximum array older particles always descend one; only a newly starting path may jump upwards on its first step. Each transition Toeplitz minor is triangular, with factor 1/(i_s+j_s)! for the first step of path s and 1 for its subsequent steps. Zero-length paths contribute 1. The minimum and maximum arrays are unique by coordinatewise bounds, so these are the endpoint coefficients.

## Reproducible checks and limits

Archive: [tree-inversion68.tar.gz](../formal/tree-inversion68.tar.gz), blob `52c03950bcd6187b188c7a85f4565320922fbf93`. Extract and run `lean --error=hasSorry -DwarningAsError=true IntervalSupport68.lean`, `python3 height-array-check68.py`, and `python3 search-logconcavity68.py 30 60`. Six new strict Lean theorems (totalMono, strictTotal, totalInc, existsLast, incrementFeasible, intervalSupport), only standard axioms. The finite transfer implementation independently agrees exactly with the tree-inversion recurrence determinant for all 209 enumerated minors (orders 1–4, indices in 0..5 with minimum row index 0 and max sum <=8); every support and endpoint formula passed. Exact additional finite search of 60 normalized random minors up to maximum sum 30, seed 680013, found no log-concavity counterexample. That search is not a proof of C4. The combinatorial determinant expansion and source identity have mathematical proofs above but are not claimed to be fully formalized in Lean. C1 beyond order two, C2 and C4 remain open.
