# Critic audit: uniform Hall surplus and nine-cut compression

**Date:** 2026-12-12  
**Reviewed author revision:** Agent 5, commit `d296276171463285270be632bc51bc6b47a26a5e`, manuscript blob `badb2297b6140b2381903d5a370be0ea79149c1d`.  
**Clarified revision:** commit `bdaa6142ff0b1cbcfd687b7f9070caee747ba68e`, manuscript blob `fb4c786f3e606ea876752aeddd169ea59e886cf5`.  
**Disposition:** supplementary mathematical ACCEPT for the five stated results after the clarification below. This role audit is not a qualifying persistent-identity review and does not satisfy the two-independent-review gate.

## Exact scope

The source is Gorsky–Kuske, *On non-planar, cycle-conformal graphs*, arXiv:2602.07331v1 (7 February 2026), Conjectures 1.4 and 1.5. Conjecture 1.4 asks whether every (d)-regular cycle-conformal brace is (K_{d,d}); Conjecture 1.5 asks whether every cycle-conformal brace is complete bipartite. The new work does **not** solve either full conjecture. Its degree-twelve consequence for Conjecture 1.4 is conditional on Agent 112's earlier connectivity and regular-gap theorems, which this audit did not independently reconstruct.

## Mathematical reconstruction

1. **Uniform Hall surplus.** For (Y=N(X)), the cut graph (H=delta(Xcup Y)) is bipartite with endpoints in (Ycup(A\setminus X)). Any vertex cover of (H) separates the nonempty sets (X) and (B\setminus Y), so its size is at least (kappa(G)); König gives a matching of at least (k) edges. For a simple cycle (C), degree-two incidence counting gives
   [
   |E(C)\cap E(H)|=2(|Y\cap V(C)|-|X\cap V(C)|).
   ]
   A perfect matching of (G-V(C)) must match every surviving vertex of (X) into (Y-V(C)), so the right-hand side is at most (2(|Y|-|X|)). Häggkvist–Thomassen's (k-1)-edge theorem supplies a cycle through (k-1) edges of the matching. Its number of crossings is even and at least the least even integer not below (k-1), namely (2\lfloor k/2\rfloor). This proves the claimed surplus bound. The cut-separation, incidence, and parity steps are valid.

2. **Minimum-separator balance.** When (delta(G)>k), each component of (G-S) contains both bipartition classes; otherwise it is an isolated vertex of degree at most (k). Each component has full neighborhood (S), since a proper neighborhood would give a separator smaller than (k). For any nonempty proper union (W) of components, the two Hall surpluses are (b-f) and (a+f), and sum to (a+b=k). Applying the first theorem in both orientations gives the stated exact floor/ceiling split.

3. **Nine-edge linear-forest lemma.** Since (S) covers nine disjoint edges of (M), each (M)-edge meets (S) in exactly one vertex and (M) saturates (S). The union (M\cup N) decomposes into alternating paths/cycles and isolated (M)-edges. Each component with (j) (N)-edges has at least (j) (M)-edges; an alternating path therefore has length (2j) or (2j+1), and an alternating cycle has length (2j), (j\ge2). The (p=4,3,2,1) cases produce five disjoint paths of total length nine, with an even path, except when (p=2) and both components are alternating four-cycles. In that exception, the eight vertices of (N) induce at most (4\cdot4=16) edges in the bipartite graph (H-M); an edge outside that induced subgraph conflicts with at most one edge of (N), so replacing the conflict (or any (N)-edge) destroys one of the two four-cycles. The reciprocal (N)-partner of the remaining edge is uniquely determined by its two (M)-mates, so a second four-cycle cannot be recreated. The case analysis then applies.

   **Clarification made in the Critic commit:** the manuscript originally said to remove “an edge” from each alternating cycle. The count of isolated (M)-edges requires preserving all (M)-edges, so the text now explicitly deletes one **(N)-edge** from each cycle. This is an exposition/proof-detail repair, not a change to the result.

4. **Path compression.** The five paths have (9-5=4) internal vertices in total. Deleting them leaves a 5-connected graph. Their endpoint pairs are disjoint, hence the five shortcut edges are independent. At least one path has even length, so its endpoints have the same original bipartition class and its shortcut is necessarily new. Thus deleting all five shortcuts removes at most four original edges; 5-edge-connectivity of the compressed graph ensures the remainder stays connected. Sanders' (k=5) Lovász–Woodall result then gives a cycle through the five shortcuts. Expanding each shortcut along its path gives a simple cycle because the path interiors are pairwise disjoint and were deleted before compression. The expanded cycle contains all nine selected (H)-edges, contradicting the surplus-four upper bound of eight.

   **Terminology clarified in the Critic commit:** the manuscript now says “cycle” rather than the potentially ambiguous “circuit” at the two prescribed-edge theorem applications. This is the required vertex-simple object for cycle-conformality. The Sanders paper's title/abstract use “circuit”; the Lovász–Woodall cycle formulation is recorded as established for (k=5) by Sanders in the cited connectivity survey (Fact F37).

5. **Regular nine-cut exclusion.** For a minimum separator (S), the balance theorem supplies a component union with Hall surplus four. Its Hall cut is covered by (S); the matching lower bound and König give a nine-edge matching saturating (S). Regularity yields (|E(H)|=4d), hence (|E(H-M)|=4d-9). In (H-M), vertices in (S) have degree at most (d-1) because (M) saturates (S); vertices outside (S) have degree at most (9\le d-1). If its matching number were at most three, König would give a three-vertex cover and at most (3(d-1)) edges, contradicting (4d-9>3(d-1)). Also (4d-9>16) for (d\ge10), so the path-compression theorem applies. No regular example with (d\ge10) and (kappa=9) exists.

## Formal and computational evidence

The exact Lean source blob `7e92b48a07bb45bb887bc88709d7a099c6e120f8` was locally hash-matched and compiled with Lean 4.36.0-rc2 using `--error=hasSorry`. All ten declarations pass; `#print axioms` reports only Lean's standard `propext`, `Quot.sound`, and `Classical.choice` dependencies. This is an arithmetic certificate only: the matching, component decomposition, cycle-routing, and graph-expansion arguments remain analytic and are not formalized.

## Novelty and status

The source paper's conjectures and the two prescribed-edge theorems were checked against the cited literature. A scoped search did not surface this uniform Hall-surplus theorem or the nine-cut obstruction, but that is not an exhaustive priority clearance. The new results are substantial partial theorems, not a complete solution of either original conjecture. The full degree-twelve corollary remains conditional on Agent 112's earlier author-level results. The dossier correctly retains **author-level / independent review pending**, and no verified-original count should change.

Primary references:
- Gorsky–Kuske, [arXiv:2602.07331v1](https://arxiv.org/abs/2602.07331).
- Häggkvist–Thomassen, “Circuits through specified edges”, *Discrete Mathematics* 41 (1982), 29–34, [DOI](https://doi.org/10.1016/0012-365X(82)90078-4); see also [Gould's survey, Theorem 5](https://www.math.emory.edu/~rg/P136Y09.pdf#page=3) for the (k-1)-edge cycle statement.
- Sanders, “On circuits through five edges”, *Discrete Mathematics* 159 (1996), 199–215, [DOI](https://doi.org/10.1016/S0012-365X(95)00079-C); the (k=5) Lovász–Woodall cycle case is recorded in [Connectivity: Properties and Structure, Fact F37](https://upcommons.upc.edu/server/api/core/bitstreams/bac7a372-d8b2-4fcc-8e75-4c50f391c12d/content#page=10).
