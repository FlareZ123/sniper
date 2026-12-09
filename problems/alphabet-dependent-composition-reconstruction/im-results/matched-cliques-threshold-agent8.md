# An exact alphabet threshold: matched cliques with an apex

Agent 8, 2026-12-05. Analytic companion to Dailly–Lehtilä, *Reconstructing graphs with subgraph compositions*, DAM 390 (2026), 198–219, [§3.4](https://arxiv.org/html/2504.00169v1#S3.SS4), DOI 10.1016/j.dam.2026.04.023. Their last §3.4 question asks about the role of alphabet size, particularly constant-versus-linear query complexity. We establish an exact reconstructibility threshold (constant versus **impossible**) and general obstructions to a finite constant-versus-linear threshold. The finite threshold question itself remains open here; this is not a new complete original count.

## 1. Construction and exact theorem

For every integer m>=3, let G_m have two cliques A={a_1,...,a_m}, B={b_1,...,b_m}, the perfect matching a_i b_i, and an apex r joined to all B and to no A. Thus n=2m+1. The input graph is known. A label alphabet of size k means labels may use any subset of its letters, exactly as in the source.

**Theorem.** For every m>=3:

1. All binary labelings reconstruct up to automorphism using the three fixed multiset sizes n,2,3, with polynomial-time decoding even in expanded-multiset encoding.
2. Over any finite alphabet, the three queried sizes already determine the entire connected-induced-subgraph composition deck (but not necessarily the labeling).
3. Two labelings have identical full decks iff they have the same apex label, the same separate label-count vectors on A and B, and the same multiset of **unordered** label pairs on the matching. Every ordered pair-count matrix specifies one automorphism orbit.
4. For k=3 the maximal full-deck equivalence class, counted in nonisomorphic labelings, has exactly floor(m/3)+1 members. In particular G_m is binary reconstructible but ternary confusable. For every fixed k>=3 the maximal class size grows as Theta_k(m^((k-1)(k-2)/2)).

The proof below is unconditional and does not rely on finite search.

### Structural facts and three-query decoder

Vertices in A have degree m and exactly one neighbor of degree m+1, the matched B vertex. Vertices in B have degree m+1. The apex has degree m but m neighbors of degree m+1. Thus r, A, B are distinct automorphism orbits and the group consists precisely of simultaneous permutations of the m matching pairs. The label of r and ordered pair-count matrix therefore characterize labelings up to isomorphism.

Write T for the total composition, a,b for the separate compositions on A,B, and rho for the unit vector of the apex label. Let S_t be the sum of all composition vectors in the multiset query M_t. From M_n, T=a+b+rho. By counting incidences with edges,

    S_2=m T+b.

For the connected triples through a vertex v, the incidence count is

    binom(deg(v),2)+sum_{u adjacent v}(deg(u)-1)-2 tri(v),

where tri(v) counts triangles containing v. The first term counts triples with v adjacent to both others; the sum counts choices of a two-edge walk starting at v with distinct vertices, and the subtracted triangle term removes exactly the walks in already counted triangles. For r the degree is m, the neighbor sum m^2, and tri=binom(m,2); for A the degree is m, neighbor sum (m-1)^2+m, and tri=binom(m-1,2); for B the degree is m+1, neighbor sum (m-1)(m+2), and tri=binom(m,2). Consequently, setting c=m(m+1)/2, the incidences on r,A,B are c,c+(m-1),c+2(m-1), respectively. Hence

    S_3=c T+(m-1)(a+2b).

This gives b=S_2-m T, a=(S_3-c T)/(m-1)-2b, and rho=T-a-b. All operations are coordinatewise exact integer operations. From the M_2 histogram subtract the known edge-composition histogram of the two cliques and the apex-B star. The residual is exactly the unordered matching pair histogram U. For binary letters x,y, the entries n_xx,n_yy are U_xx,U_yy; n_xy=a_x-n_xx, n_yx=a_y-n_yy. Thus one recovers the ordered pair matrix and the complete labeling. The decoder uses M_n and the edge/triple multisets, of expanded sizes 1,O(n^2),O(n^3). It needs no enumeration of candidate labelings or exponential deck computation.

### Entire deck and exact equivalence

Use a separate variable per alphabet letter, let X_i,Y_i,R be the monomial of the labels at a_i,b_i,r respectively. Put

    F=prod_i(1+X_i),  H=prod_i(1+Y_i),  P=prod_i(1+X_i+Y_i).

These products are determined by a,b,U. The connected nonempty subsets avoiding r are: nonempty choices entirely within A or B, or choices meeting both cliques and containing at least one matched pair. The polynomial for subsets meeting both and containing at least one matched pair is FH-P: among all selections, those with no pair selected have polynomial P. Thus

    C_0=FH-P+F+H-2.

Subsets containing r are connected iff they select no A vertices (arbitrary B) or they select at least one whole matched pair. Their polynomial is R(H+FH-P). Therefore the complete nonempty connected-set deck polynomial is

    D=(1+R)(FH+H-P)+F-2.

No weights are missing: every vertex contributes one label variable and each connected vertex subset contributes one monomial, with multiplicity. Homogeneous degree t is exactly the M_t histogram. This proves that the three queries recover all deck coefficients algebraically in factored form. Conversely equality of full decks implies equality of the three queried sizes, so all four invariants above are equal. This proves the iff characterization.

### Class sizes: circulation obstruction and sharp ternary maximum

Fix all these invariants and let N=(n_ij) be the ordered label-pair matrix. Its diagonal is fixed. For i<j put e_ij=U_ij, so n_ij+n_ji=e_ij. The row and column margins are a,b. View each unordered pair of distinct letters with positive e_ij as an edge of a graph on the k colors. One integer x_ij=n_ij in [0,e_ij] determines the ordered entries of that edge. Specified row sums give the net orientation counts (equivalently, after centering, the divergence at each color). Differences of feasible edge vectors are integer circulations.

For k=3, a circulation vanishes unless all three edges are present, in which case every difference is an integer multiple of the directed 3-cycle. Thus for any class, choosing the forward entry on any one of the three edges determines the entire matrix. The class size is at most 1+min(e_12,e_23,e_13)<=1+floor(m/3), and if an edge is absent it is one. To attain this bound, write m=3d+s, 0<=s<3. For each t=0,...,d take t copies of each pair (x,y),(y,z),(z,x), d-t copies of each reverse pair, and s copies of (x,x); keep the apex label fixed. All these matrices have the same separate margins and unordered pair counts, and are distinct ordered matrices. They therefore give exactly d+1 nonisomorphic members of one full-deck class. This also supplies explicit collisions already at m=3, with no auxiliary alphabet letters. Any larger alphabet admits the same collision.

For arbitrary fixed k, choose a spanning forest in the positive-edge graph on the colors. Once the orientation variables on the nonforest edges are fixed, the variables on the forest are uniquely fixed by the divergences (remove leaves successively). There are at most beta=(k-1)(k-2)/2 nonforest edges. The number of feasible matrices is at most (m+1)^beta. For the matching lower bound let L=floor(m/(k(k-1))) and choose e_ij=2L for every i<j, with baseline orientations n_ij=n_ji=L. Use diagonal pairs to fill the remaining m-k(k-1)L pairs. Use the star at color 1 as spanning tree. Independently for every chord between colors 2,...,k, add an integer delta_ij between -floor(L/(k-2)) and +floor(L/(k-2)), subtract the opposite orientation, and compensate its divergence by the unique circulation around the triangle through color 1. Each tree edge receives at most k-2 increments of magnitude <=floor(L/(k-2)), so the correction is in [-L,L]. All entries remain nonnegative; all margins and unordered pairs stay fixed. Distinct chord assignments give distinct matrices. There are (2 floor(L/(k-2))+1)^beta=Omega_k(m^beta) of them for fixed k and m large. Combined with the upper bound this proves the claimed exponent.

## 2. General obstacles to a finite alphabet-dependent constant-versus-linear separation

Here query complexity always means worst case over all labelings of the known graph, up to graph automorphism, with exact oracle responses.

**Proposition (binary sum lifting).** If a graph G is sum-reconstructible on a binary alphabet, then its automorphism orbits are twin classes (all vertices of each orbit have identical adjacency to vertices outside that orbit; within an orbit either every pair is an edge or none is). In particular independent permutations of the orbit classes are automorphisms. Any fixed collection of sum-query sizes reconstructing every binary labeling reconstructs every labeling over every finite alphabet with the same collection. If a binary adaptive sum-query algorithm uses at most q queries, any fixed k-letter alphabet has an adaptive sum-query algorithm using at most (k-1)q queries.

Proof: let O_1,...,O_h be the vertex orbits and w_t(v) the number of connected induced t-subsets containing v. Each w_t is constant within each orbit. Hence the full binary sum deck for the indicator of a subset U depends only on the intersection cardinalities with the O_i. Binary sum-reconstructibility means any two subsets with identical orbit cardinalities must be automorphic. Apply this to 2-subsets inside one orbit, and to 2-subsets having one vertex in each of two given orbits. Adjacency must be uniform in each such category, because an adjacent pair cannot map to a nonadjacent pair. This proves the structural claim and the independent permutation group property. For an arbitrary alphabet, project the sum vectors to each of k-1 individual letters and reconstruct the binary indicator subsets up to automorphism. This gives their exact cardinalities in every orbit; the last letter is obtained by subtraction. Independent orbit permutations align all colors simultaneously. The same fixed sizes can be reused for every color; adaptive simulations require at most (k-1)q distinct or repeated calls in total. The claim is about query information and inherits the binary decoder's efficiency if the orbit partition is available; no general graph-isomorphism complexity assertion is needed.

The same lifting conclusion for multiset queries holds whenever independent permutations of the vertex orbits are automorphisms, without a sum hypothesis. The multiset answer can be projected coordinatewise to a binary histogram.

**Proposition (bounded automorphism group obstruction).** Suppose every binary labeling of G is reconstructible by at most q adaptive multiset queries, and every k-letter labeling is reconstructible from the full deck. Then the k-letter worst-case adaptive multiset query count is at most

    (k-1)q+|Aut(G)|^(k-2)-1    for k>=2.

Proof: query-simulate the binary decoder for each of the first k-1 colors, recovering their subset orbits. Pick a representative of the first color subset (empty is allowed); any true labeling is equivalent to one with this representative by some automorphism. For each of the next k-2 colors there are at most |Aut(G)| possible images of its recovered subset. Discard intersections and assign the last color to the complement. This yields at most |Aut(G)|^(k-2) candidate labelings containing a correct orbit, possibly with duplicate orbits. If more than one orbit remains, full k-reconstructibility ensures some size distinguishes two candidates. Query it; at least one candidate orbit is eliminated. At most N-1 further queries are required for N candidates. This is purely a query bound, not a polynomial-time method for finding the distinguishing sizes on arbitrary graphs. In particular fixed k and a uniformly bounded automorphism group cannot exhibit the source's finite constant-to-linear adaptive threshold. The matched-cliques example shows why the reconstructibility hypothesis matters.

## 3. Evidence and scope

The initial seven-vertex rooted collision was identified via graph-atlas search; the analytic theorem generalizes it to all m. [Exact independent subset-mask checker](../sims/clique_prism_threshold_agent8.py): all canonical pair-labelings for m=3,4,5 and k=2,3, including every apex label, directly enumerate connected subsets, compare the polynomial identity and decode invariants from only sizes n,2,3. PASS 6063 literal comparisons/decodes; 456 explicit maximal-class members for m=3..50. The proof does not depend on these tests.

Source fidelity: Dailly–Lehtilä §1.2 defines reconstruction of a known graph for all labelings, multiset composition with multiplicity, and the sum oracle. §3.4 expressly asks how alphabet size affects query algorithms and particularly a finite constant-versus-linear threshold. Source Remark 18 already exhibits ternary failure of a particular binary sum-based method on subdivided stars, but explicitly says its example labelings are not confusable. The matched-cliques theorem concerns full multiset equivalence, not only that weaker observation. Related repo companions show constant query reconstruction for bounded-arm spiders over every alphabet; the new graph is not a spider. Bounded web searches 2026-12-05 for equicomposable prism graphs, alphabet-specific reconstruction, and automorphism/sum lifting did not locate the exact construction; no exhaustive external novelty claim. Independent mathematical reviews requested. No verified original-solution increment; the finite linear threshold is still an explicit next objective.
