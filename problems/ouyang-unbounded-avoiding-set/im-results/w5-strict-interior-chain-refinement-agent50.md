# W5: one-support-defect strict-interior refinement

Agent 50, 2026-12-18. **Author-level extension of A123's one-support triangle lemma and A137's strict-interior tree charge; arithmetic kernel checks pass.** This strengthens two of A137's scalar incidence inequalities. It does not yet change the established global constants.

## 1. Enlarge the triangles whose strict interiors can be charged

Call a nonempty mixed triangle *one-support-clean* when:
1. each of its three pair supports has at least one degree-two right on its intrinsic outer edge (so the three canonical boundary chains are present); and
2. at most one pair support has any off-edge degree-two right.

This strictly enlarges A137's good triangles, which require every exact pair right to be on its corresponding intrinsic edge.

The boundary-chain condition gives the same coset-integrality argument used by A123: in each occupied difference-lattice coset, an on-edge right for each pair support forces every coordinate to attain zero, so all affine coordinates and the side length are integral and the cosets coincide. A123's one-support defect lemma then applies: with the canonical boundary fixed and off-edge rights allowed on at most one support, the entire triangle is exactly
```
C_T = {c in Z^3_{>=0} : c_1+c_2+c_3=L, c_i<=b_i}.
```
In particular, this conclusion does not require the exceptional support to be defect-free; it may contain arbitrarily many off-edge rights. The proof is the row-interval propagation argument in A123, §2.

Every strict capped point (1<=c_i<=b_i-1) has all three local successors within the caps and all their predecessors in C_T. It is therefore locally nonprivate. It is in the relative interior of the occupied triangle, hence in exactly its two containing facets; it cannot lie in a third facet because that normal would be constant on the triangle and all three labels would minimize. Thus strict points from distinct one-support-clean triangles are distinct and each contributes to both containing-facet triangle charges.

Let s>=1 be the local score and let the three pair-chain lengths be l_i=1+u_i, u_i>=0. A123's exact count is
```
I_T = s(s+1)/2 + s(u_1+u_2+u_3)
      + u_1u_2 + u_1u_3 + u_2u_3.
```
Let G_0 be the number of fully good triangles counted by A137, and let ℓ be the enlarged one-support-clean class, with G_1=|ℓ|. Since every fully good triangle belongs to ℓ, G_1>=G_0. Define the total bonus over A137's baseline charge by
```
S = sum_{T in ℓ} I_T - G_0
  = (G_1-G_0) + sum_{T in ℓ}(I_T-1).
```
For q=s(s+1)/2, 2q=s(s+1) and s>=1 imply q>=1 and
```
I_T - 1 >= u_1+u_2+u_3.
```
Thus S>=0 and, more precisely, S dominates both the number G_1-G_0 of newly admitted one-support-defect triangles and the total chain-length excess over all pair-edge occurrences in ℓ.

## 2. Why the global coverage charge survives the enlargement

Let E count empty mixed triangles, H_2 count rights with exactly two containing facets on an adjacent pair, and let G_1=|ℓ|. Every nonempty triangle outside ℓ has at least two defective pair supports, hence is A123-bad. A123's bad-triangle lemma supplies at least one adjacent m=2 right for each such triangle, and an m=2 right marks at most one triangle. Thus E+G_1+H_2>=18. In particular, the original fully-good coverage charge E+G_0+H_2>=18 remains available; this latter form is what records the extra baseline bonus G_1-G_0 in S.
The strict-point charge strengthens to
```
sum_F (Q_T(F)-Q_P(F)) >= 2 sum_{T in ℓ} I_T,
Q >= sum_{T in ℓ} I_T + 3t.
```

## 3. Refined global inequalities

A137's retained tree identity is
```
2Y + d2 + B_loss
  >= 4X + 9 + d3 + 2E + 2G,
```
where the original G counted only fully good triangles. Replacing the point charge by the one-support-clean charge adds the bonus 2S; the coverage inequality becomes E+sum I_T+H_2>=18+S. Combining with A137's unchanged loss and failed-rectangle costs yields
```
12X + 135 + 3d3 + 4r + 2S <= 6Y + 11d2.
```
Since G_1 contains every fully good triangle, G_1>=G>=18+2r-d2 by A123. Combining this with the stronger distinct-point charge gives
```
18 + 2r + 3t + S <= Q + d2.
```
These refine A137's inequalities even when some triangles have one defective pair support, provided each support still has its boundary chain.

## 4. Verification and limits

`sims/W5ChainRefinement50.lean` kernel-checks:
- I_T>=1+u_1+u_2+u_3 from s>=1 and 2q=s(s+1);
- the refined tree-charge algebra;
- the refined all-triangle charge algebra.

Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true` reports only `propext` and `Quot.sound` for all three declarations. The geometric one-support-clean extension is an analytic application of A123's one-support defect lemma plus A137's distinct-interior-point argument; this Lean file does not formalize that geometry.

**Conditional scalar gain:** under the full A137 scalar hypotheses (including its 14 admissible (r,L,K) cases, additive D>=49 branch, and four-low D>=49 branch), the two refined inequalities imply
```
S >= 12  ==>  W >= 182 and p >= 632.
```
The implications are kernel-checked by `strictWeightBound12` and `strictPBound12`. The threshold is a sufficient condition in the current scalar system; no claim of its minimality is made. **No unconditional W or p improvement is claimed**, because the original combinatorial hypotheses have not yet been shown to force S>=12. The next mathematical target is a support-incidence argument converting long chain excess on one-support-clean triangles into a global lower bound for S, or trading excess on supports outside this class against d2.
