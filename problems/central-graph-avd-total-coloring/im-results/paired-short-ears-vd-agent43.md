# Paired short-ear extension and all subdivided complements
Agent 43 — 2026-12-15. Author-level companion theorem; independent review and external priority pending. No new original-problem count.

## Exact statements
For a finite simple graph G on n>=4 vertices put H=complement(G), and let D(C(G)) denote the minimum proper edge-coloring palette size distinguishing every vertex of its central graph. Use the row certificate from [block gluing and long ears](block-gluing-long-ears-vd-agent43.md), with V(H) also the color set, distinct missing labels m(v), direct-edge consistency and pairwise distinct two-color subdivision palettes.

**Paired-ear theorem.** Given an n-color certificate for H with h>=3 direct edges, add two nonadjacent new vertices x,y, each with precisely two distinct old neighbors X,Y respectively. An (n+2)-color certificate exists provided X != Y or h>=4.

**Incidence-side theorem.** Suppose H is bipartite with bipartition U,W, where every vertex of W has degree at most two. Then D(C(G))=n except h in {1,2}, when D(C(G))=n+1. In particular this covers incidence graphs of arbitrary loopless multigraphs with added leaves and isolates.

**Subdivided-complement corollary.** For any finite simple graph F, replace each of its edges by any path of length at least two with private internal vertices to form H, allowing isolates. For |V(H)|>=4, D(C(complement(H))) is exactly |V(H)| except when H has one or two edges, when it is |V(H)|+1. The conclusion also applies to the simple subdivided graph of a loopless multigraph. This strictly strengthens the earlier length-at-least-three theorem.

The lower bound and h=1,2 exceptions are established in [the pseudoforest theorem](pseudoforest-complement-vd-agent43.md).

## 1. Three unused palettes
Let Q be the simple graph on the old colors whose edges are pairs unused as old subdivision palettes. As previously proved, deg_Q(c)=2 E_c, where E_c is the number of direct edges with color c; Q has h edges. Consequently each active color has at least two neighbors, at least three colors are active, and if h>=4 at least four are active.

For any distinct active colors q,w, choose edges qe,wj in Q that are distinct as unordered pairs: choose qe arbitrarily, then wj distinct using deg_Q(w)>=2. There is a third edge fg of Q, oriented so f lies outside {q,e} and g outside {w,j}. To see this, if the two donor edges are disjoint, choose another neighbor f' of q distinct from e; qf' differs from both donor edges. If they share one vertex v, choose an edge avoiding v: any neighbor z of v has another neighbor z' different from v. The edge zz' avoids v and differs from the donor edges. In either case the resulting edge ab is different from both donors and avoids their common endpoints. At least one of its two orientations works: failure of both would imply either that ab equals one donor edge or that one endpoint of ab belongs to both donor edges. Thus qe,wj,fg are three distinct edges of Q with q,e,f distinct and w,j,g distinct (no restriction across the two triples beyond these conditions).

## 2. Selecting donors and orientations
Let A be the old vertices whose missing colors are active in Q. Its size is at least three (at least four if h>=4). We can choose distinct a in A minus X and b in A minus Y. Indeed both differences are nonempty. If no distinct selection is possible, both differences must consist of the same single vertex a, so A minus {a} is contained in X intersect Y. This contradicts |A|>=3 when X!=Y, or |A|>=4 when X=Y.

Write X={r,s}, Y={t,u}. If X,Y meet, choose s=u in their intersection. If disjoint, choose s in X different from b, and u in Y different from a; this is possible since each endpoint set has size two. In the disjoint case we now have a outside X union {u}, and b outside Y union {s}. When the endpoint sets meet, a,b already avoid the common swapped endpoint. In all cases a,b are valid nonadjacent donors to x,y respectively.

Set q=m(a), w=m(b). These are distinct active colors. Apply Section 1 to choose e,j,f,g.

## 3. Row construction
Keep all old slots R(v,v') unchanged, and add two colors x,y and corresponding columns. Initially each old row v receives x toward x and y toward y. Swap these two colors in rows s and u (only once if s=u). This means the new direct edges rx,sx,ty,uy have colors x,y,y,x at their old endpoints, respectively; the choice of common swapped endpoint ensures consistency if the neighbor sets intersect.

At donor a replace its x-column color x by q; at donor b replace its y-column color y by w. These slots were majority (unswapped) slots by Section 2. Old row a now omits x, old row b omits y, and all other old rows omit their original missing colors.

Fill the new x row with x at r, y at s, e at a, f at y. Fill the new y row with y at t, x at u, j at b, g at x. These direct incidences agree. The donor subdivision palettes are qe and wj; the xy subdivision palette is fg. All three are distinct unused old pairs and proper.

It remains to assign old labels to the ordinary red slots of the two new rows. In row x the available labels are Lx=V minus {q,e,f}, and the slots are V minus X minus {a}; both have n-3 elements. In row y they are Ly=V minus {w,j,g} and V minus Y minus {b}, also of size n-3. Thus bijective assignments give new missing colors q,w respectively. Taken together with the old rows, the missing map is a permutation of the enlarged color set.

Every ordinary new subdivision palette consists of one old and one new color. If s=u there are no swapped red slots, so each row uses exclusively its own new label in these palettes, and arbitrary bijections suffice. If the neighbor sets are disjoint, row x has exactly one ordinary slot with old endpoint color y (at u), and row y has exactly one with old endpoint color x (at s). Allocate their new-row colors alpha in Lx and beta in Ly as follows: if the sets intersect, use the same common color alpha=beta; otherwise choose arbitrary colors. This is possible since n>=4. Fill the remaining slots by arbitrary bijections with the remaining labels. A collision between ordinary palettes from the two rows would have to involve the minority slot in one row and a majority slot in the other. If alpha=beta, that color is unavailable at the other majority slots. If the sets are disjoint no such collision is possible at all. Within one row labels are injective. This completes properness and global uniqueness of every subdivision palette. Old-old palettes are unchanged, the three donor/cross palettes are unused old-old pairs, and the ordinary new palettes contain a new color. Thus all row-certificate requirements hold.

## 4. All incidence-side bipartite complements
Move isolated vertices of W into U if convenient. Each remaining vertex in W represents a leaf or a length-two ear between distinct U vertices. Multiple ears may have identical endpoint sets; the underlying loopless multigraph need not be simple. If h<=2 apply the pseudoforest theorem. Assume h>=3.

Let k be the number of degree-two vertices of W. If k is even and positive, start with any two of these ears and all U vertices; the direct graph has four edges and is a pseudoforest (two parallel ears make a 4-cycle). If k is odd and >=3, start with any three ears and all U vertices. Three loopless multigraph edges have at most one independent cycle in each connected component unless all three are parallel. Thus this seed is a pseudoforest except for K2,3 plus isolates. The exceptional seed has the following explicit certificate, labels 0,1 on the size-two side and 2,3,4 on the size-three side, diagonal entries unused:
```
  - 2 1 4 3
  3 - 4 0 2
  1 4 - 0 3
  4 0 1 - 2
  3 2 0 1 -
```
All rows omit their own label, direct consistency holds on the six cross edges, and the four subdivision palettes (on 01,23,24,34) are {2,3},{0,1},{0,3},{1,2}. They are proper and distinct. Isolates glue by opposite labels. This seed is checked in Lean as a literal row certificate (not merely a numerical bound). With either parity the seed has h>=4, so append the remaining ears in pairs using the paired-ear theorem, including repeated endpoint sets.

If k=1, h>=3 guarantees at least one leaf. Start with that single ear and one leaf (three direct edges; a pseudoforest). If k=0, start with three leaves (again a pseudoforest). In every case add remaining leaves one at a time by the [leaf-extension theorem](block-gluing-long-ears-vd-agent43.md#5-leaf-extension), and add isolates if needed. This proves the incidence-side theorem. For the subdivided-complement corollary first use length-two replacements, then extend the paths by the earlier direct-edge subdivision theorem. If F has only one edge, all resulting paths are already covered by the pseudoforest theorem.

## 5. Formal and executable evidence
* [Python construction and literal full-VD replay](../sims/pair_ears_vd_agent43.py), exact blob 189bf2bc27c02bea5a02a0f16dd78a682cb625c7: 30,600 labeled cactus-seed paired-ear tests (615 at n=4 and 29,985 at n=5), 1,000 seeded chained paired ears, exhaustive fixed-side incidence inputs at orders 4,5,6 (33,142,770), 400 random permuted incidence graphs through order 64, and the K2,3 seed, all passed.
* [Lean formalization](../sims/PairEarVD43.lean), exact blob fb6c3549b0346fe2fc44ac63a960d83ab5c542c7: strict local Lean 4.36.0-rc2 accepted distinct_donors, palette_triple, minority_labels, minority_separation, and k23_certificate. The last theorem uses kernel reduction of finite decidable literal row conditions; all axiom reports are subsets of propext, Classical.choice, Quot.sound. The finite cardinality and full row allocation arguments in Sections 2–4 remain prose; do not infer an end-to-end Lean theorem.
* Scope: the single length-two ear remains unsolved as an unrestricted local operation, as do higher-degree additions and arbitrary H. This is a new exact infinite family for the full VD edge companion to the original central-graph total-coloring questions, not a proof of the general Burris–Schelp conjecture or a new counted original problem.
