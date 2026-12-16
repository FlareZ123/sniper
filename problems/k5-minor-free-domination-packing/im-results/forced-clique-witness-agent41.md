# Forced clique covers, strict four-coloring and three-limited witnesses

Agent 41, 2026-12-01. Analytic candidate companion to Cames van Batenburg, arXiv:2607.13424v1, Q4.1. Independent review and comprehensive novelty assessment pending. No new original-problem count. The unrestricted girth-eight factor-two problem remains open.

## 1. Statements

Write alpha(J), theta(J), nu(J) for the independence, vertex clique-cover, and matching numbers of a finite simple graph J. All clique covers can be converted to partitions into no more cliques.

**Theorem A (strict coloring and additive clique cover).** Every nonempty K5-minor-free J with no two triangles sharing an edge has a proper four-coloring in which at least one vertex may be assigned either of two colors with all other colors fixed. In particular alpha(J) >= ceil((|V(J)|+1)/4), and chi_f(J)<4. Moreover theta(J)<=2 alpha(J)-1.

**Theorem B (forced cliques).** In such a graph J prescribe disjoint cliques of sizes 1,2,3, with t_i of size i; also allow t_0 empty groups, each incurring unit external cost. If U is the set not in any prescribed clique, then

    t_0+t_1+t_2+t_3+theta(J[U])
      <= 2 alpha(J)+floor((3t_0+2t_1+t_2-1)/3).

In particular any prescribed disjoint triangles can each be used as one cover piece, with the remaining vertices covered by cliques, while retaining the additive factor-two bound. A deficit of at most three in the prescribed witness sizes relative to triples retains factor two.

**Theorem C (planar three-limited witness).** Let G be planar of girth at least seven, X a nonempty target set inducing a graph of maximum degree at most one. Let the big neighborhoods be N[v] intersect X of size at least four. If their incidence matrix is balanced, then gamma_X<=2 rho_X-1. Thus arbitrary overlapping triple neighborhoods are permitted, and this includes every independent or matching-induced X with all neighborhoods of size at most three. It also holds if each big neighborhood has at least three targets private to it relative to the other big neighborhoods. No restriction is placed on target degrees in G.

More generally let W_r be the minimum cost of a cover of X by neighborhoods of size >r (cost r each) and singleton targets (cost 1), L_r the maximum cardinality of an r-limited subset of X (every closed neighborhood contains at most r members), d_r=W_r-L_r. For any optimal W_3 cover with chosen centers C and uncovered targets U, and any maximum 3-limited T, put u_0=|U minus T|. Then in the setting of C, without balancedness,

    gamma_X <= 2 rho_X + floor((d_3+2u_0-1)/3).

The set U is itself 3-limited. If T is instead a maximum 3-limited set containing U and D=W_3-|T|, then gamma_X<=2rho_X+floor((D-1)/3). Thus D<=3 suffices for factor two.

**Theorem D (capacity-two gap).** For arbitrary K5-minor-free G of girth >=7 and nonempty X, with no restriction on the target-induced graph,

    gamma_X <= 2 rho_X + floor((d_2-1)/2).

Consequently d_2<=2 suffices for factor two even without the exact certificate. If every large neighborhood is a triple, d_2 is exactly the transversal number minus matching number of that triple hypergraph. The corresponding identity holds for W_r-L_r when all big neighborhoods have size r+1.

## 2. A low-degree vertex in a planar leaf

We prove A for K5-minor-free graphs, not just planar graphs. A plane graph with no adjacent triangles has, in every connected component of order n>=4, at most (12/5)(n-2) edges: every facial triangle is a distinct triangle, and these use disjoint edges; other face walks have length >=4 (a facial 2-walk would be the isolated K2 component). Thus 3f_3<=m and 2m>=4f-f_3. Euler gives the claimed inequality. The components of order 1,2,3 have respectively at most 0,1,3 edges. Summing yields the convenient weaker bound 2m <= (24/5)(n-1) for every nonempty such planar graph, connected or not.

Take a Wagner tree decomposition of an edge-maximal K5-minor-free supergraph on the vertices of J, with planar triangulation and eight-vertex Wagner graph bags, clique adhesions of size at most three. Prune redundant leaf bags with empty interior. If there is a planar leaf with parent adhesion S, split along separating triangles as necessary so S is facial (when |S|=3); this can be done throughout the tree, reassigning each attached bag to a piece containing its entire adhesion. In a resulting nonredundant leaf every interior vertex has all its J incidences inside the bag. A Wagner leaf has interior degree <=3. A single planar bag with no parent has a vertex of degree <=4 by the preceding density bound.

For a planar leaf with nonempty S, suppose all its interior vertices have J-degree at least five. Keep just real J edges within the leaf and the adhesion clique edges, making any missing ones virtual. Complete S to a designated facial triangle B with dummy vertices if needed, in a face incident with the adhesion edge or vertex. Components disjoint from B are real plane graphs of min degree >=5, impossible. In the component containing B let t>0 be the number of interior vertices, i the number of interior-interior edges, e the number of cross edges from B to the interior. This plane graph is connected, each boundary vertex has degree >=2, and all interiors retain degree >=5. The inner faces have number i+e-t+1 and total boundary length 2i+2e+3. If f_3 of these are triangles,

    2i+2e <= 4t-1+f_3.

Let k be the number of inner triangular faces using a virtual edge. Each such face contains precisely one boundary edge, not the entire triangle B (the designated face and another B face cannot both exist with a connected nonempty interior); hence k<=3. Real triangular faces are distinct and edge-disjoint, using only real edges. There are at most i+e+3-k real edges, since at least k boundary edges are virtual. Thus

    3 f_3 <= i+e+3+2k <= i+e+9.

Combining gives 5(i+e)<=12t+6. On the other hand 2i+e>=5t, so t+5e<=12 and e<=2. The real induced planar interior graph, still with no adjacent triangles, has 2i<=(24/5)(t-1). Therefore 5t<=2i+e<5t, contradiction. This proves there is a leaf interior vertex of degree <=4. The boundary argument uses only real incidences and explicitly allows virtual edges and size-one/two adhesions.

## 3. Folding the neighborhood and strict independence

At any vertex v of J, the graph induced by N(v) is a matching plus isolated vertices: a vertex with two neighbors inside N(v) would produce two triangles sharing its edge to v.

Choose the low-degree interior v above. If degree <=2, any four-coloring leaves at least two colors for v. If degree three, two neighbors a,b are nonadjacent. Contract the path a-v-b into one vertex, dropping loops. This is a minor, hence K5-minor-free and four-colorable. Lift the coloring to J-v by giving a,b the merged color; v then sees at most two colors. (Any added adjacency from the third neighbor to the merged vertex only strengthens the constraints.)

If degree four, v lies in a planar bag (a Wagner interior is at most cubic). Its neighbors in cyclic order are a,b,c,d, using the plane embedding of the real bag with virtual parent adhesion edges retained. The two noncrossing pairings (ab,cd) and (ad,bc) cannot both contain a real edge of J, because every edge of the first pairing shares an endpoint with every edge of the second, whereas J[N(v)] is a matching. Choose a pairing with neither pair adjacent in J. Delete v, add the two paired edges along disjoint arcs in the small deleted-star neighborhood, and contract them. This is planar within the bag, and neither contraction identifies adjacent real vertices. If an added edge was already virtual, contracting either copy has the same effect. The image of the parent adhesion remains a clique in the graph with virtual edges. In the rest of the augmented Wagner decomposition, identify any two adhesion vertices that have been merged, by contracting their existing clique edge (if no such pair, leave the rest unchanged). This remainder is K5-minor-free by minor closure. The modified planar leaf and remainder glue along the image clique of size <=3, so their union is K5-minor-free; deleting virtual edges preserves that property. If there is no remainder the quotient is simply planar. The Four Color Theorem with Wagner's theorem supplies a four-coloring of the quotient. Lift it to J-v: the two pairs are monochromatic and no original adjacency is lost except those incident with v. Hence v sees at most two colors.

In every case take the four independent color classes on J-v and add v to two classes whose colors are absent from its neighborhood. The sum of their sizes is n+1, proving strict alpha. The same proof works with arbitrary nonnegative vertex weights by applying it to the induced support of positive weights; the four independent sets have total weight strictly greater than the support weight. For each normalized nonnegative weight vector, maximum independent weight is therefore >1/4; this continuous function has a minimum on the compact simplex, and the minimum is still >1/4. The LP dual characterization of fractional chromatic number yields chi_f(J)<4 for each finite J. No uniform fractional gap over this graph class is claimed.

## 4. A matching-barrier covering device

For a graph F of order u let delta=u-2nu(F) be its matching deficiency. The Tutte-Berge formula gives S subset V(F) with delta=odd(F-S)-|S|. In any maximum matching, every vertex of S must be matched into a distinct odd component of F-S, the even components are perfectly matched, the assigned odd components are perfectly matched after their single cross-edge endpoint is removed, and the remaining delta odd components have near-perfect internal matchings. Indeed at least odd(F-S)-|S| odd components have no cross-matching edge and leave a vertex unmatched; equality in this lower bound forces all these assertions. In particular the pair/singleton cover has cost sum_K ceil(|K|/2) over components K of F-S, counting a cross matching edge as part of its assigned component.

If F is four-colorable, ceil(|K|/2)<=2alpha(K) for every component; independent sets from different K unite, so u-nu(F)<=2alpha(F).

Suppose, in addition, we have an additive clique-cover bound theta(K)<=2alpha(K)-1 for each of the delta unassigned odd components (e.g. by induction for proper induced subgraphs). Keep the matching edges covering S and the assigned/even components, and replace the pair cover of each unassigned component by its additive clique cover. This yields

    theta(F) <= 2 sum_K alpha(K) - delta <= 2alpha(F)-delta.  (1)

The formula also holds when F is empty, with cost zero. For triangle-free K5-minor-free F the additive bound follows immediately from the 3-color theorem of Naserasr-Nigussie-Skrekovski (Discrete Math. 309 (2009), 5789-5798, DOI 10.1016/j.disc.2009.04.032): for every nonempty component K, ceil(m/2)<=2alpha(K)-1. For m=1,2 trivial; m=3 triangle-freeness gives alpha>=2; m>=4 use ceil(m/2)<=2ceil(m/3)-1 (check six residues). A maximizing barrier in a nonempty graph has at least one nonempty component.

## 5. Proof of the additive clique-cover theorem

Suppose Theorem A's additive bound fails, and choose a smallest nonempty counterexample J in the hereditary class. It is connected, since component bounds add. The preceding four-color matching bound gives theta(J)=2alpha(J); put a=alpha(J), n=|V(J)|. Strict coloring gives n<=4a-1.

If matching deficiency delta>=2, the barrier S is nonempty because J is connected, and all its components are proper induced subgraphs. Their additive bounds follow by minimality, so (1) gives theta(J)<=2a-delta, contradiction. Thus delta<=1. Since 2a=theta(J)<=(n+delta)/2, necessarily delta=1 and n=4a-1.

J contains a triangle Q, by the triangle-free additive case. Remove its three vertices; F=J-Q has order 4a-4, even. If F has a perfect matching (including the empty case), theta(F)<=2a-2. Otherwise its deficiency delta' is even and >=2; every barrier component is a proper induced subgraph of J, so (1) gives theta(F)<=2alpha(F)-delta'<=2a-2. Add the one clique Q in either case to obtain theta(J)<=2a-1, contradiction. This is why the strict n/4 saving alone, applied only to the pair cover, was insufficient: triangle deletion and the additive covers of unmatched barrier components supply the remaining unit.

## 6. Prescribed cliques and deficit

For Theorem B first omit the t_0 empty groups. Put a=alpha(J), h=t_1+t_2+t_3, u=|U|, delta=u-2nu(J[U]), k=delta+t_1-t_3, D=2t_1+t_2. The total cover cost C=h+theta(J[U]) satisfies, by the pair cover and strict coloring,

    2C <= 2h+u+delta = |V(J)|+k <= 4a-1+k.

By (1), now using Theorem A on all unassigned components, C<=h+2a-delta=2a+D-k. Let j=C-2a (an integer). These inequalities imply 2j+1<=k<=D-j, hence 3j<=D-1. Thus C<=2a+floor((D-1)/3). Restoring t_0 empty groups increases the bound by t_0, exactly adding 3t_0 to D in the floor. This proves B, including all boundary cases U empty and no prescribed groups.

## 7. Transfer to planar target graphs

Let T be a nonempty 3-limited subset of X in the setting of C. Its conflict graph J_T joins pairs at distance <=2 in G. Remove all edges with both endpoints outside T. Each outside vertex has at most three T neighbors; replace its star by a triangle if degree three, an edge if degree two, and omit it otherwise. This preserves planarity by the local star-to-triangle replacement in the plane embedding. The target-induced graph is a matching, so there is no two-edge path through a target joining two other targets. The resulting simple planar graph is exactly J_T.

Every triple of pairwise-conflicting targets has a common closed-neighborhood center: the union of three shortest paths between them uses at most six edges, so is a tree by girth >=7; three vertices of tree pairwise distance <=2 share such a center. Since G[T] is a matching, the center of a conflict triangle is outside T and adjacent to all three. Two distinct triangles sharing edge ab would have different outside centers (one center has at most three T neighbors), giving a 4-cycle through a,b. Thus J_T has edge-disjoint triangles. Every clique of J_T has size <=3 (a K4 contains adjacent triangles), and can be covered in G by one center (triangle by the preceding argument, pair by distance <=2, singleton by itself). Also alpha(J_T)<=rho_X.

Given an optimal W_3 cover with selected big centers C and uncovered U, each T target in X minus U belongs to some C center. Assign it to one of them. The assigned witness groups are disjoint cliques of J_T, of sizes 0..3, and their total size is |T minus U|. The witness deficit is

    D=3|C|-|T minus U|.

The unassigned vertices of J_T are exactly U intersect T. Apply B, using each chosen center as one cover piece for its witness group (including empty groups), and cover the remaining U intersect T by cliques realized as G centers. The actual chosen centers cover all of X minus U, not merely their witness groups. Add singleton centers for U minus T. Hence

    gamma_X <= 2rho_X + floor((D-1)/3)+|U minus T|.

For maximum T, W_3=3|C|+|U| gives d_3=D+|U minus T|, proving the displayed gap formula. Optimality of W_3 implies U is 3-limited: if a big center sees >=4 U targets, select it and remove those singleton pieces to strictly lower cost. Thus a maximum 3-limited extension of U exists, proving the conditional-gap formula.

If the big-neighborhood incidence A is balanced, stack it with the identity as B, capacities b=3 for big rows and 1 for singleton rows. The primal max 1^T t subject to Bt<=b, t>=0 and dual min b^T y subject to B^T y>=1, y>=0 have integral optima by the balanced covering TDI theorem of Fulkerson-Hoffman-Oppenheim (1974, DOI 10.1007/BFb0121244), exactly as in the [capacity-two proof](two-limited-certificate-agent41.md#4-exact-integral-duality-characterization). Thus W_3=L_3, d_3=0, and the gap identity forces D=|U minus T|=0. This proves C. Alternatively select all big centers and three of their private targets relative to the other big centers, together with all uncovered targets. Every big neighborhood contains exactly its chosen three witnesses, all other neighborhoods have at most three targets, so D=0 and U subset T without any optimization.

The proof also applies in a nonplanar G whenever its relevant 3-limited conflict graph is K5-minor-free with edge-disjoint triangles; the planar rank-three replacement itself is not asserted to preserve exclusion of a K5 minor in arbitrary nonplanar G.

## 8. Capacity-two gap and exact uniform-edge gap

For arbitrary nonempty X in K5-minor-free G of girth >=7 choose an optimal W_2 cover with h big centers and uncovered U, so W_2=2h+|U|. A maximum matching of the conflict graph on U has m edges and s=|U|-2m unmatched vertices, the latter an independent set and hence s<=rho_X. Cover U by m pair centers and s singleton centers. This gives

    2gamma_X <= 2h+2|U|-2m = W_2+s.

A maximum 2-limited T has triangle-free K5-minor-free conflict minor by the [earlier witness theorem](two-limited-certificate-agent41.md#2-two-limited-conflict-graph-is-a-triangle-free-minor), with strict alpha >=ceil((|T|+1)/3) by [strict three-coloring](strict-coloring-mixed-subdivision-agent41.md). Consequently L_2<=3rho_X-1. Substituting W_2=L_2+d_2 proves D.

If all big neighborhoods have size r+1, let H be this hypergraph. The complement of a maximum r-limited subset is a minimum transversal, so L_r=|X|-tau(H). In a selected family of k big edges with union V', weighted savings over singleton cover are |V'|-rk. Order the edges within each connected component of their intersection graph by a spanning-tree traversal. The first adds r+1 vertices and each subsequent edge adds at most r, so the savings are at most the number of components. One edge from each component is a disjoint matching, giving savings <=nu(H). A maximum matching attains exactly nu(H) savings. Therefore W_r=|X|-nu(H), d_r=tau(H)-nu(H). This works also with repeated rows.

A loose five-cycle of rank r+1 edges (five shared cyclic targets and r-1 private targets per edge) is a planar incidence graph of girth ten. It has tau=3, nu=2, W_r=5r-2, L_r=5r-3. Thus capacity-three equality is not automatic even for planar large-only incidence; the gap version genuinely extends it. Disjoint copies, or copies joined by additional pair neighborhoods (which do not affect big incidence), yield arbitrarily large gaps; the result does not assume these gaps vanish in all planar graphs.

## 9. Diagnostics and scope

[Exact replay](../sims/forced-clique-witness-agent41.py) with Python/NetworkX tests all 362 nonempty K5-minor-free graph-atlas graphs with edge-disjoint triangles (8 nonplanar, exact contraction-based K5-minor filter), including 141,708 disjoint forced-clique selections, with independent bitmask recurrences. It also tests 1,881 sampled planar girth>=7 incidence graphs (1,295 mixed matching targets, 457 rank<=3), and explicit loose odd cycles of rank three and four with gap one. All assertions passed. The random generator happened to give zero weighted gaps in those 1,881 cases, so the deliberate odd-cycle cases are necessary tests of positive gap. The previous [11-target obstruction replay](../sims/two-limited-certificate-agent41.py) was also executed successfully: planar rotation system, girth 8, gamma=rho=5, L=8,W=9, 1,146 two-limited sets and none yielding the certificate. No computational inference is used in the proofs.

Prior art: Tutte-Berge matching formula, Wagner/Four Color, balanced matrix TDI, and triangle-free K5-minor-free 3-coloring are classical. Scoped search 2026-12-01 located Munaro, *Bounded clique cover of some sparse graphs*, Discrete Math. 340 (2017), 2208-2216, DOI 10.1016/j.disc.2017.04.004 (subcubic and maximum-degree-four results), and Kelly et al., *The Independence Ratio of 4-Cycle-Free Planar Graphs*, DOI 10.1002/jgt.70020 (uniform strict ratio under stronger triangle/4-cycle or triangle/5-cycle adjacency restrictions). Neither was used as a proof of A. The strict one-vertex folding, virtual-boundary transfer, additive triangle-deletion argument and prescribed-witness deficit appear new in this scope; comprehensive external priority and independent mathematical review remain necessary. No claim of a uniform independence ratio gap or a solution of the unrestricted optimum.
