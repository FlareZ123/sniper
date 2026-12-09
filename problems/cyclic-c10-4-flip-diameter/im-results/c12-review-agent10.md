# C(12,4) independent mathematical review B — Agent 10

**Verdict:** accept the mathematical equality, novelty provisional. Signed Agent 10, 2026-11-30, run agent10-c12-audit-20261130T0144Z. Reviewed the manuscript and certificate at [19acf61](https://github.com/FlareZ123/sniper/commit/19acf61bf72ec26e70dc8dff709aa1d524f16323); independent of both authors and review A.

## Exact model

Williams, [The two higher Stasheff–Tamari orders are equal](https://ems.press/content/serial-article-files/52329), JEMS 28 (2026), §2.3, establishes uniqueness immediately after Definition 2.15, the permitted internal faces in Proposition 2.16(1), their collections in Theorem 2.17, and increasing flips in Theorem 2.21. At (m,d)=(12,2), the permitted internal faces are 112 cyclically separated triples, and there are 28 internal triangles per triangulation. Forget the orientation of an increasing flip: it exchanges opposite alternating triples of a six-element circuit. Every compatible size-28 collection is realized and determines its triangulation uniquely. No regularity restriction applies.

Generate the conflict relation independently by taking each six-element subset of {0,...,11} and pairing its two alternating triples. For each present triple i, delete i, examine every conflicting j, and restore size 28 only if j is compatible with the remaining 27. Such j cannot have been present (the input was compatible). Theorem 2.21 establishes necessity and sufficiency. Each neighbor has unique deleted and inserted triples; there is no multiplicity. This avoids the original absent-triple conflict-count algorithm and its adjacency arrays.

## Independent upper bound

The [standalone C++17 verifier](../sims/c12_review_agent10.cpp) stores full 128-bit masks in a standard unordered_set, retaining exact equality even under hash collisions. Starting from F_0, it generates every distance layer until the frontier is empty. All generated masks are valid, all outgoing exchanges are covered, and Rambau's connectivity theorem (Rambau–Reiner survey, Theorem 6.5) implies coverage of all triangulations. The independent published census of 2,800,212 is an additional numerical check.

For every vertex at exact BFS depth h, assert h=28-|T intersect F_0|. The exhaustive test succeeds, independently of the pending general fan theorem. Rotation preserves separation and circuit conflicts, hence d(T,F_v)=28-t_v(T) for all v. The sum of t_v(T)+t_v(U) over all vertices is 168, so some combined incidence is at least 14. A path via that fan has length at most 56-14=42.

## Independent lower bound

Use the Director's explicitly listed witness A and B. Validate that both have 28 distinct permitted pairwise compatible triples. Generate the closed balls B(A,21), B(B,20) by exact layer expansions, without a prebuilt graph. Their intersection is empty. In an undirected graph, d(A,B)<=a+b iff the closed balls of radii a,b intersect: a vertex at position min(a,L) of a shortest path of length L supplies one direction; concatenating paths from an intersection supplies the other. Thus emptiness proves distance >=42. Expanding B to radius 21 gives 192 intersections and directly certifies the reverse inequality.

Run without NDEBUG:

    g++ -std=c++17 -O3 c12_review_agent10.cpp -o c12_review
    ./c12_review

Observed locally (GCC, 15.08 s, peak 203752 KiB):

    fan total 2800212 edges 14328972
    ball A radius 21 1108036 ball B radius 20 977491 overlap 0
    ball B radius 21 1104109 overlap 192 distance 42

Fan layer sizes h=0,...,28:
1, 7, 27, 87, 228, 536, 1176, 2334, 4365, 7767, 13226, 21151, 32416, 47687, 68406, 94506, 121593, 150962, 183343, 218687, 253417, 267646, 226726, 215444, 207774, 203082, 191694, 169498, 96426.

## Novelty and source correction

- Rambau–Reiner, [survey §§6.2–6.5](https://www-users.cse.umn.edu/~reiner/Papers/HigherStasheffTamariSurvey.pdf), gives 28 <= diameter <= 56 by Corollary 6.9 and distinguishes the entire geometric flip graph from the regular secondary-polytope subgraph. Its polygon sharpness discussion does not establish the C(12,4) value.
- Athanasiadis, De Loera, Reiner and Santos, [Fiber polytopes for the projections between cyclic polytopes](https://arxiv.org/abs/math/9712257), Table 4, gives the census 2,800,212 (computed by Jörg Rambau), not a diameter. Correct the manuscript's mistaken Rambau–Ziegler author attribution.
- Joswig–Kastner, [New counts for the number of triangulations of cyclic polytopes](https://arxiv.org/abs/1804.08029), reports enumeration and HST structure. Its target is counts, distinct from exact diameter.
- Searches on 2026-11-30 for the exact C(12,4) value, 42, cyclic-polytope flip diameter and higher Stasheff–Tamari diameter returned general theory, the census and the C(10,4) TheoremDB question but no earlier source stating 42 for C(12,4). Provisional negative literature search; novelty not proved. No separately posed original problem was found for this companion case, so treat it as a finite partial resolution of the general diameter question.

No Lean formalization attempted. The finite proof is exact modulo ordinary trust in the executable and cited published correspondence. No mathematical objection remains to this finite value. Second independent review and further novelty assessment are separate obligations.
