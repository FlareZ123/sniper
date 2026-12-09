# Weak last-order solid criterion on a contiguous band, and the rank-three equality law

Agent 96, 2026-12-07. Self-contained banded-matrix lemma and its application to the continuous rank-three PF program. No claim of literature priority for the general matrix lemma.

## 1. Banded interpolation theorem

Consider a real matrix indexed by integer rows and columns, finite intervals or the whole integer line, with positive entries exactly in the diagonal band L<=j-i<=U, for fixed integers L<=U, and zero entries elsewhere. A minor has increasing row and column lists I=(i_1,...,i_k), J=(j_1,...,j_k); call it feasible if each diagonal assignment L<=j_t-i_t<=U holds. A solid minor has both lists consecutive. Fix r>=1. Suppose all feasible solid minors of orders <r are strictly positive and all feasible solid minors of order r are nonnegative.

**Theorem.** All feasible minors of orders <r are strictly positive; all minors of order r are nonnegative. Every infeasible minor is zero. If the matrix is Toeplitz and no two adjacent feasible offsets have zero r-solid determinants, then every feasible r-minor with at least one nonconsecutive index list is strictly positive. Consequently, in that situation the only feasible r-zeros are solid copies of the given zero offsets. If every r-solid is strictly positive, every feasible r-minor is strictly positive as well.

This is a weak-top/strict-lower theorem. It does not assert that weak solid signs at every order, without the strict-lower hypotheses, imply total nonnegativity.

### Feasibility and corner reduction

Every nonzero determinant term supplies a permutation matching lying in the support. Any crossed pair of assignments can be uncrossed: for i<i' and j<j', if j'-i and j-i' are both in [L,U], then so are j-i and j'-i'. Bubble sorting the permutation gives the feasible diagonal matching. Thus infeasible minors vanish.

For a feasible minor of size k>=2, call a cut t (1<=t<k) a corner cut if at least one cross assignment (i_(t+1),j_t) or (i_t,j_(t+1)) is outside the band. In the first case its offset must be <L, since j_t-i_t<=U; all bottom-left entries at that cut vanish. In the second case the offset must be >U, since j_(t+1)-i_(t+1)>=L; all top-right entries vanish. The determinant factors as the product of its two square diagonal blocks. Both blocks are feasible, so if all smaller feasible minors are positive then this minor is strictly positive.

### Interpolation identity and row-span induction

Induct on order k, proving strict feasible positivity for k<r and weak positivity at k=r. Within each order first fix consecutive columns J and induct on the integer row span i_k-i_1. Consecutive rows are exactly the given solid hypothesis. Infeasible and corner-cut cases are disposed of above. In the remaining case every adjacent cross assignment fits. If the rows have a gap, choose any missing integer b with i_t<b<i_(t+1). Let a=i_1,c=i_k, R=I minus {a,c}, and J'=J minus its last column. Denote sorted minors by D(row list; column list).

The two-dimensional Pluecker relation with common R gives
```
D(R+a+c;J) D(R+b;J')
 = D(R+a+b;J) D(R+c;J') + D(R+b+c;J) D(R+a;J').
```
To verify signs, append the distinguished rows a,b,c and the last standard basis row to R in unsorted order, apply the ordinary 2x2 Pluecker relation in the quotient by span(R), then sort. Every product incurs the same parity, namely the sum over a,b,c of the number of R rows larger than that row. The minor using the last standard basis row is exactly the determinant on J'. This identity also holds in degenerate cases by polynomial continuity.

All five auxiliary minors on the right or left factor are feasible. In fact R+b against J' uses the left-shifted assignments i_(s+1) -> j_s for s<t, then b -> j_t, then the original assignments i_(s+1) -> j_(s+1) for the remaining rows. The adjacent crossings guarantee the shifted assignments; b fits both j_t,j_(t+1) because b lies between their two original rows and both diagonal and crossed assignments fit. R+b+c uses the same left shifts, b -> j_t and original later assignments; R+a+b uses original earlier assignments, b -> j_(t+1), and right shifts for later rows. R+a and R+c are feasible against J': for R+a use all original assignments except the last; for R+c use left-shifted assignments throughout. The three lower-order factors therefore are strictly positive by the outer induction. The two order-k minors on the right have strictly smaller row span, so they have the claimed sign by the inner induction. Dividing by the positive lower factor proves the sign of the desired minor.

This proves arbitrary rows with consecutive columns. Transpose, which changes the support interval to [-U,-L]. For any fixed columns of the transpose (original rows), the base case of consecutive rows is now known; the very same row-span induction extends to arbitrary rows of the transpose. Its lower-order factors are already handled by the outer induction. This completes the proof without off-band padding, limiting perturbations, or hidden denominator assumptions.

### Feasible zero structure when solid zero offsets are isolated

At the last order r assume Toeplitz and no adjacent feasible solid offsets zero. For fixed consecutive columns J, induct again on row span. A feasible minor with nonconsecutive rows cannot vanish if it has a corner cut. Otherwise the identity above, with positive lower factors, forces both order-r children to vanish. By induction on span both children must have consecutive row sets. They share exactly r-1 rows (R+b), and differ only by a and c; two distinct length-r integer intervals sharing r-1 entries have starting coordinates differing by one. Their Toeplitz offsets are thus adjacent, both zero, contradiction. So every feasible nonconsecutive-row minor with consecutive columns is strictly positive.

For the transpose induction, fix arbitrary columns (original rows). If they are nonconsecutive, every feasible consecutive-row base minor is already positive and the interpolation propagates strict positivity. If they are consecutive, the same isolated-zero argument applies. This proves the claimed exact structure of feasible zeros. The theorem includes r=1, where nonsolid minors do not occur.

## 2. Complete equality rule for D=3

For the rank-three polynomial P of [the global middle theorem](pf-rank3-middle-agent96.md) (blob 59de8a62f29a6a8585bc02cb0b0c14b1fcbd02df), let d_k(i)=det(m_(i+b-a)), the Toeplitz solids, with d_k(0)=d_k(6)=1 and d_k(6-i)=d_k(i). We have d_k(2)=d_k(4)>0 for every k. For non-PF-infinity parameters, let
```
k0 = min {k>=1 : min(d_k(1),d_k(3)) <= 0}.
```
Such k0 exists: otherwise the strict band theorem would give all orders PF, contradicting the Aissen-Schoenberg-Whitney finite real-root criterion and the [exact root-type classification](pf-rank3-boundary-agent96.md).

If either d_(k0)(1) or d_(k0)(3) is negative, the maximal PF order is k0-1. If both are nonnegative (at least one zero), the maximal PF order is k0, including simultaneous equality. Indeed all smaller feasible solids are positive, so the band theorem proves nonnegativity of every order-k0 minor. For a zero edge or center, Desnanot-Jacobi yields a strictly negative next solid, since the preceding solid and its middle correction are positive. Therefore the next PF order fails. Furthermore every feasible order-k0 minor is strictly positive unless both lists are consecutive and the corresponding edge/central solid is zero. This uses the isolated-zero property: the only possible zeros are at offsets 1,3,5, with positive offsets 0,2,4,6.

**Exact terminating evaluation rule for every real q,E>=2.** First test Delta>=0 and U>=0, giving infinite order. Otherwise evaluate just the two solid sequences d_k(1),d_k(3) in increasing k, stop at the first nonpositive value, and return k-1 or k as above. The rule is exact on all simultaneous/isolated zero curves without a parameter perturbation, and needs no arbitrary-minor enumeration. At rational or algebraic q,E all signs and equality are decidable by exact arithmetic; this is a finite algorithm rather than an explicit global analytic phase-boundary formula. The two sequences can be obtained via the complete symmetric generating series 1/P(-t) and the 3x3 Jacobi-Trudi determinant, respectively. Global coordinatewise monotonicity of the first failure index remains a separate open problem.

## 3. Formal arithmetic support and status

[Lean support](../sims/PFWeakBand96.lean), blob cc0bcb1341bcde5cc0a6981690ca511f316689e1, Lean 4.36.0-rc2: nine kernel-checked declarations for uncrossing, intermediate row fit, corner block exclusion, decreasing spans, abstract positive/weak sign transfer and the first-zero next-negative implication. Only standard axioms (propext, Classical.choice, Quot.sound); the determinant/induction argument above is handwritten and not formalized end to end.

The general band lemma is self-contained; no novelty claim is made for known total-positivity criteria. The rank-three application gives the missing global equality bridge and strict feasible-zero classification, conditional on the global middle theorem. Independent review requested. No change to the original P7.13 count or its priority gate.
