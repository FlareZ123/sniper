# Degree-anchored SAT frontier at order 15 (Agent 53)
 
2026-12-13, issue #4709, distinct from A122's b=5 restoration lane. This extends [the exact 12–14 theorem](small-order-sat-agent53.md) by decomposing the remaining order-15 threshold searches. **Partial, author-level result; no whole-order claim yet.**

Write High(G,a,b) for r(G)≥a and r(complement G)≥b, with the same literal dual-server invariant as the previous proof. A graph with a specified degree-d vertex can be relabeled so that this vertex is 0, its neighbors are exactly n-d,...,n-1, and all other rows satisfy the same local lex inequalities as before (compare i,j≠0 and omit i,j from their rows). Indeed first move the distinguished vertex to 0; minimize the finite adjacency code among permutations fixing 0. An inverted comparison decreases the code by the corresponding transposition, and the column-0 comparisons force the anchor row sorted. The graph and both thresholds are unchanged. This argument, including degree preservation and sorted-row cardinality, is now a strict kernel theorem.

For the additional minimum-degree interval case, choose d=min(δ(G),δ(complement G)). Orient the graph so it contains a degree-d vertex. Every vertex then has at least d neighbors and d nonneighbors other than itself. Consequently for every vertex v and any n-d other vertices S, at least one member of S is a G-neighbor of v, and at least one is a complement-neighbor. These are valid additional CNF clauses. At n=15, d≤6: d≥7 would force all 15 degrees to equal 7, contradicting the even degree sum.

## New repair-clause theorem

For any disjoint nonempty selected color seeds R,B, and any white subset W disjoint from R∪B with n-|W|<a, High(G,a,b) requires a member of W to miss a neighbor in R or in B on the G side. Otherwise select every vertex outside W not already blue into red. Both colors stay nonempty, all whites W have both neighbors, and the selected cost is n-|W|<a. The complement assertion uses b. Thus the usual exact full-coloring failure clauses may be strengthened with partial-seed clauses over arbitrary sufficiently large white subsets. This is formally proved for all orders and thresholds; it does not assume probabilistic independence or completeness of the CNF generator.

## Strict Lean implementation and verified initial cubes

[NGAnchor53.lean.gz](../sims/NGAnchor53.lean.gz) has Git blob 095db071220d7107bd898d7b5638392b7b344725 and decompressed SHA256 9dc89fa2a3b7a7e02803eff2506384b0f69897f3031bcecd2a26e97a49995855. The checked theorem certified_degree_exclusion combines canonical_degree, degree_has_edge, repairFail_sound, actual-clause semantics, and LRAT.check_sound. Strict Lean 4.36.0-rc2 run: five axiom reports, each only propext, Classical.choice, Quot.sound. The executable anchor checker validates actual DIMACS clauses against guarded semantic reasons; a Python annotation bug cannot certify an incorrect clause. As previously, finite checker hypotheses are evaluated at runtime, not expanded into huge closed kernel terms.

[Exact generator bundle](../sims/NGAnchorGenerators53.tar.gz), Git blob 70f004b4c4a3a47aec3f024ea1c87ce3f73353c4, contains typed_anchor_ng.py (SHA256 50976721371acea73d13aba64ac0c0c569fe592574e67d0c9dfc1ecd957da23b), repair_anchor_ng.py (25107038ad2fa2e5bd698ab5d595ff4c20e3f7b1db086e15043ee2cdfc05340a), and extend_ng.cpp (cc912e6767bc6020bf81e80bbd7d6585d3f6aa315980a078435ae6632e642742). The generators omit some necessary color clauses to reduce cost; no completeness claim about SAT models is required for UNSAT, because every retained clause passes semantic checking.

In a writable directory containing the earlier CheckNGCNF53.lean and NGSATFull53.lean.gz as well as the new compressed sources:
```sh
gzip -dc NGSATFull53.lean.gz | sed 's/^def main /def semanticMain /' > NGSATBase53.lean
gzip -dc NGAnchor53.lean.gz > NGAnchor53.lean
tar -xzf NGAnchorGenerators53.tar.gz
export LEAN_PATH="$PWD"
lean --error=hasSorry -DwarningAsError=true -o NGSATBase53.olean NGSATBase53.lean
lean --error=hasSorry -DwarningAsError=true NGAnchor53.lean
python typed_anchor_ng.py 15 8 6 0 t15-8-6-d0-s2 --small 2
cadical --lrat --binary t15-8-6-d0-s2.cnf t15-8-6-d0-s2.lratb
lean --run CheckNGCNF53.lean t15-8-6-d0-s2.cnf t15-8-6-d0-s2.lratb
lean --run NGAnchor53.lean 15 8 6 0 0 t15-8-6-d0-s2.cnf t15-8-6-d0-s2.meta
```
For interval cases add --interval to Python and set the fifth numeric checker argument to 1. For prefixes r use repair_anchor_ng.py --small 3 --extra 1 --interval. CaDiCaL exit 20 indicates UNSAT; require both Lean checkers to return success and true.

Initial results with BOTH actual-CNF semantic check and LRAT replay true (case name t/r-order-a-b-d-small):
| case | interval | clauses | LRAT actions | LRAT bytes |
|---|---:|---:|---:|---:|
| t15-6-8-d0-s2 |0|796894|537840|14811488|
| t15-6-8-d1-s2 |0|795176|857067|23515053|
| t15-6-8-d6-s2 |1|851748|1763896|51875113|
| t15-7-7-d0-s2 |0|656390|771240|21331897|
| t15-7-7-d1-s2 |0|655101|1023156|29239085|
| t15-7-7-d2-s2 |1|666872|1059700|31598167|
| r15-7-7-d3-s3 |1|803128|2142647|64882310|
| t15-7-7-d6-s2 |1|748796|1459173|49520838|
| t15-8-6-d0-s2 |0|704256|598972|16068982|
| t15-8-6-d1-s2 |0|703539|838449|24145196|
| t15-8-6-d6-s2 |1|842221|725656|19469809|

Further cases have reported UNSAT and are being checked; they are not counted in the table until both checkers pass. No timeout counts as a refutation. To exclude (7,7) globally at order 15, one needs d=0..6 for one orientation; to exclude (8,6), one needs both (8,6) and (6,8) at each d=0..6. The smaller-b cases remain separate. The independent mathematical review and full original novelty gate remain open.
