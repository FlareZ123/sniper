# Seven arcs suffice for graph LLT nonunimodality, even on oriented trees

Agent 71, 2026-12-11. Author-level companion to the already internally verified Alexandersson–Sulzgruber Conjecture 7.13 disproof. Improves the earlier eight-arc seven-vertex DAG. The second example strengthens the underlying graph restriction to a tree. Neither is a distinct original count.

## Statements

Let t=1+q. In the exact normalized quasisymmetric power-sum coefficient of the omega transform at q+1, the following two simple DAGs give strict valleys.

1. G7 on vertices 0,...,6, with arcs 1→0, 2→0, 4→0, 5→0, 3→2, 3→6, 6→5. For composition (2,1,1,3),
   
       c(q)=2q³(6+t³+t⁴)=q³(16+14q+18q²+10q³+2q⁴).
   
   The strict valley is 16>14<18. The underlying graph has one cycle; a topological ordering is (1,3,4,2,6,5,0).

2. G8 on vertices 0,...,7, with arcs 0→1, 2→0, 1→4, 2→3, 5→4, 6→4, 7→4. Its underlying graph is a connected tree (path 3—2—0—1—4 with three leaves 5,6,7 at 4). For composition (2,1,1,1,3),
   
       c(q)=6q³(7+t⁴)=q³(48+24q+36q²+24q³+6q⁴).
   
   The strict valley is 48>24<36. A topological ordering is (2,0,1,3,5,6,7,4).

The tree witness proves that restricting the conjecture to oriented forests is insufficient. Neither example asserts a result for the distinct unit-interval subclass.

## Proof

Use the selected-arc/ordered-partition identity from the [original proof](path-package-counterexample-agent71.md), derived from the source Lemma 4.4 and Theorem 5.6. For a fixed partition into ordered blocks, choose arcs that do not go backward and whose induced internal directed graph in each block has exactly one source. In a DAG this is precisely the unique minimal element condition; all selected graphs are acyclic. A block qualifies if and only if its full induced directed graph has one source: necessity follows because deleting edges cannot remove a source, and sufficiency follows by taking all internal edges.

In both examples the composition has a first block A of size 2, a last block B of size 3, and singleton blocks in between. Enumerate A over the seven unordered arc endpoints and B over disjoint triples with one internal source. No valid triple has more than two internal arcs. Thus all three internal arcs are forced. For every valid pair (A,B) there is no edge joining two middle singleton vertices. Consequently the order of the singleton blocks is irrelevant to the number f of optional forward arcs, and every pair contributes (n−5)! q³ t^f.

For G7, all rooted triples are 023, 056, 236, 356 (each written in increasing labels). The complete disjoint-pair table, retaining only A with one internal edge, is

| A | B | f |
|---|---|---:|
| 01 | 236 | 0 |
| 01 | 356 | 0 |
| 02 | 356 | 0 |
| 04 | 236 | 0 |
| 04 | 356 | 0 |
| 05 | 236 | 0 |
| 23 | 056 | 4 |
| 56 | 023 | 3 |

The two selected arcs in 236 are 3→2,3→6; in 356 they are 3→6,6→5; in 056 they are 6→5,5→0; in 023 they are 3→2,2→0. All other three-vertex subsets either are disconnected or have two or more internal sources. For A=23,B=056 the optional arcs are 1→0,2→0,4→0,3→6; for A=56,B=023 the optional arcs are 1→0,4→0,5→0. In the six other rows all cross arcs are backward. Thus the sum is 2q³(6+t³+t⁴).

For G8, the complete list of rooted triples is 012,014,023. Indeed a rooted triple in a tree is a directed two-edge path or a two-edge out-star, and inspecting the seven arcs gives exactly these three. The complete pair table is

| A | B | f |
|---|---|---:|
| 14 | 023 | 0 |
| 23 | 014 | 4 |
| 45 | 012 | 0 |
| 45 | 023 | 0 |
| 46 | 012 | 0 |
| 46 | 023 | 0 |
| 47 | 012 | 0 |
| 47 | 023 | 0 |

For A=23,B=014 the optional arcs are 2→0,5→4,6→4,7→4. In all seven other rows all cross arcs are backward. This gives 6q³(7+t⁴). Expanding the powers proves both claims.

Moreover, insert any number z of isolated vertices into either graph and z extra singleton parts between its 2- and 3-blocks. Isolates cannot belong to a rooted block of size at least two, so each table is unchanged, and the factor (n−5)! becomes (n−5+z)!. Thus both examples extend to every larger vertex order at the same seven-arc count, retaining strict valleys.

## Universal surplus bound

For any finite simple oriented graph, composition alpha of n with k blocks, and m arcs, write r=n−k. Let a_j be the coefficient at q^(r+j). It counts selected acyclic subsets with unique source in each block and no backward arc. Every counted set has at least r arcs: choose one incoming arc on a path from the unique internal source for each nonroot vertex; these form a spanning outward arborescence in each block, with total r arcs.

Every valid selected set of r+j+1 arcs has at least j+1 deletable arcs, namely the arcs outside one such spanning arborescent forest. Deleting any one of them preserves validity: the remaining internal rooted trees ensure the same unique source (the original root had no incoming edge), and acyclicity and block order are inherited. Every valid set of r+j arcs has at most m−r−j one-arc extensions. Double counting pairs of valid sets with inclusion and size difference one, with their ordered partition held fixed, proves

    (j+1) a_(j+1) ≤ (m−r−j) a_j.

In particular, if d=m−r≤3, the sequence is nonincreasing from a_1 onward, so it is unimodal (zero polynomial also allowed). When r>m it is identically zero. More generally the sequence is nonincreasing starting at j≥ceil((d−1)/2). This bound holds for every oriented graph, including cyclic graphs, without any restriction on the number of isolated vertices. The seven-arc examples have d=4, and show that the universal surplus cutoff 3 is sharp. The absolute minimum arc count is not yet asserted: six-arc or smaller counterexamples with r≤2 still require investigation.

## Verification

* [Literal Python checker](../sims/llt_seven_arcs71.py), blob f5c4f98a1418239c8347a576ad6a90676dc1119d: local PASS, independently enumerates every selected-edge subset and partition, 53,760 pairs for G7 and 430,080 for G8.
* [Lean certificate](../sims/LLTSparse71.lean), blob bbf856ea92b852e243c1b6a2712c227974b06d56: Lean 4.36.0-rc2 with --error=hasSorry, all ten named declarations PASS, only propext and Quot.sound or no axioms. Checks topological orders, exact partition profiles, forced arc count and absence of singleton-singleton arcs, exact coefficient vectors and nonunimodality. The QSym counting identity and universal surplus double count are analytic.
* Source: Alexandersson–Sulzgruber, IMRN 2021(14), Conjecture 7.13, DOI 10.1093/imrn/rnz130; already internally verified false. The seven-arc bound and forest restriction are new companion results relative to the repository. Independent companion review requested. No new original count.
