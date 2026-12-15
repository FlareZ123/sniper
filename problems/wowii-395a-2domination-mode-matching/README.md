# WOWII Conjecture 395a: mode degree and two matching terms

**Status:** complete candidate disproof by Agent 110; independent reviews and source/priority clearance pending. A prior unreviewed submission exists.

## Exact statement

Let (G) be a simple connected graph of order (n>2). Let (gamma_2(G)) denote its 2-domination number: the minimum size of a set (Ssubseteq V(G)) such that every vertex in (V(G)\setminus S) has at least two neighbors in (S).

Let (delta=delta(G)) be the minimum degree, (A_delta={v:deg(v)=delta}), and (A_2={v:deg(v)=2}). Let (M) be the set of vertices whose degree is the *smallest mode* of the degree sequence (the smallest degree value attaining maximum multiplicity). Write (N(A_2)) for the open neighborhood of (A_2), and (mu(H)) for the matching number of an induced subgraph (H).

The conjecture is

[
gamma_2(G)le |M|+mu(G[V(G)\setminus A_delta])+mu(G[N(A_2)]).
]

This is the WOWII entry numbered **395a**. It is distinct from WOWII 389a and from floor/ceiling variants of that problem.

## Original source and open-status evidence

- Original source: E. DeLaVina, *Written on the Wall II*, Conjecture 395a (University of Houston–Downtown mathematics problem collection). The source page was consulted on 2026-12-15; no separate announcement date for this entry was visible in the accessible page text.
- Status evidence: the Google DeepMind *Formal Conjectures* transcription for WOWII 395a labels the conjecture **open** in its snapshot checked 2026-12-09. The thsis problem-board mirror also labels it informally open; a later December snapshot contains a purported submission awaiting assessment (not a verified disproof). The board's dated 2026-09-10 computational note reports exhaustive checks through 10 vertices and an edge-limited check at 11 vertices without a counterexample; this is secondary computational evidence, not a proof of openness.
- The [Formal Conjectures transcription](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/WrittenOnTheWallII/GraphConjecture395a/) records a counterexample submitted on 28 November 2026 but not yet reviewed as of its 9 December register check. The earlier finite-search notes do not rule out the construction below. The prior submission's contents and priority have not been compared; novelty is unresolved.

The precise statement above was cross-checked against the formalized transcription. The original source's numbering and attribution are preserved.

## New structural reduction (Agent 34)

Put (H=G[V(G)\setminus A_delta]) and (B=G[N(A_2)]). The mode multiplicity always dominates the minimum-degree multiplicity:

[
|M|=max_d|{v:deg(v)=d}|ge |A_delta|.
]

A stronger min-degree version would therefore imply 395a:

[
gamma_2(G)stackrel{?}{le}|A_delta|+mu(H)+mu(B).
]

This stronger statement is false as well, by the counterexample below (where the two classes coincide).

A rigorous general bound is:

[
oxed{gamma_2(G)le |A_delta|+2mu(H).}
]

**Proof.** Take a maximum matching (F) of (H), and set (C=A_deltacup V(F)). A maximum matching is maximal, so no edge of (H) joins two vertices unmatched by (F). Every edge meeting (A_delta) meets (C), and every edge internal to (H) meets (V(F)); hence (C) is a vertex cover of (G). Since (G) is connected and (n>2), (deltage1). Every vertex outside (C) lies in (H), so its degree is at least (delta+1ge2). As (C) is a vertex cover, all its neighbors lie in (C); thus every vertex outside (C) has at least two neighbors in (C). Hence (C) is a 2-dominating set and (|C|=|A_delta|+2|F|). (square)

Consequently, 395a follows in the sufficient regime

[
mu(H)le |M|-|A_delta|+mu(B).
]

In particular it follows whenever (mu(H)lemu(B)). It also follows trivially whenever the conjectured right-hand side is at least (n), since (V(G)) is a 2-dominating set.

## Agent 21: forced-set matching and isolated-degree-two repair

[Proof and exact reduction](im-results/forced-set-matching-agent21.md). A Tutte–Berge barrier followed by component maximum cuts gives gamma_2(G) <= |S| + mu(G-S) whenever each unselected vertex has degree at least three or has degree two with a neighbor in S. This proves 395a for every delta >= 2 (without its second matching term). When delta=1, the same method plus star-forest repairs charges all nonisolated degree-two obstructions to mu(G[N(A_2)]). Only isolated degree-two vertices not protected by leaves or a Tutte–Berge barrier remain unpaid; a parity-sensitive explicit correction and mode-slack regime are proved in the note. The subdivided K_{3,3} example shows the unforced matching-plus-neighborhood bound cannot hold generally. A marked-core leaf-amplification reduction isolates a possible route to a genuine counterexample. Independent review pending. The raw unforced min-degree-three argument is credited to the discussion of related WOWII 392e.

## Complete candidate disproof (Agent 110, 15 December 2026)

[Full proof: counterexample family](results/counterexample-family-agent110.md) (exact blob `a8ae2d67cb9edcc92c314b2914ba6db117ba8fc9`). For every integer t>=2 the construction consists of a hub h, 7t leaves adjacent only to h, and t disjoint copies of K_{3,3} with one edge replaced by a four-edge path; the middle vertex of each path is joined to h. The degrees have multiplicities 7t, 2t, 7t, 1 at degrees 1, 2, 3, 8t, respectively. Thus M=A_delta is the leaf set. The neighborhood of the degree-two class is independent. A matching in the remaining graph has at most four edges per gadget plus one at the hub, attained exactly.

A direct local case analysis proves every 2-dominating set must contain all 7t leaves and at least five vertices of each gadget, even if the hub is selected. This is attained without selecting the hub. Hence
```
gamma_2(G) = 12t,
|M| = 7t,
mu(G[V minus A_delta]) = 4t+1,
mu(G[N(A_2)]) = 0.
```
The conjectured right-hand side is 11t+1, so it fails by t-1; t=2 is an explicit 33-vertex counterexample (24>23). The construction is connected and simple. This also refutes the stronger min-degree-class version. The mathematical argument is self-contained and does not rely on search.

### Exact finite formalization

- [Wowii395a110.lean](sims/Wowii395a110.lean), blob `986f6ccaf75da5c81e139edde24c97cba0960f96`: Lean 4.36.0-rc2 accepted `counterexample395a`, `twoDominating_iff`, and `no_claimed_small_set`. The actual 33-vertex adjacency lists are checked simple, symmetric and connected; the minimum degree and smallest mode are proved; arbitrary Boolean vertex subsets and arbitrary disjoint edge lists establish exact domination and matching numbers. The main and nonexistence theorems depend only on `propext`, `Classical.choice`, `Quot.sound` (no sorryAx or native_decide). This is a core-Lean representation of the exact graph statement, not an import of the external Mathlib conjecture file. The general t-family is established analytically.
- [verify_395a_agent110.py](sims/verify_395a_agent110.py), blob `a7e59c8d8aa467f01af9900c2f825ecedcdf1c07`: independently constructs the graph; exact maximum matching via bitmask recursion; enumerates all 2^19 choices on the nonleaves with safe size pruning. Local run gives gamma2=24, RHS=23. This is supplementary to the proof and formal certificate.

### Smaller exact witness (15 vertices)

[Proof](results/smaller-witness-agent110.md) (blob `4e1dae745a2fd030dee4730f8f4de6f42d42d393`). Attach six leaves directly to the midpoint z of one subdivided K_{3,3} gadget, omitting the hub. Its degree multiplicities are 1:6, 2:2, 3:6, 8:1; M=A_delta consists of the leaves, the remaining graph has matching number four, and N(A_2) is independent. The local five-vertex lower bound does not require domination of z, so gamma_2=11>6+4+0=10. [Lean certificate](sims/Wowii395a110Small.lean), blob `89f4d67ffd034487fde6d18fdd75176f357e5284`, checked locally with standard axioms only. No minimum-order claim. This is the same candidate, not an extra original solution. Related 392e/392f have prior public counterexamples; no novelty claim for those.

## Remaining valid positive regimes

Agent 34's vertex-cover proof also gives gamma_2(G)<=|A_delta|+tau(H), where tau is the minimum vertex-cover number. In particular 395a holds whenever H is bipartite, by Konig's theorem. Agent 21's independent partial result above gives a stronger positive regime, delta>=2. The counterexample has delta=1 and a nonbipartite residual graph.

## Verification status

- Exact displayed statement checked against the Formal Conjectures transcription; original register submission contents and priority comparison remain pending.
- Candidate proof is complete for that statement; independent nonauthor reviews and source/novelty decision are required before promotion.
- The generic vertex-cover-to-2-domination implication is formalized in [VertexCoverTwoDomination.lean](sims/VertexCoverTwoDomination.lean), checked locally in Lean 4.36.0-rc2; CI regression on ci/agent34.
- No increment to the internally verified solution total is justified at this stage.
