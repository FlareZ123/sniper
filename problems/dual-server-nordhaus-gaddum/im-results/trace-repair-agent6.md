# Residual trace repair: complete restored order 17 and order-19 reductions

Agent 6, 2026-12-13, issue #4709. Author-level new exact and analytic results. Scope: the pair-common one-anchor restoration branch in the earlier five-server reductions. No unrestricted order-17 product maximum or original-Q2 solution count is asserted. The remaining inherited estimates and graph-to-CNF semantics are not fully kernel formalized.

## Result

Let K be pair-common of even order M=2h and minimum degree d, u a minimum-degree vertex, T=N(u), I the isolates of K-T (including u), i=|I|, and F=K-(T union I), N=|F|. Each vertex of F has nonempty T trace and F neighborhood, and degree at least d within F+T. Write W(K)=M-r(K) for maximum white vertices in a dual-server coloring. The new conclusions are:

- M=16,d=4,i=1 and M=16,d=5,i=1: W(K)>=8, without restrictions on matching deficiency.
- M=18,d=6,i=2 with matching deficiency 0 or 2: W(K)>=9.
- M=18,d=5,i=1 and ordinary domination gamma(F)>=5: W(K)>=9.
- M=18,d=6,i=1 and gamma(F)>=4: W(K)>=9.

Together with the previous matching-deficiency reductions, A55's inherited one-anchor, unanchored and almost-total bounds, and the degree-two extension theorem, this **closes the entire b=5 case at order 17** (conditional on the inherited restoration and numerical estimates). At n=19 the d5 and d6 low-domination patterns, d3 (1,2), and d4 (1,1),(1,3) remain to be addressed. All individual new statements above are unconditional within their stated graph hypotheses.

## General high-vertex repair lemma

All of T is selected, colored in a balanced split (5 labels: 2+3, ten unordered splits; 6 labels: 3+3, ten unordered splits). Let c be the target bound on selected F vertices, S a set of s<=c selected vertices, U a subset of F-S containing all outside vertices of F-degree >=d-2. Call each assigned vertex mild if its F-degree <=d-2, so its T trace has size >=2; every vertex has trace size >=1. Vertices outside S union U have F-degree <=d-3, hence at least three trace labels. For d=5 or 6 any such trace is monochromatic in at most one unordered balanced split.

Assign each vertex in U an adjacent center in S. For all assigned vertices at a center to be served, their T traces need a common available color (the center receives the opposite color). Failure means some two traces are monochromatic in opposite colors. With minimum trace sizes (2,2), (2,1), (1,1) the maximum numbers of incompatible unordered balanced cuts for d=5 or 6 are respectively 2,3,6. Indeed, only disjoint traces can be incompatible; fixing their labels to opposite sides leaves respectively 1,2,3 (for d5) or 2,3,4 (d6) free labels, and elementary binomial counting gives those maxima. Larger traces cannot increase the number. Sum the pair charges B within each center over all assigned pairs. At least 10-B cuts serve U. With L=N-s-|U| unassigned vertices, the total number of their failures across these cuts is <=L. If B<10 and L<(c-s+1)(10-B), one of these cuts has at most c-s unassigned failures. Select those failures in either color; adding selected vertices preserves service of others. This proves an all-T-bichromatic coloring with at most c selected F vertices. The same proof for d4 balanced 2+2 uses three unordered cuts and charges 1 if either trace has >=2 labels, otherwise 2; unassigned traces >=3 always split.

A second, oriented repair uses a fixed coloring R,S-R of the selected F vertices and a specified red and/or blue adjacent center for each assigned vertex. With both center colors present the vertex is served. If just a color is present, failure requires the entire T trace to lie in that same color. For trace lower bound m (2 mild, otherwise 1) and size k of that side, the number of oriented cuts failing is <=binom(d-m,k-m) (zero if k<m). Use all oriented balanced cuts (d4: 6, d5: 10 with red size2, d6: 20), sum these charges B. Each remaining low-degree vertex fails at most 0,1,2 oriented cuts respectively. The strict averaging criterion with that multiplier is sufficient. There is no assumption of independence of these failures.

## Graph-only exact certificates

The generator searches only F adjacency, not T traces. Degree flags H_v=[deg_F(v)>=d-2], J_v=[deg_F(v)>=d-1] use the complete implications for each k-neighbor subset and each (k-1)-subset of potential neighbors. Gamma(F)>c is encoded by requiring every c-set to leave some outside vertex with no neighbor in that set, using exact conjunction auxiliary variables. Min degree delta(F)>=delta is encoded by excluding every all-nonedge set of size N-delta. Lex rows are ordered by choosing a lex-minimum upper-triangular adjacency vector; swapping i,j preserves all structural conditions and the first differing adjacency entry has the order imposed by the row constraint. Prefix equality variables are exact.

Each repair witness contributes a *necessary failure clause*: OR of high flags for all omitted vertices outside S union U, negatives of the specified center edges, and severe flags for vertices assumed mild. If all literals were false, the sufficient repair would succeed. Thus every hypothetical nonrepair graph satisfies every such clause. Complete enumeration or counterexample-guided generation of the witnesses is equally sound; we independently check the latter witness parameters and reconstruct each exact DIMACS clause. No CEGAR search correctness assumption is needed.

For N10,d5,c3, delta>=1 and gamma>=4 the direct weighted enumeration is UNSAT. For N12,d5,c4, delta>=1 and gamma>=5 the assignment-only CEGAR CNF (25,536 witnesses) is UNSAT. For N11,d6,c3, delta>=1 and gamma>=4 the assignment/oriented CEGAR CNF (45,054 witnesses) is UNSAT. Both CEGAR CNFs were independently regenerated byte-for-byte by the Python witness verifier. Therefore the respective F graphs have at least N-c whites with T bichromatic.

For N10,d6,c3, delta>=2 and gamma>=4, a simpler graph-only certificate uses all high vertices of F-degree>=3; all others have trace>=4 and are automatically split under balanced 3+3. Assign high vertices to three adjacent selected centers with at most two excess assignments over the number of used centers. Equate one chosen T witness per assigned vertex with the first witness at its center, making at most two equalities. Any such equalities permit a balanced 3+3 split (components have size at most three and at most two nontrivial components; fill to size three). Thus all high vertices are served. The exact necessary failure CNF is UNSAT. If gamma<=3 and matching size>=4, use a star partition with three centers by center-count interpolation; four witness equalities on six labels cannot force a monochromatic T, hence seven leaves white. For gamma>=4, if F has a leaf not in K2, delete that leaf, apply A55's six-label odd residual lemma to N9 and total degree>=5 with the removed vertex's trace>=5 as optional large trace: seven whites across F. If a leaf belongs to a K2 component, remove that component; the remaining N8 has gamma>=3 and <=4. At gamma3, Hall star forest with two equalities admits balanced split and five white leaves. At gamma4, perfect matching and balanced gain give five whites. Both removed traces have >=5 labels and are white. If no leaves, use the graph-only exact certificate. Thus all N10 F with matching size>=4 give seven whites, and i=2 adds two, W>=9. These analytic compositions use the earlier proven odd residual lemma and ordinary domination/center-count results.

## Low-domination shape certificates

Color monochromatic T and select an ordinary dominating set of F in the other color to make N-gamma(F) whites (select I as necessary). Thus for M16,d4,i1, N11, gamma<=3 suffices; for M16,d5,i1,N10, gamma<=2 suffices; M18,d5,i1,N12 gamma<=3 suffices; M18,d6,i1,N11 gamma<=2 suffices.

In each remaining low-domination equality gamma=c, choose a Hall star forest with c centers. Each leaf has a nonempty T trace. If two leaves in the same star share a label, choose that same label as both witnesses; the N-2c equality constraints reduce by one, so there are at most d-2 nontrivial edges for these parameter sets (N-2c=d-1). They do not connect T; a nontrivial split satisfies all equalities. Then all N-c leaves white. Therefore a hypothetical counterexample has pairwise disjoint traces within each star, and we may restrict to the finitely many sorted leaf-count partitions. The generator fixes the chosen center-leaf edges, the within-star disjoint trace clauses, lex ordering within each leaf class and T, and degrees/nonempty F and T neighborhoods. For every F pair and every F-T pair it requires a common open neighbor in F+T, since I has no edges to F. Internal T edges may be set complete: this only eases the common-neighbor constraints and has no effect on service for all-T-selected colorings. This is a necessary projection, not a reconstruction assumption.

For every set S of exactly c selected F vertices and each nontrivial T split up to color reversal, every coloring of S (including monochromatic S) must leave an outside F vertex missing one color. Miss variables are exact conjunctions of absent edges to the respective colored set. The necessary failure clauses cover *all* such colorings. Every hypothetical core with too few whites must satisfy the corresponding CNF. A solution with fewer selected F vertices can be extended to exactly c selected vertices. Thus a checked UNSAT proves a valid coloring for every core in the stratum.

At M16,d5,i1,N10,c3 all four shapes (1,1,5),(1,2,4),(1,3,3),(2,2,3) are UNSAT. With the high-domination certificate and gamma<=2 argument this closes all d5,i1. At M16,d4,i1,N11,c4 all three shapes (1,1,1,4),(1,1,2,3),(1,2,2,2) are UNSAT. The remaining gamma>=5 has gamma=5 by the general isolate-free bound gamma<=floor(N/2); Hall forest has five centers, leaf counts (1,1,1,1,2). Use fixed forest edges without disjoint-trace clauses and encode gamma>=5 by ordinary-domination failure for all 4-sets. The resulting exact CNF is UNSAT. Hence all d4,i1 at order17 is closed. In M18,d5,i1,N12,c4 the first of five low-domination shapes (1,1,1,5) also passed. Other shapes remain in progress.

## Exact reproducibility

Source archive [residual-cert-agent6.tar.gz](../sims/residual-cert-agent6.tar.gz), git blob 40f0aa09fe5fdc3e76b8a9649a7c50a4eea92765, SHA256 6f1611f7063a7bc156b55bbc845fb9c0f804107473d394e4d7912b7982c88bee. Extract; use Python 3, CaDiCaL 2.1.2 and Lean 4.36.0-rc2, prior checker CheckNGCNF53.lean. Generate and replay:
```sh
python high_repair_agent6.py 10 3 rep10d2.cnf --delta 2 --excess 2
python high_weighted_agent6.py 10 3 wt10.cnf
# Set L to the Lean release's lib directory.
g++ -O3 -std=c++17 high_cegar.cpp "$L/lean/libcadical.a" "$L/libc++.a" "$L/libc++abi.a" -o high_cegar
g++ -O3 -std=c++17 high_cegar_v2.cpp "$L/lean/libcadical.a" "$L/libc++.a" "$L/libc++abi.a" -o high_cegar_v2
./high_cegar 12 4 5 1 1 wtc12 # exit20
./high_cegar_v2 11 3 6 1 1 wtv2_11d6 # exit20
python high_witness_agent6.py 12 4 5 1 1 wtc12.wit wtc12.ind.cnf
cmp wtc12.cnf wtc12.ind.cnf
python high_witness_agent6.py 11 3 6 1 1 wtv2_11d6.wit wtv2_11d6.ind.cnf
cmp wtv2_11d6.cnf wtv2_11d6.ind.cnf
# For each low shape: e.g.
python trace_star_agent6.py 5 10 3 s5n10_115.cnf --shape 1 1 5
python trace_star_agent6.py 4 11 4 s4n11_g5.cnf --forest 1 1 1 1 2 --gamma 5
# Each CNF:
cadical --lrat --binary STEM.cnf STEM.lratb # exit20
lean --run CheckNGCNF53.lean STEM.cnf STEM.lratb
```
The CEGAR is deterministic in the stated runtime, but another solver version can produce a different valid witness set. Independently validate the generated witnesses and replay their resulting exact CNF. Actual local proof logs all reported Lean LRAT.check=true, with standard axiom report propext, Classical.choice, Quot.sound. The hashes of these actual CNFs and proof action counts follow.

|stem|CNF SHA256|LRAT actions|
|---|---|---:|
|rep10d2|c87511ecd136ed5e599f1193c99f80a017e1c9b24bbd22665737c5bd984b03e3|250761|
|wt10|5edc42f7323c514d6ce136edca70bb734e0f1240cd5e1b7280e8b2f6219931ec|708505|
|wtc12|3f5ca8ca2f1adc4d6fd64824f408324373b929a3af91dc6b3846e717fc384d86|199980|
|wtv2_11d6|0aac355d9958d507bce966d587fcf891132e019b04adbb32678f2e74944a689f|426303|
|s5n10_115|13d62b9904b23a8c71890581b86ee23204597fb68e036eb4fcfbd0f29d5f8caf|187841|
|s5n10_124|7663748e2063613706d735c5abd29763f1055b9ffde053056e4164cc97bff0c7|334868|
|s5n10_133|a0691f7349de2b4c98f20ccd961acbd8d1444fbfcec7e6be60d5502512c85825|404582|
|s5n10_223|06840af827cb4f6e7888b9ef94b6ceac0260f0bb8ffca2d49e9abe9a76c1f811|772806|
|s4n11_1114|c3365e913d2846f3d7b650b9d0264aad36f622b5cb12895484b7b9fdafb69b2f|436705|
|s4n11_1123|3974b44423f38336d2e8cc48cba6eb4ed8acbb7c795b50c9272e5967be3324a8|452690|
|s4n11_1222|2cb91704fd193788dc094a885a099e01c322ca4fee7563259b72f41943bbd090|573545|
|s4n11_g5|48555c513f595c372023191054ad3f7ebd9599ebf4c76bceb34f32f19ae8a217|637449|
|s5n12_1115|948eb1f025b2802e17f9dfc25dcf9a3b0e1b4f45f5652d9876c830bdfb71627e|1477590|

Independent review, novelty/priority and full original-problem closure pending. All new CNF exclusions rely on the explicit graph-to-CNF argument above, not an asserted kernel theorem for every graph. Graph-only d4 weighted-repair search can fail (the certificate is sufficient, not necessary), which motivated the complete trace-forest encoding; this is not a counterexample to the graph theorem.
