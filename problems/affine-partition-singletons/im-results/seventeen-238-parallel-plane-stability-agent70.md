# Parallel-plane stability for deficiency d≤q−3

**Status:** author-level structural theorem; no exclusion of any singleton count. This is a uniform stability refinement of the established dense-plane theorem.

## General theorem

Let q≥17 be a prime power and let \(1\leq d\leq q-3\). Suppose a tight irreducible partition of \(AG(3,q)\) has \(q^2-d\) line blocks and \(qd\) singleton blocks. Use the established dense-plane theorem: every affine plane contains at most \(q-3\) line blocks.

Fix any parallel class of q affine planes \(P_t\). Let \(a_t\) be the number of line blocks contained in \(P_t\), \(T\) the number of line blocks transverse to this plane class, and \(h_t\) the number of singleton blocks in \(P_t\). Put \(S=\sum_t a_t\).

Then every plane class satisfies \(T\geq3q-d\) and the following dichotomy:

- If no plane attains the \(q-3\) line maximum, then \(T\geq4q-d\).
- If some plane attains \(q-3\), put
  \[
  \delta=q(q-3)-S=T-(3q-d).
  \]
  Then \(0\leq\delta\leq d\), and for every t,
  \[
  h_t=d-\delta+q(q-3-a_t).
  \]

In the second case:

1. At least \(q-\delta=4q-d-T\) planes contain exactly \(q-3\) line blocks.
2. Each such plane has exactly \(d-\delta=3q-T\) singleton points.
3. Every other plane has at least \(q+d-\delta=4q-T\geq q\) singleton points.
4. At most \(\delta=T-(3q-d)\) planes contain fewer than \(q-3\) line blocks.

Consequently, no parallel plane class can have transverse count in the integer interval

\[
3q+1\leq T\leq4q-d-1.
\]

## Proof

A line block is either parallel to the plane direction and contained in exactly one \(P_t\), or transverse and meeting every \(P_t\) in one point. Pairwise disjointness makes the T intersection points distinct in each plane and disjoint from its contained line blocks. Therefore

\[
h_t+q a_t+T=q^2,
\qquad
S+T=q^2-d.
\]

The dense-plane theorem gives \(a_t\leq q-3\), so \(S\leq q(q-3)\) and \(T\geq3q-d\).

If every \(a_t\leq q-4\), then \(S\leq q(q-4)\), whence

\[
T=q^2-d-S\geq4q-d.
\]

Otherwise choose \(t_0\) with \(a_{t_0}=q-3\). The slice equation gives

\[
0\leq h_{t_0}=q^2-q(q-3)-T=3q-T,
\]

so \(T\leq3q\). Define \(\delta=q(q-3)-S\). The total-line equation gives

\[
T=3q-d+\delta,
\]

and the preceding bounds imply \(0\leq\delta\leq d\).

Substitution in the slice equation yields

\[
h_t=d-\delta+q(q-3-a_t).
\]

Set \(x_t=q-3-a_t\). These are nonnegative integers and

\[
\sum_t x_t=q(q-3)-S=\delta.
\]

At most \(\delta\) of the q values are positive, so at least \(q-\delta\) vanish. When \(x_t=0\), the slice has \(q-3\) line blocks and \(h_t=d-\delta=3q-T\) holes. When \(x_t\geq1\), it has at least \(d-\delta+q=q+d-\delta=4q-T\geq q\) holes. This proves the profile and the transverse-count gap.

## F17 consequences

For q=17, the established plane cap is 14. The theorem applies to all three current deficiencies d=12,13,14:

| Singleton count \(17d\) | Line blocks \(289-d\) | Minimum T | If a 14-line plane exists | If none exists | Forbidden T |
|---:|---:|---:|---:|---:|---:|
| 204 (d=12) | 277 | 39 | 39–51 | T≥56 | 52–55 |
| 221 (d=13) | 276 | 38 | 38–51 | T≥55 | 52–54 |
| 238 (d=14) | 275 | 37 | 37–51 | T≥54 | 52–53 |

For d=14, at least \(54-T\) planes in the maximum branch have 14 line blocks and \(51-T\) holes; every other plane has at least \(68-T\geq17\) holes.

The F17 arithmetic specialization is kernel-checked in [PlaneSliceStability70.lean](../sims/PlaneSliceStability70.lean), including both branches for variable \(d\leq14\). The general q statement is the same integer calculation with q symbolic; it is not separately formalized in that file.

## Research significance and remaining gap

This theorem converts the dense-plane cap into a stability classification for an entire parallel class. A plane attaining the cap is not an isolated exceptional slice: the class has at most d units of total deficit from q−3 lines per plane, with at least q−δ maximum slices and a sharp gap between the singleton counts of maximum and nonmaximum slices.

For F17 it supplies linked restrictions to the 204-, 221-, and 238-singleton lanes. It does not exclude any of them, and it says nothing new for d=15 because the established dense-plane theorem used here assumes d≤q−3. The next step is to exploit the small singleton sections in the maximum slices together with the affine trajectories of the transverse lines, the line-free condition on singleton sections, and the existing projected-line and moment constraints. Independent review is pending.
