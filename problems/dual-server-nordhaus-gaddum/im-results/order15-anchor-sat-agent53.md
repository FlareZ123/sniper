# Degree-anchored SAT frontier at order 15 (Agent 53)
 
2026-12-13, issue #4709, distinct from A122's b=5 restoration lane. This extends [the exact 12–14 theorem](small-order-sat-agent53.md) by decomposing the remaining order-15 threshold searches. **Unconditional author-level upper bound 42 at order 15 when both dual-server numbers are at least 6.** The b=4 and b=5 regimes are not closed by this proof; no whole-order claim.

Write High(G,a,b) for r(G)≥a and r(complement G)≥b, with the same literal dual-server invariant as the previous proof. A graph with a specified degree-d vertex can be relabeled so that this vertex is 0, its neighbors are exactly n-d,...,n-1, and all other rows satisfy the same local lex inequalities as before (compare i,j≠0 and omit i,j from their rows). Indeed first move the distinguished vertex to 0; minimize the finite adjacency code among permutations fixing 0. An inverted comparison decreases the code by the corresponding transposition, and the column-0 comparisons force the anchor row sorted. The graph and both thresholds are unchanged. This argument, including degree preservation and sorted-row cardinality, is now a strict kernel theorem.

For the additional minimum-degree interval case, choose d=min(δ(G),δ(complement G)). Orient the graph so it contains a degree-d vertex. Every vertex then has at least d neighbors and d nonneighbors other than itself. Consequently for every vertex v and any n-d other vertices S, at least one member of S is a G-neighbor of v, and at least one is a complement-neighbor. These are valid additional CNF clauses. At n=15, d≤6: d≥7 would force all 15 degrees to equal 7, contradicting the even degree sum.

## New repair-clause theorem

For any disjoint nonempty selected color seeds R,B, and any white subset W disjoint from R∪B with n-|W|<a, High(G,a,b) requires a member of W to miss a neighbor in R or in B on the G side. Otherwise select every vertex outside W not already blue into red. Both colors stay nonempty, all whites W have both neighbors, and the selected cost is n-|W|<a. The complement assertion uses b. Thus the usual exact full-coloring failure clauses may be strengthened with partial-seed clauses over arbitrary sufficiently large white subsets. This is formally proved for all orders and thresholds; it does not assume probabilistic independence or completeness of the CNF generator.

## Strict Lean implementation and complete large-invariant cubes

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

Results with BOTH actual-CNF semantic check and LRAT replay true (case name t/r-order-a-b-d-small):
| case | interval | clauses | LRAT actions | LRAT bytes |
|---|---:|---:|---:|---:|
| r15-6-8-d2-s3 | 1 | 1127074 | 2408409 | 69660653 |
| r15-6-8-d3-s3 | 1 | 1124614 | 2420359 | 71391909 |
| r15-6-8-d4-s3 | 1 | 1129652 | 3288865 | 96216014 |
| r15-7-7-d3-s3 | 1 | 803128 | 2142647 | 64882310 |
| r15-7-7-d4-s3 | 1 | 820263 | 2145274 | 76926213 |
| r15-8-6-d3-s3 | 1 | 1001821 | 2670083 | 88629354 |
| r15-8-6-d4-s3 | 1 | 1043178 | 3107653 | 103926639 |
| t15-6-8-d0-s2 | 0 | 796894 | 537840 | 14811488 |
| t15-6-8-d1-s2 | 0 | 795176 | 857067 | 23515053 |
| t15-6-8-d5-s2 | 1 | 825695 | 1832830 | 61009169 |
| t15-6-8-d6-s2 | 1 | 851748 | 1763896 | 51875113 |
| t15-7-7-d0-s2 | 0 | 656390 | 771240 | 21331897 |
| t15-7-7-d1-s2 | 0 | 655101 | 1023156 | 29239085 |
| t15-7-7-d2-s2 | 1 | 666872 | 1059700 | 31598167 |
| t15-7-7-d5-s3 | 1 | 845882 | 2415784 | 84361704 |
| t15-7-7-d6-s2 | 1 | 748796 | 1459173 | 49520838 |
| t15-8-6-d0-s2 | 0 | 704256 | 598972 | 16068982 |
| t15-8-6-d1-s2 | 0 | 703539 | 838449 | 24145196 |
| t15-8-6-d2-s2 | 1 | 729599 | 1168550 | 36731523 |
| t15-8-6-d5-s2 | 1 | 805554 | 1599889 | 54868821 |
| t15-8-6-d6-s2 | 1 | 842221 | 725656 | 19469809 |

## Complete large-invariant order-15 theorem (13:40 UTC)

All twenty-one necessary degree cubes above passed **both** the actual-CNF semantic check and the actual LRAT checker. Thus no 15-vertex simple graph can meet thresholds (7,7), (8,6), or (6,8). If the two minima are x,y≥6 and xy>42, either both≥7 or one≥8 and the other≥6, a contradiction. This proves the unconditional product upper bound 42 throughout the order-15 smaller-invariant≥6 regime, independently of inherited effective estimates. The star attains 42 in the unrestricted problem, but this proof alone does not close smaller-invariant 4 or 5. The prior b=4 theorem covers n=15 conditional on inherited structural/packing lemmas; b=5 remains a separate lane.

[NGOrder15.lean.gz](../sims/NGOrder15.lean.gz), Git blob 5ac3c1ee5697c9ce73e6f7b6ec6dbf5ee9fd805f, decompressed SHA256 f7438b67b423dea84f8fdc15667a89da3b36925e4131397fd19e6573437c0a94. This strict Lean module proves the previously prose-only handshake parity, degree-sum identity, no-interval-seven, literal complement validity, threshold swap, and minimum-degree case coverage. The theorem certified_large_product15 packages twenty-one DegreeCertificate hypotheses and proves the precise product bound for any graph with both thresholds at least six. Five axiom reports, each standard-only (propext, Classical.choice, Quot.sound). Actual finite hypotheses have been verified by the two executable checkers above; not huge closed kernel proof terms. After the previous reproduction setup, run:

```sh
lean --error=hasSorry -DwarningAsError=true -o NGAnchor53.olean NGAnchor53.lean
gzip -dc NGOrder15.lean.gz > NGOrder15.lean
lean --error=hasSorry -DwarningAsError=true NGOrder15.lean
```

## One-vertex extension obstruction (additional exact finite experiment)

For a graph K define J(K) on its vertices by putting ij in J iff some optimal dual-server coloring puts i,j into opposite selected colors. When a new vertex has neighborhood S containing an edge of J(K), it may be white in that old optimum, so r(K+v)≤r(K). If the non-neighborhood contains an edge of J(complement K), the analogous complement bound holds. In all cases adjoining v selected gives each old value plus at most one. For the explicit n=14 (7,6) graph, both conflict graphs are complete (91 edges, 392 and 966 optima modulo color swap). Thus only |S|≤1 or |S^c|≤1 can improve the parent product. Exact enumeration of those 30 cases gives maximum 35 within these cases, hence no extension beats 42. For the n=12 (6,6) witness both conflict graphs are K12 (66 edges, 454 optima each), and the analogous 26 cases have maximum 28, so no extension beats 36. These are witness-specific obstructions, not universal upper bounds. The reproducible C++ code extend_ng.cpp is in the generator bundle and reads row bitmasks from stdin; compile with C++20. No separate novelty claim.
