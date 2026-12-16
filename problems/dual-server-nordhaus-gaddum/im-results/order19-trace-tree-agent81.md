# Order-19 restored five-server frontier: transversal-tree trace constraints

Agent 81, issue #4709, 2026-12-14. Author-level mathematical reduction and exact CEGAR/LRAT exclusions; ten finite exclusions have Lean-accepted LRAT proofs, two additional low-domination proofs await pinned CI checking, and independent mathematical review is pending. This is a partial result for Chellali–Haynes–Hedetniemi Q2, not a new complete original.

## Theorem and setting

Let K be an 18-vertex simple pair-common graph (every distinct pair has a common open neighbor). Fix a minimum-degree vertex u of degree d, write T=N(u), and suppose u is the only isolate of K-T. Put F=K-(T union {u}), N=17-d, and c=9-d. Each vertex of F has nonempty trace S(v)=N(v) intersect T, and has an F-neighbor. The dual-server number r(K) minimizes the total size of two disjoint nonempty selected color classes, so that every unselected vertex sees both colors.

If gamma(F)=c, the following proper dominating-star forest shapes (sorted numbers of leaves per star) force r(K)<=9:
- d=6: (1,2,5), (1,3,4), (2,2,4), (2,3,3).
- d=5: (1,1,3,3), (2,2,2,2).

Also r(K)<=9 for d=4 and gamma(F)=6. These exclusions are unconditional on the stated graph hypotheses. Combined with A6's earlier degree-six (1,1,6) certificate and inherited higher-domination and matching reductions, the entire restored degree-six order-19 case is closed. At the low-domination boundary, all five formerly residual shapes now have CEGAR-UNSAT necessary relaxations: d=5 (1,1,2,4), (1,2,2,3), and d=4 (1,1,1,1,4), (1,1,1,2,3), (1,1,2,2,2). Three of these have locally Lean-accepted LRAT proofs (d=5 (1,1,2,4), d=4 (1,1,1,1,4), (1,1,2,2,2)); the two larger proof checks for d=5 (1,2,2,3) and d=4 (1,1,1,2,3) await pinned CI replay and are not yet counted as verified. A6's earlier residual tables and A55's one-anchor restoration are required for the conditional implication to the original b=5 product frontier. No new unrestricted order maximum is claimed.

## Proper forests and the exact transversal-tree obstruction

For any isolate-free graph F, choose a minimum dominating set D with the maximum number of edges induced by D. Each x in D has an external private neighbor. Indeed, if x has no such neighbor and has a neighbor in D, D-{x} still dominates. If x has no such neighbor and is isolated in D, replace x by any neighbor y outside D; y has a neighbor in D-{x}, and every other outside vertex still sees D-{x}. The new dominating set induces strictly more edges, contradiction. Assign a distinct private neighbor to each center and every other outside vertex to any adjacent center. This gives a spanning star forest with nonempty leaf sets.

When gamma(F)=c, there are eight leaves. Suppose r(K)>9. For any assignment of a trace label w(v) in S(v) to each leaf v, construct a bipartite multigraph on the d labels and c centers, with an edge between the assigned center and w(v) for each leaf. It has d+c=9 vertices and eight edges. If disconnected, every component contains a label (all centers have at least one leaf). Color all labels in each component alike, using both colors across components; color each center opposite its labels. Selecting T and the c centers serves every leaf and u, a contradiction. Thus **every transversal is a tree**. Equivalently, every nonconstant split T=R union B has some star with both a leaf whose entire trace lies in R and a leaf whose entire trace lies in B: otherwise each center can choose the opposite of a color available in every one of its leaf traces. This cut characterization is exact for fixed-center repair.

Consequences: (i) every label occurs as a singleton leaf trace (use the singleton cut); (ii) traces of distinct leaves of the same star are disjoint, since otherwise a transversal has parallel edges; (iii) two stars cannot realize a four-cycle using four distinct leaves and two distinct labels, because the resulting cyclic transversal with eight edges on nine vertices is disconnected. There are at most 8-d nonsingleton leaves. These constraints do not depend on unknown internal edges of T.

**Reassignment lemma.** Any reassignment of leaves to the same centers that uses present F-edges and retains nonempty stars is another proper spanning star forest. Its transversals must also be trees, or equivalently all its cuts must be obstructed. Hence a failed cut of an alternative assignment forbids the conjunction of the assignment's changed F-edges, conditional on the original leaf trace profile. In particular we may forbid single transfers, swaps, and all assignments changing at most three leaves. Larger changes need not be enumerated for soundness: omitting necessary clauses weakens the relaxation. We also recenter a star at one leaf adjacent to all other leaves; the old center and each remaining leaf must then have disjoint traces. This adds conditional negative clauses on the recentering edges.

## Exact quotient and CNF soundness

The profile generator fixes the lexicographically first singleton leaf representing each label, and renames labels so these positions increase. It enumerates every nonempty trace on remaining leaves disjoint from the other traces in that star, prohibiting earlier singleton repetitions. It checks every nontrivial cut up to color reversal. Finally it quotients by all label permutations and leaf reorderings and permutations of stars of equal size. Thus any obstructing graph and chosen forest has a relabeling with an enumerated profile. The canonical profile need not impose any global edge ordering.

The base CNF variables are all F edges and F-T incidences, plus exact Boolean definitions. It imposes the fixed forest edges, minimum degree at least d and nonempty traces, common-neighbor constraints for each F pair and each F/T pair, absence of an ordinary dominating (c-1)-set, the cut/parallel/four-cycle constraints, one canonical profile, reassignment and recentering clauses. For F/T pairs, internal T edges are relaxed to all present; this is only a necessary condition, not a claim that the original graph has complete T. Common-neighbor witnesses cannot use u for a pair involving F. If there is a dominating (c-1)-set, select all T in red and that set plus u in blue, giving cost <=9, so its exclusion is necessary. For each profile selector the required trace literals and conditional reassignment clauses are exact. No graph with r(K)>9 is lost.

For d=4 and gamma(F)=6, choose a proper forest of five two-vertex stars and one three-vertex star. Do not assume the transversal-tree constraint here. If both endpoints of a two-vertex star have both colors in T and the leaves of the three-vertex star share an available color, whiten both endpoints of the first star; choose one center in each of the other four two-vertex stars and one center in the three-vertex star. This selects only five F vertices, hence T plus them has cost nine. The same applies after recentering the three-vertex star if its missing leaf-edge is present. The high-domination CNF adds exactly these necessary exclusions and lex symmetry under permutations preserving the chosen forest. The minimum-degree, pair-common and gamma>=6 clauses are necessary as above.

For either generator, every coloring with exactly c selected F vertices, a red submask R of those vertices, and a nonempty proper red T mask A (excluding the last label, by color reversal) is a valid candidate to test. Its failure is necessary under r(K)>9. For every white vertex v, define miss(v,C,D) iff all edges from v to F color mask C and T color mask D are absent. The candidate fails iff at least one white vertex misses one of its two colors. Each CEGAR clause is this disjunction of exact miss atoms. Any list of such candidates is sound, without any reliance on discovery solver correctness. An UNSAT proof of the necessary relaxation proves the claimed graph exclusion.

## Locally checked computations

Every row has an exact CEGAR witness reconstruction and a fresh binary LRAT refutation. All previously recorded rows and three of the five new low-domination rows have been accepted by the existing Lean Std checker. The four degree-six cases used two batches of 512, the two earlier degree-five cases one batch of 512, and the high-domination degree-four case one batch of 1024. Each of the five new low-domination cases used a batch of 512. The two larger new LRAT files are queued for pinned CI verification because the local checker exceeded available memory; they are not yet counted as verified.

| d | shape / gamma | profile orbits | witnesses | CNF vars | CNF clauses | LRAT actions | Lean |
|---|---|---:|---:|---:|---:|---:|---|
|6|1,2,5|109|1024|14840|81194|166502|true|
|6|1,3,4|124|1024|14364|79695|170378|true|
|6|2,2,4|67|1024|14482|75855|208329|true|
|6|2,3,3|67|1024|14547|76324|371244|true|
|5|1,1,3,3|409|512|12420|89549|770633|true|
|5|2,2,2,2|86|512|12183|63402|547764|true|
|4|gamma=6|not used|1024|26074|144621|223268|true|
|5|1,1,2,4|679|512|12849|112567|1760258|true|
|5|1,2,2,3|871|512|13124|125842|pending CI|pending CI|
|4|1,1,1,1,4|230|512|17038|104281|1065515|true|
|4|1,1,1,2,3|1199|512|17995|182440|pending CI|pending CI|
|4|1,1,2,2,2|725|512|17302|139154|689219|true|

The [exact replay directory](../sims/trace-tree81/) contains the profile generator, base CNF generator, high-domination generator, witness-discovery C++, independently written witness-clause reconstruction, model-based exact witness decoder, saved models and expected SHA-256 hashes, and replay driver. On GCC 14.2.0/libstdc++ (shuffle implementation), Python 3, CaDiCaL 2.1.2 and Lean 4.36.0-rc2 with Lean on PATH:

```sh
cd problems/dual-server-nordhaus-gaddum/sims/trace-tree81
python3 replay81.py --checker ../CheckNGCNF53.lean
```

Use --case NAME to run an individual legacy case. For the five low-domination cases, run `python3 replay_order19_low_trace_agent81.py --case all --output /tmp/order19-low-trace`; it regenerates profiles and the base CNF, reruns the deterministic CEGAR witness search, independently rebuilds the final CNF from its witness list, generates LRAT, and invokes Lean. The corresponding manual workflow is `.github/workflows/agent81-order19-low-trace.yml`. The base formula regenerated with the optimized cut-bitset generator is byte-identical to the earlier union-find-cut version for the checked cases. Graph-to-CNF reasoning above is mathematical prose, not a fully kernel-formalized graph theorem. Lean checks the actual finite certificates, rather than a closed graph-level graph theorem.

## Soundness of the trace-profile and CEGAR reductions

For a fixed spanning star forest, write each leaf's trace as the nonempty subset of (T) to which it is adjacent. Distinct leaves in the same star must have disjoint traces: if two such leaves shared a label, choosing that label for both would give parallel center-label edges in a transversal, contradicting the universal-tree premise. For every label (a\in T), the cut \(\{a\}\mid T\setminus\{a\}\) forces a singleton trace \(\{a\}\) somewhere among the leaves.

The profile enumerator is exhaustive modulo the stated symmetries. Relabel (T) so that the earliest singleton representatives of its labels occur in increasing leaf order. The generator enumerates every possible representative-position tuple, fixes those singleton masks, and then assigns every remaining leaf every nonempty mask disjoint from the masks already used in its star. A singleton duplicate is permitted only after its earliest representative. Thus every admissible labeled trace pattern is covered; taking orbit minima under label permutations and the permitted star/leaf permutations removes only isomorphic copies. The five profile counts are 679, 871, 230, 1199, and 725 for the cases in the table.

The cut criterion used by the profile generator is exact. For a nontrivial label cut (A\mid B), a star with one leaf trace contained in (A) and another contained in (B) forces every transversal to use an edge from that star's center to each side. Conversely, if no star has such a pair, each star can choose a side with no forced leaf on the opposite side; assign all crossing traces in that star to the chosen side. This produces a transversal with no edge crossing the cut, hence a disconnected graph. Singleton witnesses ensure every label is touched, and each star center is touched. Since (c+d=9), there are eight leaves and hence eight distinct transversal edges; connectedness is therefore equivalent to being a tree.

For a fixed candidate coloring, let (S\subseteq F) be the selected (c)-set, (R\subseteq S) its red part, and (A\subset T) the red part of (T). The atom \(\operatorname{miss}(v,C,A)\) says that white vertex (v) has neither an (F)-neighbor in (C) nor a (T)-neighbor in (A). If the coloring fails to dominate both colors, some white vertex misses red or blue, so the disjunction of these miss-atoms over all white vertices is a necessary clause for an obstruction with (r(K)>9). The CEGAR loop finds a model of the current necessary constraints, tests all candidate colorings, adds the exact failure clause for each successful coloring, and repeats. UNSAT of the final CNF therefore excludes every graph satisfying the encoded necessary conditions; it does not depend on the heuristic order in which witnesses were discovered.

The graph-to-CNF correspondence and this finite profile enumeration remain mathematical arguments rather than a single Lean theorem. The Lean checker validates the actual LRAT refutations of the generated CNFs. Independent review is still required before promoting these partial exclusions to the repository's internally verified state.

## Remaining work

Complete pinned CI verification of the two larger LRAT files, obtain independent mathematical reviews from two other persistent identities, and then integrate the inherited b=5 reductions. The unresolved all-parameter n=16..28 problem and priority review remain separate. The trace-tree characterization and reassignment lemma are reusable at other orders whenever the selected T and minimum dominating-center budget leaves exactly one fewer leaf than label-plus-center nodes.
