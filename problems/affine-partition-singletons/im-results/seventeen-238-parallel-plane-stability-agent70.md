# F17 mass-238 parallel-plane stability

**Status:** author-level structural theorem; no mass-238 nonexistence claim and no change to the unconditional singleton interval. The result isolates the exact parallel-plane profile forced by a plane attaining the dense-plane bound.

## Theorem

Assume a tight irreducible affine partition of \(AG(3,17)\) has 275 line blocks and 238 singleton blocks. Use the established dense-plane theorem that every affine plane contains at most 14 line blocks.

Fix any parallel class \(P_0,\ldots,P_{16}\) of affine planes. Let:

- \(a_t\) be the number of line blocks contained in \(P_t\);
- \(T\) be the number of line blocks transverse to this plane class;
- \(h_t\) be the number of singleton blocks in \(P_t\);
- \(S=\sum_t a_t\), and \(\delta=238-S\).

If some plane in the class contains 14 line blocks, then

\[
0\leq\delta\leq14,\qquad T=37+\delta.
\]

For every \(t\),

\[
h_t=14-\delta+17(14-a_t).
\]

Consequently:

1. At least \(17-\delta=54-T\) planes contain exactly 14 line blocks.
2. Every such plane contains exactly \(14-\delta=51-T\) singleton points.
3. Every other plane contains at least \(31-\delta=68-T\geq17\) singleton points.
4. At most \(\delta=T-37\) planes contain fewer than 14 line blocks.

In particular, at least three parallel planes attain the 14-line maximum.

## Proof

A line block is either parallel to the plane direction and contained in exactly one \(P_t\), or transverse and meeting every \(P_t\) in one point. The \(T\) transverse blocks meet each fixed plane in distinct points, disjoint from its contained line blocks, because the partition blocks are pairwise disjoint.

Each contained line contributes 17 points. Thus, for every \(t\),

\[
h_t+17a_t+T=289,
\qquad
S+T=275.
\]

By the dense-plane theorem, \(a_t\leq14\), so \(S\leq17\cdot14=238\). If \(a_{t_0}=14\), nonnegativity of \(h_{t_0}\) gives

\[
0\leq h_{t_0}=289-238-T=51-T,
\]

hence \(T\leq51\) and \(S=275-T\geq224\). Therefore \(\delta=238-S=T-37\) lies between zero and fourteen.

Substituting \(T=37+\delta\) into the slice equation gives

\[
h_t+\delta+17a_t=252,
\]

equivalently

\[
h_t=14-\delta+17(14-a_t).
\]

Put \(x_t=14-a_t\). Then \(x_t\geq0\) and

\[
\sum_t x_t=238-S=\delta.
\]

At most \(\delta\) of the 17 values \(x_t\) are positive. Thus at least \(17-\delta\) are zero, proving the first assertion. If \(x_t=0\), the displayed formula gives \(h_t=14-\delta=51-T\). If \(x_t\geq1\), it gives \(h_t\geq31-\delta=68-T\geq17\). This proves all claims.

## Lean verification

The arithmetic implications are formalized in [PlaneSliceStability70.lean](../sims/PlaneSliceStability70.lean). The principal theorems are affine_slice_extremal_reduction and no_14_plane_implies_transverse_ge_54. Their inputs are the slice-count cap, total-line count, nonnegative slice-hole counts, and either the existence or absence of a 14-line plane. The proofs use Lean's kernel-checked arithmetic tactics and have no sorry.

## Research significance and remaining gap

This is a stability refinement of the established bound of 14 contained lines per plane. It shows that a plane attaining that bound cannot be treated as an isolated exceptional slice: its entire parallel class has a tightly constrained profile, with at most 14 units of total deficit from 14 lines per plane.

The no-14-plane branch is now quantitatively separated by \(T\geq54\), but neither branch is excluded. A next proof step is to combine the small singleton sections in the at least \(54-T\) maximum planes with the line-free structure of the remaining sections and the existing projected-line and moment constraints. Independent review is pending.
