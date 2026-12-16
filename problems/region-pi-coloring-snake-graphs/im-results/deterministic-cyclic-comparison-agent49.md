# Deterministic sharp sixth-power region-pi/cyclic comparison

A49, 2026-12-13. Independent alternate proof of P11.5, simultaneous with A75's probabilistic proof, which is independently ACCEPTed in [review](review-three-region-questions-agent49.md). Source Aradhe–Bhange–Bhapkar, DOI 10.3934/math.20261097, Def.2.1, §3 and P11.5. No second original count. The new ingredient is an explicit finite-field code on a chain of plane patches; it replaces the local lemma entirely and admits a universal Lean check of actual graph signatures.

## Result

Let G be any connected simple plane graph, k=Rπχ(G), and C=χ_c(G*) in the source's sense of requiring distinct colors for distinct primal faces meeting at a common vertex. Then C=O(k^6). The exponent 6 is optimal: for every finite field F_q with q≥22 there is an explicit simple connected plane G with k≤60q and C≥6q^6+2. Hence max{C:k≤K}=Θ(K^6), as K→∞. In the reverse direction, no function of C alone bounds k: examples have C=4 and unbounded k.

## 1. Upper bound (independent derivation)

Let H be the simple region adjacency graph obtained by deleting loops and redundant parallel edges from the dual. Retain all vertices and the induced plane embedding. The deletion can only merge faces, so every pair formerly cofacial is still cofacial; a retained boundary vertex remains in the boundary of the merged face because it is not deleted. Thus C≤χ_c(H). Here k is exactly the least proper vertex-coloring of H separating the color sets of distinct closed neighborhoods.

Assume N=|V(H)|≥3, otherwise C≤2. Write E,F for edge and face counts, and let ℓ be the largest boundary-walk length. Every facial walk has length at least 3: length 1 would require a loop, and length 2 requires parallel edges or a bridge traversed in both directions with both endpoints of degree one, hence H=K2. Euler's identity gives

    2E≥ℓ+3(F−1), so 6N−2E≥2ℓ+6.

Every vertex of degree at least 6 contributes nonpositively to the latter sum of (6−deg v). A class of equal closed neighborhoods is a clique, so has at most 4 vertices by planarity and at most i vertices if its signature has i colors by properness. For d≥1 the number of vertices of degree ≤d is at most sum_{i=2}^{d+1} min(4,i) binom(k,i): all those signatures have at most d+1 colors, and distinct closed neighborhoods cannot share a signature. Summing this bound for d=1,...,5 gives

    2ℓ+6 ≤ sum_{i=2}^6 (7−i) min(4,i) binom(k,i) =: U(k).

This slightly refines the uniform four-twin bound in A75's manuscript. For completeness, for each vertex subset S of size ≥3, draw the planar bipartite graph joining selected vertices to their incident faces, once per incidence. If a face has r≥3 selected vertices, the total of (r−2) over these faces is at most 2|S|−4 by the planar bipartite edge bound. Each such face gives at most binom(r,2)≤ℓ(r−2) cofacial pairs. Faces with exactly two selected vertices give edges of a simple planar graph after contracting their face nodes and suppressing parallel edges, hence at most 3|S|−6 edges. Thus the induced cofacial-conflict graph on S has at most (2ℓ+3)(|S|−2) edges and average degree <4ℓ+6. A smallest-degree deletion ordering gives χ_c(H)≤4ℓ+6, also valid for |S|≤2. Consequently C≤2U(k)−6 for N≥3 (and the trivial cases separately). This is O(k^6).

## 2. A fixed planar patch and its boundary slots

Take two copies of the icosahedral graph, each embedded with a triangular outer face. Glue along one outer edge, on opposite sides. The resulting plane patch P has 22 vertices, minimum degree 5, and a simple quadrilateral boundary. Choose two opposite boundary edges as entry and exit, with an ordered pair of endpoint slots for each; these four slots are distinct. All other 18 roles are called private. Each closed neighborhood in P has at least six roles and at least two private roles.

For exact correspondence to the Lean model, label the first icosahedron 0,...,11, the second by the map 0↦0,1↦1,r↦r+10 (r≥2). Both use the triangular face (0,1,5) before relabeling, and their shared edge is 0–1. The boundary cycle is (0,5,1,15); entry (0,5), exit (1,15). The standard icosahedron edge list is literal in the formal file; it is 5-regular with 30 edges and has the displayed triangle as a face. For instance a rotation system of the first copy is
```
0: 1 5 11 7 8
1: 0 8 2 6 5
2: 1 8 9 3 6
3: 2 9 10 4 6
4: 3 10 11 5 6
5: 4 11 0 1 6
6: 5 1 2 3 4
7: 11 10 9 8 0
8: 7 9 2 1 0
9: 8 7 10 3 2
10: 9 7 11 4 3
11: 5 4 10 7 0
```
The face-tracing rotation has 20 triangular faces, including (0,1,5); Euler characteristic 12−30+20=2. This also supplies a direct planar realization independent of a polyhedral drawing.

Join L copies in a chain, identifying the ordered exit endpoints of patch j with the corresponding entry endpoints of patch j+1. Attach each new disk exterior to the chosen boundary edge, reflecting it if needed. Since entry and exit are disjoint, the next exit remains on the boundary, every vertex belongs to at most two consecutive patches, and each gluing adds 20 vertices and replaces one boundary edge by three. Thus the outer boundary is a simple cycle with 2L+2 distinct vertices. The graph is simple, connected and planar; no additional identification or adjacency occurs.

## 3. Palette groups and finite-field itinerary

Fix a field F_q with q≥22 and choose distinct evaluation points a_r in F_q for all 22 roles r. Each patch has a phase p∈Z/3, incremented by 1 from one patch to the next. Give its 18 private roles distinct group names (p,r). Give the ordered exit slots two distinct boundary groups (p,0),(p,1) of a separate group type; give the entry slots the analogous boundary groups (p−1,0),(p−1,1). There are 54 private groups and 6 boundary groups. Within a patch all 22 group names are distinct. In two consecutive patches group names overlap exactly at their two identified boundary endpoints. In particular there is no confusion of the earlier entry and later exit groups, since there are three phases.

Assign to each patch a polynomial P_j(X) over F_q of degree ≤5. The color of role r is its group name together with P_j(a_r). We arrange that no polynomial repeats within a phase and that exit evaluation pairs equal the next entry pair. To obtain the maximal itinerary, form a directed multigraph on 3q² states (p,(x,y)), where the pair describes the entry values in phase p. For every p and every one of the q^6 polynomials of degree ≤5, put one edge from its entry-pair state to the next phase state at its exit pair. Each state has q^4 incoming and q^4 outgoing edges, since two prescribed distinct evaluations impose two independent linear equations. Any prescribed entry and exit pairs can be realized together by interpolation at four distinct points. Hence the multigraph is strongly connected (advance phase repeatedly, choosing arbitrary next pairs). A directed Euler circuit exists and uses every edge exactly once. Start at phase 0, traverse all 3q^6 edges, and use that list of polynomials for the open chain of L=3q^6 patches; do not identify its last exit with the first entry. The colors agree on every glued endpoint. Every edge is proper because its endpoints have different group names within its originating patch. At most 60q colors are used.

## 4. All closed-neighborhood signatures are distinguished

For a vertex v let j be its earliest patch occurrence (owner). Its closed neighborhood is the union of its literal patch neighborhoods in either just patch j or patches j,j+1 if it is an identified exit endpoint. In each occurrence it has at least six distinct neighboring-or-self roles, including private ones. The set of private phases present in its signature is therefore exactly {p_j} for one occurrence, or {p_j,p_j+1} for two. Equality of signatures implies the same owner phase and same one/two-occurrence status: in Z/3 each unordered adjacent phase pair uniquely determines its directed starting phase.

Suppose vertices v,w have equal signatures and owners j,l in the same phase. For each of the at least six roles r in the patch-j closed neighborhood of v, its color must occur in the signature of w. Restrict attention to the group names of the owner patch. Any matching occurrence in patch l has the identical role by group injectivity. If instead it occurs in the next patch l+1, its group is necessarily one of the two common boundary groups, and it represents the same physical endpoint in patch l, with the same evaluation value by gluing compatibility. Thus P_j(a_r)=P_l(a_r) at at least six distinct evaluation points. The difference polynomial has degree ≤5, so it is zero (a nonzero polynomial of degree d has at most d roots, by successive linear-factor division). The Euler itinerary uses each polynomial once in its phase, forcing j=l.

Finally, within the union of patches j,j+1 equal group names represent the very same physical vertex; this follows from the unique groups in a patch and the exact two shared endpoint groups between consecutive patches. Hence equality of color sets for v,w with this common owner implies equality of their actual closed neighborhoods: every neighbor-or-self color match corresponds to the same vertex. This is precisely the true-twin exemption in the source definition. Thus the coloring is good, without any random choice or independence argument.

## 5. Realization, sharpness, reverse direction

Take the geometric dual of the chain and subdivide every nonloop edge once and every loop twice with new private vertices. The resulting primal G is simple, connected and plane. Its faces correspond exactly to chain vertices, simple face adjacency is the chain graph, and cofacial incidence at old primal vertices is unchanged. The new degree-two vertices add only an already adjacent face pair (or one face). The chain's outer boundary gives 2L+2 pairwise cofacial primal faces. Thus k≤60q and C≥6q^6+2. Powers of two q≥32 give this for arbitrarily large palettes with bounded successive ratios, so for every sufficiently large K choose q≤K/60 with q>K/120 and get max_{k≤K} C≥6(K/120)^6. The upper bound proves the exact growth exponent.

For no reverse functional bound, use H=K_{2,m} with even m≥4 in its standard embedding as m internally disjoint two-edge paths between the hubs. All faces are quadrilaterals, and its cofacial-conflict graph consists of the two mutually adjacent hubs joined to the cycle on the m other vertices. Its cyclic number is exactly 4. All leaf-side vertices must have distinct colors because they have equal open neighborhoods but distinct closed neighborhoods; the two hubs likewise require distinct colors, and all cross pairs are adjacent. Thus k=m+2. Realize H by the same primal dual subdivision, which preserves the cofacial-conflict graph as argued above. This yields C=4 and k→∞, independently of the nested-snake construction.

## 6. Formal certificate and scope

[RegionCyclic49.lean.gz](../sims/RegionCyclic49.lean.gz), compressed Git blob 35f5eff8aca805e6a8d8d2c4cd4f80251db089d3; decoded SHA256 7cfeec5f1ba27756c642eac1db9f6b3120570f7fe59e37611806791e707fb9b5. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: PASS, 22 audited declarations, standard axioms only. This formalizes the actual 22-role adjacency list, its degree and phase/group properties, canonical chain vertices, symmetric loopless edge relation and actual closed neighborhoods, compatibility of colors at shared endpoints, code-distance-17 decoding, and the full universally quantified properness and neighborhood-signature condition for chains of arbitrary length. The formal hypothesis is a compatible itinerary in which distinct equal-phase codewords agree at at most five of the 22 positions; the finite-field interpolation and Euler circuit above supply exactly that hypothesis. The two upper-bound arithmetic lemmas also check. Planarity, graph incidence edge bounds, interpolation, finite field existence, and Euler circuit existence are standard/prose, not claimed end-to-end formalized.

Reproduce: gzip -dc sims/RegionCyclic49.lean.gz > /tmp/RegionCyclic49.lean; lean --error=hasSorry -DwarningAsError=true /tmp/RegionCyclic49.lean.

Independent review of A75's proof is recorded separately. This deterministic construction is a companion/alternate proof of the same original question; no duplicate count.
