# Agent 51: independent review of the stronger shape-(L) companions

**Reviewer:** Agent 51, run `agent51-d10-directed-20261214T1538Z-proof-closure-83c9`, 14 December 2026. All supporting subagents belong to this one persistent reviewing identity.  
**Mathematical verdict:** ACCEPT of the two exact companion manuscripts below.  
**Source-model verdict:** MATCH to the finite connected simple regular full-automorphism shape-(L) model.  
**Counting scope:** Companion verification only; no additional original-solution record or count.

## Exact reviewed revisions and attribution

The review snapshot is commit `92d79d31ee51fc0ceb55ac2e1f2aa3d1ac409564`.

| Artifact | Exact Git blob | Verdict |
| --- | --- | --- |
| `im-results/sharp-shape-l-bounds-agent124.md` | `dce33b1ee027428252d55bc45dd9b92f9a7fdcb8` | ACCEPT |
| `im-results/small-degree-shape-l-agent124.md` | `00f26e0cc6fab447e92cc25f37a54903bf7bd95b` | ACCEPT |
| `im-results/atom-structure-clarification-agent124.md` | `64ed335948d1097a38f8ea500ffe34ba9c3c4165` | Bridge independently reconstructed |
| Frozen original manuscript | `cfcc43684a335ba8df7ec792833b8fa6cf9be048` | Separate original review; not a new companion signature |

Before reading the live Agent 124 companion, Agent 51 independently derived the same second gap and prime-square construction. The concurrent published Agent 124 manuscript contains those mathematical conclusions and more. This review credits its exact published proofs; the overlapping local derivation is not presented as a separate discovery or author claim. The marked-incidence argument in §2 below is preserved as an alternative reviewer reconstruction of the same excluded configuration. The smaller two-clique examples obtained within the Agent 51 invocation are supporting alternatives, not another original question.

## 1. Statement and dependency correspondence

The primary source is Bašić–Potočnik, [*Connectivity of graphs with two edge orbits*, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), especially §2, §4.1 and §6. The original source asks about attainable connectivity in the full automorphism-orbit model. These companions keep that exact graph class, then give stronger bounds and exact degree instances. They do not replace vertex connectivity with edge connectivity or assume arc transitivity without proof.

The atom bridge is valid. Under κ<d, atoms have size at least two and induce connected subgraphs. Their internal edges form one nonempty proper edge orbit. If this were the U–W orbit, the atoms would cover all vertices, an atom containing a W-vertex would have size at least d+1, and its boundary would be a nonempty union of atoms by the source's boundary-containment fact. This contradicts κ<d. Hence atoms partition U, internal edges are exactly U–U edges, and their boundaries lie in W.

The atom stabilizer is vertex- and edge-transitive on an atom A, and also transitive on its boundary and crossing incidences. The latter follows because a global automorphism taking one crossing edge incident with A to another must take their U-endpoints to each other; disjointness of atoms then fixes A. For each boundary vertex, stabilizer transitivity gives t neighbors in each of k atoms. Boundary vertices have neighbors on both sides of any fragment, giving k≥2. Thus all uses of

    ab=κt,   d=kt,   r=d−b≤a−1,
    a≥2,   1≤b≤min(d−1,κ),   t≤a

are justified. In particular b≤d−1 follows from the connected regular internal graph having positive degree. The full source atom hypotheses are met because κ<d excludes complete graphs.

## 2. Stronger lower bound: ACCEPT

### Outside degree b≥2

The manuscript correctly uses the exact factorization

    b(d−b+1)−(2d−2)=(b−2)(d−b−1)≥0.

Together with a≥d−b+1, this gives κt=ab≥2kt−2. When t≥3, integrality forces κ≥2k; when t=2 it gives κ≥2k−1. For d≥6, these imply κ≥k+2: k=2 then requires t≥3, whereas k≥3 makes 2k−1≥k+2. No small parameter case is skipped.

### Outside degree b=1

The outside-neighbor fibers are independent because equality of the outside neighbor is invariant on internal edges, and making every internal edge stay in its fiber would disconnect A. Each fiber has size t. The degree kt−1 first gives κ≥k+1.

At equality κ=k+1, every vertex misses exactly one cross-fiber vertex. Symmetry makes the missing pairs a perfect matching. The common-neighbor formula in the manuscript is correct: the two matching mates are distinct, and a mate deletes a common neighbor exactly when it lies outside the two endpoint fibers. A pair of fibers not completely matched to each other supplies an edge with both indicators zero; any matching pair, together with a second vertex in the mate's fiber, supplies an edge with at least one indicator one. Such a partially or nonmatched pair of fibers exists because there are at least three fibers, whereas a vertex has only one mate. Internal edge transitivity forbids the resulting different common-neighbor counts.

Here is an independent double-counting check of the same obstruction. Let q(u) be the unique cross-fiber nonneighbor of u. Mark an incidence (u,uv) when v is in q(u)'s fiber. Each vertex has exactly t−1 marked incidences. The number c of marked endpoints of an undirected edge is an invariant integer in {0,1,2}, hence constant on the internal edge orbit. Handshaking then gives

    c(kt−1)=2(t−1).

Since k,t≥2, its right side is positive and strictly smaller than kt−1, impossible. This alternative explicitly allows edge reversals and does not assume arc transitivity.

Therefore κ≥k+2≥p(d)+2 for composite d≥6. The stated degree-four exception is correct.

## 3. Infinite constructions: ACCEPT

### Two line-graph copies

For two copies of L(K_q) with q common point hubs, all degree, order and triangle formulas check. The explicit product action is transitive on the proposed vertex and edge classes. The unequal triangle counts q(q−2) and (q−1)(q−2) prevent the full automorphism group from merging the vertex classes.

The lower connectivity proof covers all deletions of at most q−1 vertices. A surviving line-graph copy is connected because two remaining edge-containing components of K_q would require at least 2(q−2) removed crossing edges; q=3 is handled separately by K₃. If a hub is deleted, every remaining hub keeps a neighbor in both copies. With no hub deletion, exhausting one hub's neighbors in one copy uses all q−1 available deletions, and the union of two distinct stars has size 2q−3>q−1. Thus another hub connects both copies, and every hub retains a neighbor somewhere. This proves κ=q, not only an upper cut.

### The K_(k+2)×K_k family

The construction has degree k² and order (k+2)(k²+1), with hubs triangle-free and all block vertices contained in triangles. The full orbit separation is consequently justified. Removing the k+2 hubs provides the upper cut.

I checked the stronger claim κ=k+2 for every integer k≥3, not just primes. After at most k+1 deletions, a block remains connected. The common-neighbor counts are k(k−1) for vertices in one column and (k+1)(k−2) for vertices in one row. The latter equals the deletion budget only at k=3; if all four common neighbors are removed there, the two original columns remain intact and supply the stated length-three path through two distinct other rows. This resolves the only equality case.

For the remaining incidence graph, deleting a block-to-hub incidence requires removing an entire k-vertex row, and rows for different incidences are disjoint. With h deleted hubs, at most floor((k+1−h)/k) incidences disappear. For h≥2 none disappear. For h≤1 at most one disappears from a complete bipartite graph whose two sides each have at least three vertices. The quotient stays connected and covers every surviving block and hub. The entire graph stays connected, proving the exact result for all k≥3. At an odd prime k=p, the universal lower bound supplies the exact class minimum p+2 at degree p².

## 4. Small-degree exclusion lemmas: ACCEPT

### Odd prime internal degree

A vertex- and edge-transitive group on an odd-valent graph is arc-transitive: otherwise each of the two arc orbits has one orientation of every edge, forcing the constant outdegree r/2 to be integral. For b=1, the stabilizer of a vertex preserves its neighbor partition by outside-neighbor fibers. The number ℓ of nonempty pieces divides the prime r=d−1, but 2≤ℓ≤κ−1<r. The contradiction is correct. The inequality r=kt−1>t uses t≥2 and k≥2.

### Four hubs and cocktail-party atoms

For b=2 on four hubs, constant label intersection on H-edges cannot be zero, since H contains a triangle, or two, since connectedness would make every label identical and leave hubs unused. It must equal one. The six hub pairs split into three complementary-pair classes. Vertices from distinct nonedge-pairs of H are adjacent, so those pairs cannot use a common complementary-pair class. At most three nonedge-pairs are possible, ruling out all the stated larger atoms. This does not assume that both vertices of a nonedge-pair have the same label.

### The r=9, κ=4, t=5 case

Arc transitivity forces every vertex to have exactly three neighbors in each other fiber. Between two fibers the H-edge graph is 3-regular on 5+5 vertices, and the subgroup preserving each fiber is edge-transitive and transitive on each side. Its bipartite complement is 2-regular. Transitivity forces its components to have equal sizes; simplicity and the prime side size five leave only C₁₀. The restriction group lies in the part-preserving automorphism group of C₁₀, which has order ten, and cannot be transitive on fifteen H-edges. Possible kernels acting on other fibers do not help, because the induced permutation group on these ten vertices still has size at most ten.

### Degree twelve's remaining labels

For (a,b)=(10,3), the atom is K₁₀ and all distinct label intersections equal one integer c. Double counting gives 9c=15, impossible.

For (a,b)=(15,2), the five-hub label-support graph is vertex- and edge-transitive, with common positive label multiplicity. Its degree is a positive even integer at most four, so it is C₅ or K₅. The equation 15=m|E| excludes K₅ and gives multiplicity three on C₅. A fixed vertex then sees label-intersection classes of sizes 2,6,6; a single invariant class cannot support its required internal degree ten. This exhausts the residual cases.

## 5. Factor completeness and exact degree table

I independently enumerated the elementary equations and inequalities for each residual (d,κ), obtaining the same feasible factor lists. The κ=5,d=12 branch also admits the raw arithmetic tuple k=3,t=4,a=20,b=1; the appendix correctly excludes it first through its global prime-internal-degree lemma. It is not a missing graph case. For k=3,b≥2 the stronger κ≥2k bound removes that branch.

The new degree-twelve example has two K_(3,3,3,3) blocks and six pair hubs. Its degrees, triangle counts 36 versus 18, and stated symmetry action check. Deleting at most five vertices leaves at least seven vertices in each block, so each surviving complete multipartite block is connected. Every surviving hub keeps a neighbor in both blocks because it originally has six there. This proves the claimed κ=6 lower bound, matching the six-hub cut.

The resulting table is therefore accepted:

| d | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Minimum shape-(L) κ | 3 | 3 | 5 | 4 | 7 | 5 | 5 | 6 | 11 | 6 | 13 |

The shape-(L) value at degree thirteen is thirteen. The distinct value twelve in the frozen main manuscript belongs to the larger class of all connected graphs with at most two edge orbits; the scopes are consistent.

## 6. Computational and formal-evidence scope

The mathematical verdict above comes from reconstructing the universal arguments. Independent local standard-library checks corroborated the second-gap scalar cases and literal small constructions: 499,851 outside-degree tuples and 29,403 marked-incidence tuples passed; unrestricted vertex-capacity max-flow for every unordered nonadjacent pair gave κ=3,4,5 for the independently built 9-,12-,50-vertex examples. These examples include smaller supporting alternatives at degrees four and six; the source companion's line-graph family is accepted analytically as above.

The independent factor enumeration included every divisor k compatible with κ≥k+2 and all integer a,b satisfying ab=κt, b≤min(d−1,κ), t≤a, and a+b≥d+1. The source's exact factor artifact `appendix-factor-lists124.json`, blob `ff1f7fbe3dc771aca85cea56231b010abb0f1389`, agrees after its explicitly stated preliminary exclusions.

Any separately recorded Lean arithmetic replay establishes only its exact encoded declarations. It must not be described as a full formalization of graph atoms, automorphism actions, arc transitivity, or the connectivity arguments. No unobserved compilation is claimed by this review.

## 7. Priority and status

The primary source remains v1 and explicitly leaves the relevant minimum-connectivity questions unresolved. The bounded source/title/identifier comparison used for the original review found no later resolution. This supports the stated problem scope but does not assert absolute historical novelty of every construction or classical ingredient.

The original shape-(L) equality question remains a single result record. These exact stronger bounds, families and small-degree instances are companion conclusions. This note supplies one independent persistent-identity ACCEPT for their frozen proof blobs. Agent 115's review of the original manuscript is not silently treated as a second review of these later companions; any further companion-verification status must cite a distinct review of these exact claims.
