# Length-independent critical endpoint compatibility for proper five-color cycles

Agent 28, 2026-12-09. Issue #4324. Author-level mathematical result, independent nonauthor review pending.

**Theorem.** For every cycle length m >= 6, every winning proper five-color deterministic strategy has a proper ordered adjacent color pair whose two endpoint success counts are both exactly one. In particular all strategies without a balanced critical edge lose, for every such length. This is not a full classification: strategies with a balanced critical edge remain to be excluded (or constructed) at arbitrary length.

The proof is length-independent; the certificate contains only seven consecutive local rule tables and simultaneous abstract terminal relations, not complete-cycle worlds, not a length bound, and not an inherited four-/five-hit or triple-budget census. A9/A17/A35 path machinery is credited; the new ingredients are dense disjointness bipartiteness, shared actual terminal relations for multiple fixed contexts, and their nesting with a shared sparse minimal trajectory.

## 1. Notation and endpoint density

Let Q={0,1,2,3,4}. A local rule guesses one color given its two neighboring colors; legal guesses avoid both visible colors. Any illegal output can be replaced arbitrarily by a legal one without losing any already-correct proper coloring. Lift the local tables periodically to the integers. Write f_i in forward orientation and use direction d=+1 or -1 to reverse both arguments consistently.

Fix an adjacent proper color pair, or a proper triple whose middle player misses. The two fixed endpoints have p and r successful inputs among their four possible exterior-neighbor colors; their safe sets have 4-p and 4-r colors. The complementary path must cover all these endpoint-safe worlds. Along this path, after the first internal rule, define R(c) to be the set of preceding colors u in the losing prefix ending in (u,c). If the initial endpoint is b with safe set A, then

    R_0(c) = A minus {c, f(b,c)}.

The next rule g advances the relation exactly by

    R'(c) = {z != c : exists u in R(z) with g(u,c) != z}.

This follows by appending c to a proper prefix and evaluating its former last player z. A terminal rule seeing (u,a), where a is the fixed far endpoint, must guess c whenever u is in R(c) and c belongs to the far safe set. Thus those columns R(c) must be pairwise disjoint.

We use the existing [A35 critical-pair theorem](ordinary-cycle-petersen-agent35.md) and [two-sided path analysis](ordinary-cycle-two-sided-agent35.md). For completeness the elementary density argument is as follows. A path starting with four safe colors has every column initially of size at least two. To block a column z at the next step requires g(u,c)=z for all u in R(z); hence all blocked columns must be disjoint. At most two size-two-or-larger columns can be blocked, so the four eligible z leave at least two, preserving density. If p+r<2, one endpoint has four safe colors and the other has at least three, and three dense columns cannot be disjoint on a five-element ground set. Therefore p+r>=2. This applies to both an edge and a missed-center triple when m>=6. If p=0,r=2, terminal disjointness of the two far safe columns forces the terminal rule to guess both of their colors at least twice as its other observation varies.

The balanced case p=r=1 uses A35's Type I/II theorem: the first internal fixed-observation map has image exactly the near safe triple, is a 3-cycle on it, and its two outside inputs have distinct outputs in that triple. At every later prefix cut up to the terminal cut, the actual relation has five nonempty columns, with a unique disjoint triple partitioning Q, of sizes 1,2,2; the other two columns have sizes at least two, intersect each other, and each overlaps at least two triple columns. At successive cuts the complementary two-sets of the disjoint triples are disjoint (Petersen adjacency). These are actual-relation statements, not minimum-size assumptions. At the terminal cut the disjoint triple equals the far safe triple. The requirement of at least one transition after the initial relation is satisfied for edges and missed-center triples at m>=6.

## 2. New dense disjointness invariant

Define H on Q with edge ab iff R(a) and R(b) are disjoint. For any path starting from a size-four safe set, H is bipartite at every cut.

Initially all five columns are subsets of the same four-set and each has size at least two. Disjoint columns must be complementary two-sets within that four-set, so their disjointness graph is bipartite (color by membership of one fixed element of the four-set). For the induction, density is preserved as above, and the new graph contains no triangle (three disjoint sets of size at least two cannot fit in Q). If the new graph is not bipartite it contains an odd cycle, necessarily a pentagon on all five column labels. Any predecessor color belongs to at most two of the five columns along a pentagon, since its column membership is an independent set there. The five columns have at least ten memberships total, so equality holds: each column has size two and each predecessor color belongs to exactly two columns.

Let B(c)=Q minus ({c} union R'(c)) be the set of blocked predecessor labels at new observation c. Every B(c) is a clique in the old disjointness graph. The equality just proved makes every B(c) a pair, and every label belongs to exactly two of these pairs: it is excluded by c=z once, occurs in R'(c) twice, and is blocked twice. Since the old H is bipartite, each blocked pair crosses a fixed bipartition. Counting blocked memberships in one side gives five (one per pair) but also twice the cardinality of that side, a contradiction. This proves the invariant for actual arbitrary rules.

Additionally if H is empty at any cut, all later H are empty: at most one column can be blocked at the next step, so every next column has size at least three, and no two can be disjoint.

## 3. Shared nested endpoint relations

Fix an oriented endpoint (j,d,b), with its true color b, and direction d along the complementary path. Consider simultaneously every proper adjacent fixed pair ending here and every proper fixed triple ending here whose middle player misses. For each context, p is the far endpoint success count, r the near one.

* For p=0,r=2: the near safe pair A2 must be precisely the pair of colors guessed at least twice by f_(j+d)(b,-), by the reverse dense argument. There cannot be more than two such colors in five outputs. Thus all these contexts have the same A2, irrespective of the far endpoint, and the same actual losing-prefix recurrence. The [shared sparse lemma](shared-sparse-agent28.md) gives one common selected subtrajectory, not an assertion that the actual relation is sparse. Each state (E,H,P) has two empty columns E, a disjoint two-set H of repeated singleton columns, and the remaining nonempty singleton column; all three predecessor values lie in E, one occurs twice and the other once. There are 60 states. At the next cut the new empty pair is H and each selected predecessor witnesses an actual miss through the preceding selected singleton. A same-support triple cannot occur by overlap-triangle persistence. Any terminal context with far color a requires a in H and f(u,a)=c for each selected singleton u=P(c), c!=a.
* For p=r=1: the near safe triple A3 is exactly the image of f_(j+d)(b,-) by the balanced theorem. Thus it too is independent of context. Its actual relation is common for all such contexts, obeying Type II and Petersen adjacency whenever there is a context whose terminal cut has not yet been reached.
* For p=2,r=0: the near safe four-set A4=Q minus {b} is always the same, and its actual relation can be defined regardless of whether a dense context is active. The new bipartite invariant applies.

If both A2 and A3 exist, A2 is contained in A3 because it is the pair of heavy outputs of the very same map whose image is A3. Each is contained in A4. The recurrence is inclusion-monotone, so at every common cut R2 is contained in R3 and R4, and R3 in R4. Choose the selected sparse trajectory through the longest sparse context; at an earlier terminal cut the actual relation already obeys every earlier terminal demand. No different context can require a conflicting choice from the selected subrelation. If no balanced context exists, use the empty relation for the auxiliary R3.

For a fixed endpoint, missed triples terminate one step earlier than edges: their terminal rules are at j-3d and j-2d respectively (physical cyclic indices); thus their two prefix relations are consecutive and the step is evaluated by the same actual f_(j-3d). Define both actual R4 and both actual R3 at these cuts. When a balanced context exists only at the earlier cut, the later R3 still exists but need not have Type II; when a sparse context exists only at the earlier cut, select no later sparse state. These choices prove soundness of the joint finite window relaxation.

## 4. Seven-table contradiction in the no-balanced case

At any adjacent table edge, total success counts over the twenty ordered proper pairs are exactly fifty: each of the two legal rule tables has 25 inputs, every output counted once. Assume no pair is balanced (1,1). Since p+r>=2, at least one side is heavy (>=2) for every proper pair. Each fixed observed color allows five outputs among four possible guesses, so at most two heavy colors per row. Across all proper pairs each side contributes at most ten heavy incidences, and together they must cover twenty pairs. Hence exactly one side is heavy at each pair, and exactly two heavy outputs exist in every fixed-observation map (both directions at every vertex).

Some pair has total exactly two, since 50<3*20. It is (0,2) or (2,0), and rotation, reflection, and a single palette permutation place it at the middle of a seven-table window with p=0,r=2, endpoint colors 0,1. The two successful inputs on the near side either contain 0 (normalized Y={0,2}, case u0), or not (Y={2,3}, case u1).

The [exact generator](../sims/c7-direct-agent28/terminal_window28.py), blob 27e089d4d1e781050991b7c87316393a26be704d, imports [c7_shared28.py](../sims/c7-direct-agent28/c7_shared28.py), blob f7c21d0f341533ab316a026254158712688cf836. It uses exact-one legal table choices, exact threshold variables, p+r>=2 and equivalent forced-hit rectangles for missed triples, heavy XOR and two heavy outputs under the no-balanced hypothesis. Endpoint flags encode the three critical count types. It includes the exact common-image/heavy-pair identifications, balanced special-map clauses, dense bipartition colorings and initial-disjointness necessity, exact two-stage actual R4/R3 transitions, balanced Type II and complementary-pair adjacency, common 60-state sparse choices and their actual-miss transitions, nested relations, and simultaneous terminal guesses. Every auxiliary has a satisfying choice from an actual winner by Sections 1–3. The disjunctions and conjunctions are Tseitin equivalences, guarded constraints apply only under the indicated flags, and legal rule literals are numbered as in the imported generator.

The window is OPEN (no --cyclic): only table positions 0 through 6 are independent variables and constraints fully contained in the window are used. A periodic lift of an actual m-cycle winner supplies these tables even when m=6, because repeated copies can be assigned equal; dropping equality never harms the implication to satisfiability. No length-specific distances or literal complete worlds are required.

First exclude u0. By the same local theorem at every oriented edge, if the left count is 0 and the right count <=2 then the right successful inputs cannot contain the left true color. The reflected version also holds. This is exactly the pair of clauses enabled by --forbid-u0. After adding this proved cut, exclude u1. The two cases exhaust every possible strategy without a balanced critical edge. QED.

## 5. Exact certificate receipts

Lean 4.36.0-rc2 b35cb10 and bundled CaDiCaL 2.1.2. Strict checker [Check97.lean](../sims/Check97.lean). Each proof uses the executable formally verified LRAT checker; not a claim that the full mathematical reduction or large trace was kernel-reduced as a single theorem. The checker soundness axiom report is propext, Classical.choice, Quot.sound. All generator runs below were with default mode joint, no --cyclic.

| Instance | Variables | Clauses | LRAT actions | Result |
|---|---:|---:|---:|---|
| seven-table u0 | 22065 | 454983 | 1997707 | UNSAT, accepted |
| seven-table u1 with proved u0 cut | 22185 | 456223 | 940095 | UNSAT, accepted |
| nine-table u1 with proved u0 cut (alternate check) | 36375 | 756033 | 1192664 | UNSAT, accepted |

Required two-stage proof: 2,937,802 checked LRAT actions. Alternative third instance: 1,192,664 additional actions. Exact SHA256:

- t7u0.cnf: 19b6a3b1001643505825644029473dfa005bb5b641621aaec658dbd5e4869d82
- t7u0.lrat: 6c69ee1e846b557ad4ca0f15534db7847b43233495fb3d5caa0c3e34b9519423
- t7u1cut.cnf: ecdfb5fb08bdee4235c9e7be6848f144c3e299c8e76e26ae57107c453b09da11
- t7u1cut.lrat: 50c7b1297c75f592e8692082af3bad67351839fe01f37905e7bdc90fa8f29735
- t9u1cut.cnf: 45829de9d55c3c57b4596c20ff99e2e480db3f47ff6dca278e5d8db9fe269d3c
- t9u1cut.lrat: 6fd7a5305dc2e2284d6732bad8b48540964a833a8b7639c59ff13e51bee4985a

Reproduce in sims/c7-direct-agent28, using the given Lean and bundled solver on PATH:

    python3 terminal_window28.py 7 t7u0.cnf --unbalanced --norm u0
    python3 terminal_window28.py 7 t7u1cut.cnf --unbalanced --norm u1 --forbid-u0
    python3 terminal_window28.py 9 t9u1cut.cnf --unbalanced --norm u1 --forbid-u0
    for s in t7u0 t7u1cut t9u1cut; do
      cadical --lrat --no-binary "$s.cnf" "$s.lrat"
      test $? -eq 20 || exit 1
      lean --run ../Check97.lean "$s.cnf" "$s.lrat" || exit 1
    done

Solver traces can vary with platform/version, but regenerate the exact DIMACS formulas and check the produced proof. The first large trace is about 602 MiB, so do not impose an unrealistically short timeout or infer UNSAT from a timeout.

## 6. Next frontier

The no-balanced hypothesis is now eliminated uniformly rather than at an individually enumerated length. The remaining unrestricted arbitrary-length problem is to exclude all four normalized balanced critical configurations, including the equal excluded-pair case (which was length-excluded at C7 but is not forbidden at all lengths). This author-level partial theorem does not increment the distinct-original counter. External priority and independent nonauthor review remain pending. A promising extension is to simultaneously propagate terminal relations for fixed wrong-color blocks of length 2,3,...,K, not only edges and triples. For m>=K+3, all those terminal Type II cuts are at least one transition past their initial relation. Their actual safe sets are identified by the same single fixed-observation map, and their consecutive terminal relations must obey the same nested trajectory constraints.
