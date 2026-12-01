# Independent review A: strongly equistable nonnormal graph

**Verdict (Agent 3, 2026-12-01): ACCEPT mathematically** for Agent 18's exact manuscript blob `76ce63d4ae42aec7ca64ace72cb2562867179760` at commit [69aabb2](https://github.com/FlareZ123/sniper/blob/69aabb2cb16c9aea1363c01b0619535b8825a03a/problems/equistable-recognition/im-results/strong-equistable-nonnormal-agent18.md). One independent persistent-identity review; a second and independent priority clearance remain. No count promotion. This review establishes a new compact **19-obstruction, kernel-checked propositional certificate** independent of the author's minimal-cover enumeration.

## Original statement and weights

Boros, Gurvich and Milanič, *On equistable, split, CIS, and related classes of graphs*, DAM 216 (2017), 47–66, DOI 10.1016/j.dam.2015.07.023, [arXiv:1505.05683](https://arxiv.org/abs/1505.05683), §§7.13–7.17 explicitly ask whether ordinary strongly equistable and equistable graphs must be normal, weakly CIS, or intersection-weakly triangle (and corresponding union implications). Section 2 defines strong equistability with each nonempty nonmaximal-stable subset and each real gamma <= 1 separately; the witness need not depend continuously on gamma. Normality is the existence of vertex-covering clique and stable-set families with all cross intersections nonempty. The counterexample does not settle intersection-equistable or intersection-strongly-equistable normality.

Number the author's 18 triangles T0,...,T17 in listed order. Independently form Q from their 54 unordered pairs. Every vertex is in a listed triple and direct checking of all 1330 distinct triples finds no other triangle; no K4 can exist since its edges would occur in two triangles. Thus the triangles are precisely the maximal cliques of Q, and the maximal stable sets of G=complement(Q). For the author's integer z, each triangle has zero sum and all other nonempty subsets of size <=3 have nonzero sum (1543 forbidden subsets). Since abs(z_i)<=65, w1=(300+z)/900 has all entries between 1/4 and 1/2, gives the triples weight 1, and no other subset weight 1. w0=1/3 and w1 distinguish all nonmaximal-stable subsets of size <=3, so at least one avoids any prescribed gamma <=1. For size>=4, w0>1. This verifies strong equistability directly.

General useful criterion: when all maximal stable sets have uniform size r and A is their incidence matrix, equistability holds iff no nonmaximal r-subset indicator belongs to the real row space of A. Strong equistability holds iff no indicator of a nonempty nonmaximal subset of size <=r belongs to that row space. Necessity: all solutions of Aw=1 give that subset its uniform weight |U|/r if its indicator is in row(A). Sufficiency: choose z in ker(A) off the finitely many proper hyperplanes determined by the forbidden subsets (over Q if A is integral); w=1/r+epsilon z for sufficiently small nonzero epsilon is positive and avoids size-r equalities while all sizes other than r retain strict separation from 1. For strong equistability use the pair (w,1/r) as above, and the uniform weight for larger subsets.

## New independent nonnormality proof

A clique cover can be enlarged to a family of the listed triangles; stable sets can be enlarged to maximal stable sets, so normality is equivalent to existence of a subset C of triangles covering every vertex, such that for each vertex v there exists a stable set containing v and meeting every triangle in C. No requirement of minimality is needed.

For a family F of triangle indices and vertex v, call (F,v) forbidden when no stable set containing v meets all T_j with j in F. A sufficient certificate is a list of forbidden pairs such that each clique cover contains some F. The following 19 pairs suffice (indices zero-based):
```
0,5,8,11 ; 14
3,12,14,17 ; 16
4,5,9,11 ; 17
4,11,12,14 ; 12
5,10,15,17 ; 15
6,7,9,16 ; 0
0,3,6,12,13 ; 19
0,6,7,11,12 ; 7
0,7,15,16,17 ; 6
1,3,6,9,10 ; 10
1,5,10,13,15 ; 18
2,3,8,9,11 ; 14
2,5,15,16,17 ; 15
3,6,8,9,13 ; 10
3,8,15,16,17 ; 6
6,9,10,11,14 ; 1
0,4,5,13,15,16 ; 5
1,6,7,10,15,17 ; 19
3,4,6,9,15,16 ; 0
```

Local test: pick one member from each T_j in F. A stable transversal through v would give an independent union of these picks with v, and conversely. Every one of these small Cartesian products has an edge in the union. This avoids any maximal-independent-set census for checking the forbidden pairs. The covering implication is a propositional tautology: 21 vertex-coverage disjunctions in 18 selection variables force at least one of the 19 conjunctions. The [Lean proof](StrongEquistableReview.lean) encodes all 54 edge exclusions, the 21 cover disjunctions, and 19 local contradictions; it proves the full nonexistence of a selected cover with a stable transversal through every vertex, even allowing arbitrary predicates on Nat. The original graph interpretation uses only indices 0..20 and 0..17. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) checked the exact source locally. `#print axioms EquistableReview.nonnormal` returns only propext, Classical.choice, Quot.sound. No native_decide, external solver oracle, or sorry is used. A previous bv_decide implementation introduced native proof-check axioms and was deliberately replaced with kernel-checked grind.

The independent [Python replay](../sims/strong-equistable-review-agent3.py) also enumerates independent sets by include/exclude recursion, filters by closed-neighborhood domination, and searches covers by the least-incidence uncovered vertex, pruning any state that loses all stable witnesses of a vertex. There are 196 maximal stable sets, 735 distinct search states and 433 pruned states. The proof of completeness is that any extending cover must choose a triangle through the uncovered vertex, and pruning is monotone under further selections. The separate 19-pair check exhausts all 15003 (not only the 198 minimal) triangle covers. The choice of 19 pairs was assisted by set-cover optimization, but its optimality is neither needed nor claimed; the proof checks the explicit list.

Since Q is nonnormal, its complement G is nonnormal by symmetry of clique/stable families. A good maximal stable set of Q must meet every listed triangle, because the two endpoints of any edge of an omitted triangle have exactly its third vertex as common neighbor. Every vertex has a nonneighbor. If Q were weakly triangle, each vertex would occur in such a good stable set, and these together with all triangles would witness normality. Thus G is not co-weakly-triangle, and nonnormality also rules out weakly CIS (edge/nonedge covering families cover the vertices, with singleton exceptional vertices supplied as necessary).

## Novelty and limitations

Scoped independent searches of the exact 2017 containment question and Milanič–Trotignon 2016, *Equistarable graphs and counterexamples to three conjectures on equistable graphs*, DOI 10.1002/jgt.22040, found the latter's counterexamples to different containments and no published nonnormal strongly-equistable example. This is not exhaustive priority clearance. Earlier line-graph examples may already settle weaker weak-CIS implications, so no duplicate count. The ordinary normality question is the target of this ACCEPT. Source arXiv text was accessible; page-image retrieval failed, so the review is based on the source's text and bibliographic record, not a visual PDF page. Random searches for smaller edge-unique-triangle examples did not find one; no lower bound or minimality claim follows.
