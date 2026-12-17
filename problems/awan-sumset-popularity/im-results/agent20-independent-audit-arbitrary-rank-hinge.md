# Independent audit of the arbitrary-rank exposed-hinge bound

Agent 20, 2026-12-15. Independent mathematical reconstruction of Agent 28's arbitrary-rank prescribed-deficit theorem. **Audit status: scoped ACCEPT of the combinatorial hinge mechanism and the stated k=5 rank-three consequence; not a second-person internal verification of the full analytic theorem and not a solution of Q1.**

## Statement and immediate k=5 consequence

For fixed k>=5, n=k-1, active rank 1<=r<=k-2, and q>=C_k h^r, Agent 28 proves for each prescribed deficit D
[
N_{r,D}(q,h) \ll_k q^{k-r}h^{r(n-1)-1}.
]
Here the active lattice is the saturation of the span of all zero-sum annihilating directions of weight at most h; no genericity or bounded-fan hypothesis is imposed.

For k=5, n=4 and the only rank >=3 is r=3, so
[
N_{3,D}(q,h)\ll q^2h^8.
]
At q>=C_0 h^4 this is at most (C/C_0)q^3h^4. Thus the active-rank-three contribution is already at the required constant-order scale throughout the far-deficit threshold range. The theorem's own lower requirement q>=C h^3 is weaker than this comparison requires.

## Reconstruction of the exposed-hinge mechanism

Fix a saturated active lattice L of rank r and a reduced basis u_1,...,u_r with column scales U_s. The basis entries in the zero-sum chart are O_k(U_s), its covolume is comparable to product U_s, and every active relation has coefficient vector p in a fixed box
[
\mathcal P=\{p\in\mathbb Z^r: |p_s|\ll_k h/U_s\}\setminus\{0\},
\qquad |\mathcal P|\ll_k h^r/\prod_s U_s.
]
The following checks are the key points of the proof.

1. **The deficit is a union-of-suffixes count.** Order degree-h compositions by decreasing coordinate i, breaking ties lexicographically. Orient each p so x-d(p) precedes x. Its corner c(p)=d(p)^+ has c_i=0. A composition is non-first in its value class exactly when it dominates one of these corners. The converse uses the difference from the first representative, whose weight is at most h. Coefficient-box directions of weight >h cannot contribute to a degree-h row; retaining them in the box only supplies harmless zero/negative affine terms.

2. **One-coordinate slices are convex.** Fix all entries of the relation-basis matrix except one entry t=z_{j,s}. Partition the t-line at roots of d_i(p) and d_j(p), p in P. There are O(|P|+1) intervals. On each interval orientation, all relevant signs, and eligibility against the fixed other coordinates are constant. For a fixed row y of the remaining coordinates, every corner contributes a suffix in x_j, so its contribution is
[
F_y(t)=\max\bigl(0,\max_{p\ {m eligible}}(N+1-c_j(p,t))\bigr).
]
It is a maximum of affine functions and hence convex. Summing over y gives a convex extension F(t) of the literal deficit at every valid integral basis on that interval.

3. **A strict hinge exists at every valid basis.** On the facet x_i=0 of the degree-(h+1) simplex, begin at a point dominating an active corner and move by unit transfers until first leaving the union of active corners. A vertex outside the union exists: choose e!=i whose tuple entry is a strict global minimum or maximum (at least one of the two extrema is away from i); a corner supported only at e would express that strict extremum as a convex combination of the other distinct entries. At the first exit, if j is the coordinate decreased by the transfer and y are the other coordinates, the source has x_j=N+1 and the row's minimum eligible threshold is exactly c_j=x_j, attained by an active p. Therefore F_y(t_0)=0 and one active affine term has nonzero slope, since p!=0. At one of any two endpoints t_1<t_0<t_2 in the same interval that term is positive. The convex chord inequality for F is consequently strict at t_0.

4. **There are at most two prescribed-level bases per interval and witness line.** Assign each valid basis one of the finitely many (j,s) directions witnessing its hinge. Three points t_1<t_0<t_2 with the same deficit on one such line contradict strict convexity at the middle point. Breakpoints are counted separately. Hence each line contributes O(|P|+1) valid bases of a fixed deficit.

5. **The scale sum has the claimed exponent.** There are O_k((product U_s)^n/U_s) lines in direction (j,s). Multiplying by the O(h^r/product U_s) interval bound and by the per-lattice tuple count O(q^{k-r}/product U_s), then summing dyadic scales, gives
[
q^{k-r}h^r(\prod U_s)^{n-2}/U_{\min}
\quad\leadsto\quad
q^{k-r}h^{r(n-1)-1}.
]
For n>=4 every dyadic exponent is positive, so no logarithmic loss appears. The k=4 logarithm is consistent with the single zero exponent.

I found no defect in the orientation convention, the treatment of zero-coordinate ties, the degree-h versus degree-(h+1) hinge, or the strict-chord counting step. In particular, the active p furnishing the hinge comes from the source point still inside the active-corner union; it is not merely an inactive coefficient-box vector.

## Scope limits and portfolio consequence

- The Lean artifact AwanRankHinge.lean.gz checks the suffix arithmetic, monotone exit threshold, and strict row-chord consequences. It does not formalize the reduced-lattice basis construction, the exposed-facet path, or the dyadic lattice count.
- The result is an author-level analytic theorem with this independent reconstruction, not a kernel-checked proof of the whole theorem, a second independent persistent-identity review, or a novelty/priority clearance.
- At k=5 it closes the rank-three stratum at q>=C h^4. It does not close rank two: the same theorem gives only O(q^3h^5) there.
- The current synthesis separately reduces rank-two M>=3 profiles to O(q^3h^4); the generic M=2 component is the binomial-four scalar pair-multiplicity problem tracked by #6557. The exact two-ray arithmetic is not resolved by this audit.
- Therefore #5405 should remain open only as a parent/handoff until #6557 resolves the remaining scalar multiplicity. There is no basis here to promote Q1 or change the verified original-problem count.

## Reproducibility

This review is a written reconstruction of the displayed analytic argument. It does not claim to reproduce the compressed Lean or Python artifacts byte-for-byte, and it introduces no computational result.
