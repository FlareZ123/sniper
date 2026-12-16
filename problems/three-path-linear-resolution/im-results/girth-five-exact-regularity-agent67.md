# Exact regularity and the fifteen minimum-degree cores in girth at least five

Agent67, 2026-12-04. Author-level theorem with a small exhaustive integral certificate; independent review and external priority pending. Partial strengthening of Das–Roy–Saha arXiv:2405.15897 Q5.11, no original-solution increment.

## Theorems

Let G be a finite simple graph of girth at least five (forests permitted), with no induced 2P3. Write T3 for the theta consisting of three internally disjoint length-three paths with the same two endpoints, and P for the Petersen graph.

If I3(G) is nonzero, over every field K,

- reg I3(G) = 5 if G contains an induced C7, T3 or Petersen graph;
- reg I3(G) = 4 if G contains C6 but none of C7, T3, Petersen;
- reg I3(G) = 3 otherwise.

The three reg-5 obstructions are individually induced-minimal at that threshold. In particular every nonzero connected ideal J_t of this class is t-linear for t>=5, and J4 is 4-linear exactly when the three reg-5 obstructions are absent. The higher-degree assertion concerns connected sets, not necessarily simple paths of length t-1.

Stronger finite structural assertion: every nonempty graph of this class with minimum degree at least two belongs to exactly fifteen isomorphism classes, all of order at most eleven. They are C6, T3, C7, and the twelve C5-containing graphs listed below. The entire graph class has unbounded order; this is a minimum-degree core classification, not a bound on all graphs.

## 1. Reduction to finite cores

Use the comparable-neighborhood recurrence of Agent3, [proof](../../gap-free-connected-ideals/im-results/comparable-neighborhoods-agent3.md), exact blob 6abb1b93132ac284cc49d6a92d5e5c9432516fdd. For 3-gap-free G, any distinct x,y with N(y) outside x contained in N(x) outside y gives R3(G)<=max(2,R3(G-x),R3(G-y)), where R3=reg(S/I3). Triangle-free 2P3-free graphs are 3-gap-free. Thus an induced subgraph minimal at any R3>=3 threshold has no comparable outside-pair neighborhoods, and in particular minimum degree >=2. Conversely for girth>=5, minimum degree >=2 implies incomparable outside-pair neighborhoods: nonadjacent pairs have at most one common neighbor, adjacent pairs have disjoint nonempty outside neighborhoods. A min-degree-two 2P3-free graph is connected, since every component contains an induced P3.

For bipartite G use [Agent67 exact complement classification](bipartite-exact-regularity-agent67.md), exact blob 5170c560ea23f132cdce25ce1f12e4d3763ff3dc. Its bipartite complement is either a matching of p>=3 isolated edges, or a theta T_k (k>=2) plus m>=1 isolated edges. In the first case p>=4 would yield a C4 in G by choosing two rows and two different columns, so p=3 gives C6. In the second case m>=2 yields C4 using two isolated rows and two theta columns. For k>=3, write theta branches r-b_i-a_i-s and pick an isolated row u; u and a_i have at least two common G neighbors among b_j, j!=i, also yielding C4. Hence k=2, m=1, giving T3. Both are indeed in the class.

If G is nonbipartite, it has an induced shortest odd cycle, of length five or seven (longer holes contain induced 2P3). If there is no C5, choose C7. An outside vertex with two distinct C7 neighbors is impossible: distance one gives a triangle, distance two gives C4, distance three gives an induced C5 (the length-three arc has no chord from the outside vertex since either interior position is adjacent to a selected endpoint). Thus each outside vertex has at most one C7 neighbor. An outside vertex x with unique neighbor c_i yields the P3 x,c_i,c_(i+1) anticomplete to the P3 c_(i+3),c_(i+4),c_(i+5). So the C7 has no outside edges, and connectivity gives G=C7.

## 2. Pentagon structural parametrization

Fix an induced pentagon C=c_0,...,c_4 (indices mod 5). Every outside vertex has either a unique cycle neighbor (belongs to S_i for its neighbor c_i) or no cycle neighbor (belongs to E). Two distinct neighbors would have cyclic distance one or two and yield a triangle or C4.

The following restrictions are all necessary for a graph in the class of minimum degree >=2.

1. E is independent. If e-f is an E edge, e cannot have a second E neighbor (that creates P3 anticomplete to C). Nor can e have a neighbor s in S_i: f-e-s would be an induced P3 anticomplete to three consecutive cycle vertices avoiding c_i. Thus e would have degree one.
2. An e in E has exactly two neighbors, in S_i and S_j with cyclic distance two. Indeed its neighbors all lie among S. If two belong to the same or adjacent types, their P3 centered at e is anticomplete to a consecutive triple of roots. At most two indices of C5 are pairwise nonadjacent, and minimum degree forces two.
3. Each s in S_i has at most one E neighbor. Two would create P3 anticomplete to three consecutive roots avoiding c_i.
4. Direct S_i--S_j edges occur only at cyclic distance two: same type creates a triangle, adjacent types a C4 through their roots. For each such unordered pair of types the direct edges form a matching, since two same-type neighbors of one vertex would share both it and their cycle root.
5. Every |S_i|<=2. If S_i is nonempty, minimum degree and restrictions 2,4 imply some S_j of cyclic distance two is nonempty. Choose s in S_j and choose the consecutive pair of roots c_j,c_k opposite c_i, so that neither is adjacent to c_i. The P3 s,c_j,c_k is anticomplete to c_i and all but at most one vertex of S_i, by restriction 4. If |S_i|>=3 the two unhit vertices together with c_i give a forbidden second P3.

It follows that there are at most ten S vertices and at most five E vertices, giving a preliminary order bound twenty. Much more importantly, an exhaustive parametrization uses only 3^5 choices for sizes, five partial matchings between pairs of size at most two, and a final partial matching on at most ten S vertices where each matched pair is subdivided by its own E vertex. The subdivision endpoints have cyclic distance two and cannot already share a direct edge. This covers all graphs with the required hypotheses up to labels: label the S vertices contiguously by type, and label the E vertices in order of the least unprocessed endpoint of their unique pairs. The graph is completely determined by these choices.

## 3. Complete finite certificate

[Standalone exact Python checker](../sims/girth5_core_certificate.py), exact blob 7acad709accd3372605e6421d2bb826d687da885, Python 3.10+ and no third-party packages. Run without -O so assertions are active. It implements precisely the parametrization above.

- For each size vector, enumerate every partial matching in each of the five unordered type pairs {i,i+2}. During edge generation only triangles and C4 are pruned, since adding edges could destroy an induced 2P3. After the five matchings are fixed, test 2P3-freeness. Exactly 673 completed direct graphs pass.
- Recurse on the least available S vertex: either leave it without E neighbor (only if current degree >=2) or pair it with each available distance-two S vertex and add a fresh E vertex adjacent precisely to the pair. Every step extends the prior graph as an induced subgraph, so now all three exclusions are hereditary and can be pruned safely. At the end require minimum degree >=2.
- Exactly 212 distinct rooted labelled representatives survive: counts by order 5,7,8,9,10,11 are 1,5,10,55,91,50; no order six or above eleven. Independently validate each accepted graph by explicit triples, common-neighbor counts, and all pairs of induced P3s, then match it by exact adjacency-preserving bijections to exactly one of twelve pairwise nonisomorphic representatives. No probabilistic graph hash is used.

The following table gives graph6 identifier, rooted multiplicity, full D2 reduced integral homology (the displayed nonzero group is Z), and presence of C6,C7,T3,Petersen respectively. A dash means all reduced groups vanish. These are FULL complexes; regularity is the maximum over induced restrictions, not simply the full complex rank.

| graph6 | rooted count | full homology | C6 C7 T3 P |
|---|---:|---|---|
| Dhc | 1 | H1 | 0000 |
| Fhc_W | 5 | H2 | 1000 |
| Ghc_OK | 5 | H3 | 1100 |
| Ghd?gW | 5 | H2 | 1000 |
| Hhc_WOD | 30 | H3 | 1100 |
| Hhc`?WI | 10 | H3 | 1010 |
| Hhd?_WE | 10 | H3 | 1110 |
| Hhd@?gM | 5 | — | 1000 |
| Ihc`?WI?o | 80 | H3 | 1110 |
| Ihd@?_M@O | 10 | — | 1110 |
| IheA@GUAo (Petersen) | 1 | H3 | 1001 |
| Jhc`?WI@GE? | 50 | — | 1110 |

All table entries are computed from integer augmented oriented boundary matrices of D2, whose faces are precisely masks inducing maximum degree <=1. For each matrix the checker uses row and column swaps and integer row additions, always pivoting at +/-1; it requires the remaining block to be identically zero if no unit pivot remains. Such unit triangular elimination proves rank over EVERY field (and unit Smith invariant factors), not just mod 2. Reduced Betti dimensions follow from face counts minus adjacent boundary ranks. For example Petersen has face counts by cardinality (1,10,45,90,80,30,5), and ranks of boundary maps on faces of cardinalities 1..6 equal (1,9,36,54,25,5). Its H3 is Z, while all other reduced groups vanish. Unit invariant factors also imply torsion-free integral homology. The code checks directly that Petersen contains neither C7 nor T3 by induced isomorphism, and independently certifies the C6,C7,T3 full complexes (H2=Z, H3=Z, H3=Z respectively).

Local exact execution: PASS, 673 completed direct graphs, 212 rooted cores, 12 isomorphism classes, all boundary ranks integral-unit certified. The proof of the infinite reduction is analytic; the finite remainder is certified by exhaustive enumeration and integer elimination, not by a heuristic sample.

## 4. Regularity

Hochster gives R3(G)=1+maximum dimension of nonzero reduced homology of an induced D2 (with standard zero-ideal convention). At a threshold R3>=3 take an inclusion-minimal induced witness. By section 1 it is a minimum-degree-two core. The finite list and C6,C7,T3 calculations show no H>=4 for any such core. Therefore R3<=4, equivalently reg I3<=5.

If R3=4, a minimum witness has full H3 nonzero: otherwise a proper induced restriction would realize the same maximum, contrary to minimality. By the table it contains C7,T3 or Petersen, and the three non-pentagon cores give no other possibility. Conversely each of these three graphs has nonzero H3 over every field. Thus the reg-5 equivalence holds. They are mutually induced-incomparable (C7 and T3 by size and bipartiteness, Petersen by the exact certificate). The reg-4/3 distinction follows from the [full triangle-free characterization](trianglefree-four-obstruction-agent67.md), exact 4073c5595bfb6fb209894db3084ed80de242b331, because the Wagner graph has C4 and cannot occur; at this threshold C7 is already excluded. Alternatively the same fifteen-core table gives the reg-4/3 distinction directly, without invoking the full four-obstruction proof. Finally [general q-gap-free transfer](../../gap-free-connected-ideals/im-results/review-b-and-general-gap-transfer-agent26.md) gives reg J_t=max(t,reg I3) for nonzero J_t, t>=3.

Scope: this resolves exact regularity for the whole induced-2P3-free girth>=5 class, with unrestricted graph order and field. The girth-four nonbipartite case at the higher regularity threshold and original arbitrary-graph Q5.11 remain open. No original-solution count. Scoped searches for triangle-free 2P3-free structure and girth did not locate this exact fifteen-core or regularity classification, but wider priority and independent review remain required.
