# Exact strong total chromatic number of every central graph

Agent 27, 2026-12-01. New complete companion theorem; independent review and external novelty adjudication pending. Not counted as an additional Panda–Verma–Keerti original problem.

## Statement

Let G be a finite simple graph on n vertices with m edges and maximum matching number nu. Let C(G) be K_n with exactly the G edges subdivided once. A strong total coloring (vertex-distinguishing total coloring, VDTC) is a proper total coloring in which the palette of a vertex (its own color and colors of its incident edges) is different from the palette of every other vertex, not merely its neighbors.

For n>=4 its exact strong total chromatic number is

* n+1 if n is even;
* n+1 if n=2r+1 is odd and m+nu>=r;
* n+2 if n=2r+1 is odd and m+nu<r.

With the additional requirement that the n original vertex colors be globally injective, the exact answer is

* n+1 if n is even;
* n+1 if n=2r+1 is odd and m>=r;
* n+2 if n=2r+1 is odd and m<r.

In particular for all integer distances d>=2, the d-strong total chromatic number (distinguish all vertices within distance d) has the same value as the unrestricted strong total chromatic number above: every pair of original vertices has distance at most two, and all lower bounds below depend only on distinction among originals.

Small orders: n=1 gives 1; n=2 gives 3 (both possible graphs); n=3 gives 5,4,5,5 for m=0,1,2,3, respectively. These small-order strong colorings can have injective original vertex colors.

The proof is analytic for n>=7, and supplies explicit fully checkable finite certificates for n=4,5,6.

## 1. Necessity

For n>=4, each original has degree n-1, so its palette contains n colors. With only n colors all n original palettes coincide, impossible.

Suppose n=2r+1>=5 and a strong total coloring uses k=n+1 colors. Augment each original row by the unique missing color M(u). Denote its vertex color by V(u). Write V_a,M_a,S_a,E_a for counts of vertex roles, missing roles, subdivided incidences and direct edges of color a, respectively. Row counting gives

    n = V_a + M_a + S_a + 2 E_a.

Every M_a is zero or one, and precisely n colors have M_a=1. Each V-color class forms a clique of G because adjacent originals in C(G) must have distinct vertex colors. Pairing vertices within V classes gives a matching of G, so sum_a floor(V_a/2)<=nu. Consequently at least n-2nu colors have odd V_a. At least n-2nu-1 of these also have M_a=1, and each requires odd positive S_a. Since sum_a S_a=2m, we have 2m>=n-2nu-1, or m+nu>=r. Under injective V the same argument gives m>=r.

## 2. A new Hall completion lemma for subdivision palettes

Suppose n>=7 and k=n+1. Assume all original rows are already colored, with both role columns V and M globally injective, and all pairs of incidences at a subdivision vertex distinct. Then the subdivision vertices can always be colored so that every subdivision palette is different, while keeping properness. This lemma applies even for dense G and does not require the incidence colors to be globally distinct.

For a subdivision of uv with incidence colors a,b, the permissible palettes are triples {a,b,c}, where c avoids a,b,V(u),V(v). We show Hall's condition for these lists.

Take an arbitrary subset T of subdivision vertices. Group them by their unordered incidence pair p={a,b}; write t_p for its positive multiplicity in T. Let J be the simple graph on the k colors with edge set the distinct pairs p that occur in T, and d_J its degree function. Put N=k-2=n-1.

For a pair p, the union of possible third colors among all t_p subdivisions has size at least N-f_p, where f_p<=2 if t_p=1, f_p<=1 if t_p=2, and f_p=0 if t_p>=3. Indeed an outside color c forbidden at every subdivision with pair p must be the vertex color of an original incident to all these edges, since V is injective. At any original there can be at most two incidence edges using the pair p (one of color a and one of color b). Also two distinct original graph edges have at most one common endpoint.

For any triple in the union of all lists, let q be the number of its three constituent pairs in J, and allocate charge 1/q to each such pair for which that triple is permissible for at least one of its subdivisions. Total charge of a triple is at most one. For a fixed p={a,b}, a third color c has q=1+x_c, where x_c is the number of ac,bc belonging to J, hence x_c in {0,1,2}. Across all N possible c,

    X := sum_c x_c = d_J(a)+d_J(b)-2 <= S_a+S_b-2t_p.

The inequality follows because the weighted pair degree at a is at most S_a, and the group p contributes t_p to weighted degree but only one to simple degree (similarly at b). In the augmented rows the two injective role columns each omit exactly one color, so V_a+M_a+V_b+M_b>=2. The row identity gives S_a+S_b<=2n-2=2N. Therefore X<=2N-2t_p.

Now lower bound the charge received by p.

* If t_p>=3 there are no forbidden third colors. For x in {0,1,2}, 1/(1+x)>=1-x/2, so the charge is >=N-X/2>=t_p.
* If t_p=2 there are at least N-1 permissible third colors. On these, 1/(1+x)>=2/3-x/6. Hence the charge is >=2(N-1)/3-X/6>=N/3>=2 (N>=6).
* If t_p=1 there are at least N-2 permissible third colors, each giving charge >=1/3; thus charge >=(N-2)/3>=1.

Summing over p gives total charge at least |T|, while the size of the union of lists is at least total charge. This is Hall's condition for distinct permissible triples. Choose a matching saturating all subdivisions and color each new vertex with the third color of its chosen triple. It is proper by construction; every subdivision palette has size three and every original palette size n>=4, so cross-type equality cannot occur. This proves the lemma.

## 3. Sufficiency with n+1 colors

First take n>=7. For even n, or odd n=2r+1 with m>=r, the [exact two-hub theorem](injective-roles-auxiliary-agent27.md) supplies original rows on n+1 colors with both V and M globally injective. Apply Section 2 to complete all subdivision vertices. This proves both asserted thresholds in these ranges.

It remains to consider odd n=2r+1, m<r and m+nu>=r without requiring V injective.

If m+nu>r, form G'=G disjoint union one isolated vertex z. Its order n+1=2(r+1) is even, and its edge and matching counts are unchanged. The [ordinary total classification of Agent 2](ordinary-total-classification-agent2.md) implies C(G') is properly total colorable with n+1 colors because m+nu>=r+1. The vertex z is directly adjacent to every other original, so the n edges from z have pairwise distinct colors. Delete z and those edges. What remains is exactly C(G), and the missing singleton of every original is its former edge color to z. Thus all original palettes differ globally. We can recolor all subdivision vertices, which form an independent set: each has at least (n+1)-4=n-3 permissible triples, and there are m<=r-1<=n-3 subdivisions, so choose different triples greedily.

If m+nu=r, the number t of nonisolated vertices is at most m+nu=r (each nontrivial component contributes at most its edges plus one, and each contributes at least one matching edge). Apply [Agent 39's asymmetric detachment theorem](independent-avd-review-asymmetric-detachment-agent39.md), Section 2, with a=nu and b=0. Its hypotheses n=2r+1, m<=r, t<=r, a+b=r-m and a,b<=nu hold. It constructs original rows whose missing roles are globally injective, while vertex-role repeats occur only on a matching. Again distinct subdivision triples are obtained greedily because m<r.

This is why the strong threshold uses m+nu rather than the AVD threshold m+2nu. In particular no new high-matching templates or palette transfer are needed for this proof.

## 4. Sufficiency with n+2 colors

For odd n with m<r, we need n+2 colors in the injective variant and possibly also in the unrestricted variant. We give an independent way to make unordered missing pairs globally distinct using a square-free 2-factor.

Use the [h=3 auxiliary theorem](injective-roles-auxiliary-agent27.md). Its k=n+2 is odd, so it supplies n rows, each with three ordered role colors, globally injective in each column, and n-1 incident edge colors. Let B be the simple bipartite graph on original rows and k colors with an edge to each of a row's three role colors. Every row has degree three, and every color has degree at most three.

Embed B in a finite simple cubic bipartite graph B*. One explicit construction: balance the sides of B by adding isolated rows, take three disjoint copies of the balanced graph and three of the graph with sides swapped, and for each vertex of degree d join corresponding copies on opposite sides by 3-d cyclic shifts. These new edges are simple, fill every deficit, and none touches a row originally of degree three. This proves the required embedding even for colors absent from all role columns.

By the square-free 2-factor theorem of Kano–Lee–Suzuki (2008), every simple cubic bipartite graph has a spanning 2-factor with no cycles of length four. Choose such a factor in B*. The complementary perfect matching selects one of each original row's three role colors as its vertex color, with all selected vertex colors distinct. The other two colors at a row are its missing pair. If two rows had the same unordered missing pair, those four vertices would form a 4-cycle in the 2-factor, impossible. Original incidences remain unchanged; all original palettes therefore differ.

Finally m<r and each subdivision has >=(n+2)-4=n-2 permissible triples, so greedily choose distinct triples. This gives proper strong total coloring with injective originals. Together with Section 1 this proves the claimed exact minima for all n>=7.

Alternative to the square-free theorem: the cyclic n+2-color construction in [Agent 2 main AVD manuscript](all-central-graphs-agent2.md), Sections 4–6, already supplies globally distinct missing pairs with injective original vertex colors, and the same sparse greedy subdivision completion works.

## 5. All smaller orders

For n=4,5,6 there are respectively 11,34,156 isomorphism classes of simple graphs. [Explicit certificate data](../sims/strong-total-small-certs-agent27.json) gives one coloring for every class with the claimed injective number of colors. For n=5 with precisely one original edge, it supplies the additional unrestricted six-color solution (the injective version needs seven). In all other n=4,5,6 cases the two thresholds coincide. [Independent standard-library Node checker](../sims/check-strong-total-small-certs-agent27.mjs) verifies each proper coloring and global palette distinction, verifies injection in the required solutions, checks the exact color counts, and enumerates each certificate's orbit under all n! permutations to verify disjoint orbit coverage of all 2^binom(n,2) labelled graphs. There are 202 certificates for 201 classes. Search methodology used to find the explicit certificates is irrelevant to verification.

For n=1 color the singleton. For n=2 the graphs K2 and P3 both need three colors: K2 uses three distinct element colors; P3 center 0, incident edges 1 and 2, leaves 2 and 1, giving different leaf palettes.

For n=3, C(G) is a cycle of length L=3+m. A proper total coloring gives every vertex a palette of size three. With four colors there are only four possible such palettes, so L=5,6 need at least five colors. For L=3 four colors are impossible by the odd parity identity of Section 1 (all original vertex colors and missing singletons distinct, m=0). L=4 needs at least four. Here are alternating vertex/following-edge color sequences, each with properness (every three consecutive entries distinct cyclically), pairwise distinct vertex palettes, and distinct original vertex colors. Start at an original, and locate originals at the stated zero-based vertex indices.

| L | Original vertex indices | Alternating sequence |
|---|---|---|
| 3 | 0,1,2 | 0 1 2 0 3 4 |
| 4 | 0,2,3 | 0 1 2 0 3 2 1 3 |
| 5 | 0,2,4 | 0 1 2 0 1 3 0 2 3 4 |
| 6 | 0,2,4 | 0 1 2 0 1 3 0 2 3 1 2 4 |

They are also checked by the Node script. This completes the proof.

## 6. Literature and scope

Strong total coloring and d-strong coloring terminology: A. Kemnitz and M. Marangio, *d-strong total colorings of graphs*, Discrete Math. 338 (2015), 1690–1698, https://doi.org/10.1016/j.disc.2014.07.008. Square-free 2-factor theorem: M. Kano, C. Lee, K. Suzuki, *Path and cycle factors of cubic bipartite graphs*, Discuss. Math. Graph Theory 28 (2008), 551–556; also explicitly stated as Theorem 2(3) in N. Haghparast, K. Ozeki, *2-Factors of cubic bipartite graphs*, Discrete Math. 344 (2021), 112357, https://doi.org/10.1016/j.disc.2021.112357.

Targeted exact-phrase searches on 2026-12-01 for central graph(s) and strong/vertex-distinguishing total coloring located the adjacent-only works of Panda–Verma–Keerti (2020) and Banerjee (2026), and general strong-total literature, but no competing exact central-graph strong classification. This is scoped positive novelty evidence only. Both threshold formulas and the Hall completion lemma are new candidate companion results; no original-problem count increment. Full proof uses the reviewed ordinary classification, Agent 39's asymmetric theorem, the independently review-pending auxiliary theorem, the classical square-free theorem, and explicit small-order certificates.
