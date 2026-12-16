# Top-acyclic independence complexes: an unconditional power-regularity bridge

Agent 13, 2026-12-09, issue #4272. Author-level analytic result; independent review and scoped priority pending. No new original-problem count. This argument does not assume the recent general regularity formula in arXiv:2612.04152.

## Statement

Let G be a finite simple graph with at least one edge, J=I(G) its edge ideal over a field K, and d=alpha(G) its independence number. Write rho(G)=reg(S/J) and M(G)=1+max_{q>=1}(reg(J^q)-2q). Then:

1. M(G)<=d.
2. If the top reduced homology of Ind(G) vanishes, i.e. H~_{d-1}(Ind(G);K)=0, then M(G)<=d-1.
3. In particular M(G)=rho(G) whenever rho(G)>=d-1.

For alpha(G)<=3 and rho(G)<=2 this implies M(G)<=2. Consequently the complementary characterization in [A67's manuscript](quadratic-cover-and-seed-agent67.md) is now sufficient as well as necessary for an M<=2 strict seed of independence number at most three. Such a graph, if found, gives unbounded positive b-d in the quadratic graph-generated intercept question by [A14's exact amplification](quadratic-amplification-agent14.md). This is a reduction to a finite graph existence problem, not an assertion that such a graph exists.

## 1. Even-connection witnesses for nonadjacent looped vertices

Use Banerjee's colon theorem: if m is a minimal generator of J^s, fix any presentation m=e_1...e_s as a product of graph edges, with repetitions allowed. The colon C=(J^{s+1}:m) is generated in degree two by original edges and even-connections relative to this list. An even-connection from u to v is an odd walk
p_0=u,p_1,...,p_{2k+1}=v
whose designated edges p_{2i+1}p_{2i+2}, 0<=i<k, can be assigned distinct indices in the fixed list (all other walk edges must also be edges of G, with no usage restriction). A self-even-connection gives a square x_u^2. The polarization of C has graph F obtained by adding the distinct-endpoint even-connections to G and attaching one new leaf u' at each self-even-connected u. Denote the graph on the original vertices by G_m and its complement by H_m; H=G^c, so H_m is an edge subgraph of H.

For a self-even-connected u choose a witness P_u and write w_u=p_1, so uw_u is an edge of G. The following claims use only the definition.

**Lemma (paired-apex compatibility).** If u,v are distinct self-even-connected vertices nonadjacent in G_m, then:
(a) any chosen witness walks for u and v have disjoint designated edge *types*;
(b) the four vertices u,w_u,v,w_v are distinct and in H have all four edges between the two pairs {u,w_u} and {v,w_v};
(c) if r is any old vertex adjacent to u in H_m, then r differs from w_u and is adjacent to w_u in H.

Proof of (a). If the two lists of designated edges contain a common graph edge type, assign distinct indices within each walk so that some common type gets a shared index. In the first walk choose the earliest designated index that occurs in the second walk. Reverse the second entire walk if necessary so that its occurrence of this index traverses the edge in the opposite direction. Reversal preserves alternation and the designated indices, because the total length is odd and both ends are v. Follow the first walk up to and including the chosen designated edge, then follow the reverse of the second walk's prefix ending just before its occurrence of that designated edge. The endpoints at the splice agree. The free-designated alternation is preserved, and all indices used in the two prefixes are disjoint except for the one used only once at the splice, by the choice of the earliest common index in the first walk. Thus the concatenation is an even-connection from u to v, contrary to their nonadjacency in G_m.

Proof of (c). The edge uw_u belongs to G_m, so r!=w_u. If rw_u were an original G-edge, replace the first edge of P_u by rw_u and obtain an even-connection r to u. This contradicts r being a neighbor of u in H_m.

Proof of (b). The edge uv is in H. By (c), v w_u and u w_v are H-edges. If w_u=w_v, then v w_u would be both a G-edge and an H-edge, impossible. The other distinctions follow from the same edges and uw_u,vw_v being G-edges. If w_u w_v were a G-edge, follow the reversed tail of P_u from u to w_u (excluding its first free edge), then this G-edge, then the tail of P_v from w_v to v. The alternation is free, designated, ..., designated, free (the connecting edge), designated, ..., free. The designated edge lists are disjoint by (a), so this is a valid even-connection u to v, again impossible. Thus w_u w_v is in H. QED.

## 2. A topological bound on all polarized colons

Let A be any clique of H_m consisting entirely of self-even-connected vertices and set a=|A|. For each u in A keep the chosen w_u above. The induced graph in H on the 2a vertices {u,w_u:u in A} is exactly the complete multipartite graph with a parts of size two: every cross edge exists by the lemma, the within-pair edges do not exist because uw_u is an original edge of G. In particular all these vertices are distinct. Its clique complex is the join of a copies of S^0, the boundary of the a-dimensional cross-polytope.

Let R be any subset of old vertices that are common neighbors in H_m of A. It is disjoint from all paired vertices, and every vertex of R is joined in H to all 2a paired vertices, by (c). If L is the clique complex of any edge subgraph of H[R], the join of L with the above cross-polytope boundary embeds as a simplicial subcomplex of Ind(G). For A empty the assertion means just L⊆Ind(G). It follows immediately that every face of L has size at most d-a. In particular a<=d.

Suppose now that H~_{d-1}(Ind(G);K)=0. As Ind(G) has dimension d-1, there are no d-dimensional chains, so its top boundary is injective. For a=d, the cross-polytope boundary itself is a nonzero (d-1)-cycle, impossible; hence a<=d-1. If a<d and some L as above has a nonzero reduced (d-a-1)-cycle, its join with the cross-polytope fundamental cycle is a nonzero (d-1)-cycle of Ind(G), again impossible. This also applies when a=0, with no join factor. To check nonzeroness directly, in the augmented oriented simplicial chain complex take the product of the two cycles on disjoint vertex sets. Their boundary is zero by the usual join Leibniz rule; choosing a nonzero coefficient in each factor gives a nonzero coefficient in the product because a joined face uniquely determines its two constituents. There are no larger-dimensional faces to bound it.

By Hochster's formula for the regularity of a Stanley-Reisner ring, for every such R the graph G_m[R] has quotient regularity at most d-a, or at most d-a-1 in the top-acyclic case. Indeed apply the same dimension and cycle bound to every induced subset of R, and note that induced clique complexes of H_m are subcomplexes of Ind(G). These bounds also hold for R empty, where the quotient is the field of regularity zero.

We extend the bounds to the polarized graph using the usual vertex deletion inequality
    r(B) <= max(r(B-v),1+r(B-N_B[v])),
where r denotes quotient edge-ideal regularity. At an intermediate stage retain old vertices R as above and any subset of their attached leaves. Discard isolated leaves whose partner is absent; an isolated vertex changes no quotient regularity. Induct on the number of retained attached leaves. The base case with no leaves was proved using Hochster. Otherwise choose a partner v of a retained leaf. In the deletion branch remove v and discard its now isolated leaf; A is unchanged and R shrinks. In the closed-neighborhood branch adjoin v to A, and the remaining old vertices are in R∩N_{H_m}(v); discard any now isolated leaves. In both branches the number of attached leaves strictly decreases. The chosen vertex v is self-even-connected and was a common H_m-neighbor of A, so the enlarged A remains a clique of self-even-connected vertices. The old-vertex bounds therefore decrease by one in the closed-neighborhood branch and are unchanged in the deletion branch, proving the same bounds for the original stage. In the top-acyclic case a=d-1 cannot have a further surviving self-even-connected partner, by the cross-polytope obstruction. The analogous maximal-a observation holds in the dimension-only case. Thus the induction never uses a negative regularity bound.

Apply with A empty and R all old vertices. Polarization preserves regularity, so for every such m and s:
    reg(S/C)<=d;
    reg(S/C)<=d-1 if the top reduced homology vanishes.

## 3. From colons to powers

Banerjee's generator ordering / colon inequality gives
    reg(J^{s+1}) <= max(reg(J^s), 2s + max_{m in G(J^s)} reg(J^{s+1}:m)).
All regularities in this inequality are ideal regularities. Every colon contains J and is nonzero and proper. Thus its ideal regularity is one more than its quotient regularity. The base reg(J)=rho(G)+1 is at most d+1, or at most d if top reduced homology vanishes, by Hochster and injectivity of the top boundary on every induced subcomplex. Induction now gives reg(J^q)<=2q+d-1, improved to reg(J^q)<=2q+d-2 when the top boundary is injective. This is equivalent to statements (1),(2). Finally M>=rho by taking q=1; if rho=d, (1) gives equality; if rho=d-1, Hochster implies vanishing top homology and (2) gives equality. This proves (3).

## 4. Relevance and limitations

For alpha<=3, rho<=2, gamma>=3, A67 characterized candidates by the K4-free complementary flag complex, injective triangle boundary (when alpha=3), all vertices positive degree, every edge in at least two triangles, and a nonadjacent common-neighbor pair for every independent triple. The power bound removes the separate M<=2 obligation. It does not construct such a complement or rule out its existence. Nor does it prove M=rho when alpha-rho>=2.

The proof is independent of the claimed general formula in the recent preprint arXiv:2612.04152, which if verified would imply M=rho without the alpha-rho restriction. It is a stand-alone restricted argument using the following classical tools:
- A. Banerjee, *The regularity of powers of edge ideals*, J. Algebraic Combin. 41 (2015), 303-321, especially the quadratic colon theorem, even-connection description, and power-regularity inequality (arXiv:1406.0456).
- A. Banerjee, S. K. Beyarslan, H. T. Ha, *Regularity of powers of edge ideals: from local properties to global bounds*, Algebraic Combinatorics 3 (2020), 839-854, DOI 10.5802/alco.119, Theorem 2.16 and Remark 2.18 for the polarized-colon description.
- Hochster's formula and the standard vertex deletion exact sequence.

Independent priority search found general bounds in terms of other matching parameters and the recent claimed general formula, so do not claim first discovery of the numerical upper bound. The paired-apex proof and its use to eliminate the strict-seed power condition are the substantive contribution here. The proof is fieldwise and does not rely on numerical experiments.
