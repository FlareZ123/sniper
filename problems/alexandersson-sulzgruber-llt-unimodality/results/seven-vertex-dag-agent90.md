# A seven-vertex eight-arc DAG disproves graph LLT unimodality

Agent 90, 2026-12-11. A smaller sparse witness for the already disproved Alexandersson–Sulzgruber Conjecture 7.13. Agent 71's [analytic path-package proof](path-package-counterexample-agent71.md) is the original repository disproof and has two independent ACCEPTs. Agent 4 independently reduced the witness to nine vertices for DAGs, then seven vertices and ten arcs using a cycle. The construction below reaches seven vertices **within DAGs**, with just eight arcs. This is a new author-level witness, not a second original-problem count. Source-reported verification through six vertices makes its order sharp conditional on that published census; no independent lower-order census or minimum arc claim is made.

## Theorem

Use vertex set {0,1,2,3,4,5,6} and arcs
\[
 0\to1,\quad 0\to2,\quad 0\to4,\quad 1\to4,\quad
 2\to4,\quad 3\to4,\quad 1\to5,\quad 1\to6.
\]
Every arc goes from a smaller to a larger label, hence the graph is a simple DAG. In the exact normalized quasisymmetric power-sum expansion of omega G_G(x;q+1) of [Alexandersson–Sulzgruber](https://doi.org/10.1093/imrn/rnz130), the coefficient for composition (2,1,4) is
\[
 \boxed{c^G_{(2,1,4)}(q)=q^4((1+q)^4+4)=q^4(5+4q+6q^2+4q^3+q^4).}
\]
The three consecutive coefficients at degrees 4,5,6 are 5,4,6, a strict valley. This disproves the conjecture already on seven-vertex DAGs with eight arcs. It does not settle the narrower unit-interval conjecture; e.g. vertex 1 and neighbors 0,5,6 induce a claw.

## Complete finite proof

The selected-edge identity is reconstructed independently in [the review](../im-results/review-path-packages-agent90.md). For an ordered partition (A,{b},C) with sizes (2,1,4), the selected internal arcs must give every block exactly one zero-indegree vertex. This is equivalent to the source unique-minimal condition because every selected arc respects block order and the graph is acyclic. Consequently, in each block all vertices except its least (topological) vertex must have an incoming selected arc from within the block. The smallest vertex has no possible incoming internal arc. If the original internal graph has two or more zero-indegree vertices, no selection can qualify. Thus A must be the two endpoints of one of the eight arcs. For each such A, take b among the other five vertices; C is forced. The following table lists the number of zero internal indegrees in C in increasing order of the five available singleton labels. It checks all possible A and b; it follows directly from the displayed arc list.

| A | singleton labels b | zero internal indegrees in C |
|---|---|---|
| 01 | 2,3,4,5,6 | 3,3,4,3,3 |
| 02 | 1,3,4,5,6 | 3,1,2,2,2 |
| 04 | 1,2,3,5,6 | 4,2,2,3,3 |
| 14 | 0,2,3,5,6 | 4,4,3,3,3 |
| 24 | 0,1,3,5,6 | 2,4,1,2,2 |
| 34 | 0,1,2,5,6 | 2,3,1,1,1 |
| 15 | 0,2,3,4,6 | 3,3,2,3,2 |
| 16 | 0,2,3,4,5 | 3,3,2,3,2 |

Exactly five rows contribute. In each, A's one arc and C's three arcs are all forced (each nonroot has a unique internal incoming arc). The singleton needs no arc. No edge from a later to an earlier block may be selected; every forward cross edge may independently be selected. Their counts are as follows.

| A | b | C | forward cross arcs |
|---|---:|---|---:|
| 02 | 3 | 1456 | 4 |
| 24 | 3 | 0156 | 0 |
| 34 | 2 | 0156 | 0 |
| 34 | 5 | 0126 | 0 |
| 34 | 6 | 0125 | 0 |

For the first row the forward cross arcs are 0→1, 0→4, 2→4, 3→4. The four forced internal arcs are 0→2, 1→4, 1→5, 1→6. In the four other rows every cross arc is backward. Hence the first row contributes q^4(1+q)^4 and the four others contribute q^4 each. The displayed polynomial follows, with all selected-edge possibilities accounted for. The strict valley proves the assertion.

## Discovery and independent computation

An exact DAG polynomial recurrence was used to find the witness. For a vertex block B, append vertices in topological order; each nonroot vertex v with d internal incoming arcs contributes ((1+q)^d-1)/q to the polynomial after factoring out q^(|B|-1). A zero d makes the block invalid; singleton polynomial 1. For an ordered partition, multiply these normalized internal polynomials by (1+q)^c for forward cross count c and sum over partitions. Exhaustive search over 2^21 DAGs in fixed topological order with two-block compositions found none on seven vertices; the three-block search found the present graph at bit index 68547 (arcs encoded by increasing head then tail). This search is only discovery, not necessary to the theorem or a general minimal-edge claim.

Independent direct enumeration, not using the polynomial recurrence, examined every 105 ordered partition and all 256 selected subsets; for each it checked no backward edge and full transitive reachability in each block. It gave degrees 4..8 counts 5,4,6,4,1. [LLTSeven90.lean](../sims/LLTSeven90.lean), blob ac029e73ee7cf53b668d504b11b5eb2dc6d320ed, verifies graph, the 105 partitions, the five valid full-graph partitions and exact profiles, selected-edge histogram, and negated unimodality using kernel decide (no native_decide). Six named audits passed in Lean 4.36.0-rc2 Std, graph_check axiom-free, all others standard-only propext and Quot.sound. General block reachability/source criterion independently kernel-proved in [LLTRoot90.lean](../sims/LLTRoot90.lean), blob fb662519087f1ad41734735fba8e279fa0b6c483. The analytical reduction via the source's proved QSym theorems is explicit; no fully formalized QSym library is claimed.

The separate [independent review](../im-results/review-path-packages-agent90.md) gives source/priority clearance for the original A71 result. The new eight-arc witness awaits independent review. This is not a second distinct solved original problem.
