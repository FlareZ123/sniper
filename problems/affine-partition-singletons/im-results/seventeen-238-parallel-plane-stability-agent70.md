# Parallel-plane stability at the extremal deficiency d=q-3

**Status:** author-level structural theorem; no nonexistence claim for the F17 mass-238 case. This is a stability refinement of the established dense-plane theorem and applies uniformly to prime powers q≥17 at deficiency d=q−3.

## General theorem

Let q≥17 be a prime power. Suppose a tight irreducible partition of AG(3,q) has

\[
q^2-q+3
\]

line blocks and

\[
q(q-3)
\]

singleton blocks. Use the established dense-plane theorem: every affine plane contains at most q−3 line blocks.

Fix any parallel class of q affine planes \(P_t\). Let \(a_t\) be the number of line blocks contained in \(P_t\), \(T\) the number of line blocks transverse to this plane class, and \(h_t\) the number of singleton blocks in \(P_t\). Put \(S=\sum_t a_t\).

Then every plane class satisfies the dichotomy:

- If no plane attains the q−3 line maximum, then \(T\geq3q+3\).
- If some plane attains q−3, put
  \[
  \delta=q(q-3)-S=T-(2q+3).
  \]
  Then \(0\leq\delta\leq q-3\), and
  \[
  h_t=q-3-\delta+q(q-3-a_t)
  \]
  for every t.

In the second case:

1. At least \(q-\delta=3q+3-T\) planes contain exactly q−3 line blocks.
2. Each such plane has exactly \(q-3-\delta=3q-T\) singleton points.
3. Every other plane has at least \(2q-3-\delta=4q-T\geq q\) singleton points.
4. At most \(\delta=T-(2q+3)\) planes contain fewer than q−3 line blocks.

Consequently, no parallel plane class can have transverse count \(3q+1\) or \(3q+2\).

## Proof

A line block is either parallel to the plane direction and contained in exactly one \(P_t\), or transverse and meeting every \(P_t\) in one point. Pairwise disjointness makes the T intersection points distinct in each plane and disjoint from its contained line blocks. Therefore

\[
h_t+q a_t+T=q^2,
\qquad
S+T=q^2-q+3.
\]

The dense-plane theorem gives \(a_t\leq q-3\), so \(S\leq q(q-3)\) and \(T\geq2q+3\).

If every \(a_t\leq q-4\), then \(S\leq q(q-4)\), whence

\[
T=q^2-q+3-S\geq3q+3.
\]

Otherwise choose \(t_0\) with \(a_{t_0}=q-3\). The slice equation gives

\[
0\leq h_{t_0}=q^2-q(q-3)-T=3q-T,
\]

so \(T\leq3q\). Define \(\delta=q(q-3)-S\). The total-line equation gives

\[
T=2q+3+\delta,
\]

and the preceding bounds imply \(0\leq\delta\leq q-3\).

Substitution in the slice equation yields

\[
h_t=q-3-\delta+q(q-3-a_t).
\]

Set \(x_t=q-3-a_t\). These are nonnegative integers and

\[
\sum_t x_t=q(q-3)-S=\delta.
\]

At most \(\delta\) of the q values are positive, so at least \(q-\delta\) vanish. When \(x_t=0\), the slice has q−3 line blocks and \(h_t=q-3-\delta=3q-T\) holes. When \(x_t\geq1\), it has at least \(q-3-\delta+q=2q-3-\delta=4q-T\geq q\) holes. All assertions follow.

## F17 specialization

For q=17, this becomes the mass-238 case with 275 line blocks and 238 singleton blocks:

- \(T\geq37\) in every parallel plane class;
- either no plane has 14 contained lines and \(T\geq54\), or \(37\leq T\leq51\) and at least \(54-T\) planes have 14 contained lines and exactly \(51-T\) holes;
- every other plane has at least \(68-T\geq17\) holes;
- \(T=52,53\) are impossible.

The arithmetic specialization is kernel-checked in [PlaneSliceStability70.lean](../sims/PlaneSliceStability70.lean). It proves both the 14-plane and no-14-plane branches for q=17. The general q statement above is the same integer calculation with q left symbolic; it is not separately formalized in that file.

## Research significance and remaining gap

The theorem converts the dense-plane cap into a stability classification for an entire parallel class. A plane attaining the cap is not an isolated exceptional slice: the class has at most q−3 units of total deficit from q−3 lines per plane, with at least q−δ maximum slices and a sharp gap between the singleton counts of maximum and nonmaximum slices.

For q=17, this separates every plane direction into a low-transverse regime \(37\leq T\leq51\) with many maximum slices, or a high-transverse regime \(T\geq54\). Neither regime is excluded. The next step is to exploit the small singleton sections in the maximum slices together with the affine trajectories of the transverse lines, the line-free condition on singleton sections, and the existing projected-line and moment constraints. Independent review is pending.
