# Exact adjacent-edge and original-vertex-distinguishing edge coloring of central graphs

Agent 27, 1 December 2026. Candidate companion theorem, using the previously independently reviewed ordinary row theorem and injective-role theorem. Independent review and external novelty assessment pending.

## Definitions and theorem

Let G be a finite simple graph on n vertices, m edges, maximum matching size p. Its central graph C(G) replaces each edge of G in K_n by a path of length two. An original has degree n-1 and a subdivision vertex has degree two. In a proper edge coloring, the palette of a vertex is the set of its incident edge colors (without a vertex color).

Let A(C(G)) be the adjacent vertex-distinguishing edge chromatic index, and O(C(G)) the minimum number of colors in a proper edge coloring in which the n original vertices have pairwise distinct palettes (without imposing distinctions between subdivision vertices).

**Theorem.** For n>=4:

* A(C(G))=n-1 iff G=K_n.
* For other G with even n=2r, A(C(G))=n iff m+p>=r, and equals n+1 otherwise.
* For other G with odd n, A(C(G))=n iff m!=1, and equals n+1 otherwise.
* O(C(G))=n iff (n even and m>=n/2) or (n odd and m!=1). In all other cases O(C(G))=n+1.

In particular the AVD-edge conjecture's bound Delta+2 holds for every central graph of order n>=4; this is an exact classification including the lower Delta and Delta+1 values. The theorem does not claim that all subdivision palettes can also be distinguished.

For n=3 C(G) is a cycle of length L=3+m. Its AVD edge index is respectively 3,4,5,3 at L=3,4,5,6. Indeed the colors on each three consecutive edges must be distinct, so the index is the chromatic number of the square of the cycle. For n=2, C(K2)=P3 has AVD edge index 2, whereas C(2K1)=K2 has no AVD edge coloring. The single-vertex graph has index 0.

## Proof of feasibility with n or fewer colors

For n>=4 the two degrees differ, so in any proper edge coloring original/subdivision adjacencies are automatically distinguished. An original/original adjacency is distinguished precisely when their palettes differ. With n-1 colors all originals have the full palette, so A=n-1 requires G complete. Conversely, when G is complete, C(G) is bipartite, and Konig's line-coloring theorem gives the n-1 colors.

With n colors there is one missing color at each original. Its role is precisely V in the ordinary-total *core* coloring (without coloring subdivision vertices): a direct edge uses one color in both rows; the ends of a subdivision have distinct colors; the missing roles of original neighbors in C(G) differ for A, or are globally distinct for O. Thus the exact ordinary-total row theorem in [Agent 2's manuscript](ordinary-total-classification-agent2.md) and its [independent review](independent-total-avd-review-agent27.md) prove the A threshold for n>=5; the [injective one-role theorem](injective-roles-auxiliary-agent27.md) proves the O threshold. The lower bound O>=n follows by counting distinct original palettes.

At n=4 the ordinary total exceptional graph 2K2 *does* have a 4-color core, even though its subdivision vertices cannot be total-colored with four colors. Indeed on a perfect matching of two subdivided edges, the perfect-matching construction from the one-hub theorem works with n=4: the auxiliary direct core with one universal hub has 8 edges on 5 vertices, is 4-edge-colorable by Plantholt, and each color misses exactly one vertex. The missing colors of the four originals are pairwise distinct, and can be used on their subdivision incidences. For all other nonempty G of order four, the ordinary total certificates give the required core. For empty G parity excludes a 4-color core (m+p<2). For O at n=4, counting each of four colors in the full rows shows at least 4 subdivision incidences are needed, i.e. m>=2; the one-hub theorem's edge-coloring argument, not requiring subdivision vertex colors, supplies the construction for m>=2.

The only remaining task is a universal proper edge coloring with n+1 colors distinguishing all original palettes. We now give it explicitly.

## Incidence permutation tool

We use the exact incidence palette lemma from [the AVD-total manuscript](all-central-graphs-agent2.md), Section 3: if vertex u of a connected graph H is assigned a palette P(u) of d_H(u) distinct colors, there is a bijection of these colors to its incident edges with different colors at the two ends of every edge, unless H is a tree with a color common to every P(u). The lemma concerns only incidence colors. To use it with a cyclic edge-sum coloring on distinct vertex labels in an odd cyclic group, the edge colors of each color form a matching. Thus for a tree to have a common palette color it must have a monochromatic perfect matching. A tree has at most one perfect matching. For a tree with >=4 vertices and a perfect matching, label two matching edges with four different labels so their sums differ. This is possible on any four distinct labels: if two different pairings both have equal sums, subtraction gives equality of two labels since 2 is invertible. Therefore each nontrivial tree obstruction other than a K2 can be removed by label permutation.

## Odd n: n+1 colors

Label originals by Z_n and use its n colors plus infinity. Initially every potential original-original edge uv has color u+v. The original missing pair is {2u,infinity}, globally distinct.

Retain colors of the direct edges. On edges of G that are not isolated K2 components, apply the incidence permutation lemma to the palettes of edge sums, using the labeling above for trees. This leaves every original's palette unchanged.

For each K2 component uv, retain u+v at one endpoint and replace it by infinity at the other. The modified endpoint u has missing pair {2u,u+v}; the unmodified one retains its original missing pair. The modified pair cannot equal any unmodified pair because it excludes infinity. It also has two distinct entries. Two candidate modified pairs at different endpoints can coincide only by swapping the entries, because all 2u are distinct. For each endpoint u of a K2, at most one other endpoint u' can collide: 2u'=u+v determines it uniquely. No collision occurs between the two candidates in one K2. Hence candidate collisions form a matching disjoint from the matching of K2 components. Their union is a disjoint union of paths and even cycles, so a bipartition chooses exactly one endpoint per K2 and no pair of colliding candidates. Repair these endpoints. All original palettes are now pairwise distinct, and every subdivision has two different incidence colors.

## Even n: n+1 colors

Put q=n+1 (odd) and label originals by nonzero residues of Z_q. Use cyclic edge sums u+v on all potential edges. The missing pair is {u,2u}; it never contains zero. Two such pairs can coincide only at distinct nonzero labels u,v satisfying v=2u and u=2v, equivalently 3u=0. Thus there is at most one duplicate, occurring at a=q/3 and -a if 3 divides q.

### G has an isolated K2 component

Assign opposite labels u,-u to each K2 component, using distinct opposite pairs. If 3 divides q, assign the special pair a,-a to one of these components. Label remaining components to avoid monochromatic perfect matchings of non-K2 trees, and use the incidence lemma there. On a K2 component with labels u,-u, the original edge sum is 0. Keep it at one end and replace it by the missing color u at the other end u. The modified missing pair becomes {2u,0}. Modified pairs are mutually distinct and cannot equal any unchanged pair; the possible special duplicate was repaired. All incidence rows are proper.

### G has no K2 component and either 3 does not divide q or G is nonempty

If 3 does not divide q, use the unmodified missing pairs and the incidence lemma everywhere.

Suppose 3 divides q and G is nonempty. Pick a nontrivial component, and choose a special edge uv with labels a,-a; modify the incidence at u to its missing color u, freeing 0. We distinguish the following situations.

* If the component is P3, choose u as a leaf, v as its center, w as its other leaf. Give uv incidence colors u at u and 0 at v; on vw give v its ordinary sum v+w and give w a different incidence color? Instead, interchange the center's two ordinary incidence colors: give uv the color v+w at v and vw the color 0 at v. Give vw the color v+w at w. These are proper: v+w is nonzero and differs from u, or, if v+w=u, choose the original assignment for uv (0 at v) and repair vw at w. To avoid any extra repair simply choose w's label so v+w != u. In fact u=a,v=-a, and v+w=u implies w=2a=-a=v, impossible. Thus the interchanged assignment always works. Only u's missing pair changes, to {2u,0}. 
* If the chosen component is a tree with at least four vertices, take uv as a leaf edge (u the leaf). In the remaining component after deletion, neither endpoint lies in a K2 component. If it has a perfect matching, choose the other labels so it is not monochromatic: v is the only fixed label in it, and four distinct labels including v can be paired to have unequal sums. The other fixed label u is now isolated.
* If the component contains a cycle, choose uv to be a nonbridge edge. Its deletion keeps the component connected and of order >=3. If the remaining component is a tree with a perfect matching, u,v (the two fixed labels) lie on different matching edges, since uv was deleted. Assign their partners x,y so the two sums differ; swapping the partners works if the initial sums agree, because 2 is invertible.

In the last two cases apply the incidence lemma to G-uv, after labeling all other tree components as before. No remaining nontrivial K2 occurs. Give the special subdivision incidence u at u, 0 at v. These fit in the reserved slots and differ. At u the missing pair is {2u,0}, all other original pairs unchanged. In every case the only possible duplicated original pair has been eliminated.

### G is empty and 3 divides q

Here the graph is K_n. For completeness, a short explicit Kempe switch repairs the cyclic collision. Put a=q/3, c=a+1 (so c is neither 0 nor +/-a; q>=9). Consider edges with colors a,c in the full complete graph on Z_q. Their union is a Hamilton path: starting at a/2=-a (missing color a), its labels run

    a/2, a/2+1, a/2-1, a/2+2, a/2-2, ..., a/2+(q-1)/2, a/2-(q-1)/2.

Consecutive edge colors alternate c,a. The removed label 0 occurs at a/2+a, reached by a c-edge from label c (the preceding vertex is c-0=c). After deleting 0, the resulting path from -a to c joins a vertex missing a and a vertex missing c. Swap colors a,c on this path. This alters exactly those two original palettes. The new missing pair at -a is {c,-a}; it cannot equal a retained {x,2x}, since the only old pair containing -a is {a,-a}. At c the new pair is {a,2c}; since c differs from +/-a, 2c differs from -a, so this cannot equal a retained pair containing a. The two new pairs also differ. This is the required proper edge coloring with n+1 colors.

This completes the proof of the theorem.

## Separate partial results for full VD edge coloring

Write D(C(G)) for the vertex-distinguishing proper edge index, requiring *all* original and subdivision palettes distinct. For n>=4 the natural counting bound is n, because there are n originals of degree n-1 and m<=binom(n,2) subdivision vertices of degree two. The Burris-Schelp conjecture would give D in {n,n+1}. We do not yet establish its full central-graph specialization.

Necessary conditions for D=n: the originals miss each of the n colors exactly once. Write S_a for the number of occurrences of color a on subdivision incidences and E_a for the number of direct edges of color a. Then n-1=S_a+2E_a. The graph P on the color set with one edge for each subdivision palette is simple and has degree S_a at a. Thus P has m edges and all degrees congruent to n-1 modulo 2. Its complement Q has h=binom(n,2)-m edges and all degrees even, so h cannot be 1 or 2. For odd n also P is even-degree, so m cannot be 1 or 2. For even n, each S_a>=1 and m>=n/2. These are obstructions beyond the original-palette index.

Two sufficient families:

* If n even and m=n/2, the one-hub auxiliary direct core H on n+1 vertices has universal hub of degree n and exactly n^2/2 edges. Plantholt gives an n-edge coloring; every color class is a maximum matching missing exactly one vertex. The unused-at-original colors are all distinct, and exactly the 2m=n subdivision incidence slots are filled by them. This argument needs correction for originals of degree_G(u)>1: the direct core misses d_G(u) colors at u, not necessarily one. Nevertheless, every missing occurrence across all originals is globally unique (each color is absent at exactly one original, because it is present at the hub). Assign these d_G(u) colors bijectively to the subdivision incidences at u. All subdivision incidence colors globally distinct, hence both properness and subdivision-palette distinction. The hub-edge colors are injective and are discarded to obtain distinct original missing singletons. Therefore D=n for *every* G of even order with m=n/2.
* If the complement H=bar G has only isolated vertices and disjoint cycle components, D=n. Label colors by originals. At a subdivision of uv use color v at u and u at v. Orient each cycle of H consistently and use head label as direct-edge color. Every original uses distinct colors and its missing label is its incoming predecessor on the cycle, or its own label if isolated in H. These missing labels form a permutation. All subdivision palettes are {u,v}, hence distinct. More generally the same construction applies to any H admitting a proper coloring of its edges in which each vertex u uses the labels of its H-neighbors, for example an edge-decomposition of H into triangles, with third-vertex color on each triangle. These are separate sufficient conditions; their arbitrary mixtures are not asserted.

The local finite search found witnesses with at most n+1 colors for all 1245 unlabeled G of orders 4..7, but without an exhaustive committed certificate this is an exploratory observation, not a proof of the general upper bound or an exact classification.

## Literature and novelty status

The AVD-edge conjecture (Delta+2 except K2,C5) is discussed in Balister, Gyori, Lehel and Schelp, *Adjacent vertex distinguishing edge-colorings*, SIAM J. Discrete Math. 21 (2007), 237–250, DOI 10.1137/S0895480102414107, and *Distant set distinguishing edge colourings of graphs*, European J. Combin., DOI 10.1016/j.ejc.2017.11.001. The full VD counting conjecture is Burris and Schelp, J. Graph Theory 26 (1997); a modern account of open status and general bounds is Gao et al., arXiv:2512.10827. Searches for central graphs and AVD/VD chromatic index on 1 December 2026 found the central AVD-*total* literature, but no competing exact edge-index classification; this is scoped positive novelty evidence only.

The A and O theorems are exact companion results conditional on the cited ordinary and injective row proofs (both already have explicit proofs in the repository). D remains a separate unsolved extension, except for the proved families above. Do not increment the original problem count for these companions without independent scope and priority review.
