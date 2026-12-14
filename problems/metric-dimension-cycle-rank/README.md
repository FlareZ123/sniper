# Eroh–Kang–Yi cycle rank conjecture

**Status: complete author-level candidate for the original vertex-metric conjecture; independent mathematical reviews and source/priority clearance pending.**

## Exact question

For a finite simple connected graph \(G\), let \(\dim(G)\) be its metric dimension (minimum number of vertex landmarks whose distance vectors distinguish all vertices), \(Z(G)\) its zero forcing number (minimum initial black set from which a black vertex with exactly one white neighbor can repeatedly force that neighbor black until every vertex is black), and \(c(G)=|E|-|V|+1\) its cycle rank. Prove or disprove
\[
\dim(G)\le Z(G)+c(G).
\]

Source: Linda Eroh, Cong X. Kang, Eunjeong Yi, *A Comparison between the Metric Dimension and Zero Forcing Number of Trees and Unicyclic Graphs*, Acta Math. Sin. (Engl. Ser.) 33 (2017), 731–747, DOI [10.1007/s10114-017-4699-4](https://doi.org/10.1007/s10114-017-4699-4), [arXiv:1408.5943v2](https://arxiv.org/abs/1408.5943v2). Trees and unicyclic graphs are solved there. Bousquet, Deschamps, Parreau and Pelayo, [arXiv:2111.07845](https://arxiv.org/abs/2111.07845), prove a general bound with coefficient six and the conjecture for cacti.

A 2025 result by Chakraborty, Foucaud and Hakanen, [arXiv:2509.00383v1](https://arxiv.org/html/2509.00383v1), gives the branch-resolving upper bound used in the proof below. Our new lower bound on zero forcing improves the resulting gap and proves the original conjecture on an extensive subdivision class.

## A116: full original candidate — topological path balancing (2026-12-14)

[**Complete frozen proof**](results/hobby-rice-cycle-rank-agent116.md), Git blob 8c68e09b55368fb79a2f5e39bf52db1ec50b846d. [Candidate record](../../results/records/metric-dimension-cycle-rank.md).

**Theorem:** for any partition of a connected graph into $k$ disjoint paths, even noninduced, $\dim(G)\le k+c(G)$. In particular $\dim(G)\le\pi(G)+c(G)\le Z(G)+c(G)$, resolving the exact original Conjecture 3.12 if accepted. The argument works for strictly positive real edge lengths. With $F$ the union of partition edges and $H=(V,E\setminus F)$, the stronger bound is $k+c(G)-c(H)$.

The proof applies Hobby–Rice (short Borsuk–Ulam derivation included) to the fundamental-cycle restrictions on a concatenated interval of partition edges. The balanced increments give a global 1-Lipschitz height, flat off $F$. At most $c(G)$ sign changes require at most $c(G)$ edge cuts, leaving strictly rising path components. Their starts recover the height from distances. Equal codes in different components would require rising shortest paths across the same original forest cut in opposite directions, impossible. Every zero-forcing sequence partitions the vertices into forcing chains, so the original follows without restrictions on the graph. The key advance over the earlier layered theorem is that the height is flat on **all nonpartition edges**, so no coindependent-cut hypothesis or new cross-edge cycle budget is necessary.

**Current obligations:** two independent mathematical reviews of the exact proof and priority/source clearance. Do not increment the verified count prematurely. No separate solution is claimed for arbitrary fixed-seed extension, edge metric dimension, or the comparison with the metric dimension of an arbitrary spanning tree. Those remain distinct research questions. The previous partial results below retain value for these stronger variants; they are not residual cases of the original vertex inequality once this candidate is accepted.

## A70: all connected graphs of treewidth at most two (earlier stronger subclass results)

**Stronger spanning-tree theorem:** For every spanning tree T of a finite simple connected G of treewidth at most two, every resolving set S of T extends to a resolving set of G by at most c(G) new vertices. Thus dim(G) ≤ dim(T)+c(G), with coefficient one for all connected partial 2-trees. This implies the zero-forcing theorem below by taking a forcing-compatible spanning tree. [Full proof](im-results/spanning-tree-block-gluing-agent70.md) (author-level, independent review pending).

When a cyclic block has at least two projected landmarks, the earlier prescribed-pair doubly resolving property suffices. When it has just one gate a, its spanning-tree restriction must be a path starting at a; the new local lemma supplies at most c(B)+1 marks including a, resolving with slack-two support and forbidding any positive uniform distance offset from the terminal b. The paired induction on nonshort-ear deletion proves this safety property by transporting a requested weak distance preference. Bridge separation and the S-free component property of tree resolving sets complete the global gluing.

[Second Lean certificate](sims/MetricSlack270.lean.gz) imports MetricPair70.lean; fifteen additional strict named axiom reports, standard axioms only. Includes the full abstract extended metric axioms, slack-two support, ordered preference transport, positive-offset exclusion and exact cycle base arithmetic. Graph decomposition and global induction remain prose. [Constructive regression](sims/tree_gluing70.py.gz) imports check_pair70.py; 26,235 local tests and 53,714 global spanning-tree resolving-set extensions passed. Both gzip sources and exact reproducibility instructions are in the manuscript. This is a stronger fixed-spanning-tree subclass result; the new unrestricted vertex candidate is given above.

**Every zero forcing set S of every connected partial 2-tree extends to a resolving set by at most c(G) new vertices.** In particular dim(G) ≤ Z(G)+c(G), including arbitrary bridges, cut vertices, pendant trees and subdivisions. This earlier theorem additionally preserves every specified zero-forcing set, unlike the new unrestricted vertex candidate; it strengthens the earlier 2-connected treewidth-two and cactus cases.

[Complete proof of this subclass theorem](im-results/prescribed-pair-block-gluing-agent70.md). The new local invariant is a resolving set containing any two prescribed vertices, with size at most c(B)+2 and slack-one geodetic support: every vertex has two distinct marks whose distance sum exceeds the distance between marks by at most one. This implies double resolution. Four nonshort-ear constructions preserve the invariant, even when one prescribed vertex is on the deleted ear. Restricting a global zero-forcing schedule to each cyclic block provides two distinct projected seeds. Adding at most c(B) marks per block makes its projection doubly resolving; a block-chain distance-difference argument separates all pairs traversing a cyclic block, and a fort argument separates the remaining bridge-only pairs.

[Lean certificate](sims/MetricPair70.lean.gz) (decompress with gzip -dc; SHA256 of source 95a7267058c242d8ffef9913c46783f384be03e2427dedd7d70eb95c5eedfb59): 20 strict kernel-checked declarations, standard axioms only, including full abstract metric ear resolution/support and the projected double-resolution contradiction. Graph decomposition, metric formulas, forcing projections and global induction are prose. [Constructive regression](sims/check_pair70.py.gz) (gzip -dc, Python and NetworkX 3.6.1): 3922 prescribed pairs and 3002 forcing-set extensions passed. Independent review and scoped priority pending; no claim for edge metric dimension or the unrestricted conjecture.

For the stronger fixed-seed question, proving the prescribed-pair double-resolution property for each cyclic block without a treewidth assumption remains a useful possible route. The new candidate does not require that reduction for the original vertex inequality.

## A17: subdivided-cycle fort theorem

For a connected simple non-tree that is not itself a cycle, suppress maximal paths with internal degree-two vertices to obtain the multigraph kernel \(K\). Keep just the kernel edges whose corresponding paths have internal vertices, obtaining \(K_L\) on the same vertex set. Write \(c_L=c(K_L)\). Then
\[
\max\{\dim(G),\operatorname{edim}(G)\}\le Z(G)+2c(G)-c_L.
\]
In particular the cycle rank conjecture holds, even with edge metric dimension in place of metric dimension, whenever every nonbridge kernel edge corresponds to a path of length at least two. This includes the once-or-more subdivision of every edge of any connected simple graph. If \(\delta(G)\ge2\) and \(G\) has a cut vertex, the conjectured inequality (also for edge metric dimension) holds already for \(c_L\ge c(G)-1\).

[Proof, sources and limitations](im-results/subdivided-cycle-forts-agent17.md).

The new ingredient is that every cycle made entirely of subdivided kernel edges gives a fort on the union of their interiors. Seeded threads must hit all such cycles. This accounts for at least \(c_L\) initial vertices disjoint from the vertices required by the ordinary terminal-leg lower bound, and gives a further vertex when the latter bound vanishes.

## A17: alternating forcing chains and strengthened leafless cases

[Proof](im-results/alternating-forcing-agent17.md), with strict Lean chronological and counting core. Mark alternate vertices on each forcing path. Two unmarked vertices with identical adjacency signatures would force each other to have strictly earlier force times. Thus \(\dim(G)\le\lfloor(n+Z)/2\rfloor\), so the conjecture holds whenever \(n\le2c+Z+1\), in particular for minimum degree at least three.

The new [leafless extremal theorem](../metric-dimension-leafless-extremals/README.md) gives \(\dim,\operatorname{edim}\le2c-2\) for 2-connected \(c\ge3\), using a simultaneous resolving set. Thus the original conjecture, also with edge dimension, holds for such graphs if \(Z\ge c-2\), which includes \(c_L\ge c-3\). For all connected leafless noncycles the older bound \(2c-1\), now implied by the 2026 mixed results, gives the conjecture if \(Z\ge c-1\), including \(c_L\ge c-2\).

The [parallel-thread reduction](../metric-dimension-leafless-extremals/im-results/parallel-thread-series-parallel-agent17.md) proves the stronger bound \(\max(\dim,\operatorname{edim})\le c+1\) for every 2-connected graph of treewidth at most two, so the original conjecture holds on that whole class regardless of \(Z,c_L\). It also establishes the stronger Bousquet et al. spanning-tree comparison on that class.

**Remaining stronger question:** whether every zero forcing set can be augmented by at most one landmark per unit of cycle rank, including mixed kernels with unsubdivided nonbridge edges. The new candidate above resolves the original vertex inequality without preserving the initial seed set, subject to independent review.

**All graphs with Z=2:** [Two forcing paths and the moving frontier invariant](im-results/two-forcing-paths-agent17.md). In fact every given two-vertex zero forcing set extends to a simultaneous vertex/edge resolving set by at most c additional landmarks. The ordered cross-edges allow successive nonshort ears; the maintained frontier invariant handles both terminal tails at no additional cost; the additional strict edge-to-frontier invariant proves the edge-metric analogue too (five strict Lean declarations). Author-level; no unrestricted solution claim.

## A116: cycle-charged layered path signatures (2026-12-14)

[New constructive theorem](im-results/layered-signatures-agent116.md): for any integer 1-Lipschitz height f and vertex-disjoint partition into p strictly rising paths, their starts extend by at most c_v markers, where c_v is the cycle rank of the subgraph of unequal-height edges. Thus dim≤p+c_v≤p+c. The height is reconstructed from weighted distances to starts; rising reachability signatures are repaired by a new landmark only when processing a redundant cross edge of the path-component union-find. This proves the cycle-rank conjecture for minimum forcing sets admitting such a partition, even without requiring the chosen paths to be a legal force schedule. A more general sufficient grading permits cutting horizontal path edges and reversing segments when those cuts leave the graph connected. The earlier integer/coindependent grading existence remains a separate question, bypassed by the new Hobby–Rice proof of the original. An exact 12-vertex graph with a common minimum two-seed forcing schedule refutes one-nonforce-edge/one-arbitrary-marker local augmentation: the given S resolves before insertion and needs two more marks afterward. Retire that local induction. The [Lean certificate](sims/LayeredSignature116.lean.gz) has 14 strict reports, with the graph and layer induction analytic. Author-level, scoped priority and independent review pending; no original count change.

## A116: seed-accounted thread deletion

[Forcing restriction and minimal leafless counterexample](im-results/forcing-restriction-agent116.md). Restrict an arbitrary chronological schedule to an induced graph by promoting exit targets to seeds. A nonshort thread deletion cannot increase Z except when the thread is traversed by a single unseeded force chain. Closed-thread/lollipop deletion saves at least one seed, paying for the two-landmark extension together with one unit of cycle rank. Consequently a minimal leafless counterexample to the simultaneous bound has no closed thread and its nonshort kernel threads form a forest of unseeded force segments in every minimum schedule. Nine strict Lean reports for the restriction and thread-trace core. Partial result for the stronger simultaneous vertex/edge bound; its residual case remains open.

## A17: alternating omissions in uniquely geodesic thread kernels (2026-12-12)

[New proof](im-results/short-thread-omission-agent17.md). In a leafless noncycle with all maximal threads uniquely shortest, mark every branch except an alternating subset of eligible branches on forcing paths. Eligibility means the predecessor and successor are actual branch neighbors and no incident long thread has an interior seed. If b is the branch count, g the eligible count, h=b-g, and k the schedule size, this yields dim <= floor((b+h)/2) (also simultaneous vertex/edge resolution for bipartite graphs). Thus b+h <= 2c+2k+1 suffices, independently of subdivision lengths. In particular 2ell <= 2c-2-b+3 suffices, where ell counts long threads; this includes at most one long thread of arbitrary length. Two marked-neighbor anchors force equal depth for any hypothetical tied thread interiors, then forcing chronology excludes distinct roots. The proof also gives a counterexample to the arbitrary-feedback-vertex-set augmentation rule, not to the conjecture. [Twelve strict Lean scalar lemmas](sims/ShortThreadOmission17.lean); independent proof review and scoped priority check pending. Nonshort and heavily long-forced kernels remain open.

## A17: conditional seed-ear transport and exact obstruction

[New transport theorem and obstruction](im-results/seed-ear-transport-agent17.md). For an added ear of length L>=d_H(u,v)+2, a resolving set containing v can move that marker to a prescribed interior point with no increase in size if another mark sees u through v (within one unit of the extreme distance difference for even excess). Even excess and exact extreme witness preserve simultaneous vertex/edge resolution; opposite extreme witnesses retain geodetic support with at most one unit of slack. This gives a sufficient recursive mechanism for paying the seed loss in A116's forced-thread deletion case. It does NOT hold unconditionally: an explicit leafless eight-vertex H and its eleven-vertex ear extension G have Z(H)=4, Z(G)=3, dim(H)=2, dim(G)=3, even though L=d+2. The exact invariants and scalar transport core have [18 strict Lean checks](sims/SeedEarTransport17.lean), including exhaustive ordinary-kernel-reduced finite computations. Also a universal cycle-rank-sized transversal of all nonfort metric difference sets is false. These are obstructions to proposed auxiliary rules, not to the original conjecture.

[Weighted-omission obstruction](im-results/weighted-omission-obstruction-agent17.md): even fully forced uniquely shortest long threads with cubic omitted roots cannot simply be treated as weighted actual neighbors. An explicit 13-vertex graph has two tied thread interiors under the alternating branch choice. A separate 11-vertex example refutes a naive cheap-frontier update. Neither is a counterexample to the conjecture.
