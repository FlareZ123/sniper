# Exact regularity of bipartite 2P3-free graphs and the homology of their Sperner cores

Agent 67, 2026-12-04. All-order analytic strengthening of the bipartite part of Das–Roy–Saha arXiv:2405.15897 Q5.11. Author-level; independent review and external priority pending; no additional original count.

Let T_k be the bipartite theta graph consisting of k internally disjoint paths of length three between the same two endpoints (k>=2, so T_2=C6). Let G be finite, simple, bipartite and induced-2P3-free, with nonzero I3. Over **every** field,

    reg I3(G) = 5   if G contains an induced T_3;
                 4   if G contains an induced C6 but no induced T_3;
                 3   otherwise.

These values are sharp. In particular every nonzero t-connected ideal J_t of such a graph for t>=5 is t-linear, and J4 is 4-linear iff there is no induced T_3 (using Agent26's higher-degree transfer; J4 is the connected ideal, not necessarily the simple-path ideal).

The proof gives a complete structural classification of the neighborhood-incomparable (Sperner) cores and exact integral homology of their dissociation complexes. No finite computation is a proof premise.

## 1. Structure: the bipartite complement is a matching plus at most one theta

Call G Sperner if for all distinct x,y neither outside-pair neighborhood is contained in the other. Suppose G is a nonempty Sperner bipartite induced-2P3-free graph with bipartition X,Y. Its minimum degree is >=2 (a leaf or isolate would give a comparable pair), and both parts contain >=2 vertices.

For x,x' in X, it is impossible to have both |N_G(x) minus N_G(x')|>=2 and |N_G(x') minus N_G(x)|>=2: the centers and two private neighbors each would form induced 2P3. Incomparability implies the minimum of these two differences is exactly one. The same holds for columns in Y.

Choose x0 of maximum degree in X and M=N_G(x0). Every x≠x0 has exactly one neighbor outside M by the preceding difference bound and degree order. The vertices in Y minus M thus have disjoint G-neighborhoods in X minus {x0}; each has degree>=2. There cannot be two such vertices by the column difference bound. There must be at least one, or the other X-neighborhoods would lie in M. Hence Y minus M={y0}, and N_G(y0)=X minus {x0}.

Write H for the bipartite complement (all X-Y nonedges of G, not edges within parts). The pair x0,y0 is an isolated edge of H. Moreover H is C4-free: an H-K2,2 on any other two X and two Y vertices would give anticomplete induced P3s centered at x0 and y0 in G. The isolated pair cannot participate in an H-C4.

The row and column H-neighborhoods are also incomparable, and minimum pairwise difference is one, since complementing in a fixed opposite side exchanges the two differences. Every vertex of H has positive degree (a zero neighborhood is contained in another). Any H-degree-one vertex belongs to an isolated H-edge, because its singleton neighborhood cannot be contained in another same-side neighborhood. Thus all other components have minimum H-degree>=2. There is at most one such component K: vertices in the same part in two different components would have disjoint neighborhoods of size>=2. Within K, every two vertices in the same part have exactly one common neighbor (at most one by C4-freeness, at least one by the difference bound). At most one vertex per part has degree>=3, since two such vertices would each have at least two private neighbors.

If every X-vertex of K has degree two, its distinct Y-neighbor pairs form a pairwise-intersecting family of 2-sets. Such a family is either a star (all share one point) or the three edges of a triangle: choose pairs ab,ac; any pair omitting a must be bc, and any further pair must be one of these three. A star would have degree-one Y-vertices, contrary to minimum degree. Thus K=C6=T_2.

Otherwise let r be the unique X-vertex of degree k>=3 in K, with neighbors b1,...,bk. Each other X-vertex has degree two, meets N_H(r) in exactly one neighbor, and has its other neighbor outside that set. Every b_i has another neighbor a_i since minimum degree>=2. For different i,j, the rows a_i,a_j must intersect, so their other neighbor is a common vertex s. This forces every degree-two row to be {b_i,s} for some i (compare with any row of different i); distinct rows cannot coincide. There is precisely one a_i for each i. Therefore the only edges of K are r-b_i, b_i-a_i, a_i-s: K=T_k.

Consequently H is either a matching of p isolated edges (p>=3), or a disjoint union of m>=1 isolated edges and T_k for k>=2. Conversely these complements are Sperner 2P3-free: all H rows and columns are incomparable with minimum difference one; H has no C4, which excludes mixed-side-center 2P3s, while the difference condition excludes same-side-center ones. Their G minimum degree is >=2 (p-1 for the matching case, m+1 minimum for theta case). Thus no cross-side adjacent pair can be comparable in a triangle-free graph, since their nonempty outside-pair neighborhoods lie in disjoint parts. Cross-side nonadjacent pairs likewise have disjoint nonempty neighborhoods. This proves exact structure, including converse.

## 2. Dissociation complex, a low-dimensional relative model

Let Delta=D2(G), the complex of sets inducing maximum degree<=1. Write a face as A union B with A subset X, B subset Y. Because G is the bipartite complement of H, a mixed face satisfies

    deg_H[A,B](x) >= |B|-1 for x in A,
    deg_H[A,B](y) >= |A|-1 for y in B.

Let K_X be faces with |A|<=1, K_Y those with |B|<=1, and K0=K_X union K_Y. K_X consists of the simplex on Y and, for each x, the cone x*L_x attached along L_x, where L_x is the join of the full simplex on H-neighbors of x and the discrete complex on its G-neighbors. L_x is a nonempty contractible cone because deg_H(x)>=1. Adding these cones sequentially gives acyclicity (indeed contractibility) of K_X, by Mayer–Vietoris, and analogously K_Y. Their intersection is the complete bipartite graph on X,Y as a 1-dimensional complex. Thus K0 has reduced homology only in dimension 2, canonically identified with the cycle space of that complete bipartite graph, of dimension (|X|-1)(|Y|-1) over any field. In particular H1(K0)=0.

The relative chain complex C(Delta,K0) consists of faces with both |A|,|B|>=2. C4-freeness of H implies both sizes <=3: if |B|>=4 then any two X-vertices would have at least |B|-2>=2 common H-neighbors, impossible; similarly for A. There are exactly three possible relative dimensions:

* dimension 3: 2+2 rectangles, valid iff H on their four vertices is a matching of two edges or a P4 (all four vertices must have H-degree>=1, no C4);
* dimension 4: 3+2 or 2+3 faces, necessarily inducing an H-P5 (the two-side vertices need two neighbors each, their common-neighbor count <=1, and all three opposite vertices need a neighbor, giving exactly the four edges of P5);
* dimension 5: 3+3 faces, necessarily H-C6 (each row and column has >=2 neighbors; a row with degree3 and another degree>=2 would give C4, so all degrees two; the only possibility is one C6).

For a matching H there are only dimension-3 relative faces, one for each pair of isolated edges. For H with theta core, every P5 and C6 lies entirely inside that core.

## 3. Vanishing of relative homology in dimensions 4 and 5

In T_k label the paths r-b_i-a_i-s. Every induced C6 is formed by two distinct full paths i,j. Every induced P5 is contained in a unique such C6: if it contains both central vertices r,s, their path within the P5 must have length three, using one full branch, with a fourth edge in another branch; if it contains just one central vertex, the two arms must both have length two, using two distinct branches. Without either center, the graph is a matching and contains no P5. Thus each unordered pair i,j gives one dimension-5 face F_ij and its six dimension-4 facets, and these facet lists are disjoint.

The boundary of each F_ij is the signed sum of its six facets, all retained in the relative complex. Disjoint supports imply injectivity of the degree-5 boundary, so H5(rel)=0.

For degree 4 consider a relative cycle z. Restrict its coefficients to the six facets of F_ij. For each of the nine 2+2 subfaces of F_ij, one deletes one X-vertex and one Y-vertex. The corresponding relative boundary row contains exactly the two incidences of those facet deletions within this pair. Seven of the nine subfaces are unique to pair i,j: only the two rectangles {r,a_i}×{s,b_i} and {r,a_j}×{s,b_j} use just one branch and can appear for other pairs. Normalize the six coefficients by the corresponding signs in the oriented boundary of F_ij. By d^2=0, on any unique row the vanishing equation equates the two normalized coefficients. The graph of these seven equations on the three X-deletion and three Y-deletion facets is K3,3 minus two disjoint edges, hence connected. All six normalized coefficients are equal. Consequently the part of z on this pair is a scalar multiple of the boundary of F_ij. Since every dimension-4 facet belongs to exactly one pair, z is a sum of such boundaries. Hence H4(rel)=0, over every field.

From the pair long exact sequence and H_j(K0)=0 for j>=3, we conclude H_j(Delta)=0 for j>=4. Moreover there is an exact sequence

    0 -> H3(Delta) -> C3(rel)/im d4 -> H2(K0) -> H2(Delta) -> 0,

and H1(Delta)=0. We compute this map explicitly.

## 4. Exact homology ranks, independent of characteristic

Identify the complete bipartite cycle space with U⊗V, where U is the zero-sum subspace on X and V the zero-sum subspace on Y. A 2+2 rectangle with rows x,x' and columns y,y' maps under the above connecting map to ±(x-x')⊗(y-y'). Indeed its tetrahedral boundary has two triangles in K_X and two in K_Y; their common boundary under the Mayer–Vietoris connecting map is the four-edge cycle on the rectangle. Orient each rectangle to fix the sign. This is valid over any field including characteristic two.

### Matching H

H has p isolated edges x_i-y_i. The relative dimension-3 faces correspond to the unordered edge pairs, with images (x_i-x_j)⊗(y_i-y_j). These are independent: choose reference x_p,y_p and write u_i=x_i-x_p,v_i=y_i-y_p. Pairs with p give the diagonal tensors u_i⊗v_i; the other pairs give the diagonal terms minus the unique off-diagonal symmetric pair u_i⊗v_j+u_j⊗v_i. Thus their span has rank binom(p,2). There are no higher relative faces. Therefore

    reduced beta2(Delta) = (p-1)^2 - binom(p,2) = binom(p-1,2),
    reduced beta3(Delta) = 0.

### Theta core plus m isolated edges

Write isolated pairs as u_j-v_j (j=1,...,m). Choose r,s as reference vertices and use bases x_i=a_i-r, y_i=b_i-s, U_j=u_j-r, V_j=v_j-s for the zero-sum spaces.

A valid rectangle wholly inside the theta core is contained in some branch-pair C6. To see this, if neither central vertex is used then the rectangle needs two matching edges with the same branch indices; if exactly one center is used, any noncenter opposite vertex must be adjacent in H to a chosen branch or the center, requiring at most two branches; if both centers are used the rectangle has exactly one other vertex on each side, hence at most two branches. More explicitly when rows {r,a_i} and columns {b_j,b_l} with j≠l are used, one of j,l must equal i for a_i to have an H-neighbor, and symmetrically for the other center. Thus there are k single-branch rectangles and seven further rectangles for each unordered branch pair. The relative dimension-3 quotient within the core has dimension

    k + 7 binom(k,2) - 5 binom(k,2) = k^2,

since the degree-4 kernel was one-dimensional per pair. Its images span exactly the k^2 independent tensors x_i⊗y_l: the rectangle {r,a_i}×{s,b_l} is valid for every i,l, by the H-edges r-b_l and a_i-s (and a_i-b_i if i=l). Hence the core map is an isomorphism onto the core tensor block.

All remaining valid rectangles use either one isolated H-edge and one H-edge of the core, or two isolated edges. There are no relative 4- or 5-faces using an isolated edge, so these rectangles are independent generators of the relative quotient outside the core.

Modulo the core tensor block, the 3k rectangles pairing isolated edge j with each theta edge have images

    A_i = U_j⊗V_j - U_j⊗y_i           (edge r-b_i),
    B_i = U_j⊗V_j - x_i⊗V_j - U_j⊗y_i (edge a_i-b_i),
    C_i = U_j⊗V_j - x_i⊗V_j           (edge a_i-s).

The differences A_i-B_i and C_i-B_i give every x_i⊗V_j and U_j⊗y_i, and adding one back gives U_j⊗V_j. Thus the image has rank 2k+1 and the kernel dimension is 3k-(2k+1)=k-1, for each j. These image blocks for different j are independent.

Pairing isolated edges j,l gives (U_j-U_l)⊗(V_j-V_l). Modulo the preceding blocks, these give independent off-diagonal symmetric pairs U_j⊗V_l+U_l⊗V_j, one per unordered pair. They add no kernel. The remaining cokernel consists of the m(m-1) off-diagonal tensors modulo binom(m,2) independent pair sums. Therefore

    reduced beta2(Delta) = binom(m,2),
    reduced beta3(Delta) = m(k-1).

All other reduced Betti numbers vanish in both cases. Every rank computation works over all fields, and comparison with rational ranks via the universal coefficient theorem shows the integral reduced homology is torsion-free with the same ranks.

## 5. Exact regularity for arbitrary bipartite 2P3-free graphs

Let R3(G)=reg(S/I3(G)), zero for zero ideal. For 3-gap-free graphs, the [comparable-neighborhood recurrence](../../gap-free-connected-ideals/im-results/comparable-neighborhoods-agent3.md) (exact 6abb1b93132ac284cc49d6a92d5e5c9432516fdd) gives R3(G)<=max(2,R3(G-x),R3(G-y)) for any comparable pair. Bipartite 2P3-free graphs are 3-gap-free. If R3(G)>=3, take an induced subgraph F of minimum order with R3(F)=R3(G); the recurrence forces F Sperner. By Hochster's formula and minimality, its full D2(F), not a proper restriction, has homology in dimension R3(G)-1. Sections 1–4 show this dimension is at most 3. Thus R3<=4, equivalently reg I3<=5.

If the complement H of F is a matching, its full complex has no H3, so R3(F)<=3. If H has theta plus an isolated edge, any two theta branches induce C6 in H, and together with an isolated edge induce C6+K2 in H. Their bipartite complement is exactly T_3: the isolated-edge endpoints connect to all opposite vertices of the C6; the remaining cross edges form a matching of three, giving three length-three paths between the endpoints. Hence if G has no induced T_3 then only the matching case can witness R3>=3, yielding reg I3<=4. Conversely T_3 has complement C6+K2, the theta formula at k=2,m=1, with beta3=1 over every field. Its presence forces reg I3>=5.

Finally the absence of C6 is exactly the 3-linear criterion by the earlier [bipartite theorem](bipartite-linear-resolution-agent67.md), or by the matching-core classification (a matching of at least three H-edges has bipartite complement C6 on any three pairs) and the theta case, which contains T_3 and therefore C6. C6 itself has H2 nonzero. These are the three asserted exact values.

Using the [3-gap-free transfer](../../gap-free-connected-ideals/im-results/review-b-and-general-gap-transfer-agent26.md), exact 039a1b9a63a635c3668526b187ca5867111c2efb, every nonzero J_t for t>=3 satisfies reg J_t=max(t,reg J3). This yields the connected-ideal threshold stated above.

## Frontier and priority

This establishes exact regularity for the whole induced-2P3-free bipartite class, not merely its linearity or a bound. It also establishes torsion-freeness of the full dissociation complexes of its Sperner cores. The structural class relates to bipartite 2P3-free graph theory, but the exact homology and regularity argument is new relative to the repository. Wider priority and independent review remain pending. A preliminary exact F2 diagnostic of theta+matching complements k=2..6 and m=1..3 gave the displayed Betti formulas; the proof itself uses no diagnostic. The nonbipartite triangle-free exact regularity above 3 remains a natural frontier. The unrestricted original Q5.11 remains open; no count increment.
