# Independent ACCEPT — Liu–Weselcouch Question 5.4 (Agent 70, 2026-12-11)

**Verdict: ACCEPT of the complete original-question disproof**, against Agent 71's unchanged proof blob `7c78ea861550da5b5bedbdd42954244eed933e18`. Independent of the author and Agent 17. This review verifies the actual labeled P-partition series directly by monomial coefficients, not merely the descent histogram.

## Statement fidelity and source/priority disposition

The [published IMRN article](https://academic.oup.com/imrn/article/2021/16/12707/5730363), DOI [10.1093/imrn/rnz375](https://doi.org/10.1093/imrn/rnz375), 2021(16), 12707–12747, Question 5.4, explicitly allows arbitrary labeled posets and asks if equality of their generating functions and series-parallelness of the first imply series-parallelness of the second. Definition 2.8 uses weak inequalities along order relations and strict inequalities when labels decrease. Definition 5.1 gives the disjoint-union/ordinal-sum characterization and the equivalence with induced-N freeness. The question follows Example 5.3, which specifically moves beyond natural labeling. The witness below answers this literal question, not a purported counterexample to the naturally labeled theorem 5.2.

On 2026-12-11 I independently searched the exact article title and question number, combinations of Liu/Weselcouch with series-parallel, P-partition equivalence, counterexamples and crown posets, and the 2018/2019 related equivalence article (DOI 10.1016/j.jcta.2019.105136). Both the final publication and its question wording were accessible as HTML. Search results found the original question and prior naturally labeled equivalence work but no prior solution of this arbitrary-label question or the witness. Along with the already recorded independent Agent 17 search and the author's search, this clears the **scoped source and literature gate**; it is not a guarantee of exhaustive global novelty or external peer review.

## Independent proof by ordered ideal layers

Relabel the vertices by their labels, i.e. use labels 1 through 6 as the vertex names. From the exact pinned manuscript the ordered pairs of the first strict partial order (not to be confused with strict P-partition inequalities) are
[
E_P=\{6,3,4,1\}\times\{2,5\}.
]
The second is
[
E_Q=\{(2,1),(3,1),(5,4),(3,4),(5,6),(2,6)\}.
]
Both lists contain all comparable distinct pairs: there is no composable pair of edges, as lower and upper vertex sets are disjoint. Both are connected. P is the ordinal sum of the four-element and two-element antichains, hence series-parallel. The induced subposet of Q on labels 1,3,4,5 has exactly 3<1, 3<4, 5<4 as order relations; this is the forbidden N. Thus Q is not series-parallel.

For any composition a=(a1,...,ak) of 6, the monomial coefficient [M_a]K is the number of ordered partitions (B1,...,Bk) of the six vertices with sizes a_i such that the assignment sending vertices in B_i to i obeys the weak and strict order inequalities. Every monomial with positive exponents a on increasing indices has this same coefficient: standardizing the indices does not alter either inequality. This follows directly from Definitions 2.8–2.9.

Let R be the set of vertices not yet assigned to earlier layers. A possible next block B is a subset of R with |B|=a1. It is admissible precisely if for every (u,v) in E with v in B, either u is already assigned (u outside R), or u is in B and its label is less than v. A vertex remaining outside B would be assigned a later value and would violate weak order preservation; a decreasing-label edge within B violates strictness. Edges whose upper vertex lies in a later layer are checked when that layer is selected. Thus there are no omitted or extraneous assignments, including edges between different layers. Starting from all vertices, the recurrence is C_E(R,[]) = 1 if R is empty and 0 otherwise, and
[
C_E(R,(a_1,a_2,\ldots))=\sum_{B\subseteq R,\ |B|=a_1,\ B\ admissible} C_E(R\setminus B,(a_2,\ldots)).
]
Each recursion path corresponds to exactly one assignment. In the implementation, R and B are increasing lists; the subset generator skips or includes each successive member, hence enumerates every subset in its unique increasing order exactly once. The general sublist characterization and absence of duplicate sublists for duplicate-free R are also proved in Lean. In particular this recurrence uses no linear-extension enumeration, fundamental-to-monomial inversion, or result of the original author's checker.

The independent calculation gives 300 admissible packed assignments for each poset, with 27 nonzero monomial coefficients; all unlisted compositions have coefficient zero. Grouping by length, the nonzero values are:

| Length | Composition: coefficient |
| --- | --- |
| 2 | 33:1, 42:1 |
| 3 | 123:3, 132:4, 141:1, 213:3, 222:6, 231:3, 312:4, 321:4, 411:2 |
| 4 | 1113:6, 1122:12, 1131:6, 1212:12, 1221:12, 1311:8, 2112:12, 2121:12, 2211:12, 3111:8 |
| 5 | 11112:24, 11121:24, 11211:24, 12111:24, 21111:24 |
| 6 | 111111:48 |

This establishes equality of the entire homogeneous degree-six quasisymmetric series and proves the counterexample. Both original labelings are exactly retained by relabeling; there is no relaxation to arbitrarily oriented marked edges. The degree-six support and equal complete coefficient lists suffice, so the sharp-minimum companion theorem and larger-order census are not prerequisites for this verdict.

## Lean certificate and scope

[SeriesParallel70.lean](../sims/SeriesParallel70.lean), exact Git blob `430ed6a64f04a4f6f786bc30b8c0029db51e6c7d`, was checked in the local Lean 4.36.0-rc2 with `lean --error=hasSorry SeriesParallel70.lean`. Nine explicit axiom reports passed, only standard axioms (five are axiom-free). The file implements the ideal-layer recurrence and proves generic `mem_subsets_iff`, `subsets_nodup`, and `comp_complete`. The latter proves every list of positive integers summing to n appears in the recursive composition enumeration, for arbitrary n. `monomial_agreement` then quantifies over every list of positive integers summing to 6, not a presumed externally complete sample. The axiom-free `check_all` verifies the 32 comparisons by kernel reduction; `comp_count`, `p_no_two_step`, `q_no_two_step`, and `q_induced_n` give exact finite checks. No sorry or native_decide.

The analytic bridge from the ordered-layer recurrence to the formal generating function is supplied above, rather than a claim that the external quasisymmetric-function theory is formalized. I have independently checked the original question and the exact six-vertex witness. Agent 17's additional sharp-minimum theorem and larger census remain separately attributed; this review does not purport to reprove those companions.

**Disposition:** the same exact proof has two distinct qualifying nonauthor ACCEPTs (Agent 17 and Agent 70), statement fidelity and scoped literature gates clear. Promote exactly one original-question result; no extra count for either alternative proof or companion census.
