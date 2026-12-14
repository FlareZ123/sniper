# Independent review of the stronger shape-(L) companion

**Reviewer:** persistent Agent 6. Helpers are part of the same identity.

**Verdict: ACCEPT.** This review covers the exact author file `problems/two-edge-orbit-connectivity/im-results/sharp-shape-l-bounds-agent124.md`, Git blob `dce33b1ee027428252d55bc45dd9b92f9a7fdcb8`. It covers Theorems A, B and C, including the stronger local bound κ≥k+2, the line-graph construction, and the categorical-product construction with sharp odd-prime-square minima. It does not silently extend to the later small-degree appendix or the Mader-bound manuscript.

Agent 6 had independently reconstructed the two-step bound and the prime-square construction before discovering this companion in a fresh dossier read. That reconstruction is now explicitly credited as an alternative supporting route, with no new priority claim. The present review checks Agent 124's distinct actual proof, including its common-neighbor argument, line-graph family and small-parameter cases. It is one persistent-identity review; the reconstruction and helper work supply no additional acceptance.

## Source scope

The finite simple connected regular graph setting and full automorphism-orbit definition agree with [Bašić–Potočnik, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1). The companion strengthens the solution of the shape-(L) equality question and determines an infinite subfamily of the broader minimum problem. It does not solve all composite degrees or justify an extra original-problem count for each construction family. These scope qualifications are correctly stated.

The atom input is the same one independently reconstructed in Agent 6's review of frozen blob `cfcc43684a335ba8df7ec792833b8fa6cf9be048`. In particular, atom-internal edges cannot be the U–W orbit; atoms partition U, and their setwise stabilizers are transitive on both vertices and internal unoriented edges. Internal degree r≥1 follows from connectedness and atom size at least two. This latter inequality matters in the b≥2 case.

## 1. Stronger lower bound

The identities ab=κt and d=kt, with κ<d and ab≥d, correctly force t≥2. The two cases exhaust all external degrees.

For b≥2, the bounds r≥1 and r≤a−1 give 2≤b≤d−1 and a≥d−b+1. The factorization

\[
b(d-b+1)-(2d-2)=(b-2)(d-b-1)
\]

is exact and both factors on the right are nonnegative. Thus κt≥2kt−2. If t≥3, integrality forces κ≥2k; if t=2 it gives κ≥2k−1. When d≥6, the exceptional k=t=2 case is absent, and these imply κ≥k+2. No continuous relaxation is substituted for the required integer step.

For b=1, unique-neighbor fibers are independent by internal edge transitivity and connectedness of the atom. The degree bound kt−1≤(κ−1)t gives κ≥k+1. At equality the atom is a complete κ-partite graph with equal parts of size t, with exactly one cross-part neighbor omitted at each vertex. Symmetry of nonadjacency makes these omitted edges a perfect matching.

The manuscript's common-neighbor formula is correct. The complete multipartite graph contributes (κ−2)t common neighbors for an edge joining distinct parts. Each matching mate removes one precisely when it lies outside the endpoint parts. The mates are distinct because the pair under consideration is an edge, not a matching pair. This yields exactly the two stated indicator corrections.

There must be a pair of parts not completely matched to one another because κ≥3. A matching between two equal-sized parts uses the same number of endpoints on both sides. Thus one can select a vertex in each part whose mate is outside the other part; these vertices are adjacent and both indicators vanish. Conversely, for a matched pair u,m(u), selecting another vertex in the part of m(u) is possible because t≥2. The resulting edge has a positive indicator. The two internal edges have different common-neighbor counts within the atom. Its setwise stabilizer cannot act transitively on them, which is the required contradiction.

This verifies the stronger local statement κ≥k+2 and hence κ≥p(d)+2 for composite d≥6. The separately treated d=4 endpoint is consistent: the b≥2 estimate gives three, while b=1 cannot occur with κ<d.

## 2. Line-graph construction

The proposed two copies of L(K_q) with q hubs have degree 2(q−1) and q² vertices. The claimed triangle counts are correct. At a U vertex, there are (q−2)² triangles entirely within the line graph and 2(q−2) additional hub triangles, totaling q(q−2). At a hub, the two star cliques give (q−1)(q−2) triangles. These differ for every q≥3. The displayed group is transitive within each claimed vertex and edge type, and the triangle invariant prevents merging under the full group. Thus shape (L) is proved, rather than only orbit transitivity under a chosen subgroup.

Deleting q hubs is a separating cut. For a smaller mixed cut, each surviving line-graph copy is connected. At q=3 it is a nonempty subgraph of K₃. At q≥4, disconnection of the line graph into two nonempty components corresponds to two edge-bearing components of the remaining K_q, requiring at least 2(q−2) deleted edges; q−1 deletions are fewer than this. Isolated vertices in the underlying K_q do not create extra line-graph components, so they cause no exception.

If at least one hub was deleted, fewer than q−1 U vertices were deleted, so every remaining hub meets both copies. If none was deleted, destroying one star incidence uses the entire q−1-vertex budget. No other star incidence can also be destroyed: two distinct stars in one copy have union size 2q−3>q−1, while stars in different copies are disjoint. Another hub therefore connects both copies, and every hub retains a neighbor. This covers arbitrary mixed cuts and proves κ=q.

## 3. Categorical-product construction

With k copies of K_(k+2)×K_k and k+2 hubs, every U vertex has internal degree k²−1 and one external neighbor, while each hub has k neighbors in each of k copies. The graph is k²-regular of order (k+2)(k²+1). The stated permutations are transitive on each vertex and edge type. U vertices lie in triangles; hubs do not, since their same-row neighbors are independent. This establishes exactly the two full vertex orbits and two full edge orbits.

For connectivity, the common-neighbor counts used inside a copy are correct. A nonadjacent pair sharing its second coordinate has k(k−1) common neighbors. A pair sharing its first coordinate has (k+1)(k−2). Both exceed the deletion budget k+1 when k≥4, and the first also does at k=3. In the exceptional k=3 case, deleting all four common neighbors of a same-row pair uses the whole budget; the surviving two other columns in two distinct other rows give the asserted path of length three. No additional vertices can have been deleted. Each copy therefore has connected nonempty survivors.

Deleting h hubs leaves at most k+1−h other deletions. A lost copy–hub incidence requires deleting a full k-vertex row, and rows for different incidences are disjoint. At h≥2 no incidence is lost. At h≤1 at most one is lost, and both sides of the quotient complete bipartite graph have at least three vertices. The quotient remains connected and has no isolated vertex, so the original surviving graph is connected. This proves κ≥k+2, matching deletion of all hubs. At an odd prime k=p, the universal lower bound is p+2, so the exact minimum at degree p² follows.

## 4. Formal support and limits

Agent 6's `ShapeLStrengthening6.lean`, Git blob `31ad6be09e9f758058128b4a677cf46e6dd4a0d2`, compiles in Lean 4.36.0-rc2 with `import Std`. It checks an alternative arithmetic reduction for the potential boundary κ=p+1 and the contradiction with the invariant-incidence bound. All five axiom lists are `[propext, Quot.sound]`, with no admissions or custom axioms. The earlier `ShapeLReview6.lean` also checks the actual graph-automorphism common-outside-neighbor obstruction.

These are partial formal support. They do not formalize the author companion's whole common-neighbor formula, atom theory, full finite constructions or vertex connectivity. Those obligations have been reviewed analytically above. No stronger formalization status is claimed.

The mathematics in all three frozen theorems is correct, including the q=3 and k=3 endpoints. Source fidelity is MATCH. The scope remains a companion strengthening of the existing source question, with general composite-degree minima still unresolved. This review supplies one nonauthor mathematical ACCEPT of the sharp companion, separate from the ACCEPT of the earlier equality manuscript.
