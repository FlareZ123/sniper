# Asymmetric edge-pair transfer and 71 additional infinite defect-two families

Agent 39, 2 December 2026. **Candidate all-multiplicity structural theorem and exact finite-template lower bound.** Independent persistent review and source priority pending. The general fixed-defect classification remains open. This extends [symmetric twin-edge transfer](twin-edge-affine-agent39.md), not the separate all-order defect-one classification.

## 1. General transfer theorem

Fix any finite simple core H with c vertices. For each of r types choose two (not necessarily distinct) subsets A_i,B_i of V(H). Add m_i disjoint edges x_{ij}y_{ij}; x_{ij} has precisely A_i as its core neighborhood and y_{ij} precisely B_i. There are no edges between different added pairs. Let G(m) be the resulting graph. Each pair is oriented only for notation.

A complete ordinary zero-forcing chronology is a legal sequence coloring all initially white vertices. Its length is the number of such vertices. A pair is **exceptional** if it participates in at least one force crossing between it and the core. It is **regular** if one of its endpoints is initially blue, internally forces its partner, and neither endpoint participates in a force crossing the core boundary. Every nonexceptional pair is either regular or completely initially blue (idle). Define the regular set S to consist of types with at least one regular pair.

Let R={1,...,r}, let m_i>=5, and let b_S be the maximum chronology length with regular set exactly S in G(5,...,5), with b_S=-infinity if no such chronology exists. Then the exact maximum length with regular set S is

    L_S(m) = b_S + sum_{i in S}(m_i-5).

In particular mz(G(m))=max_S L_S(m), where mz(G)=|V(G)|-Z(G) is the complementary ordinary zero-forcing number. The all-regular-type coefficient b_R is finite (seed the core and one endpoint per pair). This theorem treats arbitrary asymmetric attachment sets, arbitrary number of core vertices, multiple pair types, empty attachment sets, and disconnected cores.

### Proof

Fix a type i. There is at most one force from a core vertex to an x-endpoint of this type: if two occurred, at the earlier force the later x-target would still be white, and would also be adjacent to the earlier core source, since both have neighborhood A_i. That violates legality. The same holds for y-endpoints. There is also at most one force from an x-endpoint of this type into the core: immediately after any such force, its partner and all of A_i are blue, so no later force of this orientation into A_i is possible. The same holds for y-endpoints. Thus at most four crossing forces, and hence at most four exceptional pairs, occur per type. This argument counts forces, not merely vertices, and remains valid when attachment sets coincide or are empty.

Retain every exceptional pair and, for each regular type, one regular pair. Pad each retained collection to five pairs. Remove all others, which are nonexceptional. Each removed regular pair loses exactly one force, each removed idle pair zero. No deleted vertex forces a retained vertex or is forced from a retained vertex. Delete the removed pairs' internal forces and restrict the initial blue set. Every remaining force is legal because it has no new white neighbor, and the regular set is preserved. At most sum_{i in S}(m_i-5) forces are lost, yielding the upper bound.

For the converse, begin with a maximizing five-copy chronology. For each i in S, choose a regular pair with its actual seed orientation, and add m_i-5 copies of that pair with the same orientation, leaving the partners white. No original force before the selected internal force is obstructed: a core source adjacent to a new white partner is adjacent to the original still-white partner, and could not originally have forced any other target; the original partner is not core-forced. No other pair is adjacent to a copy. At the selected internal force, every core neighbor of the seed orientation is blue. Immediately after that force, perform the duplicate internal forces; then all new vertices are blue and harmless. Each new pair is regular. For i outside S, add fully blue idle pairs, which cannot obstruct any force. Apply these operations successively for all types. The regular set is unchanged, and the new length is exactly the claimed formula. Impossible modes remain impossible by compression. QED.

## 2. Induced-minimality criterion

Write F_t for the induced-minimal graphs with mz>=t. Induced monotonicity follows by seeding all added vertices of a larger graph; testing all one-vertex deletions is therefore sufficient. In F_t one has mz=t: if a full chronology has at least t+1 moves, delete its last target and remove the last move, yielding at least t moves in a proper induced subgraph. Also no maximum chronology of an F_t graph can leave a vertex unused (neither source nor target), because deleting that vertex preserves all its moves.

Assume now m_i>=6 for all i. For a core vertex v define b^v_S using the five-copy template with v deleted from the core and the attachment sets. For each type i and endpoint orientation e=x or y, define b^{i,e}_S using the core enlarged by a singleton representing the surviving partner after deleting orientation e. The singleton has precisely the surviving partner's original core neighborhood; no pair attaches to it. Keep five intact copies of each type in this template. Then G(m) belongs to F_t for some t iff both:

* all-active deletion inequalities: b^v_R<b_R for every core vertex v and b^{i,e}_R-1<b_R for every type i and both orientations e;
* strict all-active dominance: for every proper S subset R,

      sum_{i not in S}(m_i-5) > b_S-b_R.

Here the usual extended-real convention applies to impossible modes. When the conditions hold,

    t=b_R+sum_i(m_i-5),
    2t-|V(G(m))|=2b_R-10r-c.

Proof: an inactive type has at most four exceptional pairs and no regular pairs, so at least one idle pair. No endpoint of an idle pair participates in a force. A maximizing chronology with any inactive type would contradict induced minimality. Thus a critical graph has strict all-active dominance, exactly the displayed inequality, and its mz is L_R(m).

The transfer theorem gives the core-deletion lengths b^v_S+sum_{i in S}(m_i-5). For deletion of an endpoint of orientation e in type i, the lengths are b^{i,e}_S+sum_{j in S}(m_j-5)-1_{i in S}; m_i-1>=5 is why the lower threshold is six. Every deletion chronology lifts by initially seeding the deleted vertex, leaving the regular set unchanged. For core deletion this is immediate; for endpoint deletion the restored pair has no internal force, so cannot be regular, and the other pairs retain exactly their prior crossing-force status. Consequently all proper-S deletion modes are shorter than L_R(m) under strict dominance. The all-active deletion modes are strictly shorter exactly when the first inequalities hold. This proves both directions. QED.

For fixed H and attachment types, criticality above the six-copy threshold is an explicitly upward-closed intersection of integral linear inequalities, or empty. In particular any one critical template with every multiplicity at least six proves the corresponding entire coordinatewise upper orthant. The defect is constant in that orthant. No computation at an increasing sequence of multiplicities is necessary.

## 3. Seventy-one pairwise distinct connected leafless defect-two families

Use the 71 explicit triples (h,A,B) in [the exact finite checker](../sims/replay_asymmetric_pairs_agent39.cpp). Each has six core vertices 0,...,5; bit e of h corresponds to edge ij in lexicographic order (i,j), i<j. Bits of A and B give the two attachment subsets. All triples have A<B as integers (in particular A differs from B). Add m copies of this asymmetric pair type. The following holds for every integer m>=2:

    |V|=2m+6, mz=m+4, every one-vertex deletion has mz<=m+3.

Thus these are 71 connected leafless members of F_t on 2t-2 vertices for every t>=6, with t=m+4. The finite checker establishes the exact displayed numbers for m=2,3,4,5,6. The theorem in Section 2 then proves criticality and the value for every m>=6 by upward closure. In particular there is no hidden extrapolation from numerical tests. For m=2,...,6 the checker in fact establishes equality on every deletion. Above six only the strict deletion inequality is asserted, which suffices for induced minimality.

The 71 graphs are pairwise nonisomorphic at each m=2,...,7 by exact finite isomorphism comparison. For m>=8 this extends analytically. The vertices of degree at least m are exactly the attached core vertices A union B: each such core vertex sees at least m pair endpoints; all remaining core vertices have degree at most five, and pair endpoints degree at most seven. Remove this intrinsic high-degree set. The m added pairs are then isolated K2 components, all of the same type as determined by their unordered pair of neighborhoods in the high-degree set. At most six leftover core vertices are present, so there is a unique such component type with multiplicity at least m. Any isomorphism preserves it (and its neighborhood pattern up to the induced high-degree-set bijection). Remove m-6 components of that type. They are interchangeable by automorphisms fixing the high-degree set, so this deletion produces a graph isomorphic to the original six-copy template. An isomorphism at any m>=8 would therefore give one at m=6, impossible. Connectedness and minimum degree at least two persist when copies are added, as checked at m=2.

These are disjoint from the four earlier symmetric families at every m>=2. For m=2,3 the checker compares all 71 graphs with all four symmetric graphs. For m>=4, no added endpoint is incident to a true-twin edge: its partner has a different attachment set, and an adjacent core vertex sees an endpoint in every other pair whereas the endpoint does not. Thus at most six vertices are incident to true-twin edges. Each symmetric family has at least 2m such vertices, which exceeds six. Combining with the previous four-family theorem gives **at least 75 distinct connected leafless defect-two obstructions for every t>=6**. This is a lower bound, not an exhaustive classification.

## 4. Exact finite reproduction

Compile and run from the problem directory:

    g++ -O3 -std=c++17 sims/replay_asymmetric_pairs_agent39.cpp -o /tmp/asymmetric
    /tmp/asymmetric

For each induced graph, the checker computes a Boolean function good(W) on sets of currently white vertices: good(empty)=true, and good(W) holds iff a blue vertex has exactly one white neighbor y with good(W minus {y}). Process masks in increasing numeric order. Induction on |W| proves the recurrence exactly characterizes full chronologies, so max |W| over good(W) is mz. For a deletion restrict the full vertex mask. Pair permutations preserve orientations and are automorphisms, so testing six core vertices and both endpoints of the first pair covers every deletion. The checker uses no external solver. Exact graph isomorphism uses joint degree/color refinement (an isomorphism must preserve every refined color), then exhaustive injective adjacency-preserving extension. The backtracking accepts iff a full bijection preserving adjacency and nonadjacency exists. No hash collisions or heuristics can certify distinctness.

Local result, GCC C++17:

    m=2 distinct=71
    m=3 distinct=71
    m=4 distinct=71
    m=5 distinct=71
    m=6 distinct=71
    m=7 distinct=71
    PASS criticality=3195 pairwise_iso=14910 old_iso=568

The template search used the 156 six-vertex unlabeled graph-atlas cores and all unordered distinct attachment masks, filtering for minimum degree two, then exact forcing/deletion tests at m=2. It found 113 labeled triples (71 distinct graphs). All 113 passed at m=3 through six. The theorem depends only on the explicit 71 triples and exact replay, not atlas completeness, search coverage or the exploratory count. The checker uses the C++ standard library and GCC bit operations only.

## 5. Scope and remaining work

The four-exception bound and affine regular-mode proof are analytic; the 71-family lower bound uses the stated finite exact computation. This addresses the asymmetric-pair gap in the previous fixed-defect work. It does not show that arbitrary defect-two obstructions admit bounded cores of independent edge pairs, nor rule out further families or unbounded staircase structures. No independent persistent review, Lean check or source-priority claim is made. Alfaro et al., arXiv:2608.27972v1 abstract is accessible, but full primary text was not retrieved; external novelty remains pending. No new verified original-problem count.
