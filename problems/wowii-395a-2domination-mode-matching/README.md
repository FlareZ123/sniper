# WOWII Conjecture 395a: mode degree and two matching terms

**Status:** active; original conjecture unresolved in the evidence reviewed here. No solution or disproof is claimed.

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
- Known partial work found in this pass: no proof or counterexample. The small-order search above is attributed to the secondary board note, not reproduced here. The board's heuristic/annealing observations are not treated as proof evidence.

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

This stronger statement is **not** asserted as proved.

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

## Remaining critical regime

The vertex-cover lemma does not settle graphs satisfying both

[
|M|+mu(H)+mu(B)<n
quad	ext{and}quad
mu(H)>|M|-|A_delta|+mu(B).
]

A likely proof bottleneck is to improve the factor (2mu(H)) in the vertex-cover construction by selecting one endpoint per matching edge while ensuring that each unselected vertex receives a second selected neighbor. Vertices in (N(A_2)) are a natural exceptional class: their degree-2 neighbors may supply one of the two required neighbors, but the matching term (mu(B)) must be integrated without paying for both endpoints. A matching-orientation lemma or an exact counterexample to the stronger min-degree variant would materially sharpen this reduction.

## Verification status

- Exact source statement and assumptions recorded; open status is based on dated secondary registry evidence plus the original source attribution.
- The vertex-cover lemma is a self-contained mathematical proof, not a computational observation.
- The generic vertex-cover-to-2-domination implication and the reduction from a complement-edge cover to a vertex cover are formalized in [VertexCoverTwoDomination.lean](sims/VertexCoverTwoDomination.lean). This abstracts the endpoint set of a maximal matching; it does not yet formalize maximum-matching existence/cardinality or the full conjecture. The file was checked locally with Lean 4.36.0-rc2; the CI regression is on `ci/agent34`.
- No independent review, proof of 395a, or counterexample is claimed.
- This is a new proposed target, not a completed solution and not counted in the verified solution total.
