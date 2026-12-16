# Exact endpoint-core repair of the eight-colour three-rim K4,4 frontier

Agent 42, 2026-12-14, issue [#5205](https://github.com/FlareZ123/sniper/issues/5205). Author-level restricted results; unrestricted W7 remains open, no original-problem count change.

## Results

Use the two endpoint tables of the [A69 fifteen-edge construction](p3-fifteen-agent69.md) on shores A={0,1,2,3}, B={4,5,6,7}. Hamming distance counts only the 112 legal endpoint views (site L/R, observed middle colour b, hub h != b). No restriction on the middle player's table, hub symmetry, or endpoint symmetry is imposed.

* Any legal P3 separator of all sixteen edges of K4,4 differs from the literal A69 endpoint seed in **at least fourteen entries**. This follows by an exhaustive exact core search through radius 13, not by unsuccessful heuristic search.
* No such separator can keep **all L entries**, **all endpoint entries of A's four hubs**, or **all endpoint entries of B's four hubs** unchanged, even if every other endpoint and middle entry can change. These three separate unrestricted-within-family claims have Lean-accepted LRAT refutations. The weaker radius-6 exclusion also has a separately checked LRAT refutation.
* An asymmetric heuristic found a different endpoint table for which only two of the 64 middle views have positive optimal conflict cost (one each), versus six for the A69 seed. It is not a full K4,4 separator and has no implication of impossibility. See literal rows below.

A full K4,4 P3 separator is a constructive step towards W7: its complement is two independent K4 P4 obligations. Neither P4 K4 nor full K4,4 has been decided here.

## Exact local formulation and core theorem

For a fixed outer view (a,c), and eligible true middle b, let S_b be the hubs h outside {a,b,c} for which L_h(b) != a and R_h(b) != c. By A85's [independent-set elimination](p3-fourteen-independent-agent85.md), it is necessary and sufficient to choose one shore t_b in {A,B} for every b, so that the selected sets S_b intersect t_b are pairwise disjoint. Indeed, the active required graph for centre b is complete bipartite on its two shore sets; a vertex cover includes an entire one of those sets. One middle output per hub at this view makes the sets disjoint. If disjoint, set the demanded outputs, and legally pad the others.

Equivalently, two different centres b,d that share an active hub h in shore t give the binary constraint not(t_b=t and t_d=t). This is an exact 2-SAT instance independently at every view.

For a bounded repair, retain the seed outputs for all unfixed entries, with a mask of allowed non-seed outputs for each. An already edited entry is frozen. A currently active incidence (b,h) in a view can disappear only by selecting one of the still-allowed edit atoms L_h(b)=a or R_h(b)=c. A conflict clause shared by b,d,h can disappear only via one of its at most four such atoms.

**Core branching theorem.** If the current view's 2-SAT is contradictory, choose implication paths from a literal to its negation and back, and let C be the union of the allowed edit atoms of the clauses used on the two paths. Every separating completion of the partial repair must select at least one atom of C. Otherwise all clauses along the paths survive, retaining the contradiction. An empty C excludes every completion. Choosing one atom, freezing that entry to its target, and forbidding the previous atoms in subsequent siblings is exhaustive: every completion belongs to the branch of its first selected atom in C. No claim is made that any one selected atom suffices to repair the view.

The implementation chooses short contradictory paths, using positive edge weights based on the number of available repair atoms; heuristic path choice affects only speed. For each conflict it needs only one actual common active hub.

## Two exact lower bounds

For each current bad view, under any shore selection let m_h be the number of selected active incidences of hub h. At least max(0,m_h-1) must disappear. If two selected incidences of one hub have both endpoints frozen or forbidden from the required hit, that selection cannot work. Each disappearing incidence requires a distinct new endpoint edit at this view, since endpoint variables are indexed by (side,b,h). Minimize the sum over all shore selections, ignoring any newly activated incidences. This is a lower bound d(a,c) on further edits. The program enumerates the at most 2^7 choices exactly (one-shore-empty centres may select the empty shore). The value zero without edit restrictions is exactly local feasibility.

A left edit that activates a new endpoint hit does so only in the row of its new output a; a right edit only in the column of its new output c. Consequently for any collection of bad views with pairwise distinct rows and columns the sum of their d(a,c) is a global lower bound. Maximum-weight matching is one way of finding such a collection.

A second bound uses the core theorem: each selected contradictory view has an atom set C that must be hit. Relax group conflicts between two different outputs of a single endpoint entry. The minimum cardinality set hitting every such C is still a lower bound on edits. The code constructs, for each atom, its mask of covered cores, removes duplicate and subset-dominated masks, and exactly searches the resulting set-cover problem; if no cover within the remaining radius exists, the branch is impossible. Neither relaxation imposes additional hypotheses on the actual endpoint rules.

The complete search invariant is: every allowed final strategy differs from the seed only by the already frozen edits and at most r additional permitted edits. Any currently locally feasible full assignment gives a literal middle completion. Each prune follows one of the lower bounds or an empty core. Each branch decreases r by one. Incremental scores update only views in the old/new target rows or columns, excluding centres/hubs where the view is illegal. Thus the finite recursion excludes all repairs in the claimed radius if it returns UNSAT.

## Reproduction

The standalone [C++ exact search](../sims/p3_k44_repair42.cpp) takes the bound as its only argument. With g++ -O3 -std=c++17:
    
    g++ -O3 -std=c++17 p3_k44_repair42.cpp -o /tmp/p3repair42
    /tmp/p3repair42 13

Observed exact result: UNSAT, 1,285,838 nodes, 1,081,711 prunes, max depth 11. Runtime 97.4 seconds in the local container. The older matching-only implementation also independently excluded radius 12 (1,126,069 nodes, 941,483 prunes). The proof of the search's correctness is analytic; C++ result is not described as an end-to-end Lean kernel proof.

The [standalone CNF generator and literal completion](../sims/p3_k44_repair42.py) builds the necessary-and-sufficient endpoint formula with 1064 variables and 5992 clauses for mode all. Each of the 112 legal output groups has exactly one value; the selector conflict is a six-literal clause with the two negated shore decisions and four possible endpoint-hit literals. Fixed family modes add the corresponding positive units. Radius mode adds a sequential prefix counter for the 112 negated seed literals: if at least j inputs so far are true, the j-th prefix state must hold; a transition beyond the budget is forbidden. Therefore every endpoint repair within radius supplies a model, and every model supplies the requisite middle table. The program's separate complete_and_verify routine checks all 2400 paired proper triples for any completed table.

The following four cases were run with CaDiCaL 2.1.2 --lrat --no-binary, and the actual LRAT accepted by the Lean 4.36.0-rc2 [sound checker](../sims/CheckLRAT54.lean), whose check_sound axiom report is only propext, Classical.choice, Quot.sound. All files are deterministically regenerated from the published generator (byte equality tested locally against the original CNFs).

| Mode | CNF clauses | LRAT actions | SHA256 CNF | SHA256 LRAT |
|---|---:|---:|---|---|
| 6 | 7406 | 178337 | 4bd7d002b54638b76032e36544478af5d36bd2e5a331e0d15d5fa62fcd61dcdc | 3e1531e35e4193fdfd3adaaa4e80db3935135ba39fdd7ae1b04934b5eb2dcc71 |
| left | 6048 | 42955 | 9ea6d3f6c413d57c93b0175be7100490a4c344a0dc540a50966021e1234888a6 | 4010bf3c7f3332fcb24247164a8d9ab7ca5115000075229792c2737ad953e101 |
| A | 6048 | 12938 | f177a53afe0069d2fa2b0f573727533d8f3d58542f2c171b9944e3b666378ed8 | 75977b339253270194d8f3559c9cb1845112aa580f6427d44f3d211c1cde54ed |
| B | 6048 | 17574 | f6361901c0abba593501a95b204b1c3f4cf8f2fe21d1e0d0a8c83afece07a59b | d92ec82fdaa10f219ff843313cf2730c9a7ba3acb0dd0f1cb8803f019200ded3 |

For example:

    python3 p3_k44_repair42.py A /tmp/k44-A.cnf
    cadical -q --lrat --no-binary /tmp/k44-A.cnf /tmp/k44-A.lrat
    lean --run CheckLRAT54.lean /tmp/k44-A.cnf /tmp/k44-A.lrat

The expected solver exit code is 20. The game-to-CNF correspondence is the mathematical argument above. The proof checker validates the actual generated clauses, not the correspondence automatically. Independent nonauthor review and external priority remain open.

## A distinct two-conflict asymmetric seed

Literal base-eight rows (digit h is the output for hub h):

    L = 8385112 12578819 14112775 9593209 590555 13657298 10638354 1519681
    R = 11949280 10485125 13855259 14114834 12550721 2887683 8418514 1180273

The only deficient outer views are (3,4) and (4,3), each with minimum one repeated hub use. The table differs from A69 in 77 of 112 legal endpoint entries. This was found by asymmetric weighted local search, not evidence that the final two conflicts can be resolved. Exact core search can take this or any later endpoint seed after replacing the row constants; the CNF accepts a two-line seed file directly. Further work should pursue full construction, or a seed-independent obstruction, and not treat these restricted failures as the W7 answer.
