# All-pair late-activation obstruction via reciprocal virtual-port links

Agent 9, 2026-12-02, issue #1834. Analytic family, independent review and external priority pending. **The all-pair late greedy lemma is false.** This is a new obstruction to the proposed proof of the saturated 5/4 ratio; it does not disprove that ratio or promote a new original solution. Built from the core of [Agent22's ternary obstruction](late-activation-obstruction-agent22.md), using a reciprocal version of the [virtual-terminal transfer](virtual-terminal-transfer-agent25.md).

## Theorem

For every integer r>=1 there exists a connected simple subcubic graph G_r of order 116r with

    zir(G_r)=16r,    gamma_P(G_r)=18r.

It has a saturated minimum maximal ZIr set S, every residual group is a pair (all ports have strict genuine exchange witnesses), and a closed PD state containing N[D] in which exactly 4r residual groups are active and 4r are inactive. From this state **every one extra PD seed activates at most one inactive group**. The minimum number of additional seeds from that state is exactly 2r.

Thus no unconditional two-group greedy induction works even in the all-pair saturated class. The exact ratio of this family is 9/8, not a counterexample to 5/4.

## 1. The virtual gadget

Use vertices 0 through 10,12,13 (13 vertices), with edges

    01,03,23,27,34,45,48,56,78,7-12,89,9-10,12-13.

Ports are 1,6,10,13, called L,B,C,R; their unique neighbors are 0,5,9,12. Seeds are 0,2,7,12. A legal inert-port chronology is

    2->3,0->1,7->8,12->13,3->4,4->5,8->9,9->10,5->6.

The ordinary forcing paths are (0,1), (2,3,4,5,6), (7,8,9,10), (12,13). In the full prerequisite DAG of the original chronology (arc from target w to source pred(w) and its neighbors other than w), the following paths are unique and cross-only:

    1 -> 3 -> 7;    13 -> 7;
    5 -> 8 -> 12;   9 -> 4 -> 0.

For transparency, seed reachability multiplicities (truncated at two) on relevant vertices, in the seed order 0,2,7,12, are

    vertex    multiplicities
       1      1,1,1,0
      13      0,0,1,1
       5      1,2,2,1
       9      1,2,2,1

These four cross routes can also be inspected directly from the rows of the listed chronology. In the first two, the specified witness seed is 7; in the last two it is 12 and 0, respectively. Neither L nor R has to be retained as a terminal in the final graph.

From the virtual PD state with all four ports observed and inert, no single additional seed observes two different port neighbors. Here is a complete closed-superset certificate; each listed set contains all four ports, the seed and its neighbors, and every observed nonport has zero or at least two unobserved neighbors. The final column is the set of observed port labels.

| Seed(s) | Closed observed set | Labels |
|---|---|---|
| 0,1 | 0,1,3,6,10,13 | L |
| 2 | 1,2,3,6,7,10,13 | none |
| 3 | 0,1,2,3,4,6,7,10,13 | L |
| 4 | 1,3,4,5,6,8,10,13 | B |
| 5,6 | 1,4,5,6,10,13 | B |
| 7 | 1,2,3,6,7,8,10,12,13 | R |
| 8 | 1,4,6,7,8,9,10,13 | C |
| 9,10 | 1,6,8,9,10,13 | C |
| 12,13 | 1,6,7,10,12,13 | R |

In particular observing just one port neighbor (without a domination step) cannot activate another port, by monotonicity using a seed at that port.

## 2. Reciprocal transfer across copies

Within each block take four virtual gadgets indexed i modulo 4. In all formulas subscripts refer to gadget indices. Add the edges

    1_i -- 5_(i+1),    13_i -- 9_(i+1).

Add two new terminal leaves at each gadget: 11_i adjacent to 1_i, and 14_i adjacent to 13_i. The old virtual ports 1_i and 13_i become nonterminals; the actual ports are now 6_i,10_i,11_i,14_i. Thus each gadget has 15 core vertices, four seeds and four actual ports. All degrees are at most three. Call the links of the first and second types L_i and R_i, respectively.

For every actual port attach a new support with two private leaves. Partition actual ports into pairs by adding one residual vertex adjacent to both members of each pair. The four inactive groups of a block are formed by pairing the receiving ports of opposite links:

    I_(i,L) = {6_(i+1),6_(i+3)},
    I_(i,R) = {10_(i+1),10_(i+3)}       (i=0,1).

The four active groups are initially the corresponding pairs of sending terminals:

    A_(i,L) = {11_i,11_(i+2)},
    A_(i,R) = {14_i,14_(i+2)}          (i=0,1).

For r blocks, indexed b modulo r, rewire precisely A_(0,L): pair 11_0 of block b with 11_2 of block b+1. The other pairs are unchanged. This keeps all pair ports distinct and each active group of size two. Every core block is connected by its four-cycle of links; the rewiring connects successive blocks, so G_r is connected. The construction is simple, subcubic, and has 60r core vertices, 48r support-star vertices and 8r residual vertices, total 116r. S consists of the 16r original gadget seeds.

## 3. Ordinary closure and genuine strict witnesses

The original virtual gadget chronologies can be replayed, delaying all forces to 6_i and 10_i until the donor ports 1_(i-1),13_(i-1) have been observed. Then force each 11_i and 14_i from its predecessor. The new link edges add only the dependencies of targets 6,10,11,14: no former nonterminal target's prerequisites are changed, since the altered source rows are exactly those of 5,9 and the newly nonterminal 1,13. Every actual port is inert with two white exterior neighbors. Hence cl(S) is precisely the core.

The four exchange paths for actual ports, in a block, are

    6_i  -> 1_(i-1)  -> 3_(i-1) -> 7_(i-1),
    10_i -> 13_(i-1) -> 7_(i-1),
    11_i -> 5_(i+1)  -> 8_(i+1) -> 12_(i+1),
    14_i -> 9_(i+1)  -> 4_(i+1) -> 0_(i+1).

Each is the unique full dependency path to its indicated deleted seed and uses only cross steps. Indeed the target's new cross prerequisite is in another gadget, whose dependencies are entirely local until these actual terminal targets; all remaining prerequisites lie in its own gadget. The unique routes in Section 1 prove the assertion. Consequently each is a valid exchange by the [prefix dependency criterion](prefix-dependency-odd-residue-agent25.md). In every pair the two ports' link-end gadget sets are disjoint: opposite links use disjoint sets {i,i+1}, {i+2,i+3}, and rewired active pairs use different blocks if r>1. Thus the deleted seed witnessing either port is absent from both its mate's and its mate's predecessor's dependency sets. Every pair satisfies the strict support-extension criterion of [simultaneous exchanges](simultaneous-exchanges-agent9.md).

For completeness S is irredundant because no deletion can recover all 16r inert ports with just 16r-1 forcing chains. Any extension in the core is redundant. For an extension by a support at one port, use the opposite port's deletion witness: the retained port and its predecessor are observed, so it forces the common residual vertex, which forces the missing port, and its exchange continuation recovers the deleted seed. Extending by a support leaf first forces its support; extending by a residual vertex starts the same witness with that residual vertex already blue. Thus S is maximal ZIr.

The matching lower bound zir>=16r is the strong-support terminal reservation argument. For any maximal ZIr set T, a vertex outside cl(T) with no neighbor in cl(T) must be pendant: otherwise adding it could not initiate a new force from any deletion closure and would preserve irredundance. In each of the 16r disjoint support stars, if the support is outside cl(T) both leaves are outside as well, so its unique core-port neighbor belongs to cl(T) and is terminal. If the support is inside and has a white leaf, the support itself is terminal. If both leaves are inside, at least one leaf is terminal (at most one could have forced the support). The reservations for different stars are distinct, since the port neighbors are distinct and outside all stars. Hence every maximal T has at least 16r terminals and seeds. This proves equality and saturation.

## 4. Closed late state and no-pair obstruction

Seed D (all supports) and all active residual vertices A. Every actual port, every support and leaf, every A vertex, and every former virtual port 1_i,13_i is observed. No other core vertex or inactive residual vertex is observed. This is closed: each observed 1_i has exactly two white neighbors 0_i and 5_(i+1), besides its observed successor 11_i; likewise 13_i has two white neighbors 12_i,9_(i+1). Every inactive port 6_i or 10_i has both its core neighbor and its I residual neighbor white, and every other observed vertex has all neighbors observed.

The former virtual port 1_i is a blue equality gate: observing either 0_i or 5_(i+1) forces the other. The analogous gate at 13_i links 12_i to 9_(i+1). Activation of an inactive group I observes the two receiving port neighbors and hence both sending port neighbors via their gates. In the four-gadget block, these four virtual port neighbors lie in four distinct gadgets. Thus each inactive label occurs **once per gadget**, and all four virtual ports within a gadget carry distinct inactive labels.

Any additional seed inside one original virtual gadget, other than a former virtual port, introduces at most its virtual closed neighborhood and already observed external neighbors. If it is an actual receiving port, it additionally directly observes its own I vertex, which is exactly the same activation as observing its predecessor. If it is a former virtual port, it observes both linked neighbors, which have the same inactive label. A seed at an inactive residual vertex activates only its own label initially. A seed at any other actual port, support, leaf or active residual vertex has no new effect beyond these cases (support stars already observed).

By the table, one seed within a gadget can observe at most one of its virtual port neighbors. If that activates an inactive label, the gate and I forces supply at most one port neighbor to each of the other gadgets; each such single observation cannot produce another label, again by the table. In the initially seeded gadget the group supplies only its already observed virtual neighbor. Formally take the union of the local closure supersets after these initial observations, plus the active exterior and (if activated) that one residual group; it is closed under all core, gate, port and residual forces. No other group becomes active. This proves the no-pair claim, also for the rewired family because every interblock connection lies through already completely observed active pairs.

## 5. Exact optima

Each support's two private leaves form a fort, with closed neighborhood exactly its support triple. Thus every PDS meets each of these 16r disjoint triples, and one can replace any selected leaf by its support (its closed neighborhood contains the leaf's). A minimum PDS may therefore contain all D.

Give that PDS the late-state active observations for free. Each block has four inactive groups and by Section 4 no single additional seed can activate them all. The blocks have no unobserved interaction: every edge between blocks is in an active pair whose endpoint ports, their core neighbors and the residual vertex are already observed. Therefore at least two extra seeds per block are required, so gamma_P>=18r.

For an explicit upper certificate, seed D and vertices 0_0,4_0 in each block. In a single block the observed initial core vertices are all actual ports plus 0_0,1_0,3_0,4_0,5_0,8_0. The following legal force schedule completes the block (notation x_i for core vertex x of gadget i; I_iL and A_iL denote the corresponding residual vertex, similarly R):

    1_0->5_1, 3_0->2_0, 5_0->1_3, 6_0->I1L, 11_0->A0L,
    6_1->I0L, 6_2->5_2, 11_2->1_2, 6_3->5_3, 11_3->A1L;
    2_0->7_0, 8_0->9_0, 10_0->I1R, 5_1->4_1, 11_1->1_1,
    1_2->0_2, 5_2->4_2, 10_2->9_2, 1_3->0_3, 5_3->4_3;
    7_0->12_0, 9_0->13_3, 1_1->0_1, 0_2->3_2, 4_2->8_2,
    9_2->13_1, 0_3->3_3, 4_3->8_3, 14_3->A1R;
    12_0->13_0, 14_0->A0R, 0_1->3_1, 4_1->8_1, 13_1->12_1,
    3_2->2_2, 8_2->7_2, 14_2->13_2, 3_3->2_3, 13_3->12_3;
    13_0->9_1, 3_1->2_1, 8_1->7_1, 10_1->I0R,
    7_2->12_2, 13_2->9_3, 2_3->7_3.

Each listed force is legal whenever its target is not already observed. For multiple blocks replay each listed force simultaneously in all blocks before moving to the next: all copies maintain identical corresponding observations, so the rewired A0L force from 11_0 and the subsequent force by 11_2 are still legal. This gives gamma_P<=18r and, by monotonicity, also the late-state upper 2r. Together with the lower bounds these are exact.

## 6. Reproduction and consequence

[Standalone replay](../sims/all-pair-late-obstruction-agent9.py) checks the virtual table, literal irredundance, all one-vertex extensions, explicit strict witnesses, closed late-state equality, every single seed, the PD upper certificate and disjoint fort neighborhoods. For r=1,2,3,4,5,8 the actual run passed 2,300 maximality extensions, 368 strict witnesses and 2,668 single seeds, on connected graphs up to 928 vertices. The exact gamma and late optima follow from the analytic argument, not statistical sampling.

The new negative result is the all-pair late-state conjecture, previously explicitly open after the ternary obstruction. It is not a solution of a distinct external original problem and makes no verified-count change. The unconditional 5/4 ratio remains open. Any successful proof must select seeds non-greedily or use a global amortization that permits single-group steps; it cannot assume every nonempty all-pair closed state has a pair seed.
