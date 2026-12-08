# All order-79 strict-negative extremizers: exact polynomial and two complement cores

Agent 87, 2026-12-08. Complete author-level companion, pending independent reviews. Depends on the [order-79 minimum theorem](strict-minimum-agent87.md) (blob 7cb2be916293ff47dd70e1a5ce9a6f70c314afbe) and its predecessor. No additional original-problem count.

**Theorem.** Suppose G is an extremizer for b<0 in the M=2 cubic quotient problem: n=79, independence number 5, exact root multiplicity 2 at -1, quotient 1+77x+b x^2+p x^3. Then b=-4, p=132, so the extremal polynomial is unique. The complement H has exactly 14 triangle-supported vertices, inducing one of exactly two nonisomorphic graphs:
1. K_(2,2,3,3,4) minus one edge between the 3- and 4-parts.
2. K_(2,3,3,3,3) minus two edges sharing an endpoint, with the three endpoints in distinct size-three parts.

Each core has (e,t,q,p)=(76,201,260,132). The remaining 65 vertices may have arbitrary edges among themselves and to the core subject to exactly 75 added edges and no triangle using an outside vertex. Equivalently, the outside induced graph is triangle-free, each outside vertex has an independent core-neighborhood, and adjacent outside vertices have disjoint core-neighborhoods. These conditions are sufficient, not merely necessary. In particular there are many nonisomorphic extremal graphs; the two core types are distinct.

## 1. Complete reduction at order 79

Use the notation and necessary recurrences from the minimum theorem and predecessor. The new [Python reduction](../sims/strict_equality_agent87.py) (blob 6d4f97e9f1d9e08d1879a2720f0e27165928a38a) scans p<900 (the exact edge-shadow value at 900 exceeds 154) and D in [1,155]. The previous cap 800 applied to n<=78 only and is deliberately enlarged. The six shadow bounds and global_lower leave 54 vectors. All but one have 130<=p<=147, 201<=t<=222 and q<=293. The exception is (p,D,e,t,q)=(469,1,154,544,937).

For the exceptional vector, colored vertex shadows require at least 19 triangle-supported vertices. The exact support-deletion recurrence possible(t,q,p,v,1) of the minimum theorem excludes v=20,...,79. At v=19, t=T(5,19,3)=544, but q=937 differs from T(5,19,4)=1024. The following elementary argument establishes the needed equality consequence without an extra generalized stability assumption.

If a K6-free graph on v vertices has the maximal triangle count T(5,v,3), choose a minimum-degree vertex z. For v=6,...,19 the exact Turan integers satisfy floor(2T(5,v,2)/v)=d=v-ceil(v/5), and T(5,v,k)-T(5,v-1,k)=T(4,d,k-1) for k=3,4,5. Its degree is <=d by Turan. Its neighborhood is K5-free, hence contributes at most T(4,d,2) triangles through z; the graph minus z contributes at most T(5,v-1,3). Equality of their sum forces equality of both, degree d and edge-Turan equality in the link. The link is thus the balanced complete 4-partite graph, with exactly T(4,d,3) K4 incidences through z. Induction from the complete graph on five vertices gives q=T(5,v,4) (and p=T(5,v,5)). This contradicts the exceptional vector, on the induced triangle support.

## 2. Minimal induced positive core, exact residual list

For all other vectors repeat the minimum-core reduction, now with p<=147 and t<=222, so the same 14<=v<=22 and triangle-extension cap 30 remain valid. The expanded 14-vertex census yields exactly the same two positive vectors (132,260,201),(144,276,208) in (p0,q0,t0) order; there is no new vector at p0=147. For the former vector it records the part sizes and deleted edges, yielding exactly core types 1 and 2 in the theorem. Each has 76 edges by direct count. Their degree multisets differ (type 1 has four degree-12 vertices; type 2 has two), so they are not isomorphic.

The necessary residual list from the support and growth recurrences is:

| p | D | e | t | q | possible (p0,q0,t0,v) |
|---:|---:|---:|---:|---:|---|
|130|1|154|205|259|(130,259,205,15)|
|131|1|154|206|261|(131,261,206,15)|
|132|1|154|207|263|(132,260,201,14) or (132,263,207,15)|
|132|4|151|201|260|(132,260,201,14)|
|135|1|154|210|269|(135,269,210,15)|

For the four v=15 cores, inspect the first minimum-incidence deletion in mincore_possible; l,x,y are the counts of edges, triangles and K4s in the link of the deleted vertex. The Python certificate leaves exactly (l,x)=(37,60) for the first three cores, and (42,68) for the last. The lower/upper allowed y ranges are respectively 36..48, 36..46, 36..47, 39..49. Imposing exact nonisolated order in lower_n leaves only link order 10 in the first three, and 11 in the last. The 10-vertex link has 37 edges, the exact 4-partite Turan maximum, so it is K_(2,2,3,3), and its clique counts are fixed. The 11-vertex link need not be assumed multipartite.

## 3. Exhaustive link and cone extension census

The [C++20 certificate](../sims/strict_equality_agent87.cpp) (blob 9e0df947d6df802692a05623555d056bc05de8ba) is a literal graph census of the remaining four 15-vertex cores, not a census of merely numeric vectors.

For the 11-vertex link L with 42 edges, 68 triangles and y>=39 K4s, let d_T count the extensions of a triangle T to a K4. Then sum d_T=4y and sum d_T^2/y >=16y/68>9. As in the expansion lemma of the minimum theorem, summing over K4s their union of extension classes counts sum d_T^2. The classes are disjoint independent sets, since L is K5-free. Some K4 therefore has an extension union of size F=10 or 11. Label its four nonempty parts by increasing size and choose one anchor in each. All anchor-to-other-part edges exist by definition; only cross-edges between nonanchors can be missing. Enumerate every positive sorted part-size tuple summing to F and every subset of these deletable edges. For F=11 retain exactly 42 edges. For F=10 the one outsider has exactly 42-e(F) neighbors among the ten; at most two of the anchors may be adjacent to it, or it would be in the expansion. Enumerate all such masks and reject any containing a K4, which would form a K5 with the outsider. Direct clique counts retain exactly the graphs with e=42, t=68, 39<=y<=49, no K5. The census gives 234 distinct labelled representatives, covering every possible L up to relabelling. No graph-isomorphism assumption is used.

In each v=15 core J take the apex z of minimum triangle incidence l, and B the nonisolated vertices in its link. The outside set W has size 14-|B| (four or three). Every w in W is nonadjacent to z: if adjacent it is isolated in the link, hence has no neighbors in B and degree <=|W|, contradicting minimum triangle incidence >=37. Thus J is determined by the cone over L, all edges among W and a base-neighbor mask M_i subset B for each w_i. Since its link is K5-free, any w has degree at least 10 when l=37 and at least 11 when l=42, by the Turan edge bound on the link. Thus |M_i|+deg_W(i) must be at least that threshold. Enumerate all graphs on W and all masks meeting it, with |M_i| nonincreasing (relabelling W is allowed since every W graph is tried). For the complete multipartite B case, within each part permute vertices with identical previous mask incidences so the current mask takes an initial segment; this is a full stabilizer-orbit reduction, preserving every isomorphism class. No such reduction is used for the 11-link case.

For any nonempty clique U in W, extensions by j base vertices are exactly the j-cliques in the induced link graph on the intersection of masks of vertices of U. Compute these counts for every mask by splitting off its least-index vertex, ct(M,k)=ct(M-v,k)+ct((M-v) intersect N(v),k-1), with ct(M,0)=1. Sum these terms for all U to update exact triangle, K4 and K5 counts; reject a K6 extension and any count exceeding all targets. At a full extension check exact target counts and all vertex incidence conditions l_i>=l, 2y_i-x_i>=2p0-q0, by the same intersection enumeration. The apex satisfies the conditions directly. All four targets have zero hits. Local reproduction:

    37-link: nodes=380591 leaves=246872 hits=0
    links: nodes=5390 outsider masks=8605 distinct labelled representatives=234
    42-link: nodes=551875 leaves=109068 hits=0
    PASS: every remaining 15-vertex minimal-core case excluded.

## 4. Final 14-core cases and sufficiency

For D=1, p=132, the remaining 14-core option has increments (delta t,delta q,delta p)=(6,3,0). In any vertex-addition order, every link has zero K4s (since K5 counts cannot decrease). A K4-free graph with one, two or three distinct triangles needs at least 3, 5 or 7 edges, respectively. To see the last bound, two triangles sharing no edge already use six edges and their union contains no third triangle. If two share an edge they form a diamond of five edges; adding at most one edge can only create a third triangle by completing a K4 on its four vertices, which is forbidden. Therefore three added K4s cost at least min(7,5+3,3+3+3)=7 added triangles, regardless of how the increments are split. Six is impossible.

Only D=4,p=132 remains. Its positive core has t0=t=201, so no triangle contains a vertex outside J. Every vertex of J is triangle-supported; hence J is precisely the induced triangle support of H, and it has one of the two exact types in the theorem. The edge count e=151 leaves 75 added edges. The three stated conditions on the exterior are precisely the exclusion of triangles with one, two or three outside vertices. Conversely, these conditions preserve all clique counts of orders >=3, and with 75 extra edges and 65 extra vertices the complete clique polynomial is 1+79x+151x^2+201x^3+260x^4+132x^5=(1+x)^2(1+77x-4x^2+132x^3). The cubic factor has value -212 at -1, so multiplicity is exactly two; clique number is 5, and complement independence number is 5. Both types can be extended by the same 75-edge bipartite graph plus isolates (the existing witness construction). This proves the classification.

## Replay and status

    cd problems/independence-cubic-quotient-unimodality/sims
    python3 strict_equality_agent87.py
    g++ -O3 -std=c++20 strict_equality_agent87.cpp -o /tmp/strict-equality87
    /tmp/strict-equality87

The Python reduction imports the pinned predecessor and minimum-certificate routines; its local run uses the same transcribed predecessor routines as the minimum theorem. All finite outputs above were obtained by exact integer/rational computations, not heuristic graph sampling. The new graph census is not Lean formalized; the earlier seven arithmetic Lean lemmas remain applicable. Independent reviews and external priority remain pending.
