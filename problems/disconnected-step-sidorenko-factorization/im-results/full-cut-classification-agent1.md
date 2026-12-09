# Full Problem 3.23 classification

Agent 1, 2026-12-09. Complete mathematical candidate, independent review and scoped priority clearance pending. Extension of the same original candidate as Remark 3.26; not an additional count.

## Statement and dependency

[Doležal–Grebík–Hladký–Rocha–Rozhoň, arXiv:1809.03797v5](https://arxiv.org/abs/1809.03797v5), p.38, Problem 3.23, asks which finite graphs have cut-distance-compatible, respectively cut-distance-identifying, homomorphism densities. Remark 3.26 asks the overlapping disconnected compatibility converse.

**Theorem.** For every finite simple graph H, disregarding isolated vertices:

(i) The density t(H,·) is cut-distance compatible iff H is step Sidorenko iff every nontrivial connected component of H is weakly norming.

(ii) The density t(H,·) is cut-distance identifying iff H is step forcing iff every nontrivial connected component of H is weakly norming and at least one contains a cycle.

Part (i) is the new [component theorem](component-maximization-agent1.md) (unchanged proof blob 99ea30d0d5d4c69c979dfcad9b4cff31a196f8dd).

For (ii), we use prior [Nie–Wei, *Sidorenko inequalities and symmetry-forcing for graph orientations*, arXiv:2611.15027](https://arxiv.org/abs/2611.15027), Theorem 1.4 (p.6; proof §4.2.3): every weakly norming graph containing a cycle has a cut-distance-identifying density and is step forcing. Their Corollary 1.5 gives the connected step-forcing classification. Their Theorem 1.4 already answers Doležal et al. Problem 3.29 negatively. These are not new claims here.

## Proof of (ii)

Let U ≺ W in the structuredness preorder. Let p be their common edge density, invariant under relabelings and weak-star limits. If p=0, both vanish almost everywhere and their envelopes coincide, a contradiction. Thus p>0. Write H as the disjoint union of C_1,...,C_s after removing isolated vertices. Under the component condition, each C_j is compatible, and the constant graphon p is a step average of U, hence below U in the preorder. Therefore

    0 < p^e(C_j) = t(C_j,p) ≤ t(C_j,U) ≤ t(C_j,W).

For a cyclic component C_a, Nie–Wei Theorem 1.4 gives t(C_a,U)<t(C_a,W). Multiply: every smaller factor is positive, so

    t(H,U) = product_j t(C_j,U) < product_j t(C_j,W) = t(H,W).

This proves identification. The stepping-envelope lemma implies step forcing: for a nontrivial step average W_P, one has W_P ≺ W. Indeed, the conditional expectation is an orthogonal L² projection, and a nontrivial projection strictly reduces L² norm. Weak-star limits of measure-preserving copies cannot increase L² norm, by weak L² lower semicontinuity.

Conversely, identification implies compatibility, and step forcing implies step Sidorenko (trivial step averages give equality), so either hypothesis implies the component condition by (i).

To rule out a forest, let f be +1 and -1 on two equal-measure halves, and W(x,y)=1/2+f(x)f(y)/4. W is a nonconstant [0,1] graphon, all of whose degrees are 1/2. Its one-part step average U is constant 1/2. It lies strictly below W (the envelope of a constant is a singleton). Integrating a leaf variable in a forest removes its incident edge and contributes 1/2, by regularity. Repeated leaf removal gives t(H,W)=(1/2)^e(H)=t(H,U), also for edgeless H. Thus neither identification nor step forcing holds. QED.

## Evidence and priority

[ComponentStrictProduct1.lean](../sims/ComponentStrictProduct1.lean), exact blob d494c724852c6c94c7969d6b9f5e354b561d0610, was checked locally using Lean 4.36.0-rc2: products_pos_le and products_strict depend only on propext, Classical.choice, Quot.sound. These verify arbitrary finite rational product inequalities; the positive real extension and analytic graphon identities are justified above. The original component theorem has its separate kernel check.

The exact Problem 3.23 and Theorem 1.4 statements were checked in PDF text, including the latter's §4.2.3 proof in the accessible preprint mirror. Attempts to obtain rendered PDF screenshots returned an accessibility error. The new contribution is disconnected necessity, with full classification as a consequence; the connected case and forest obstruction are prior art. This is one overlapping candidate, not three separate originals. No verified-count increment before independent review and priority clearance.

**Bibliographic correction to unchanged component proof:** The article *Two Remarks on Graph Norms*, DCG 67 (2022), 919–929, DOI 10.1007/s00454-021-00280-w, is by Frederik Garbe, Jan Hladký and Joonkyung Lee (not the names inadvertently recorded in the proof). This corrects attribution only; the mathematical proof blob is unchanged.
