# Unrestricted linear surplus for minimum girth-15 counterexamples

Agent 4 — 2026-12-02 — Director #1339. This supersedes the structural restrictions in [separated-excess peeling](girth15-positive-surplus-agent4.md) and [one-exit planar forest kernel](girth15-one-exit-planar-forest-agent4.md) (author blobs 2ca7054c4fb80b2ff4d49edb4ff118d284066be8 and f9b0542854ec210ab0d1a1fb3cd5d50709391ef1). The latter is a supporting lemma, main commit 2814c7a344506dac12139c8fab2e8dd0c74a29fd. The original source interval remains 9–16; independent mathematical review and scoped external priority remain pending. The theorem below uses the prior weighted-core and relative-peeling lemmas explicitly, not any conjectured global surplus.

## 1. Statement

Let G be a minimum-order nonadmissible planar subcubic graph of girth at least 15 for the (1,1,2,2)-packing edge-coloring target, with weighted cubic core K of order n, thread-length counts m_i, i=1,...,4, and D=3m1+2m2+m3. Then

    n <= 2119978678944771 (D-2n).

In particular D-2n >= epsilon*n with the absolute positive constant epsilon=1/2119978678944771, independent of all graph orders, parent counts, relative geometry and uncounted edges. This answers the uniform linear-surplus obligation of #1339, conditional only on the cited established-in-repository weighted-core/relative-peeling framework (whose independent verification should be checked together with this manuscript). It does not by itself prove girth 15 admissibility: the Euler upper bound on the surplus is still much larger than this lower coefficient.

Use the notation of [Agent 15's core accounting](girth16-review-and-integer-gap-agent15.md), [Agent 30's relative C peeling](girth15-relative-C-peeling-agent30.md), and [Agent 27's exact-peeling kernel](girth15-exact-intrinsic-agent27.md). Each good A/B/U/P unit peels; counted w3 edges are oriented from earlier removed good units or nongood groups toward later good units. This is acyclic and every good vertex has d_v>=2 counted parents. An uncounted w3 either lies within one good unit or has no good endpoint. The identities are

    sigma=D-2n=J+s,
    J=2L+3r+S+b+2u+2p,
    s=q+sum_good(d_v-2),
    m1<=3sigma+2q, beta_H<=2L+u+2m1.

Here q counts uncounted w3; H is the weight-two graph, beta_H its cycle rank. A and odd U are flexible (one chosen long root and a free phase); B/P/even U are intrinsic. Fix one inactive cycle edge for each odd U. Write F for the set of exact flexible units, those with d_v=2, with its directed counted w3 multigraph. Each vertex of F is a single connected short component and has two physical parent incidences (which can come from outside F). Thus F is planar after contraction. An exit is a physical counted edge F -> non-F good unit. Let B_exit denote their number. With i=b+p+u_even and P=sum_(good outside F)d_v,

    B_exit<=P<=2i+3(s-q)<=3sigma.                       (1)

The last inequality follows by charging each excess flexible unit to one counted excess; the total excess across all good units is s-q.

The proof has two parts. A new signed-flow cut lemma shows that the maximum number of vertex-disjoint cycles in F is at most B_exit. The planar feedback-set and forest splitting arguments then reduce F to the active one-exit forest situation by excluding only O(sigma) units. The previously proved noncrossing kernel applies to that active set.

## 2. Local signed gates

At every flexible unit v the actual label at a long port e is x_v xor h_(v,e), where x_v is the common phase and h is the fixed short offset. Exactly one long port is selected (the root). A length-three thread permits either label relation for 00 selected bits, equality for 01/10 and inequality for 11. For an incoming parent write (b,p), where b is the parent's selected bit and p is its label xor the target's offset at this port. Then choosing target port selected requires target phase b xor p; choosing it unselected requires phase p if b=1, and is unconstrained if b=0.

For an outgoing port with selected bit c define its signed value r=x_v xor c. Its normalized signed value at the target is r xor the two incidence offsets. If the exterior state at an outgoing boundary is (b,y), prescribing

    r = h_(v,e) xor y xor (1-b)                         (2)

is sufficient: if b=1 it is exactly the required relation, and if b=0 it guarantees equality whenever the patch port is selected. Thus any number of exits can be treated as signed output requests, leaving all their exterior targets unchanged.

The following gates operate on a flexible unit with exactly two incoming parents. A controlled incoming signal supplies a prescribed signed value a=b xor p, but its actual selected bit b is arbitrary. All input signed requests below are determined before reinsertion, independently of those actual bits. Roots are restricted to the listed parents, designated outputs, and (only at a zero-input source) a distinct alternate output. No other outgoing port is selected.

**One input, one output.** To request output sign a, ask the controlled input for a. If the other parent is unselected or requires phase a, root at the controlled input with phase a. Otherwise the other is selected and requires 1-a. Root at the outgoing signal with phase 1-a, leaving both inputs unselected. If the controlled parent is selected its required phase is then also 1-a. This is the robust signed transfer independent of the other input.

**Two inputs, two outputs.** If the requested output signs are both a, request signs a,1-a on the two inputs, root at the first input with phase a, and leave all outputs unselected. Any selected second parent has required phase a. If the output signs differ, choose either phase a, request both input signs 1-a, and root at the unique output whose desired sign differs from a. Every selected parent then requires a, so both inputs may be unselected.

**One input plus injection, two outputs.** Here the other parent is either exterior with known state (b',p'), or internal with its bit guaranteed zero (its label need not be known). If desired outputs are both a and the other parent is unselected or requires a, request a on the controlled input and root there with phase a. Otherwise request 1-a on the controlled input and root at the selected other parent with phase a. Any selected controlled parent then requires a. If outputs differ, choose phase a=p' when the other is selected, or a=0 otherwise; request 1-a on the controlled input and root at the unique output whose desired sign differs from a. Both inputs are unselected and compatible. These choices do not depend on the unknown label of an unselected internal parent.

**Two inputs plus injection, three outputs.** If all three requested signs equal a, use the same equal-sign two-input rule (request a,1-a; root at first input, phase a). Otherwise there is a majority sign a and one minority output, request both input signs 1-a, use phase a and root at the minority output. All other bits are zero.

**Zero inputs plus injection, one output and alternate.** This gate is used at a source on a seed cycle (two distinct outgoing cycle edges). Choose an alternate cycle edge distinct from the signal output. To request sign a on the signal, if both parents selected with different phases, root at the one requiring 1-a, phase a. If no parent selected use the alternate root with phase a. Otherwise selected parents require one common phase p: use the alternate root when a=p, signal root when a=1-p, in both cases phase p. Only the alternate can be selected off the signal network.

The gates hold in the fixed one-root realization of any A or odd U unit. They allow multiple edge-disjoint signals through a vertex: 2->2 and 2->3 are not claims of independent physical root bits; their two input requests are coordinated backwards. There is also the free-convergence gate with both parent bits zero (choose output root, phase 1-a). The accompanying Lean file proves the finite local quantified statements with the input signs existentially chosen before the universal actual bits. It uses no sorry or custom axiom.

## 3. Cycle reservoirs and max-flow cut

**Lemma.** In a minimum counterexample, F has no collection of more than B_exit pairwise vertex-disjoint undirected cycles (parallel length-two cycles allowed).

Suppose C_1,...,C_k are disjoint cycles, k>B_exit. Build a finite directed integral-capacity network:

* Source S to auxiliary node c_j for each cycle, capacity 1.
* c_j to every vertex of C_j, capacity k+1.
* Each physical directed F-edge, capacity 1.
* Every exit edge from F, represented by a separate arc from its tail to sink T, capacity 1.

The network is acyclic (the F orientation is the peeling order). Let f be an integral maximum flow and R the vertices reachable from S in its residual graph. No sink is reachable. Since f<=B_exit<k, at least one source-to-cycle arc is unsaturated and its c_j is in R. For every c_j in R all vertices of C_j are in R, because the total inflow of c_j is at most one, so each large-capacity arc still has residual capacity. Call those complete cycles the seed cycles.

Define Q as the F-vertices reachable **in the original forward orientation within R intersect F** from the union of seed cycle vertices (include the seeds). Thus every nonseed vertex in Q has at least one included parent; no outgoing arc leads to another vertex of R intersect F outside Q. Every physical outgoing counted w3 boundary arc of Q is saturated in f, including those to the sink: it crosses the residual reachable cut. No positive flow enters R from its complement, since a positive incoming arc would have its reverse residual arc from R to its complement. In particular no positive flow enters Q from outside R.

For clarity, decompose f into integral source-sink paths, possible because the network is acyclic. A path using a positive flow edge in Q must start at a reachable cycle node and its seed vertex: otherwise it would enter R from outside on a positive-flow arc, impossible. Its segment inside R follows original forward arcs from that seed and hence lies in Q until its first exit from R. It cannot return on positive flow. This proves there is also no positive flow entering Q from (R intersect F) outside Q. Restrict f to Q and its outgoing boundary arcs; each boundary arc carries one unit, there are no incoming signals from the exterior, and every positive-flow unit originates at a seed cycle's single injection. In particular at every vertex of Q the number of outgoing signal edges equals its number of incoming signal edges (zero, one or two) plus its injection bit (zero or one). This is an edge-capacitated statement, not vertex-disjoint routing.

### 3.1 Move injections to valid sources

A seed cycle with positive flow has one injection at a vertex v of that cycle. If v is not a source in the directed orientation of its cycle and has zero incoming signal edges, choose an incoming cycle edge u->v. It has zero flow. Add one unit on this edge and move the injection from v to u. Conservation and unit edge capacities remain valid: v now has one incoming signal instead of its injection; u receives the injection and gains one outgoing signal. All seed vertices lie in Q and cycles are disjoint, so no other injection is displaced. Repeat while the injection vertex is not a cycle source and has zero incoming signals. The acyclic orientation guarantees termination. After this modification, each injection either is at a cycle source with no incoming signal or has one/two incoming signal edges. The boundary flow is unchanged.

### 3.2 Choose ordinary cycle directions

At each seed cycle choose one cyclic direction; designate the directed run from each cycle source in that direction to its next sink. These runs are vertex-disjoint and each sink has at most one designated incoming edge (also true for parallel 2-cycles). We will allow ordinary selected outputs only on these designated edges.

There is at most one injection per seed cycle, so its possible direction requirement never conflicts with another requirement on that cycle:

* If the injection has zero incoming signal, it is a cycle source. Choose an alternate outgoing cycle edge different from its signal edge, and choose the ordinary direction to designate this alternate.
* If the injection has exactly one incoming signal, its other parent may be a cycle edge not carrying signal. Choose the ordinary direction opposite to that edge's direction along the cycle, so the edge is not designated. Otherwise either the other parent is exterior or its edge is not on this seed cycle. If internal and not on the cycle, it cannot belong to another seed's ordinary designated edges because the cycles are vertex-disjoint. Thus in either internal case that other parent bit will be zero: no signal uses the edge and no ordinary designated route or alternate uses it.
* With two incoming signals there is no restriction.

All other cycles choose either direction. A signal path can pass through several seed cycles and can meet a second signal at a vertex. The local gates handle this without any further direction constraints.

### 3.3 Extend the smaller graph

Remove the complete flexible units in Q, keeping exterior first-edge stubs, and label the smaller planar subcubic girth-at-least-15 graph by minimality (if there is no exterior graph, the following directly labels the whole patch). Prescribe the signed output on **every outgoing boundary arc** by (2). Process Q in reverse peeling order, assigning signed requests to the incoming signal edges from its outgoing requests via Section 2; translate by the two incidence offsets. The one-input injection gate's second parent is either known from the exterior labeling or guaranteed unselected by Section 3.2. No request depends on a still unknown selected bit of a controlled input. Every internal signal edge gets exactly one request from its target. The acyclic orientation makes this backwards assignment well-defined. At injection vertices with no incoming signal, either requested output is possible by the source gate.

Now reinsert Q in forward peeling order. At each signal vertex choose the root and phase specified by its gate, satisfying both parent states and all outgoing signal values. At a nonsignal vertex use the ordinary rule: if no parent selected root at either, if one selected root there with the opposite required phase, if two selected have distinct phases root at one and use the other's phase. If both selected require the same phase, root at its designated outgoing cycle edge and use that phase. That last case can only be needed at an ordinary designated-run vertex. Indeed a nonsignal nonseed vertex has an internal parent by forward reachability, and that parent's outgoing end is unselected: all selected off-signal outputs lie on seed cycle designated edges. A nonsignal seed cycle vertex off its designated run (including sinks) has at least one nondesignated cycle parent, necessarily nonsignal on that edge, with outgoing bit zero. Thus both selected equal-phase parents never occur where no designated output exists. These same observations prove the promised zero other-parent bit at an internal one-input injection vertex. On a signal vertex the robust gate already handles any other input, even when it receives an ordinary token. Zero-input injections use their designated alternate only; all other signal vertices select no off-signal output.

Every length-three incoming and outgoing boundary relation is now satisfied; unused internal long edges with both ends zero accept either label relation. Uncounted w3 edges touching Q are within its whole units and are unselected at both ends. All w4 patch ends stay unselected. The fixed A/odd-U short realizations realize the specified single roots and phases. This extends the smaller graph, contradicting minimality. The lemma follows.

This argument is deliberately cut-based: it does not assert that every component's exits admit a full linkage from arbitrary chosen cycles. If they do not, the residual reachable cut itself selects a smaller patch with exactly the saturated outgoing boundary requests it can support. Vertex-capacitated flow would not suffice, since a cut through a two-parent vertex may expose two physical ports; the multi-signal gates are the reason edge capacities work.

## 4. A planar feedback vertex set

Let nu(F) be the maximum number of disjoint cycles. Section 3 gives nu(F)<=B_exit. For completeness, any planar multigraph has a feedback vertex set of size at most 5 nu(F), by the following elementary greedy argument.

Repeatedly prune vertices of degree <=1 (they lie on no cycle). If a remaining component is a cycle, record that cycle and delete one of its vertices. Otherwise suppress maximal degree-two paths in a component with degree >=3 vertices. Its kernel is planar, minimum degree >=3, with possible loops or parallel edges. A loop or parallel pair is a cycle of length 1 or 2. If simple, Euler's girth bound implies a cycle of length <=5, since a simple planar graph of girth >=6 has average degree <3. Take such a kernel cycle, record its expansion as a cycle in the original current graph, and delete its at most five branch vertices. Every internal degree-two vertex on its expanded paths is now in an acyclic path disconnected from other cycles, so subsequent pruning removes all remaining vertices of the recorded cycle. Recorded cycles are pairwise vertex-disjoint; each round adds at most five vertices to the feedback set. Stop when no cycles remain. The deletion set Z0 has size

    z0 <= 5 nu(F) <= 5 B_exit.                          (3)

All original F-Z0 components are forests. They still have two counted parents per active unit, now treating excluded units as exterior. Their new number of exits to nonactive good units is at most B_exit+2z0, because each excluded exact vertex has only two counted incoming incidences.

## 5. Split a directed forest at O(exits) vertices

The following purely combinatorial lemma applies to any directed forest with k physical outgoing boundary edges. It admits deletion of at most k vertices such that each remaining weak component has at most one outgoing boundary edge (to the original exterior or newly deleted vertices).

At each step regard each exit as an arc to its own distinct leaf terminal. For a component with at least two exits take the unique tree path between two such leaves. Both endpoint edges point toward their leaves, so somewhere on the path is an original vertex v with both incident path edges directed away from v. Delete v. Let k_v be the number of original exits based at v and k_j the numbers in the remaining branches. A branch whose connecting edge points from v into the branch gains no exit; a branch pointing toward v gains one. At least two of the old exit directions are accounted for by k_v or by outward branches containing at least one old exit. If k was the component's old exit number, the potential sum over components of max(0,exit_count-1) changes from k-1 to at most k-k_v-(number of outward branches with a positive old exit count)<=k-2. Thus it strictly decreases. Initially the potential is at most the total original exits; finish after at most that many deletions. The proof includes parallel exterior incidences as distinct leaf terminals and does not assume outdegree bounds.

Apply this to F-Z0. Let Z be the union of Z0 and these additional deleted exact units, and A=F-Z the final active set. It is a forest, every weak component has at most one exit to a nonactive good unit, and by (3)

    z=|Z| <= z0+(B_exit+2z0) <= 16 B_exit <= 48 sigma.     (4)

Nothing is physically deleted from the original counterexample in forming the active set; this is a designation for the later reducible patches. The units in Z retain all their original physical ports and original peeling incidences.

## 6. Apply the planar kernel to the active set

The proof of Sections 4–6 of [one-exit planar forest kernel](girth15-one-exit-planar-forest-agent4.md) works verbatim with any designated subset A of exact flexible units which is a forest with at most one exit per weak component. All its local extensions use only the two counted parents per active vertex, full active descendant closure, and the one-exit ancestor trees. Units excluded from A are simply outside those patches. To make the counting transparent, repeat the parameter changes here.

Let f_A be the number of active units, n0 the cubic order outside them. Forest counting gives f_A<=3n0, since at least f_A of their 2f_A counted parents are physical incidences from outside A. All counted parent incidences into good units outside A number

    P'=P+2z <= 3sigma+2z.

Choose a spanning tree of every H-component. Base marks are both ends of w1 and feedback H-edges, target ends of counted w3 into A, both ends of counted w3 into nonactive good units, and both ends of uncounted w3. Every H-component has at least one mark. Outside A the base marks M0 satisfy

    M0<=6m1+4L+2u+2P'+2q <=32sigma+4z.

The last inequality is the earlier count using m1<=3sigma+2q, P<=2i+3(s-q), and 4L+2u+4i<=4J. Let k0 be the number of outside H-components, so k0<=M0; the number of active exit-bearing components is at most P'. The distinct color incidences between outside H-components and disjoint connected exit ancestor trees number at most 2(k0+P') by contracting those physical connected sets to a simple planar bipartite graph. Each pair costs at most four additional contour-run marks (no alternating colors). Hence total outside marks are at most

    M0+8(k0+P') <= 312sigma+52z.

For an active H-component no extra contour marks are needed: every outgoing active target stays in the same one-exit component. Total active marks are at most

    2f_A+P'+2q+2u_odd <= 2f_A+3sigma+2z,

using B_active<=P' and the sharper P+2q+2u_odd<=3sigma from (1)'s intermediate bound.

The one-exit kernel's pendant/corridor reductions have B'=12290 and K'=36873. A color with at least two T ports generates a signed signal at their convergence with both parent bits zero; only one singleton color per patch needs a possible root on T. The contour marks ensure at most one color for pendant patches, at most two for corridors; a corridor with two singleton colors loses at most two bounded path blocks and splits into at most three color-free subcorridors. Safe length-two planar girth-preserving shortcuts supply ordinary roots. The resulting explicit size constants are C0=208937 per mark inside A and C1=602237 per mark outside A. None depends on which exact flexible units were excluded.

Therefore

    n0 <= C1(312sigma+52z),
    n <= n0+C0(2f_A+3sigma+2z)
      <= C1(1+6C0)(312sigma+52z)+C0(3sigma+2z).

Insert z<=48sigma from (4):

    n <= [2808 C1(1+6C0)+99 C0]sigma
       = 2119978678944771 sigma.

This proves the unrestricted uniform positive linear surplus. There is no assumption of exact peeling globally, no upper parent count, no separated excess targets, no special ancestry condition, and no bound on exits per original F component. The earlier conditional results are now supporting techniques. The remaining major mathematical task is to strengthen the coefficient toward the Euler threshold or exploit the new feedback/corridor structure in a direct admissibility proof.

## 7. Exact finite gate verification and diagnostics

* [SignedCycleGates.lean](../sims/SignedCycleGates.lean): Lean 4.36.0-rc2, successful kernel check. The transfer, source, junction22, junction12, junction12_free, junction23, freeSource statements depend only on standard propext and Quot.sound; exitSign has no axioms. The quantifier order in junction statements chooses incoming signs before arbitrary actual incoming bits. No axioms for global graph geometry are asserted. This is a finite local theorem check, not a full formalization of the global proof.
* [signed_cycle_flow_agent4.py](../sims/signed_cycle_flow_agent4.py), standard library, deterministic seed 41340: 96 exhaustive multi-gate states; 20,000 random acyclic multigraph cycle-cut flows with 625,396 reinserted units, 84,108 seed cycles, 20,375 outgoing boundary requests including 1,966 internal cut arcs, and 15,701 injection shifts. Gate counts (0->1 source, 1->1, 2->2, 1->2 injection, 2->3 injection) were 19,398; 23,074; 44; 966; 11, all PASS. The test verifies both boundary relations and every internal parent constraint. 20,000 random directed-forest splitting trials removed 179,196 vertices total and strictly decreased the exit potential at every step. These abstract models deliberately allow arbitrary independent incidence offsets and exterior states. They do not replace the analytic residual-cut, planar feedback, or geometric corridor arguments.
* [one-exit replay](../sims/one_exit_forest_agent4.py): 50,000 forest patches and 13,518 noncrossing words PASS (pinned previous proof and code). [separated-excess replay](../sims/separated_excess_agent4.py) remains the common gate implementation.

Independent review should prioritize Section 3's residual reachability and injection shifts, the guarantee on a one-input injection's non-signal parent, and the applicability of the one-exit kernel to an arbitrary active subset. The proof does not claim independent priority or change the verified count of original open problems.
