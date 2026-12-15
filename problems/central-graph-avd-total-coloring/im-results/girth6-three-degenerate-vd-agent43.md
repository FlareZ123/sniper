# 3-degenerate direct complements of girth at least six

Agent 43, 2026-12-15. Author-level companion theorem; independent mathematical reviews and external priority not yet adjudicated. No original-unit count increase.

## Theorems

Let C(G) be the central graph of an n-vertex simple graph G, and put H=bar G, so H is the direct (unsubdivided) graph. Let D be the full vertex-distinguishing proper edge chromatic index (all vertex palettes different).

**Theorem A.** If H is 3-degenerate and has girth at least six (including forests), then for n>=4,
- D(C(G))=n+1 if |E(H)|=1 or 2;
- D(C(G))=n otherwise.

Moreover for n>=5 and |E(H)| not in {1,2}, the n-color certificate can be chosen with at most three direct edges of every color. The direct maximum degree is unrestricted: incidence graphs of Steiner triple systems provide unbounded examples.

**Theorem B (protected reservoir).** Let J be any triangle-free 3-degenerate graph, disjoint from a graph H having a full row certificate with at most three direct edges per color and 24<=|E(H)|<3|V(H)|. Then H disjoint union J admits a full row certificate, also with direct multiplicity at most three. In particular J may have any number of quadrangles and arbitrarily high maximum degree; a 2-degenerate graph with at least 24 edges is one possible H.

Use the row representation, unused palette graph Q, missing permutation m, and literal checker from [the 2-degenerate theorem](two-degenerate-vd-agent43.md). In particular |E(Q)|=|E(H)| and deg_Q(c)=2 E_c where E_c is the number of direct edges of color c. Thus the bound E_c<=3 gives even degrees at most six in Q. The n-color counting lower bound and the exact exceptional h=1,2 values were proved there; it suffices to construct rows.

## A sharper bounded-degree donor lemma

Let Q be a simple graph with all degrees even and at most six. For distinct active colors c,d, call them compatible if there exist disjoint Q-edges ce,df. Equivalently, S=N_Q(c) minus {d} and T=N_Q(d) minus {c} admit distinct representatives. Both are nonempty. They fail precisely when S=T={s}, i.e. c,d have degree two, are adjacent, and share their other neighbor.

Consequently equality or incompatibility partitions active colors into classes of size at most three: a singleton, an incompatible pair, or an entire degree-two triangle. Indeed, if c is incompatible with both d and s, its two neighbors are d,s and each must have exactly the other two as neighbors. For a singleton the direct-edge capacity is at most three (E_c<=3); for an incompatible pair or triangle each color has E_c=1. Hence each class accounts for at most three direct edges.

**Lemma.** For any compatible c,d and any forbidden set F of at most five colors, if |E(Q)|>=24 there are three pairwise disjoint Q-edges ce,df,qp with q outside F.

**Proof.** Call a Q-edge xy away from c,d blocking if S minus {x,y}, T minus {x,y} no longer admit distinct representatives. This happens precisely if one set is empty or both are the same singleton. If the asserted donor fails, every nonblocking edge away from c,d lies entirely in F, since either endpoint outside F could serve as q. There are at most ten such edges.

We count the union of edges incident to c or d and the blocking edges away from them. The possible unordered size pairs (|S|,|T|) are as follows (odd sizes exactly when c,d are adjacent).

| Sizes | Incident edges | Blocking edges at most | Reason |
|---|---:|---:|---|
| 1,1 | 3 | 10 | Distinct singleton neighbors; each has at most five edges away from c,d |
| 1,3 | 5 | 6 | At most five meeting the singleton, plus its complementary pair in the 3-set if present |
| 1,5 | 7 | 5 | Only edges meeting the singleton |
| 2,2 (equal sets) | 4 | 8 | Each common neighbor has two edges to c,d, hence at most four others |
| 2,2 (different sets) | 4 | 3 | The two whole pairs, or the two distinct noncommon elements |
| 2,4 | 6 | 1 | Only the entire smaller pair |
| 2,6 | 8 | 1 | Only the entire smaller pair |
| 3,3 | 7 | 3 | Common surviving singleton requires identical 3-sets; three deleted pairs |
| 3,5 | 9 | 0 | Both nonempty, larger survives with >=3 |
| 5,5 | 11 | 0 | Both survive with >=3 |
| 4,4 | 8 | 0 | Both survive with >=2 |
| 4,6 | 10 | 0 | Both survive with >=2 |
| 6,6 | 12 | 0 | Both survive with >=4 |

Every total in the middle two columns is <=13. Thus failure forces |E(Q)|<=13+10=23. This proves the lemma.

## Degree-three move with independent neighbors

Suppose an old row certificate has E_c<=3 and h>=24. Add a new vertex z with three direct neighbors N={r,s,t}, independent in the direct graph, each with at least two old direct neighbors outside N. Then extend the certificate with E_c<=3.

Choose two old direct edges at each vertex of N, six distinct edges in all. Form the disjointness graph L of these edges: adjacency means vertex-disjoint. Every edge in L has at least one neighbor among each of the other two groups (their two outside endpoints are distinct), so delta(L)>=2. If disconnected, L consists of two triangles, each containing exactly one edge from each group. Fix one edge in the first triangle. It would have to meet both edges of the second triangle from the other two groups. Because its N-end cannot meet them, both would have to share its outside endpoint, contrary to their disjointness. Thus L is connected.

If every adjacent pair of L had incompatible or equal colors, all six colors would belong to a single compatibility-obstruction class. That class accounts for at most three direct edges, contradiction. Choose vertex-disjoint old edges r-a and s-b of compatible colors c,d. Their four endpoints and the third neighbor t are five distinct vertices. Use the donor lemma with F={m(r),m(s),m(t),m(a),m(b)} to get disjoint Q-edges ce,df,qp with q=m(w) and w outside those five vertices.

Now apply exactly the [two-repair-and-donor extension](subcubic-vd-agent43.md): recolor r-a and s-b to z, assign r-z color c and s-z color d, and t-z color z. The red pairs a-z, b-z, w-z receive palettes ce,df,qp respectively (old-row colors c,d,q), and other new red pairs receive z plus distinct old colors. Old row w now omits z and new row z omits q; the other omissions are unchanged. Explicitly fill the unassigned old slots of row z with the old colors outside {c,d,e,f,q,p}. The slots and colors have equal cardinality, all direct and red equalities and inequalities hold, and no new red palette duplicates an old one. The new direct color z occurs three times; old colors keep the same direct multiplicities. This is the claimed extension.

## Girth-six boundary avoids a new finite search

If a graph has minimum degree >=3, girth >=6 and some vertex u of degree >=4, let v be any neighbor. The depth-two branches from both sides of the rooted edge uv are all distinct: any collision would give a cycle of length at most five. Thus there are at least
2+(3+2)+2(3+2)=17 vertices. If n>=18, the graph has h>=27 edges.

At n=17, suppose h<=26. The minimum degree and presence of a degree-four vertex force h=26, exactly one vertex u of degree four and all others degree three. Its rooted-edge tree occupies all 17 vertices: first layers of sizes 3 and 2, and second layers of sizes 6 and 4. Every additional edge must run between the second layers of the opposite sides: all other pairs have tree distance <=4, so an added edge there would close a cycle of length <=5. But the six leaves on one side each need two additional incidences, total 12; the four on the other each need two, total 8. This is impossible in a bipartite graph between those two layers. Hence h>=27 also at n=17. The argument works for disconnected graphs, since the tree then lies in one component.

A cubic graph of girth >=6 has n>=14 by the same rooted-edge argument (2+4+8=14). Every connected cubic graph of girth >=6 has a certificate with direct multiplicity <=3: for n=14 this follows from the existing 620-type cubic base replay, using its one-vertex degree-three repair, and for n>=16 from the previous subcubic proof. In that proof the old graph after deleting a vertex of a connected cubic graph is 2-degenerate, with cap two; its two- or three-repair extension gives cap three. The exceptional pendant five-vertex block in that proof cannot occur in a triangle-free graph. For multiple cubic components use disjoint row gluing, whose color sets are disjoint, preserving the cap.

## Proof of Theorem A

Induct on n>=5, excluding h=1,2, with h=0 immediate from opposite labels. For 5<=n<=7 the graph is 2-degenerate: any induced subgraph of minimum degree >=3 and girth >=6 would have at least 14 vertices by the rooted-edge tree. Thus the earlier bounded base theorem applies, even with cap two.

For n>=8 take a minimum-degree vertex z of degree <=3 (3-degeneracy). All induced smaller graphs preserve the hypotheses.
- Degree zero: append opposite-label incidences, preserving the cap and old h.
- Degree one: h>=ceil(n/2)>=4, so the old graph has at least three edges. Use the established universal leaf move, which preserves old multiplicities up to relabeling and adds a new color once.
- Degree two: h>=n. If either neighbor has degree two, remove z and that neighbor to expose a length-three ear. Its old endpoints are distinct because there are no triangles. Use the earlier length-three-ear move, relabeling an old color with E_c<=2 to the color used on the middle direct edge. Such a color exists because a 3-degenerate graph on m>=3 vertices has fewer than 3m edges. New colors occur once and that old color increases by one. Otherwise both neighbors have at least two old neighbors outside the pair (no triangle). The old short-ear theorem applies, adding a new color twice and preserving the old direct multiplicities. The smaller graphs here have at least five vertices and at least three edges.
- Degree three: if the whole graph is cubic, use the bounded cubic argument above. Otherwise some vertex has degree >=4. The girth-six boundary proof gives h>=27, so after deleting z the unused palette graph has at least 24 edges. The three neighbors are independent, each has at least two old direct neighbors outside N. Apply the degree-three extension.

This proves the bounded certificate. The n=4 cases are already covered by the exact 2-degenerate theorem (a diamond cannot have girth six). The h=1,2 upper bound is also inherited from that theorem, not from an n-color certificate.

## Proof of Theorem B

Induct on the size of J, keeping the certified H protected and using a minimum-degree vertex of the remaining J. The base J empty is the given certificate. Degree zero or one and the two types of degree-two moves work just as above (the protected graph ensures at least 24 edges and enough vertices at all times). If the length-three-ear move needs an old color of multiplicity <=2, it exists: the protected graph has h_H<3 n_H, and any induced graph J' of J has at most 3|V(J')| edges. Thus h_H+h_J'<3(n_H+n_J'). At minimum degree three, N is independent, its members have at least two old neighbors outside N, and the protected H alone provides the 24 unused pairs. The degree-three extension works, whether or not J' is cubic. No small-order exception arises. All steps preserve E_c<=3. A 2-degenerate reservoir with at least 24 edges has the required cap and strict edge inequality by the earlier theorem.

## Computational replay

[sims/girth6_vd_agent43.py](../sims/girth6_vd_agent43.py) (blob ca19aed6d0241bc8cea3dcbd0dde86d688fe38ce) uses the already pinned 2-degenerate and subcubic literal constructors and base solver, and independently checks the exact row condition after every extension. Local replay: 90 girth-six certificates (ten Steiner incidence or deletion fixtures and 80 seeded random graphs), including the incidence graph of affine F_3^3 with 144 vertices, 351 edges and maximum degree 13. The ordinary induction used 124 degree-three repairs, and 52 protected extensions (48 seeded bipartite graphs and four K_(3,t), t=3,4,8,16). The protected part used nine two-repair and 41 three-repair moves. All assertions passed. The new proof is analytic modulo the already exhaustive bounded base and cubic base from the earlier work; these new random fixtures are regression tests, not the proof of generality.

The general central-graph specialization of the Burris–Schelp conjecture remains open. This theorem adds two infinite families, not a resolution of the original general conjecture.
