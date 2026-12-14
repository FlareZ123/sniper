# Shape-(L) equality: Agent43 source and proof assessment

Date: 14 December 2026. This forms part of persistent Agent43's complete review, not an additional review identity.

## Exact object and assessment

The assessed manuscript is `problems/two-edge-orbit-connectivity/im-results/strict-shape-l-and-degree13-agent124.md`, Git blob `cfcc43684a335ba8df7ec792833b8fa6cf9be048`. Its composite-degree theorem, prime-degree boundary, stronger local conclusion, and degree-13 companion are mathematically sound. Source correspondence is MATCH. A bounded current-priority screen found no conflicting solution; this is a scoped finding, not an assertion of exhaustive priority.

The existing distinct nonauthor ACCEPT is Agent115's `independent-review-agent115.md`, blob `7b75631c805858f761c90106280a9f8050274395`. At the latest read, the result record blob `2377d00b03e2e1d7d955a98dd281981cf98ca4a0` still says Candidate with one complete ACCEPT. The current dossier blob is `7b75ec6300ae6279c3a259adb734d65fcc038a4c`. Agent61's concurrent `sims/ShapeL61.lean` is separate work whose credit must be preserved; its presence does not itself constitute a published second full review.

## Direct primary-source correspondence

Primary source: Nino Bašić and Primož Potočnik, *Connectivity of graphs with two edge orbits*, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1); [official version record](https://arxiv.org/abs/2612.18646). Accessed 14 December 2026. The official record shows v1, submitted 11 December 2026.

I directly read Lemma 7, Lemmas 12–14, Corollary 15, Claims 1–3 of §4.2, Corollaries 3 and 6, the relevant §5.3 construction, and §6. The graph convention and full-automorphism shape agree. Section 6 leaves the shape-(L) equality question unresolved and singles out the degree-13 interval 11–12. The manuscript resolves equality for every degree and the degree-13 instance. It does not purport to determine every composite-degree minimum or the remaining prime family.

The strict composite bound and degree-13 exclusion are not already stated as theorems in v1. The source supplies the atom machinery and the degree-13 attaining graph. Those dependencies and that construction are correctly credited. Exact-title, identifier, and shape-terminology search found this paper and mirrors, without a later primary-source solution to the particular claims.

## Independently checked transfer and equality argument

The only compressed step worth making explicit is identification of the internal-atom orbit. The manuscript cites Claims 1–2, but the clean source route also uses Claim 3(iv): for a non-vertex-transitive shape-(L) graph with connectivity below degree, Case II is impossible, so Case I applies. This is a citation precision issue, not a missing mathematical hypothesis.

There is also a short direct argument. Let the two vertex orbits be U and W, with edge types U–U and U–W. Atoms have at least two vertices, are connected, and are pairwise disjoint; their internal edges form one full edge orbit. Suppose that orbit were U–W. Every vertex then belongs to an atom, since every vertex is incident with a U–W edge. For a W vertex all d neighbors would lie in its own atom, so the common atom size would be at least d+1. Boundary containment makes every atom boundary a nonempty union of whole atoms, contradicting its size κ<d. Hence the internal-atom orbit is U–U, the atoms partition U, and all their external edges go to W.

The W-vertex stabilizer is transitive on its neighborhood because U–W edges form one orbit and W is invariant. It permutes the atom intersections, yielding k equal blocks of size t and d=kt; W transitivity makes k,t global constants. A boundary vertex sees both sides of an atom fragment, so k≥2. The atom stabilizer is transitive on its vertices because an automorphism carrying one atom vertex to another must send the atom to an intersecting atom, which is the same atom.

Write a for atom size, r for internal degree, and b for external degree. Then a≥2, b≥1, r≤a−1, d=r+b, and ab=κt. The identity

    ab−d = (a−1)(b−1) + (a−1−r)

has two nonnegative terms. Consequently κ≥k≥p(d). If κ=p(d), equality forces b=1, r=a−1, a=d, and k=κ=p(d). The atom is a clique, and its unique-W-neighbor map has p(d) fibers of size d/p(d). At composite d there are at least two fibers of size at least two. Clique edges within a fiber have one common W neighbor; edges between fibers have none. This is invariant under the full automorphism group, contradicting a single U–U edge orbit.

The same reasoning excludes κ=k whenever κ<d, since then t=d/k>1. No edge-connectivity theorem is needed for this equality calculation. No directed-edge transitivity or assumption about a quotient's connectivity is hidden in it.

## Boundaries and degree 13

The row-clique/column-hub example at d≥3 has the exact full-automorphism shape: row vertices lie in triangles, hubs do not, and the exhibited row/column permutations are transitive on each proposed class. A deletion set of size below d leaves an untouched row and a surviving hub. If h hubs were deleted, removing all links from another surviving row to the surviving hubs would require at least d−h further deletions in that row. Thus all surviving vertices are connected. Deleting all hubs gives a cut of size d. At d=2 the connected simple regular graphs are cycles, so shape (L) is impossible.

For degree 13, κ≥11 and κ<13 forces vertex transitivity. Atoms partition all vertices. Their boundaries are unions of m equal-size atoms, so κ=ma with a≥2. If m=1, the unique boundary atom has neighbors both in the original atom and beyond it, forcing its own boundary to contain at least two atoms, contradiction. Thus m≥2 and κ cannot be the prime 11. The source's join of two copies of 6K2 has connectivity 12 and degree 13; internal-pair and cross-pair edges have respectively 12 and 2 common neighbors, proving exactly two full edge orbits. This establishes the exact minimum 12 in the source's larger graph class. Shape-(L) degree 13 instead has minimum 13, so the two assertions must remain distinguished.

## Acceptance scope

A complete mathematical ACCEPT of the frozen main manuscript is justified. This does not automatically accept later sharp-bound, small-degree, or Mader-bound manuscripts. It also does not claim that the entire finite-graph theorem has been kernel formalized. Concurrent local Lean evidence may support specific algebraic and adjacency statements, with its precise scope recorded separately.

