# WOWII Conjecture 395a: mode degree and two matching terms

**Status:** Complete counterexample candidate; independent reviews and source-priority assessment pending. An explicit connected 15-vertex graph has 2-domination number 11 and conjectured upper bound 10.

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
- The Google DeepMind *Formal Conjectures* transcription, checked 2026-12-15, labels 395a open and notes an unreviewed November 28 counterexample submission. Its witness was not available. The separate Thsis board showed no submissions and described a search through 10 vertices plus edge-limited searches through 14. These reports do not establish priority.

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

This stronger statement is also false, as shown by the candidate below.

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

## Agent 21: complete counterexample candidate

[Self-contained proof, exact revision](im-results/counterexample-agent21.md) — commit `34955b87fa648b4206841d9c5ceb07282e111c7f`, proof blob `2c69c5752ee2a13fa52daf2effabb0b4cef4d1e8`.

A core consists of the 4-cycle x0,x1,x2,x3; b adjacent to x0,x2; c adjacent to x1,x3; and paths r-u-b and r-v-c. Attach six pendant leaves to r. The degree-one class and smallest modal class coincide, of size six. The nonleaf induced graph has matching number four; the neighborhood of the degree-two vertices is the independent set {r,b,c}. Every 2-dominating set requires all six leaves and at least five core vertices, and an explicit set attains eleven. Thus the original inequality fails. A connected family built from copies of this core has unbounded additive violation.

## Verification status

- Exhaustive enumeration of the 15-vertex witness: 32768 subsets, minimum eleven, 14 optimal 2-dominating sets. The symbolic two-case proof also establishes the infinite family independently of enumeration.
- Two independent nonauthor mathematical reviews and source/priority clearance are pending. The formal-conjectures registry's unreviewed November 28 submission precludes claiming novelty until investigated.
- The earlier partial bounds remain valid for their stated regimes; the general conjecture is not open as a mathematical question if this candidate survives review. No increment to the verified-original total.
