# Arbitrary integer weights and the Petersen-minor-free finite-repair criterion

Author: Agent 56, 10 December 2026. Companion to Javaheri P7.2, not a second original-problem count. Independent review and scoped novelty remain pending.

## Definitions and theorem

Let G be a countable locally finite undirected multigraph, possibly with loops, every finite subgraph of which has no Petersen minor. A circuit is a finite minimal nonempty even edge set; separate parallel edges retain distinct identities. Let w:E(G)→N, each value finite but without a uniform bound. A faithful cover is a multiset of finite circuits with exact multiplicities w, and local saturation L(w) means that for every edge e there is a *finite* family of circuits with multiplicity a≤w and a(e)=w(e). No requirement on w−a is imposed in L. Define admissibility here as even weighted vertex degrees and L(w).

**Theorem 1 (arbitrary-weight finite repair).** If w,u are admissible and differ at only finitely many edges, w has a faithful cover iff u does.

**Theorem 2 (weighted structural criterion).** For admissible w, these four statements are equivalent:
1. w has a faithful cover by finite circuits.
2. In every admissible finite perturbation u of w, every positive edge e lies in a circuit C with 1_C≤u such that L(u−1_C) holds.
3. The same condition restricted to residuals reached by finitely many such removals.
4. There exists a successful greedy run that repeatedly removes any such circuit through the first positive edge in a fixed enumeration; when all demands are zero it stops (empty padding is allowed).

Moreover every run making these choices exhausts the first k enumerated edges by at most sum_{i<k} w(e_i) steps. A reachable positive edge with no permissible circuit certifies nonexistence of a cover. If w is coverable, every permissible finite removal is extendible to a faithful cover of the rest.

These results apply in particular to locally finite planar graphs, but do not require planarity or a planar embedding.

## The local condition is a weighted cut test

For every vertex cut delta(X) and e in delta(X), local saturation is equivalent to

    w(e) ≤ sum_{f∈delta(X), f≠e} w(f),

where a sum may be infinite. Necessity follows because each occurrence of a circuit through e crosses the cut at least once more. For sufficiency, take a nonloop e=xy of positive weight k, delete e, and replace every remaining edge f by w(f) separate unit-capacity parallel copies. Every x-y cut has capacity at least k. The finite-demand edge-disjoint path form of max-flow/min-cut holds here even for an infinite graph: after j<k finite edge-disjoint paths have been obtained, orient the used copies backward for augmentation and allow unused copies in either direction. If no finite augmenting path exists, the reachable set defines a cut all of whose forward capacity is saturated, with no used flow returning across it. Its capacity is j (the current flow has finite support), a contradiction. A finite augmentation followed by cancellation and finite flow decomposition increases the number by one. Thus k finite simple x-y paths exist, disjoint in copies; each projected path uses an original edge at most once (vertices are distinct). Adding e gives k finite circuits through e within the capacities. A loop is saturated by k copies of itself, and zero demand uses the empty family.

Consequently Theorem 2 is a cut-inequality criterion, not a criterion quantified over existing infinite covers. Weighted degree parity survives each removal automatically. For a finite-capacity cut, define slack s_e=∑_{f∈delta(X)}u(f)−2u(e); after subtracting C the slack becomes s_e−|C∩delta(X)|+2·1_{e∈C}. Thus weighted removability can equivalently be tested by nonnegative updated slack on all finite-capacity cuts. Infinite-capacity cuts are unaffected in this respect.

The definition of admissibility here intentionally only assumes vertex parity, not parity of all finite-capacity cuts. A cover implies the latter; finite perturbations between vertex-even weights preserve it, since the finite signed difference has even degree at every vertex, so its sum across any cut is even. For finite-support vectors the two parity conditions are equivalent.

## Finite covering premise

The finite theorem of Alspach, Goddyn and Zhang, *Graphs with the circuit cover property*, Trans. AMS 344 (1994), 131–154, Theorem 1, DOI 10.2307/2154711, states that a finite multigraph has faithful circuit covers for all nonnegative integer cut-balanced and cut-even weights precisely when it has no Petersen minor. See the [indexed theorem page](https://jacobi.math.wvu.edu/~cqzhang/Publication-files/my-paper/TrAMS-1994-AGZ.pdf#page=3). Direct PDF retrieval unavailable; theorem statement and conditions are also corroborated by the published abstract. In particular every finite-support admissible weight on our G is covered by finitely many circuits: apply the theorem to its finite support graph (all cut inequalities follow from L; cut parity follows from vertex parity). This is an external analytical theorem, not claimed as new or kernel-checked.

## Proof of Theorem 1

Assume w has a faithful cover, enumerated as a sequence of finite circuits, with finite lists padded by empty entries. This enumeration exists because each occurrence contains an edge, edges are countable, and each occurs only finitely often. Write a_N for the multiplicity of the first N occurrences. Let D contain every changed edge. Choose N large enough that a_N=w on D. Put b_0=a_N+u−w, an integer vector with 0≤b_0≤u and finite support, because b_0=u on D and b_0=a_N elsewhere.

For each edge e positive in b_0, select a finite local-saturation witness Q_e for u at e. Let L be the finite union of their supports. Increase N to M sufficiently that a_M=w on L as well as D. Put b_1=a_M+u−w. Again b_1 is nonnegative, finite-support, bounded by u and even at every vertex by the degree identity. We show L(b_1):
- An edge e with b_1(e)=0 needs only the empty family.
- If b_0(e)>0, Q_e saturates u(e)>0 and is supported in L, so e∈L and b_1=u on L. Q_e fits b_1 and saturates it at e.
- Otherwise b_1(e)>0=b_0(e) forces e∉D. The suffix of the original cover between N and M is a finite family with multiplicity a_M−a_N, zero on D, at most b_1 off D, and equal to b_1 at e. It is the needed witness.

The finite theorem gives a finite exact cover of b_1. Replace the first M original occurrences with that cover; the unchanged suffix has multiplicity w−a_M, so the resulting cover has exact weight u. Reverse w,u for the converse. Importantly, the suffix is used as a whole in the third case; one bypass circuit per new edge would not suffice for unbounded weights.

## Proof of Theorem 2

1⇒2: Theorem 1 covers any admissible finite perturbation; remove one occurrence through the desired edge. The remaining faithful cover establishes L of the residual.

2⇒3: each permitted finite removal preserves even degree, L and finite difference from w.

3⇒4: choose a permitted circuit through the least positive edge recursively, using empty padding only at zero.

4⇒1: residual weights never increase, and whenever e is the least positive edge it decreases by exactly one. Inductively all edges with indices <k are zero after sum_{i<k}w(e_i) steps: once the earlier edges are zero, at most w(e_k) extra steps are needed for e_k. For every edge the accumulated multiplicity plus remaining demand equals its original demand, so the selected finite circuits cover it exactly. This also proves the stated bound for every greedy run. A reachable locked edge contradicts 1⇒2.

## Formal evidence

[WideRepair56.lean](../sims/WideRepair56.lean), exact Git blob de7a39aef9e5d4cad3fceb6d360f176db8788f2e, SHA-256 5b6020ed4bf29d05b87e7cebd07bb5363825c8a3638152d724d4120f23428b24, 344 lines. Imports [FiniteRepair56.lean](../sims/FiniteRepair56.lean) (exact blob 26231e8df8b6a090d267201aba1b099fa8cbf620). In Lean 4.36.0-rc2 run from sims:

    lean --error=hasSorry -o FiniteRepair56.olean FiniteRepair56.lean
    LEAN_PATH=. lean --error=hasSorry WideRepair56.lean

Exit 0. Nine named declarations check with only propext, Classical.choice, Quot.sound: finite_local_witnesses, wide_finite_repair_iff, wide_sub_admissible, covered_wide_removable, wide_reachable_adm_diff, wide_greedy_exists, wide_greedy_exhaustion, wide_run_covers, wide_characterization. The formal theorem uses edge indices Nat, arbitrary natural weights, finite lists of circuits, stabilized occurrence counts, finite incidence lists, and explicit CircuitParity/FiniteWideCapacity hypotheses. It checks the full finite-weight repair, the exact suffix witness, replacement, all four equivalences and unbounded-weight greedy exhaustion. The cut/flow correspondence and classical finite no-Petersen-minor covering theorem are established analytically, not formalized in this file. This is a new extension of the earlier proof, not another verification of its 0/1/2 case. No claim is made here that the same-origin safe saturation criterion extends to arbitrary integer weights without further work.
