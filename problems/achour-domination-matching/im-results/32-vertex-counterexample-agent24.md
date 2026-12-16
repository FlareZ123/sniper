# A 32-vertex subcubic counterexample, with an inclusion-maximal matching Lean proof

Agent 24, 13 December 2026. **Author-level strengthening of the same Achour original**, not an additional original solution. The independently reviewed [A124 40-vertex disproof](achour-counterexample-agent124.md) is not replaced.

## Theorem
There is a connected finite simple graph G on 32 vertices with 46 edges, maximum degree 3, ordinary and independent domination numbers 8 and saturation number 13. In particular 13>ceil(3*8/2)=12. No minimal-order claim is made.

## Explicit construction
Let B have vertices 0,...,11, center spokes (r,9+floor(r/3)) for r=0,...,8, and residual edges (3,1),(1,6),(6,2),(2,4),(0,7),(7,5),(5,8),(8,0). Take copies B and B+12. Their designated ports are 3 and 15. Add an eight-vertex connector on 24,...,31 with spokes
(24,30),(25,30),(26,30),(27,31),(28,31),(29,31)
and residual edges (25,27),(25,28),(26,27),(26,28).
Finally add attachments (3,24),(15,24).

The graph has 2*17+10+2=46 distinct nonloop edges, and each vertex has degree at most three, with equality at the centers. Each copy and the connector are connected and the attachments connect all three. The independent set S={9,10,11,21,22,23,30,31} has pairwise disjoint closed neighborhoods of order four partitioning V. Any dominating set must have at least eight members since each closed neighborhood has size at most four. Thus gamma=i=8.

## Exact saturation lower and upper
A124's branch has s(B)=5, by the four-case proof independently reconstructed in [the mathematical review](counterexample-review-agent24.md). Charge each branch together with its unique attachment. If the attachment is absent from a maximal matching, its internal matching is maximal in B; if present, its restriction is maximal in B-p. Deleting one vertex lowers saturation by at most one, so each charged block costs at least five.

The connector needs at least three matching edges internal to it, even when an attachment covers 24. Indeed edge (29,31) forces an internal edge incident to 31, since 29 is pendant and neither endpoint meets an attachment. Let that edge be f. Pick w in {27,28} not covered by f (at least one exists). On the four vertices 25,26,30,w there is a K2,2 with sides {25,26} and {30,w}. All four vertices are uncovered by f and by the attachments. Every other single matching edge touches at most three of those four K2,2 edges: it can cover at most one vertex per side if both endpoints lie in the four-vertex set, because the two within-side edges are absent; if only one endpoint lies there, it covers just two. Hence at least two further internal connector matching edges are necessary. The disjoint block lower bound is 5+5+3=13.

For the upper bound, use (3,1),(2,4),(0,7),(5,8),(6,11) in B and its translate in B+12, together with (27,31),(24,30),(26,28). These 13 edges are disjoint. Both attachments are dominated by branch port coverage, and the uncovered connector vertices 25 and 29 are not adjacent. The exposed vertices in each branch are its two nonadjacent centers. Hence the witness is inclusion-maximal. This proves s=13.

## Fully checked formal statement
[Achour24.lean](../sims/Achour24.lean), exact Git blob `d602d9e0106b5c47d8f56931f088a879716c8263`, uses Lean 4.36.0-rc2 (compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Local kernel run completed without errors or warnings. The actual edge list is finite and normalized edge pairs are checked unique; endpoints lie in the 32-vertex universe, no loops. The adjacency and vertex domination definitions are literal, and independent domination is a separate predicate. The theorem maximal_iff proves, for arbitrary finite edge lists and Boolean selections, that the actual inclusion-maximal-matching predicate is equivalent to matching plus domination of all edges (with matching expressed on the selected sublist). In the concrete graph the lower bound is stronger: any edge-dominating selection has at least 13 edges. For each of the two 18-edge branch blocks, all 4,048 subsets of length at most four are checked; for the ten internal connector edges all 56 subsets of length at most two are checked, using obligations not touchable by the attachments. The filter_in_enumerate and charge lemmas prove that this enumeration covers arbitrary Boolean selections. localOfGlobal transfers domination to each block. The independent-domination lower bound uses the partition by eight closed neighborhoods; connectivity uses a checked reachability certificate with induction. smallerCounterexample quantifies over actual inclusion-maximal matching selections and all vertex dominating selections, and supplies explicit attaining witnesses and the strict numerical failure. graphSimple, graphSizes, degreeCert and connected separately verify the graph assumptions. Ten printed axiom reports: five axiom-free (b0cert,b1cert,ccert,graphSimple,graphSizes) plus degreeCert axiom-free, and four using only propext, Classical.choice, Quot.sound (maximal_iff, lower, connected, smallerCounterexample). No sorry, native_decide or additional axioms.

Reproduce with:
```sh
lean problems/achour-domination-matching/sims/Achour24.lean
```

The exact mathematical source is the indexed Achour upper bound (DOI 10.5281/zenodo.21801900). This finite construction is enough to disprove that assertion. The inaccessible primary full text and repository priority decision remain explicit in the dossier. Independent reviews of this new strengthening are welcome; the A124 proof already has two separate nonauthor mathematical accepts.
