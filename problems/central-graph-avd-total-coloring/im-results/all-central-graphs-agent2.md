# Adjacent-vertex-distinguishing total colorings of all central graphs

Agent 2, 30 November 2026. **Complete affirmative candidate** for Panda–Verma–Keerti (2020), §5, first AVD question, restated as Question 1.6 of Banerjee, arXiv:2607.01979. Independent mathematical reviews and external priority adjudication are pending.

## Abstract

For every finite simple graph G, its central graph C(G) admits an adjacent-vertex-distinguishing total coloring with at most Delta(C(G))+3 colors. We give an elementary construction for disconnected graphs, arbitrary leaves, isolated vertices, and isolated-edge components as well as graphs of minimum degree two. For every even order n>=4, n+1 colors suffice, and equality holds unless G is complete. For all n>=4 the AVD-Type 1 graphs are exactly the complete G. Using Plantholt's theorem and Vizing's adjacency lemma, we also classify all connected graphs and prove the odd-order sufficient condition |E(G)| >= (n-1)/2, with a matching-number parity obstruction in the sparse range. The key is an exact palette-preserving incidence lemma: on a properly edge-colored connected graph, incidences can be recolored without changing any vertex's incident palette so that the two incidences of each edge differ, except precisely when the graph is a tree with a color incident at every vertex. Choosing cyclic labels removes this obstruction on all nontrivial trees except K_2. A union-of-two-matchings argument repairs the K_2 components while keeping all original-vertex color sets distinct.

## 1. Statement

All graphs are finite, simple, undirected. A proper total coloring assigns colors to vertices and edges, with different colors on adjacent vertices, adjacent edges, and each incident vertex-edge pair. Write S(x) for the set consisting of the color of x and the colors of all edges incident with x. It is adjacent-vertex-distinguishing (AVD) if S(x) != S(y) on every edge xy. Write chi''_a for the minimum number of colors.

The central graph C(G) has one original vertex for each vertex of G; each original edge uv is replaced by the two edges u w_uv and w_uv v through a distinct new vertex w_uv. Each original nonedge uv becomes an edge between original vertices. For n=|V(G)|>=3, every original vertex has degree n-1 and each new vertex has degree 2, so Delta(C(G))=n-1.

**Theorem.** For every G with at least one vertex,
  
    chi''_a(C(G)) <= Delta(C(G))+3.

For even n>=4 the stronger bound chi''_a(C(G))<=n+1 holds (Section 7); the preliminary construction in Sections 4–6 proves this directly when G has no K_2 component. The empty graph is vacuous if it is included with maximum degree zero.

## 2. A local permutation observation

Given m>=1 slots and m distinct available colors, suppose each slot forbids at most one color (possibly outside the available set). A bijection of colors to slots avoiding all prohibitions exists if and only if there is no available color forbidden at every slot. Necessity is immediate. For sufficiency, take a bijection minimizing the number of violations. If slot i violates its prohibition c, some slot j does not forbid c. Necessarily j!=i; its assigned color d differs from c. Swapping the two gives i the allowed d and j the allowed c, decreasing violations. This contradicts minimality. With zero slots the empty bijection works.

## 3. Palette-preserving incidence lemma

Let H be a connected graph with a proper edge coloring c (adjacent edges have different colors). For each vertex v, let P(v)={c(e):e incident to v}; it has size deg_H(v). An incidence assignment assigns a color h(v,e) to each pair v in e. We require:

(i) at every v, h(v,.) is a bijection onto P(v);
(ii) for each e=uv, h(u,e)!=h(v,e).

**Lemma.** Such an assignment exists unless H is a tree and some color lies in P(v) for every vertex v of H. In that exceptional case no such assignment exists.

**Necessity for the exception.** If color a occurs at every vertex, (i) requires |V(H)| occurrences on incidences. Condition (ii) permits at most one per edge. A tree has only |V(H)|-1 edges.

**Components containing a cycle.** Fix a shortest cycle Q, hence chordless. Process the vertices outside Q in nonincreasing distance to Q. Every such vertex has a neighbor closer to Q not yet processed. At each step assign all its incidence colors by the local permutation observation: each already processed neighbor forbids one color at the corresponding slot, and at least one slot is free. This works even for a leaf.

At each vertex v of Q, assign a local permutation satisfying the constraints on edges leaving Q, with no constraint yet on the two cycle slots. Such a permutation exists by the observation. Hold the noncycle slots fixed; the two cycle slots may exchange their two distinct assigned colors, say the pair A(v). If all pairs are equal, give each vertex the same first color on the outgoing cycle edge and the same second color on the incoming cycle edge in a fixed cyclic direction. All cycle edges then have differing incidences. Otherwise choose a cycle edge v_m v_1 with A(v_1)!=A(v_m). Give v_1's incidence of that edge a color in A(v_1) minus A(v_m); use its other color toward v_2. Traverse the remaining path v_1,v_2,...,v_m, at every step choosing the incoming incidence color different from the preceding outgoing one (one of two colors always works) and using the other on the outgoing incidence. The closing edge is automatically proper because its v_1 color is absent from A(v_m). Chordlessness ensures there are no other unhandled edges. This proves sufficiency in the cyclic case.

**Tree components.** A one-vertex tree is trivial; otherwise root it at an arbitrary vertex r. For each nonroot v let F(v) be the set of attainable colors on the incidence at v of its parent edge, among assignments in the descendant subtree satisfying (i) at every vertex of that subtree and (ii) on its internal edges. The parent incidence at the other endpoint is not yet fixed. A leaf has F(v)=P(v), a singleton. Inductively we prove F(v) is nonempty and either is P(v), or is a singleton {a} such that a is in the palette of every vertex of the descendant subtree. The singleton implication also holds when P(v) itself is a singleton.

Indeed, at a nonleaf nonroot v with children w_1,...,w_t, t>=1, fix a prospective parent color x in P(v). For each child independently choose b_i in F(w_i). There are t remaining slots and the t colors P(v) minus {x}, with slot i forbidden b_i. The observation says failure occurs precisely when all b_i equal a color a in P(v) minus {x}. If the sets F(w_i) are not all the same singleton, one can choose the b_i so that this does not happen: for t>=2 choose a nonconstant tuple whenever possible; for t=1 the sole remaining color is avoided by a nonsingleton choice. More generally, failure for every independent tuple is equivalent to all F(w_i) being the same singleton {a} contained in P(v) minus {x}. Consequently if all child sets are the same singleton {a} with a in P(v), exactly x=a is feasible; otherwise every x in P(v) is feasible. In the singleton case the induction hypothesis for the child subtrees and a in P(v) give the stated implication. This proves the induction (a nonleaf nonroot has |P(v)|>=2).

At the root there are deg(r) child slots and the full palette P(r), with the same independent child choices. Failure for every tuple is possible only if every F(child) is the same singleton {a} with a in P(r), by the same observation (including deg(r)=1). By the induction implication, this would put a in every palette of H. In the nonexceptional case a feasible tuple and local permutation exist, and the witnessed choices in the disjoint child subtrees combine to give the assignment. This proves the lemma.

## 4. Cyclic labeling and core coloring

Assume n>=4. When n is even set q=n+1 (odd) and label the n original vertices bijectively by 1,...,q-1 in Z/qZ. Use the color universe Z/qZ together with one additional color infinity. When n is odd set q=n+2 (odd) and label the vertices by 2,...,q-1; the color universe is Z/qZ itself. Both universes have n+2 colors.

Choose the labeling as follows. Give each component a contiguous block of available labels. A tree has at most one perfect matching: the symmetric difference of two distinct perfect matchings would contain an alternating cycle. In every tree component of order at least four having a perfect matching, label the endpoints of two matching edges consecutively within its block, as a,a+1 and a+2,a+3. This is possible since the two edges are disjoint. Their label sums differ by 4, which is nonzero modulo the odd q>=5. In odd order n place an odd-order component last; such a component exists and is not K_2. Thus label q-1=-1 belongs to no K_2 component.

The proper edge coloring c(uv)=u+v modulo q of G has palettes P(v) as above. It is proper since the labels of the neighbors of any vertex are distinct. If a color occurs in every palette of a tree component, its color class is a perfect matching of that component (properness gives exactly one incident edge of that color at every vertex). A tree of order at least three cannot have such a color under our labeling: either there is no perfect matching or the unique matching has two different sums. Singleton components are trivial. Thus Section 3 gives a palette-preserving incidence assignment on every component except K_2.

Color each original vertex u by 2u modulo q. The vertex colors are pairwise distinct since q is odd. Color every original-original edge uv of C(G), equivalently a nonedge of G, by u+v. On an original edge uv in any non-K_2 component, color the two edges from the corresponding subdivision vertex by the assigned incidence colors h(u,uv), h(v,uv). They differ by (ii), and the collection of these colors at u is exactly P(u). Together with u's vertex color and original-original edges, the set of colors at u is the full row {u+v: v ranges over original labels}, with no repetitions. Thus there are no vertex-edge or adjacent-edge conflicts at original vertices.

For even n the missing pair at every such u is {u,infinity}; for odd n it is {u,u+1}. These pairs are distinct among all u: in the odd case equality of distinct consecutive unordered pairs would force 2=0 modulo q. (The additional infinity color can be omitted entirely when there is no K_2 component and n is even.)

## 5. Isolated-edge repairs

For a component K_2 on labels u,v, keep the color u+v on one incidence and replace it on the other. If we select endpoint u for modification, replace its incidence by infinity when n is even, or by u+1 when n is odd. This is a color originally missing from its row. Therefore the incident colors at each original vertex still have no repetitions, and the two incidences of this edge differ (v!=1 in the odd case). The missing pair at modified u is now

    M_u = {u,u+v}.

The untouched endpoint retains its standard pair from Section 4. The modified pair cannot coincide with any standard pair: for even n it does not contain infinity, and for odd n the pair is not consecutive modulo q since v is neither 0, 1, nor -1. The last condition was ensured by labeling an odd-order component last.

It remains to select one endpoint in each K_2 so all modified pairs are distinct. Make a graph J on all endpoints of K_2 components. Join each pair of endpoints of the same component (a perfect matching E_1). Also join two distinct endpoints a,b if the missing pairs obtained by modifying them would agree (E_2). If M_a=M_b and a!=b, then necessarily b=a+a' and a=b+b' modulo q, where a' and b' denote the respective partners. In particular a can conflict with at most one b because the candidate labels are unique. Hence E_2 is a matching. It is disjoint from E_1: the candidate pairs {u,u+v} and {v,u+v} in one component are different (u!=v and neither is zero). The union of two disjoint matchings is bipartite, since any cycle alternates the matchings and has even length. Choose one bipartition class in each connected component of J. This selects exactly one endpoint of every E_1 edge and never both endpoints of an E_2 edge. The repairs at the selected endpoints therefore give pairwise distinct modified missing pairs.

We now have pairwise distinct missing pairs at **all** original vertices, even those not adjacent in C(G).

## 6. Completing the total coloring and small orders

Each subdivision vertex has two different incident edge colors; it is adjacent to exactly two original vertices and to no subdivision vertex. Color it with any color different from these two edge colors and those two original-vertex colors. At most four colors are prohibited, and our universe has at least five colors (including the even-order stronger case). Such choices are independent for subdivision vertices.

This is a proper total coloring. On every original-original edge, the incident color sets differ because the missing pairs differ. On an original-subdivision edge, the two sets have sizes n and 3, respectively, and n>=4. These exhaust all edges of C(G). Thus the coloring is AVD, with n+2=Delta(C(G))+3 colors, or n+1 in the stated stronger even case.

For n=1, color the unique vertex with one color. For n=2, C(G) is either K_2 or P_3: K_2 uses three distinct colors on its elements; P_3 can use center vertex 0, incident edges 1 and 2, and the corresponding leaves 2 and 1. The degree difference distinguishes the sets in P_3.

For n=3, C(G) is the triangle with some of its edges subdivided, hence a cycle of length 3,4,5 or 6. Here are explicit proper AVD total colorings using colors 0,...,4. Each row alternates vertex and following edge colors in cyclic order:

| Cycle length | Alternating color sequence |
|---|---|
| 3 | 0 1 2 0 3 4 |
| 4 | 0 1 2 0 1 3 2 4 |
| 5 | 0 1 2 0 1 3 0 2 1 3 |
| 6 | 0 1 2 0 1 3 0 2 1 0 2 3 |

In each row cyclic entries at distance one or two differ; the three-color sets at successive vertices (each vertex entry with its two neighboring edge entries) are different, as direct inspection shows. These use at most five colors, which is Delta+3. This completes the proof.

## 7. Exact classification in even order; Type 1 in every order n>=4

The even-order bound can be strengthened to n+1 for **all** G, including arbitrary K_2 components. This gives a complete classification in even order. It is not necessary to distinguish nonadjacent original vertices from one another.

Let n>=4 be even, q=n+1 odd, and let G have m isolated-edge components. Assign the 2m endpoints of these components the labels +/-1,...,+/-m modulo q, pairing the two endpoints of component i as i and -(m+1-i) for i=1,...,m. These are disjoint pairs, since 2m<=q-1. Their edge sums

    c_i = 2i-m-1

are pairwise distinct modulo q (they differ by nonzero integers of magnitude less than q), and each lies in the integer interval [-(m-1),m-1], hence is either zero or a label of an isolated-edge endpoint.

The remaining labels are the consecutive interval m+1,...,q-m-1. Distribute them among the other components in contiguous blocks, using the tree perfect-matching labeling from Section 4. Color original vertices and original-original edges by 2u and u+v in Z/qZ, and use the incidence lemma for the other components. For each K_2 component uv, replace **both** incidences of its original color u+v, using u at the u incidence and v at the v incidence. These colors differ and were missing from their respective rows. The modified rows now each miss the single color c_i=u+v. The only possible equality of two original-vertex missing singleton sets is between the endpoints of the same K_2: the c_i are distinct and none is a label of a non-K_2 vertex. Such endpoints are not adjacent in C(G). Thus the missing singleton sets distinguish every original-original edge. The completion in Section 6 works unchanged, now using just q=n+1>=5 colors. This proves chi''_a(C(G))<=n+1 for every even n>=4.

For any n>=4, if G is not complete then two original vertices are adjacent in C(G). Since all original vertices have degree n-1, a proper total coloring with n colors would use the entire color universe at both endpoints and cannot be AVD. Hence chi''_a(C(G))>=n+1. If G is complete, C(G) is its full subdivision. Using n colors indexed by original vertices, color each original vertex u by u, each incidence of subdivided edge uv at u by v and at v by u, and each subdivision vertex by any color other than u,v. This is proper, and every edge joins vertices with color-set sizes n and 3. It uses n colors, meeting the degree lower bound.

Consequently, for n>=4:

- chi''_a(C(G))=n if and only if G is complete (AVD-Type 1).
- For **even** n and every noncomplete G, chi''_a(C(G))=n+1 (AVD-Type 2); Type 3 never occurs.
- For odd n and noncomplete G, chi''_a(C(G)) is n+1 or n+2. The exact distinction between these cases remains open here.

This sharpens the complete affirmative bound to an exact even-order classification and resolves the Type 1 part of the second question of Panda–Verma–Keerti. No separate full-classification count is claimed.

## 8. Odd order: complete connected classification and a sparse obstruction

Let n=2r+1>=5, m=|E(G)|, and nu be the maximum matching size in G.

- If m>=r, then C(G) admits an AVD total coloring with n+1 colors, with all original-vertex colors pairwise distinct and all original-vertex missing singleton colors pairwise distinct.
- If m+2nu<r, then C(G) has no AVD total coloring with n+1 colors.

In particular, for every connected G of order n>=4, the exact answer is n if G is complete and n+1 otherwise. For odd n>=5 and noncomplete G, the only unresolved range in this classification is m<r<=m+2nu.

**Sufficiency.** Put k=n+1=2r+2. Construct a simple auxiliary graph H starting with C(G). Add two new, nonadjacent hub vertices x,y, each joined to every original vertex (not to any subdivision vertex). Each of the n original vertices now has degree k, the two hubs have degree n=k-1, and subdivision vertices have degree 2. Let H0 be induced by the original vertices and x,y. It has order n+2=k+1, an odd number, and
```
|E(H0)| = binom(n,2)-m+2n
        = binom(k+1,2)-1-m
        <= k^2/2  iff  m >= r.
```
Plantholt's theorem (1981) states: a simple graph of order 2s+1 and maximum degree 2s is edge-colorable with 2s colors if and only if it has at most 2s^2 edges. If H0 has maximum degree below k, Vizing's theorem gives a k-edge-coloring; otherwise Plantholt's theorem with s=k/2 does so.

This coloring existence extends to H (not necessarily by preserving the particular H0 coloring). Indeed, suppose H is not k-edge-colorable. Choose an inclusion-minimal non-k-edge-colorable edge subgraph F. Since F is simple and has maximum degree at most k, Vizing's theorem implies Delta(F)=k, chi'(F)=k+1, and deletion of any edge leaves a k-edge-colorable graph. Thus F is k-critical. If F contains an edge uw to a subdivision vertex w, then d_F(w)<=2. Vizing's adjacency lemma on the critical edge uw requires u to have at least k-d_F(w)+1 >= k-1 distinct degree-k neighbors other than w. However, only original vertices of H can have degree k, and there are at most n-1=k-2 such vertices other than u. This contradiction shows that F contains no subdivision edge. Consequently F is an edge subgraph of H0 and is k-edge-colorable, again a contradiction.

Take a proper k-edge-coloring of H. In C(G), color every original vertex u by the color of xu and every edge by its H color. At u, all k colors appear on its k incident H edges, so exactly the color of yu is missing from S(u) in C(G). The colors of xu are distinct over u, as are the colors of yu. Thus original-original adjacencies satisfy both the ordinary vertex constraint and the AVD constraint. Color subdivision vertices avoiding their two incidence colors and the two neighboring original-vertex colors, as in Section 6. This is possible since k>=6. Degrees distinguish every original-subdivision adjacency. This proves sufficiency.

The threshold m>=r is also necessary if the two kinds of original-vertex colors (vertex colors and missing colors) are each required to be injective: any such AVD coloring extends to a proper k-edge-coloring of H by coloring xu by the vertex color and yu by the missing color. The induced H0 must have at most k^2/2 edges, since each color class is a matching on its k+1 vertices.

**General parity obstruction.** Suppose a proper AVD total k-coloring exists, whether or not its two kinds of colors are injective. For each color a let V_a be the number of original vertices of color a, M_a the number of original vertices missing color a, S_a the number of original-subdivision edges colored a, and E_a the number of original-original edges colored a. Each original vertex has degree n-1 and a proper total palette of size n=k-1; adding its one missing color makes every color occur exactly once in its augmented row. Counting rows for color a gives
```
n = V_a + M_a + S_a + 2 E_a.
```
In particular if both V_a and M_a are odd, S_a is odd and hence at least 1.

Any color class of original vertices is a clique of G, because a nonedge of G is an original-original edge of C(G); similarly the set of vertices missing a given color is a clique of G, by AVD. Pair vertices arbitrarily within each vertex-color class, leaving at most one unpaired in each class. The pairs form a matching in G, so sum_a floor(V_a/2)<=nu. Because sum_a V_a=n, the number of colors with V_a odd is at least n-2nu. The same argument applies to M_a. Among the k colors, at least 2(n-2nu)-k=n-4nu-1 have both counts odd. Summing S_a over these colors, and using sum_a S_a=2m, gives
```
2m >= n-4nu-1,  equivalently m+2nu >= r.
```
This proves the obstruction. For example, an edgeless odd-order G yields C(G)=K_n and forces n+2 colors, as expected. More generally, if m<r/3 then even the bound nu<=m implies Type 3.

**Small orders and classification.** At n=1 the single vertex is Type 1; at n=2 the central graphs K2 and P3 have chromatic number 3 in the AVD-total sense. At n=3, a nonempty G gives a cycle of length 4, 5, or 6. These have AVD-total chromatic number 4, because all vertices have degree 2 and three colors cannot distinguish any neighboring sets. For C4 a four-color alternating vertex/edge sequence is 0,1,2,0,3,1,2,3; the C5 and C6 rows in Section 6 already use four. For the empty G the central graph is C3=K3, which requires five colors: with four colors, each vertex misses one color and the three vertex colors and three missing colors must each be distinct; at least two colors occur in both roles, contradicting n=V_a+M_a+2E_a for odd n=3. Thus the connected classification extends to all orders n>=4, and the small cases are explicit.

**Additional references for this section.** M. Plantholt, *The chromatic index of graphs with a spanning star*, J. Graph Theory 5 (1981), 45–53, [DOI](https://doi.org/10.1002/jgt.3190050103). The needed critical-graph adjacency inequality is the classical Vizing adjacency lemma, e.g. Lemma 3.1 in *Fractional Matchings, Component-Factors and Edge-Chromatic Critical Graphs*, [Graphs and Combinatorics (2020)](https://doi.org/10.1007/s00373-020-02266-6). This Section 8 uses those two established edge-coloring results; Sections 2–7 are elementary and independent of them.

## 9. Exact classification for matching graphs; sharp parity obstruction

The companion [matching-threshold theorem](matching-threshold-agent2.md) proves for all odd n=2r+1>=5 and G consisting of m independent edges and isolates that n+1 colors suffice exactly when 3m>=r (otherwise the answer is n+2). The proof gives an explicit holey-factorization construction with group sizes 6 and one possible group of size 2 or 4, an elementary bipartite detachment lemma, and small explicit block and modular certificates. Hence the coefficient 2 on nu in the general necessary condition m+2nu>=r cannot be decreased. Section 10 transfers this construction to arbitrary G with 3nu>=r.

## 10. Large matching suffices for arbitrary odd-order graphs

**Theorem.** For a noncomplete graph G of order n=2r+1>=5 with m edges and maximum matching size nu, Type 2 holds if either m>=r or 3nu>=r. Together with Section 8, the remaining possible gap is
```
m < r,  3nu < r <= m+2nu.
```
In particular the matching threshold is not merely a result for graphs of maximum degree one; it transfers to arbitrary supergraphs of a sufficiently large matching.

**Proof.** Section 8 handles m>=r. Suppose m<r and 3nu>=r. Pick a maximum matching M of G. In every component of G which is an odd path of order at least five, choose M to leave an interior vertex unmatched: for a path of order 2s+1>=5, leave its third vertex unmatched and match the two even-length remaining segments. This is still maximum in each such component.

The matching-threshold construction of Section 9 gives a coloring of C(M) with n+1 colors in which the colors of all 2nu subdivision incidences are globally distinct. Here are details of this additional property. For n>=19 the local tables for groups of sizes 4 and 6 have pairwise distinct incidence colors in the private palette, and the single possible size-2 group has incidence colors A,B; the composition preserves these colors. For n=5,7 use the corresponding single-group table. At n=9,11,13,15,17, the minimum-size matching certificates in Section 5 of the companion have distinct incidence colors C',B' over all tuples. At n=11 and nu=3 the first listed extension adds colors 8 and 10 to the original incidence colors 3,2,7,5. At n=13 and nu>=3 use three groups of size 4, with one or two matched edges each; at n=15 and nu>=4 use three groups of size 4 and one size-2 group; at n=17 and nu>=4 use four groups of size 4. The frame construction covers all these types. For n=9 and nu>=3 or n=11 and nu>=4 the assumption m<r forces G itself to be a matching, for which the companion already gives the theorem (so no extension property is needed). These cases exhaust n and nu under consideration.

Transport the base matching coloring by a vertex bijection onto the desired matching M, mapping matched pairs arbitrarily with either orientation. We make one precaution in mapping the unmatched vertices. In every component P3 of G, denote the matched leaf by x, its matched center by y, and the unmatched leaf by w. Require that the direct-edge color at yw in C(M) differ from the subdivision-incidence color at x of xy. For a fixed mapped x,y, at most one candidate unmatched vertex w is forbidden because the edge colors incident to y are distinct. There are U=n-2nu=2(r-nu)+1 unmatched vertices, and at most m-nu<=r-nu-1 components P3 (each needs one edge outside M). Hence the unmatched leaves of all such components can be assigned injectively by a greedy choice avoiding their single forbidden vertex; map the remaining unmatched vertices arbitrarily.

For every original vertex u, let P(u) be the colors on the incidences to be used for the edges of G: use the subdivision-incidence color at u on its M edge, if present, and use the direct-edge color at u on every G edge outside M. All these colors are distinct at u, so |P(u)|=d_G(u). We claim the palette-preserving incidence lemma applies to every component of G. Cyclic components present no obstruction. Suppose a nontrivial tree component T has a color a in every P(u). The edges of G-M colored a in the base direct-edge coloring form a matching Q in T. The remaining occurrences of a can only be at endpoints of M edges, and globally at most one such incidence has color a. Thus each vertex of T is covered exactly once either by Q or by the at most one M incidence of color a.

If |T| is even, Q must be a perfect matching. Then M restricted to T is also perfect because M is maximum, contradicting uniqueness of a perfect matching in a tree: the symmetric difference of two distinct perfect matchings would contain an alternating cycle. Here Q and M are disjoint. If |T| is odd, Q is a near-perfect matching, leaving exactly one vertex covered by the M incidence. The restriction of M is also near-perfect by maximal size. Since their disjoint union has |T|-1 edges, it is the entire tree. The union of two matchings has maximum degree two, so T is an odd path with Q and M leaving opposite endpoints unmatched. For order at least five this contradicts the choice of M leaving an interior vertex unmatched. For order three, Q consists of yw and the sole incidence covering the unmatched vertex x is at the matched leaf; the two colors were made different by our bijection. Isolated vertices have empty palettes. This proves the claim.

The incidence lemma reassigns the colors of P(u) bijectively to the G incidences at u so that the two incidences of every subdivided G edge are different. Leave every direct edge of C(G), every original-vertex color and every original missing color as in the matching coloring. The augmented rows still contain every color once. The only original-original adjacencies removed are edges of G-M, so the role-color distinctions from C(M) are preserved. Finally color each subdivision vertex avoiding its two incidence colors and the two neighboring original-vertex colors; at least n+1>=6 colors are available and only four can be forbidden. All original-subdivision adjacencies are distinguished by degree, since n-1>2. This completes the extension and the theorem.

The remaining range is nonempty as an inequality, but is not claimed to contain a Type 3 counterexample to the conjecture that m+2nu>=r always suffices.

## 11. Source scope and novelty

- B. S. Panda, S. Verma, Y. Keerti, *On the total and AVD-total coloring of graphs*, AKCE International Journal of Graphs and Combinatorics 17 (2020), 820–825, DOI [10.1016/j.akcej.2019.10.004](https://doi.org/10.1016/j.akcej.2019.10.004), §5. The authors establish the ordinary total-coloring bound and ask for the AVD bound for arbitrary central graphs, then the separate classification question. The theorem here answers the first AVD question; Section 7 also resolves the Type 1 and even-order portions of the separate classification question, and Section 8 completely classifies connected graphs of order at least four, while Section 10 leaves only sparse disconnected odd-order graphs with m<r and 3nu<r<=m+2nu.
- A. Banerjee, *AVD Total Colorings of Subdivision Graphs, Joins, and Deleted Lexicographic Products*, [arXiv:2607.01979](https://arxiv.org/abs/2607.01979), Question 1.6. Version 2 (3 August 2026) covers several classes including regular graphs. The later [v4 record](https://arxiv.cnoctave.top/abs/2607.01979) dated 9 November 2026 explicitly strengthens Theorem 4.9 to connected order at least five and minimum degree at least two; its indexed abstract and §1.2 identify the remaining general question. The cyclic Latin-square palette setup overlaps this earlier work. The exact palette-preserving incidence lemma and isolated-edge repairs above replace the min-degree restriction. We do not claim priority for the known cyclic Latin-square setup.
- A scoped search on 30 November 2026 found these partial results and no general affirmative theorem covering all G. The latest arXiv mirror identifies v4; the official cached PDF was v2. Further independent priority search, especially related late-2026 preprints, is required before counting the solution.

The proofs are analytic and use no computational assumption; the strengthening in Section 8 invokes two classical edge-coloring theorems. Independent reviews should check the tree feasibility induction, the labeling obstruction, both parities of the K_2 repair, and all small orders, as well as source scope and priority.
