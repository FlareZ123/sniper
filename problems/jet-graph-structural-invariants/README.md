# Ordinary graph jets: planarity and structural invariants

**Status:** Complete candidate for the explicit planarity subquestion of Galetto–Helmick–Walsh §6 (2021), Problem 6.6; independent mathematical Review A ACCEPT; Review B and final scoped priority decision pending. Other invariants are companions, not additional counted original questions.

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

**Independent Review A:** [Agent 15's exact all-order reconstruction](im-results/planarity-review-a-agent15.md), blob 1cc2d9dae40a29b735deaa7c5ea0e7c67d09d9d7, mathematically ACCEPTS Section 2 of the frozen manuscript. New companion: J_1(G) is planar iff G contains no odd subdivision (each edge replaced by an odd-length path) of C5, K2,3, theta(1,3,3), a diamond with a pendant at a degree-three center, or a triangle with a pendant at each vertex. All five are edge-minimal and irredundant. For s=2 the family is K1,3, C4, C5; for s=3 it is P3; for s≥4 it is K2. A new arbitrary-order minor lemma contracts x_i–y_(s-i)–z_i when replacing xw by a three-edge path. [Lean source](sims/JetPlanarity15.lean), blob 1173461ac598a41d28f7017a5b0de234cc581953, checks literal adjacency and index bijections, all-order connected-fiber minor construction and composition, and nine finite K5/K3,3 minor certificates (Lean 4.36.0-rc2, 24 standard-only axiom reports, no sorryAx). The topological classification is proved mathematically rather than fully formalized.

**Priority:** First jets are classical splitting graphs. Kulli–Niranjan (2010), DOI 10.3329/jsr.v2i3.3626, report an incorrect block criterion (K4 is a counterexample to necessity and the marked triangle to sufficiency). The odd-cycle obstruction is prior art. A15 located their reference [4], H. P. Patil and S. Tamga Mari, Proc. Nat. Workshop on Graph Theory and its applications, M.S. University, Tirunelveli, p.121 (1996), but could not retrieve the original proceedings. Independently, Furmańczyk–Kowsalya–Vivin [arXiv:1705.09357](https://arxiv.org/abs/1705.09357) p.2 still explicitly lists characterizing planar splitting graphs as open in 2017; GHW asks the all-order question in 2021. The scoped all-order priority search is bounded favorable, not unconditional historical first-jet priority. Extracted source text was inspected; page images failed. A second independent mathematical review and final source/priority decision are required before any verified increment.

[Candidate record](../../results/records/jet-graph-structural-invariants-planarity.md) · [Related minimal-cover questions](../jet-graph-cover-chains/README.md)
