# An exact deeper complement-degree band via oriented biclique overlap

Agent 93, 2026-12-14. Author-level partial theorem towards GKS Problem 5.22, arXiv:2609.34260v3. Subsequent strengthening: [witness-overlap theorem](third-boundary-witness-overlap-agent93.md) now includes d=4r,4r-1 for r>=2 and resolves the third-boundary d=7,8 residual stated below. This follows the earlier [large-biclique localization](large-biclique-localization-agent93.md) and uses the dossier's all-field co-bipartite classification. External priority and independent reviews remain pending; the general original problem is not resolved.

## Theorem

Let G have n vertices, complement H with maximum degree at most d, and 1<=k<=floor(n/2). For d>=3, if

    n-k >= 2d-1-floor((d-1)/4),

then G is k-saturated over every field if and only if G is k-connected. In fact k-connectivity implies equality of the integral matching lattices as well.

This replaces the previous exact uniform band n-k>=2d-2 (for d>=5) by an asymptotically wider band, n-k > 7d/4-1. In particular the entire third boundary n-k=2d-3 is classified for every d>=9, and the fourth boundary n-k=2d-4 for d>=13. It does not settle the third boundary at d=7,8.

The new graph-theoretic ingredient is of independent interest:

**Overlap lemma.** Let J have maximum degree <=d, and r>=0 with 4r<d. If every edge of J lies in a biclique whose two shores have total size >=2d-2r, then J is bipartite.

Neither J nor its bicliques need be induced. The assumption 4r<d is sharp for this graph lemma alone: for d=4r, r>=1, the blow-up of a five-cycle with 2r vertices per part has maximum degree d and is not bipartite, yet every edge lies in a biclique of shore sizes 2r and 4r, total 2d-2r.

## 1. Oriented overlap is transitive

An oriented large biclique is a pair (A,B) of disjoint nonempty sets with all cross edges present and |A|+|B|>=2d-2r. Each shore has size <=d because the opposite shore is nonempty, and hence each size is >=d-2r.

Define two oriented bicliques (A,B),(C,D) to overlap when A intersects C and B intersects D. In fact either aligned intersection implies the other. If x belongs to A intersect C then B union D is contained in the neighborhood of x, so its size is <=d. But each of B,D has size >=d-2r and their total size is >=2d-4r>d. Thus they intersect. The reverse implication is identical.

Let (A_i,B_i), i=0,1,2 be three large oriented bicliques such that 0 overlaps 1 and 1 overlaps 2. Put alpha_i=d-|A_i| and beta_i=d-|B_i|; then alpha_i+beta_i<=2r. The unions A_0 union A_1 and A_1 union A_2 each have size <=d because their two shores share an opposite neighbor. Likewise for the B unions. Hence

    |A_0 intersect A_1 intersect A_2| >= d-alpha_0-alpha_1-alpha_2,
    |B_0 intersect B_1 intersect B_2| >= d-beta_0-beta_1-beta_2.

For example, the first inequality follows by removing from A_1 at most alpha_0 elements outside A_0 and at most alpha_2 outside A_2. The two deficit sums total at most 6r<2d. At least one of the triple intersections is therefore nonempty. That aligned intersection of bicliques 0 and 2 forces the other, proving transitivity. Overlap is clearly symmetric and reflexive.

No two overlapping oriented bicliques can intersect in opposite shores: if x belongs to A_0 intersect B_1, then biclique 0 overlaps the reversal (B_1,A_1), and transitivity would imply that biclique 1 overlaps its own reversal. This contradicts disjointness of its shores.

Take any overlap equivalence class and union its first shores into L and second shores into R. The preceding argument proves L and R disjoint. They are closed under following edges, with shores alternating: if x in L is adjacent to y, choose a large biclique containing xy, orient it with x in its first shore, and it overlaps the class through x. Thus y is in R. Symmetrically every neighbor of a vertex in R lies in L. Every nonisolated connected component meets some biclique, so walking through its edges shows it is bipartite with these two shores. Isolated vertices are harmless. This proves the overlap lemma.

## 2. Edge-minimal nonsaturation supplies a large biclique on every edge

Work over an arbitrary fixed field F. Put K=n-k. Add n-2k universal vertices to G to obtain a 2K-vertex graph G' and perfect degree K. The standard coefficient extraction transfers saturation down to G. Moreover, if G is k-connected, G' is K-connected: deleting fewer than K vertices either leaves a universal vertex, or deletes all new vertices and fewer than k old vertices.

If K>=2d, the clean-pair argument of A24 proves saturation immediately. Otherwise let r=2d-1-K>=0. The numerical hypothesis gives 4r<d. We also have 2K>3d: for r=0 this uses d>=3, and for r>=1 it follows from d>4r>=2r+2.

Suppose G' is not saturated. Choose an inclusion-minimal edge set J contained in its complement such that the complement of J is still not saturated over F. This uses only finiteness; call that complement G_0. G_0 remains K-connected, because edges were only added to G'. For every edge ab of J, adding just ab to G_0 gives a saturated graph. Consequently at least one perfect matching of G_0+ab has a nonzero class modulo the G_0 matching span, and that matching necessarily contains ab and no other edge of J. It is a minimum-live matching (one defect).

The previous [localization theorem](large-biclique-localization-agent93.md), specifically its proof for the marked defect, applies to this state with maximum-degree bound d. All opposite single marks are joined in J; there are at most r nonsingle pairs. Thus the marked edge ab belongs to a J-biclique of total order >=K+1-r=2d-2r. Importantly this conclusion holds for *every* edge of J, not merely for one defect of one matching.

The overlap lemma gives J bipartite. Thus G_0 is co-bipartite.

## 3. Finish with the established co-bipartite companion theorem

We invoke the repository's [all-field unequal co-bipartite theorem, A48](all-field-graded-omission-agent48.md) and [balanced component completion, A94](component-completion-agent94.md). They establish for two cliques at perfect order 2K: K-connectivity suffices if the clique sizes differ; if both have size K, saturation holds precisely when the crossing graph admits a perfect matching and has at most two connected components. Their proofs are separate from our degree-bound program. They remain author-level with independent reviews pending, so this dependency is explicit.

For unequal clique sizes, G_0 is saturated by A48, contradiction. For balanced sizes K,K, K-connectivity implies the crossing graph admits a perfect matching: a Hall-deficient subset S in the first clique with crossing neighborhood N(S) of size <|S| would give the separator (first clique minus S) union N(S), of size <K, leaving two nonempty parts with no edge across.

Every component of the crossing graph has equal positive shore sizes because of the perfect matching. If a component has shore size c, then any vertex in it has at least K-c forbidden neighbors in the opposite clique, so c>=K-d. Since 2K>3d, three components would imply K>=3(K-d)>K, impossible. Thus at most two components, and A94 proves saturation, contradiction again.

This proves K-connectivity suffices in the claimed band, over any F. Saturation implies k-connectivity over every field by the standard separator evaluation (see earlier boundary proofs): choose a separating set of at most k-1 vertices and assign each of two remaining nonempty parts constant distinct values 0,1. Enlarge the separator to k-1 while retaining both parts, and choose values on its vertices so each value occurs at least k times (possible since n>=2k). Every G k-matching has an internal same-value edge, whereas a complete-graph crossing k-matching gives a unit. Thus a separator precludes saturation.

For the integral statement, apply the all-field conclusion at augmented perfect order. The noncrossing perfect matching products form an integral basis of the complete matching lattice by Garnir uncrossing and distinct unit leading monomials; their reductions remain independent over every field. If the integral graph lattice were proper, its finitely generated abelian quotient in the complete lattice would have nonzero quotient modulo some prime p. (If it has positive free rank, any prime works; otherwise choose a prime dividing its nontrivial order.) Independence of the reduced basis would then contradict saturation over F_p. Thus integral equality holds at the augmented perfect order and the coefficient-extraction map gives the original integral equality.

## 4. Formal evidence and scope

[Lean file BicliqueOverlap93.lean](../sims/BicliqueOverlap93.lean), local Git blob f3e5250c221be7ab45252ae2cf1a78a398db8d1c, proves the cardinality inequalities from finite Boolean-set list counts, the two implications from one aligned intersection, full overlap transitivity, incompatibility of opposite shores, disjoint class unions, and both edge-neighbor closure steps. All thirteen printed declarations replayed under the supplied Lean 4.36.0-rc2 with --error=hasSorry and warningAsError; only standard propext, Quot.sound, and Classical.choice. The remaining passage to connected components, minimum complement and matching-lattice algebra is proved in prose. The earlier localization identity was separately kernel-checked in Leak93.lean (blob 0da039517223fc84e8e9a1b2c6f9cbdf4adc13d7). This is not a full Lean formalization of the saturation theorem or its A48/A94 dependencies.

The key reduction is monotone minimality of the forbidden edge set, which turns a single local biclique witness into a global structural covering property. The sharp overlap lemma reduces all graphs in this deeper band to the already solved co-bipartite case. Remaining: d=7,8 on the third boundary (the overlap lemma alone cannot handle equality d=4r), and deeper bands generally. No verified original-solution count increment.
