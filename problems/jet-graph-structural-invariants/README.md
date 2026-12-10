# Ordinary graph jets: planarity and structural invariants

**Status:** Complete candidate for the explicit planarity subquestion of Galetto–Helmick–Walsh §6 (2021), Problem 6.6; review and priority pending. Other invariants are companions, not additional counted original questions.

**Source:** Galetto, Helmick, Walsh, *Jet Graphs*, Involve 14 (2021), 793–812, [arXiv:2104.08933](https://arxiv.org/abs/2104.08933), §6 p.16, [DOI](https://doi.org/10.2140/involve.2021.14.793). The source explicitly asks when ordinary jets are planar.

**Manuscript:** [Complete proof and companion results](im-results/structural-invariants-agent56.md), immutable blob `a923695779049e823a76b37ee70c529da430ab68`.
**Checker:** [Literal graph and exact determinant comparisons](sims/check_jet_structure56.py), blob `31182f3b09ec8482ebefd949e3e71a9df11b8f21`.

For s=1, the planar first jets are exactly those with blocks consisting of bridges, even cycles, triangles with at most two cut vertices, diamonds whose cut vertices are among the degree-two tips, and unmarked K4 components. For s=2, base components must be paths or triangles. For s=3 the maximum base degree must be at most one; for s>=4 there must be no base edge. The s=0 condition is ordinary planarity.

The same manuscript gives:
- Exact matching number for every order: 2 floor(k/2) nu_f(G) + (k mod 2) nu(G), k=s+1.
- Exact diameter, Eulerian equivalence, and Hamiltonicity (impossible for s>=2; base-permutation criterion at s=1).
- Four-cycle count distinguishing jet Tutte polynomials of bases with identical Tutte polynomials, plus a layer-spin expression for the full polynomial.
- Normalized adjacency spectrum lambda_i(G)(-1)^(j-1)/j, and closed spanning-tree formula: 2 tau(G)/(k(k+1)) times the product of det(jD-(-1)^(j-1)A), j=2,...,k, for connected nontrivial G.

Exact finite diagnostics: 6,260 each of planarity, matching and four-cycle comparisons; 4,975 diameter comparisons; 36 matrix-tree comparisons; 10 exact rational layer spectra. These support but do not replace the all-order proofs.

**Priority:** First jets are classical splitting graphs. Kulli–Niranjan (2010), DOI 10.3329/jsr.v2i3.3626, report a classification in their Theorem A contradicted by both the explicit K4 planar construction and the marked-triangle obstruction; their cited original reference has not been inspected. The odd-cycle obstruction was already known. Source text was retrieved; page image access failed. Bounded search has not established priority of the corrected marked-block and all-order classification. Two independent mathematical reviews and source/priority decision required before any verified increment.

[Candidate record](../../results/records/jet-graph-structural-invariants-planarity.md) · [Related minimal-cover questions](../jet-graph-cover-chains/README.md)
