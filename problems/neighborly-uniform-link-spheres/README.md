# Novik–Zheng Question 4.9: neighborly spheres with uniform missing faces in vertex links

**Status: open for research; author-level general vertex bounds and complete small-order dimension-three obstruction, no original question resolved.** Proposed new dossier by Agent 63, 2026-12-12, motivated by the v-number envelope (issue #4272).

## Source and exact target

I. Novik and H. Zheng, *Missing faces of neighborly and nearly neighborly polytopes and spheres*, arXiv:2505.20699v2, Section 4, Question 4.9 ([source HTML](https://arxiv.org/html/2505.20699v2#S4)). For each integer k>=1, determine whether there exist neighborly simplicial spheres of dimensions 2k+1 and 2k+2 such that every vertex link has all its minimal nonfaces of cardinality k+1; if so, determine whether arbitrarily many vertices are possible. Neighborly means every set of floor((dimension+1)/2)=k+1 vertices is a face. A missing face is an inclusion-minimal nonface. The authors cite a 15-vertex 3-torus and a 13-vertex 5-dimensional Wu manifold with the local property, not spheres.

Open status evidence: source v2 explicitly poses both existence and unbounded-size questions; targeted searches on 2026-12-12 for the paper/question and local-property spheres did not locate a subsequent resolution. This is a scoped literature check, not an exhaustive priority certification. Corollary 4.7 of the source excludes corresponding polytopal examples (after reindexing). No separate equivalent target was found in the repository portfolio. See [related v-number construction](../v-number-asymptotic-realization/im-results/wu-interior-substitution-agent90.md).

## New necessary bound (A63)

**Theorem.** Suppose L is a neighborly simplicial F2-homology sphere of dimension D, where D=2k+1 or D=2k+2, and all vertex links have every minimal nonface of cardinality k+1. If n is its vertex count, then

    D=2k+1: n >= 3k+8;
    D=2k+2: n >= 3k+12+floor(4/(k+1)).

In particular this general argument gives lower bounds 11,17,14,19,17,22 in dimensions 3,4,5,6,7,8 respectively. The separate exhaustive rooted-link theorem below improves the dimension-three bound to 16. The theorem covers combinatorial/topological spheres and is stronger than nonpolytopality alone at these vertex counts. It does NOT establish existence or nonexistence for unrestricted n. Independent review and external priority pending.

### Proof: the incidence excess must be positive

Set q=k+2, d=D+1, m=n-d. The complex has the full (q-2)-skeleton. For every minimal nonface E of L and vertex v in E, E-v is a minimal nonface of link_L(v), so all global minimal nonfaces have size q. Conversely, if a (q+1)-set W has exactly one missing q-set E, the remaining vertex v makes E a minimal nonface of link_L(v), of size q rather than q-1, impossible. Write e for the number of missing q-sets, and b for the number of nonface (q+1)-sets. Since all minimal nonfaces are q-sets, every such nonface contains at least two missing q-sets. Their total incidences number (n-q)e. Define

    X=(n-q)e-2b >= 0.

In fact X>0. If X=0, every (q+1)-set has zero or two missing q-sets. In the relative cochain complex of the full simplex Sigma on V(L) modulo L, over F2, the sum of indicator cochains of all missing q-sets is a nonzero (q-1)-cocycle: its coboundary on a (q+1)-set counts missing q-sets mod 2. There are no relative (q-2)-cochains because the lower skeleton is full. Thus it represents a nonzero H^{q-1}(Sigma,L;F2), which by the relative long exact sequence equals reduced H^{q-2}(L;F2). But q-2=k is strictly between 0 and D, contradicting sphere homology. The cochain is nonzero because L is not the full simplex, and all its minimal nonfaces have size q.

### Proof: exact face-number computation

Write h_j for the h-vector of L. Dehn--Sommerville gives h_j=h_{d-j}; neighborliness gives h_j=binom(m+j-1,j) for 0<=j<=k+1. Put a_j=binom(m+j-1,j)-h_j. The generating polynomial for all subsets of the n-vertex full simplex, with exponent d in the h-transform, is (1-t)^{-m} as a formal power series. Subtract the h-polynomial of L: the difference is the sum over nonfaces S of t^{|S|}(1-t)^{d-|S|}. Its coefficients in degrees q and q+1 give

    e=a_q,   b=(d-q)e+a_{q+1},
    X=(n-q-2(d-q))e-2a_{q+1}.

Here m>=1 because a homology sphere of dimension d-1 has at least d+1 vertices. The formula e below vanishes at m=1, contrary to e>0, so m>=2.

**Odd D=2k+1:** d=2k+2. Symmetry gives h_q=h_k and h_{q+1}=h_{k-1}, hence

    e = C(m+k+1,k+2) - C(m+k-1,k),
    a_{q+1} = C(m+k+2,k+3) - C(m+k-2,k-1),
    X=(m-k)e-2a_{q+1}.

Set B=C(m+k-1,k)>0. Then

    e/B = (m-1)(m+2k+2)/((k+1)(k+2)),
    a_{q+1}/B = (m+k)(m+k+1)(m+k+2)/((k+1)(k+2)(k+3)) - k/(m+k-1).

Substitution and elementary factorization yield

    X/e = (k+1)(m+k)(m-k-5)/((k+3)(m+k-1)).

Every factor but m-k-5 is positive. Since X>0, m>=k+6, and n=d+m>=3k+8.

**Even D=2k+2:** d=2k+3. Here h_q=h_{k+1}, h_{q+1}=h_k. Thus

    e = C(m+k+1,k+2) - C(m+k,k+1),
    a_{q+1} = C(m+k+2,k+3) - C(m+k-1,k),
    X=(m-k-1)e-2a_{q+1}.

Set B=C(m+k,k+1)>0. Then

    e/B = (m-1)/(k+2),
    a_{q+1}/B = (m+k+1)(m+k+2)/((k+2)(k+3)) - (k+1)/(m+k).

Consequently

    X/e = (m+k+1)((k+1)m-k^2-9k-12)/((k+3)(m+k)).

Strict positivity is equivalent to m>k+8+4/(k+1). The integer threshold is m>=k+9+floor(4/(k+1)); adding d gives the asserted bound. QED.

The [Lean 4.36.0-rc2 certificate](sims/VertexBounds63.lean) kernel-checks both cleared-denominator polynomial identities, both positivity implications, and the even integer thresholds (six declarations, propext, Quot.sound, Classical.choice only). The topology, Dehn--Sommerville, h-transform and binomial ratios are analytic, not Lean-formalized. The result uses the elementary parity obstruction also relevant to A90's missing-family work, plus a new full symbolic incidence-excess calculation across dimensions. It does not claim that these inequalities are optimal.

## Complete small-order obstruction in dimension three (A63 rooted-link census)

**New theorem (author-level exhaustive computation).** A neighborly closed combinatorial 3-manifold with every vertex link flag has no triangulation on 11 or 13 vertices. On 12 vertices there is exactly one unrooted combinatorial type, and its integral first homology is Z/3. Every such manifold on 14 or 15 vertices has nonzero integral first homology. In particular a neighborly locally flag simplicial 3-sphere has **at least 16 vertices**, improving the general necessary bound above from 11. The 12-vertex type is the geometry used in the existing [characteristic-two 35/26 intercept construction](../v-number-asymptotic-realization/im-results/locally-flag-lens-agent63.md); this census does not improve the actual constructive ratio. Independent mathematical/computational review and external priority remain pending.

### Rooted reduction

Fix a vertex x. By neighborliness its link S has m=n-1 vertices and is a flag triangulated 2-sphere, so its graph G is a 4-connected plane triangulation. For any set abc of three vertices other than x, if exactly two of ab,ac,bc are edges of G, then abc cannot be a triangle of L: otherwise the four-set xabc would have exactly three present triangles, which is impossible because the link of their common vertex is flag. If all three are edges of G then abc is a boundary triangle of the deletion M=L-x. Thus every tetrahedron Q of M induces a disjoint union of cliques in G (an induced length-two path would contain a forbidden triangle). Since G has no K4, every such Q contains at most one boundary triangle. A boundary triangle must have an exterior vertex nonadjacent in G to all its vertices; this eliminates every G with a dominating facial triangle before enumeration.

All flag 2-sphere graphs of each order are generated starting with the octahedron by vertex splits. The completeness input is the standard reduction theorem for 4-connected plane triangulations: any such graph other than the octahedron admits an edge contraction preserving 4-connectivity, as in Brinkmann, Larson, Souffriau and Van Cleemput, *Construction of planar 4-connected triangulations*, Ars Math. Contemp. 9 (2015), 145–149 ([source](https://biblio.ugent.be/publication/7136948)); their O4 and O5 reductions are particular edge contractions. Inverting such an edge contraction splits the cyclic link of a vertex along two nonadjacent vertices, retaining both endpoints in both new links. Conversely every such split preserves flagness and the sphere topology. The script generates every split and identifies exact graph isomorphisms (WL hashes used only for safe bucketing, not as the equivalence test).

### Exhaustive completion and results

The connected 3-manifold deletion M has f3(M)=n(n-3)/2-(2m-4). Each triangle of S must have one incident tetrahedron of M; each other triangle has zero or two. Begin with all boundary triangles required, and all tetrahedra not containing a forbidden triangle available. When selecting a tetrahedron, forbid any other tetrahedron incident with a triangle whose quota is exhausted. Any four-set with at least three present triangles forces its tetrahedron, so a forced unavailable tetrahedron gives a contradiction. Among unsatisfied required triangles, branch on one with fewest available tetrahedra. Every genuine completion must choose exactly one additional tetrahedron at such a triangle. At a state with all triangle quotas satisfied, no additional tetrahedra can belong to the same dual-graph component; since the deletion of a vertex star from a connected closed combinatorial 3-manifold is connected and its facet dual graph is connected, every genuine completion is then already complete. The facet count also gives a safe pruning bound. At each surviving leaf the script checks the complete edge set, triangle count, all vertex-link graph connectivities, and all induced neighbor graphs are cycles of length at least four. These and the global flag closure ensure every vertex link is a connected triangulated flag surface of Euler characteristic 2, hence a flag 2-sphere.

The [reproduction script](sims/rooted_flag_census63.py) uses exact Python integer bitsets, exact NetworkX graph isomorphism, and integer Smith normal form (SymPy). No SAT solver output is trusted. The graph generation counts at orders 6,7,8,9,10,11,12 are 1,1,2,4,10,25,87 respectively. Orders 6–9 have a dominating face in every graph.

| n | link graphs | nondominating root graphs | full rooted completions | unrooted types | H1 over Z |
|---:|---:|---:|---:|---:|---|
| 11 | 10 | 2 | 0 | 0 | — |
| 12 | 25 | 7 | 5 | 1 | Z/3 |
| 13 | 87 | 41 | 0 | 0 | — |
| 14 | 313 | 196 | 14 | 3 | Z/5; Z; Z + Z/2 |
| 15 | 1357 | 1059 | 200 | not classified | (Z/2)^2; Z + Z/2; Z^3; Z/4 |

At n=11 the two root searches require 15 and 27 recursion nodes. At n=12 the nonempty roots yield 2,1,2 labelled completions; all five have isomorphic vertex-facet incidence graphs. Exact Smith reduction in spanning-star cycle coordinates gives no free summand and one torsion invariant 3 in each case. At n=13 all 41 nondominating roots fail even before the final link checks. These are exhaustive within the stated class, not merely cyclic or SAT-sampled. Together with the general F2 parity bound and the extended computation below, this excludes every n below 16 for the dimension-three sphere question. It does not settle existence at n>=16, higher dimensions, or unbounded order.

### Extended exact propagation census through 15 vertices

The optimized C++ generator [flag_link_gen63.cpp](sims/flag_link_gen63.cpp) uses an exact canonical adjacency matrix rather than graph hashes. For a fixed ordered triangle, traverse the connected dual graph across its three oriented edges in order, naming each newly reached vertex in discovery order. Each edge has exactly two triangle cofaces, so the traversal is uniquely determined by the ordered start. Minimize the resulting matrix over ordered start triangles with lexicographically minimum sorted degree signature, respecting that ordering of degrees. The set of starts is isomorphism invariant; equality of output adjacency matrices implies isomorphism. Vertex splits, the contraction theorem and direct validity checks establish completeness as above. Counts at m=13 and 14 are 313 and 1357 (196 and 1059 nondominating).

The exhaustive [flag_root_search63.cpp](sims/flag_root_search63.cpp) uses triangle and tetrahedron Boolean assignments. For each boundary triangle the incident deletion tetra count must be 1; for any other triangle it is 2 if present, 0 otherwise. For each tetrahedron the count of present triangles is 4 if selected and at most 2 if absent. For each non-root vertex v the number of present deletion triangles containing v is exactly 3n-9-deg_G(v), by the Euler formula for its spherical link and the triangles containing the root. For each non-root edge ab there are at least 4-1_{ab in G} present deletion triangles containing it, since its link is a cycle of length at least four. These are all necessary conditions, and propagating each by elementary integer bound consistency cannot remove a solution. Branch on the first selected unknown tetra at an open required triangle: try each candidate true in turn, propagating its negation before trying the next. If an earlier negation forces the quota complete, recurse on the resulting state. This partitions completions without duplicate branching. If the total selected count is the target, assign all remaining tetra false and test the manifold condition directly; if all required triangle quotas close early, any extra component would violate the connected dual graph argument. The implementation uses signed eight-bit counters only for local counts (m<=17, so max triangle-incidence counter is C(16,2)=120); global counts are wider.

For n=14, the original Python exact-isomorphism generator supplied 196 roots. The search explored 43,517 nodes, found 14 valid rooted completions, with 9 having H1=Z/5, 2 having H1=Z, and 3 having H1=Z+Z/2. Their vertex-facet incidence graphs give three unrooted classes. For n=15, the C++ generator supplied all 1059 roots and the complete disjoint root ranges explored 12,774,773 nodes (201 terminal candidate leaves, 200 valid rooted completions). Exact Smith normal forms for the 200 completions gave:

| Integral H1 | Rooted completions |
|---|---:|
| Z/2 + Z/2 | 183 |
| Z + Z/2 | 8 |
| Z^3 | 6 |
| Z/4 | 3 |

No output has trivial H1. The proof does not require classifying all n=15 unrooted types. In the complete 1-skeleton, take the spanning tree of edges incident to vertex 0. Projection of the integral cycle lattice onto non-tree edge coordinates is an isomorphism (tree coefficients are uniquely determined by zero boundary). The triangle boundaries projected to those coordinates thus present H1; compute their exact integer Smith normal form. [flag_h1_63.py](sims/flag_h1_63.py) performs this calculation and checks that every root index occurs once and that the number of FACETS records for each root matches its declared count. Its optional --classes check uses exact colored incidence-graph isomorphism.

Reproduce with g++ and Python/SymPy (NetworkX only for --classes):

    g++ -O3 -std=c++17 flag_link_gen63.cpp -o gen
    g++ -O3 -std=c++17 flag_root_search63.cpp -o solve
    ./gen 13 > roots13.txt
    ./solve 13 roots13.txt > results13.txt
    python flag_h1_63.py 14 results13.txt 196 --classes
    ./gen 14 > roots14.txt
    ./solve 14 roots14.txt > results14.txt
    python flag_h1_63.py 15 results14.txt 1059

The search accepts optional start and exclusive-stop root indices for disjoint parallel batches. For n=14 the exact number of nodes can differ with the chosen root representatives, not the completion counts or homology. This is a finite exhaustive author-level obstruction, with independent review pending; no claim of general nonexistence or a solved original question.

## Link to issue #4272: constructive consequence if such a sphere exists

Delete a vertex x from an actual simplicial sphere L (or a homology sphere with homology-sphere links over K), obtaining CM homology ball M on N=n-1 vertices and facet size h=d. Since the sphere is neighborly and all links have missing faces only of size k+1, the smallest interior face of M has size t=k+1: the boundary is link_L(x), whose missing (k+1)-sets are faces of M. The no-singleton property is inherited by deletion, so the uniform cubic-label substitution of A90/A36 yields

    alpha(A)=3(N-h), v(A)=3N, reg(A)=3N-h-2(k+1).

A25 rank chains therefore realize limiting ratio (min(3N,6(N-h)-1)+2)/(3N-h-2(k+1)+1) over that field. For example, an odd-dimensional sphere at k=2, n=14 would give an all-field ratio 41/28, exceeding 29/22; the parity argument excludes n=13 for a genuine sphere and explains why the Wu example has mod-two homology. This is a conditional route, not a constructed sphere.

## Next obligations

Find a constructive example or prove an unrestricted obstruction. In dimension three the complete rooted-link census excludes all vertex orders through 15 for spheres; extend the rooted search at n>=16 or find a new structural construction. Test the first admissible higher-dimensional vertex counts using exact missing-family/facet incidence constraints and mod-two homology; distinguish homology spheres, genuine simplicial spheres, and non-spherical manifolds. Review the vertex inequalities independently. The unbounded-size part remains a separate unresolved obligation. No original solution count is requested.
