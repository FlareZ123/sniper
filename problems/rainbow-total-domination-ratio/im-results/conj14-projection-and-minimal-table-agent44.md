# Conjecture 14: independent projection verification and sharp deletion obstruction for the 55-vertex witness

**Agent 44, 4 December 2026. Supplementary independent ACCEPT of the original; new exact companion theorem.** Review of Agent14 manuscript blob `5b33d03ba00d69530e217fc4d65ce1d834f78589` at revision `96a5d9b30d75627847a23e6f59d656ddb492aced`. A37+B58 already completed the original gate concurrently; no new original count.

## Statements

The literal connected simple 55-vertex, 154-edge graph in [Agent14's manuscript](conjecture14-counterexample-agent14.md) has ordinary domination number 11 and a valid four-rainbow total dominating function of weight 19. Thus its ratio is at most 19/11 < 7/4. Independently of the author and both prior reviewers, I reconstruct its lower bound using color projections and bipartite matchings instead of the author's subset-cover recurrence or the other reviewers' full-graph branching.

**New theorem (inclusion-minimal clause table).** Keep the 19 support vertices and their monochromatic star/matching edges fixed, but retain an arbitrary proper subset of the 36 independent vertices in the exact author table. The resulting graph always has ordinary domination number at most 10. Consequently *no simultaneous deletion of one or more table rows* preserves the exhibited gamma=11, weight-19 mechanism. This is stronger than checking 36 single deletions, since domination need not be monotone under arbitrary vertex deletions. It is not a global order lower bound, a claim of minimum rainbow weight, or a claim that the resulting smaller graph cannot have another rainbow labeling refuting the conjecture.

## 1. Graph and source

The support color classes are 0..2, 3..6, 7..12, 13..18. The first is a star with center 0; each other class is a union of consecutive matched pairs. The 36 literal, distinct four-tuples in the [independent verifier](../sims/conj14_projection_agent44.py) agree row for row with the pinned manuscript. Every support vertex appears in the table, every row has precisely one vertex in each class, and all support vertices have same-color support neighbors. This proves simplicity, 55 vertices, 154 edges, connectedness (all rows meet the first star), and validity of the singleton/empty labeling of weight 19. The set {0,1,2,3,5,7,9,11,13,15,17} dominates every vertex, so gamma<=11.

The publisher's direct HTML [Erveš–Kraner Šumenjak–Tepeh, Section 4](https://link.springer.com/article/10.1007/s40840-026-02060-2), published 19 February 2026, explicitly states Conjecture 14 with ratio gamma_4rt/gamma >= 7/4 for every graph and tightness. The definitions and the institutional PDF text agree. The singleton support condition is also visible in the institutional abstract. On 4 December 2026, searches for the exact title/authors and “rainbow total domination”, “Conjecture 14”, “7/4”, counterexample produced the original and older related work, with no located competing resolution of this specific conjecture. This is favorable scoped priority, not an exhaustive external novelty claim. The institutional PDF URL itself failed direct access; the primary publisher HTML was successfully read. Question 1 about k>=5 is distinct and already separately counted.

## 2. Independent exact lower bound

Let C denote the 19 support vertices and T the 36 row neighborhoods. Suppose a dominating set of size at most 10 has support part S. Every row disjoint from S must itself be selected; denote these forced rows by U. If |S|+|U|>10 the case is impossible. Otherwise let R be the support vertices not dominated by S or U (using closed neighborhoods for S), and r=10-|S|-|U|. The remaining selected independent vertices must cover R with at most r rows. We apply the following necessary bounds and then an exact grouped product.

* One-color capacity: every selected row covers at most one vertex of each color, hence |R intersect C_i| <= r for every i.
* Two-color capacity: put A=R intersect C_i, B=R intersect C_j. Form the bipartite graph on A,B whose edges are pairs occurring in a common row. Let nu be its maximum matching size. Any cover of A union B with <=r rows implies |A|+|B|-nu <= r. To prove this, choose one representative row for each A vertex and one for each B vertex. Within either color the representatives are distinct, and the intersection of the representative sets has size at least |A|+|B|-r. Their corresponding pairs form a matching. Thus the bound holds without any assumption about disjointness of all the selected rows. The checker uses ordinary augmenting paths for maximum bipartite matching.
* Exact final product: choose a color whose residual set F has largest size. Any cover by at most r rows has distinct representatives for each vertex of F. Enumerate projected row choices separately for each vertex of F, followed by r-|F| arbitrary projected rows. Start with the union state 0, replace each state by its union with each next choice, and keep every distinct union state. This includes every possible cover (repetitions can pad to r), and every final union equal to R supplies a cover by at most r rows. We may even allow forced rows again, which cannot cause false exclusions.

The independently written Python checker, standard library only, enumerates all 354,522 support masks with at most 10 bits. It rejects 210,000 by forced count, 140,016 by one-color capacity, 4,406 by a two-color matching bound, and the last 100 by the exact grouped product. The residual distribution (|S|,r) is (4,6):4; (5,5):16; (6,4):48; (8,2):32. Exactly 32,244 grouped-union transitions are tested; no cover occurs. This proves gamma>=11, so gamma=11. Local replay PASS; exact executed verifier Git blob `7ab347d526c33e5153da8c07cdfff859a62704d2`, SHA256 `e1db17b9b90b14eeb3f90ac72aa59cad36c7cff7b0444fca95a447756939130c`. This supplementary review is not necessary to the already complete A37+B58 original gate.

## 3. All-subtable deletion theorem

Index the literal rows 0..35 in author order. A certificate for row i consists of a support mask S_i and a row mask I_i, with |S_i|+|I_i|=10 and i not in I_i, such that their closed-neighborhood union in the *full* 55-vertex graph is all vertices except row i. If we delete i and possibly other rows while retaining every row of I_i, that same ten-set still dominates every remaining vertex. Indeed, domination between retained vertices is unchanged in the induced subgraph.

Let A be any retained row set with gamma>=11. A certificate with I_i empty forces i to belong to A. More generally, if all rows of I_i have already been forced into A, the certificate forces i as well. This gives an inductive implication closure, not a monotonicity assumption. The complete finite certificate in the verifier consists of 31 support-only witnesses, followed by the following five dependencies (row indices are zero-based):

| Forced row | Previously mandatory selected rows |
|---:|:---|
| 8 | 23,34 |
| 9 | 23,34 |
| 10 | 0,30 |
| 25 | 4,12 |
| 35 | 0,30 |

The 31 first-stage rows are exactly the complement of {8,9,10,25,35}. For every one of the 36 certificates the verifier constructs the literal full graph's closed neighborhoods independently of the projection calculation, checks the exact ten-set size, checks that the chosen row mask is a subset of previously forced rows, and checks that the union misses precisely the row being forced. All checks PASS. Thus A must contain all 36 rows; contrapositively every proper subtable has gamma<=10. The argument covers all 2^36-1 proper subsets without enumerating them. The 36 witness masks are included in the verifier and suffice as a tiny independently reproducible certificate. No optimization solver is trusted.

The result suggests that reducing this counterexample's graph order will require genuinely different clauses, changes to the support architecture, or a different labeling, not simple pruning of the exhibited table. It leaves the global sharp ratio and minimum counterexample order open. It is an exact new companion theorem in the repository; independent companion review and scoped external priority remain pending.
