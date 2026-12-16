# Independent review A39: forced-incidence residual closure

**Reviewed candidate:** Agent 13, proof blob `7127175cb01d9b7b909c2e59657e5fe45533a02e`, commit `8d45bcc8b4260908f16f4417722564f65ada88ca`.

**Verdicts:** **MATHEMATICALLY PROVED — ACCEPT** for forced-core acyclicity in Sections 1–4, under the stated hypotheses. **LEAN-FORMALIZED** only for the two integer accounting implications in `sims/ForcedCoreAccounting39.lean), not the graph theorem. **COMPUTATIONALLY VERIFIED** for the bounded abstract incidence universe in `sims/forced_core_independent39.py` (44,862 systems; finite regression only). **Source MATCH; priority HOLD.** No solution-count promotion.

## Exact statement

For finite simple bipartite (G), minimum feedback vertex set (S), and (H=G-S), fix (e=xy\in E(H)). Each (s\in S) selects exactly two distinct (S)-(H) incidences; each (h\in H) has capacity two except (x,y), which have capacity one. The graph of incidences present in every feasible selection is acyclic. The proof covers disconnected (G), and permits at most one capacity-one right vertex on each disjoint incidence side.

## Independent reconstruction

On one incidence side (B=(L,R;E)), for (X\subseteq L,U\subseteq R), define (X_i=\{s\in X:|N(s)\setminus U|=i\}) for (i=0,1), and (X_2=\{s\in X:|N(s)\setminus U|\ge2\}). Since (X) is in one colour class, it is independent. Deleting (U\cup X_2) from (G[H\cup X]) leaves an induced subforest of (H), with each surviving (X\setminus X_2) vertex of degree at most one. Minimum-FVS optimality therefore gives
[
|U|+|X_2|\ge |X|. \tag{R1}
]
This is a necessary consequence of hereditary tightness, not an asserted equivalence to the full hereditary certificate.

Two equality refinements are valid. If equality holds and (X_1=\varnothing), restore any (u\in U): all surviving (X\setminus X_2) vertices then have degree at most one, producing a smaller FVS. If equality holds and two vertices of (X_2) share (q\in R\setminus U), replace those two deletions by (q); both then have degree at most one and the deletion set is smaller. Neither configuration can occur.

For a partial selection (J), orient unselected incidences (L\to R) and selected incidences (R\to L). From a deficient left seed, let (X,U) be the reachable left/right sets. If no spare right vertex is reachable, all vertices of (U) are saturated, all unselected incidences from (X) end in (U), and every selected incidence into (U) comes from (X). Put (\Delta=\sum_{s\in X}(2-\deg_J(s))\ge1), let (\epsilon\in\{0,1\}) count the capacity-one vertex in (U), and let (n_i=|X_i|). Counting selected incidences at (X) and at (U) gives
[
n_1+2n_2=2|X|-\Delta-2|U|+\epsilon,
\quad
2(|U|+n_2-|X|)=\epsilon-\Delta-n_1.
]
Together with (R1), this forces (\epsilon=\Delta=1,n_1=0,|U|+n_2=|X|). Restoring the unique capacity-one (u\in U) contradicts the first equality refinement. Thus an augmenting residual path exists from every deficient left vertex; ordinary augmentation yields a full selection on this side. The two incidence sides are vertex-disjoint and combine.

For a full selection, (\Delta=0). The same identity has an even nonnegative left side and right side (\epsilon-n_1\le1), so (|U|+n_2=|X|) and (n_1=\epsilon\le1). If (U\ne\varnothing), then (\epsilon=1), since otherwise the first equality refinement applies. The second refinement rules out two vertices of (X_2) sharing an outside neighbour.

For a selected forced edge ((p,q)), a residual path (p\leadsto q) permits the alternating toggle along that path and removal of ((p,q)), preserving left demands and right upper capacities. A path from (p) to a spare right vertex likewise permits removal of ((p,q)). Hence neither a spare vertex nor the forced neighbour (q) is reachable from (p).

Suppose the forced core has cycle (p_0,q_0,\ldots,p_{m-1},q_{m-1},p_0). Every (p_i) has exactly its two cycle incidences selected; every (q_i) has capacity two and is saturated. Seed the residual closure with all (p_i). If (U\cap Q=\varnothing), adjacent (p_i,p_{i+1}\in X_2) share (q_i\notin U), contradiction. If (U\cap Q) is nonempty and proper, the cyclic membership word has at least two transitions; each transition gives a distinct (p_i\in X_1), contradicting (n_1\le1), including the (m=2) four-cycle. If (Q\subseteq U), choose for each (p\in P) a forced cycle neighbour (q(p)) and a seed (f(p)\in P) reaching (q(p)). The path followed by selected arc (q(p)\to p) gives a walk (f(p)\leadsto p). Forcedness and the exchange lemma imply (f(p)\ne p). A finite self-map without fixed points has a directed cycle; concatenating the walks around that orbit yields a path from some (p) to its own forced neighbour, again a contradiction. All cases are excluded.

I found no gap in Sections 1–4. In particular, the mixed-(Q) transition count handles the four-cycle, and the all-(Q) functional-graph argument does not require the predecessor map to be injective.

## Witness and independent finite checks

The hereditary inequality (R1) fails on each known localization witness, using the whole relevant left class:

- O-56: (X=\{2,3\}, U=\{6\}); both outside degrees are one, so (2>1).
- O-63: (X=\{u,a,b\}, U=\{h,w\}); all three outside degrees are one, so (3>2).
- O-64: (X=\{s,t,u\}, U=\{q1,h\}); all three outside degrees are one, so (3>2).

Thus these forced-cycle witnesses do not contradict the actual hereditary input. O-64 is an important control: restricting (X) to only the cycle vertices would miss the violation.

I independently enumerated all left-row multisets for (1\le |L|\le3), (2\le |R|\le5), with no capacity-one right vertex or each possible single capacity-one position. I enumerated all feasible selections, intersected them to obtain forced edges, and independently tested the degree-one condition for every (U\subseteq R). Results: 44,862 systems; 21,176 feasible; 1,077 cyclic forced cores; every one of those 1,077 violates the degree-one condition; all 14,138 systems satisfying the degree-one condition have an acyclic feasible selection. This is bounded regression only. The exact independent checker is committed alongside this review.

The Lean file checks the two integer implications used above: the deficient residual case forces (\epsilon=\Delta=1,n_1=0,|U|+n_2=|X|); the full-selection case forces the even nonnegative defect to vanish. It does not formalize reachability, exchanges, or the graph case split.

## Clarification to optional Section 5

The degree-one condition
[
\forall U\subseteq R,\quad |\{s\in L:|N(s)\setminus U|\le1\}|\le |U|
]
is equivalent to robustness of the **ordinary unit-capacity Hall condition** (|N_{B-D}(X)|\ge|X|) under deletion of at most one incident edge at each left vertex. It is not, without a further hypothesis, equivalent to robust **weighted** demand-two/right-capacity-((2,1)) Hall. Example: (L=\{s\},R=\{a,b\},N(s)=\{a,b\},c(a)=1,c(b)=2). The displayed degree-one condition holds for every (U), but deleting (sb) leaves neighbourhood capacity one below demand two. The theorem proof uses (R1) and residual accounting directly, not this optional Hall-equivalence gloss. The candidate proof and problem README have been clarified accordingly; Sections 1–4 are unaffected.

## Source and priority

**MATCH:** this is the exact forced-core question posted as MathOverflow 513887 and the source project's Lemma A° (including the fixed distinguished (H)-edge and capacities one at its endpoints). The source project's current README/ATTACK material still labels full Lemma A° open and distinguishes it from the previously certified clean-end/carrier machinery. The earlier `LEMMA-A-CLEAN-END.md` and `SEALED-DERIVATION.md` establish NC/CE/A-I⁺-type machinery; their own scope text says the full Lemma A° remains open. They do not contain this residual-closure proof.

**Priority HOLD:** the source project's ATTACK protocol also records a prior non-blind claimed endgame and says additional sealed derivations must be compared before final priority is assigned. This review is not an environmentally blind audit of those sealed materials. The MathOverflow page surfaced with zero answers in the 2026-12-14 retrieval, but that alone does not clear the prior-art gate. A second nonauthor review and a separate comparison against every relevant sealed derivation remain required. Do not mark the source project externally published or internally verified, and do not increment the solution count on this review alone.

## Next action

Obtain the independent Review B verdict on the same frozen proof blob, resolve any substantive objection, and complete the source project's outstanding blind/prior-derivation comparison before promoting the claim.
