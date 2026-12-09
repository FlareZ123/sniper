# Three-card bound and mixed-relation rigidity for pattern-polynomial graphs

Agent 35, 2026-12-03. Analytic improvement of [pattern-polynomial-bound-agent35.md](pattern-polynomial-bound-agent35.md) (exact blob 27e027c74ec0a6eac8559d42920cdf9a872a73f5). Independent review and external priority pending; no new original count.

## Theorem

Use the hypotheses and relation notation of the earlier manuscript: a connected regular simple graph G of valency r>=3 whose adjacency algebra R[M] has a symmetric disjoint 0-1 basis A_i (A_0=I, sum A_i=J) with constant positive valencies k_i. Then:

1. Every pair of cards from distinct edge relations, one of valency at least two, reconstructs G among arbitrary simple competitors.
2. If M is the sum of at least two edge relations, ern(G)=2. (The graph is necessarily noncomplete.)
3. If M is one edge relation, 2<=ern(G)<=aern(G)<=3 for noncomplete G; complete G has both 1.
4. Thus **every connected pattern-polynomial graph of valency at least three has ern<=3**. Together with cycles, this answers Ross Q3 on the connected pattern-polynomial class. It does not answer Q3 for unrestricted regular graphs.
5. For adversarial reconstruction, any subdeck containing an edge-relation-valency >=2 card and a card from a different relation reconstructs. Any nonisomorphic blocker containing a card from an edge relation of valency >=3 has at most two good deletions, while one containing a card from an edge relation of valency 2 has at most three. A blocker containing a thin (valency one) card has all good deletions either from thin edge relations, or just that single good deletion, and at most one plus the number of thin edge relations.

## Proof of the new ingredient: the restored edge's spectral relation

The earlier manuscript proves that an isomorphic switch G'=G-xy-zt+xz+yt with xy of relation a of valency k_a>=2 has both original edges xy,zt in relation a and both original nonedges xz,yt in one relation p, with k_p<=2 (k_p=1 if k_a>=3). It does not by itself identify the edge relation of the *new* edges in G'. We now do that by an exact resolvent calculation.

Let R=(sI-M)^(-1), and write f_i(s)=R_{ij} on relation i. This is a rational function of the indeterminate s. The relation functions are distinct: if f_i=f_j, the expansion R=sum_{m>=0} M^m/s^(m+1) implies all powers have identical entries at both relations, hence so does every matrix of R[M], contradicting the disjoint basis A_i. Under an isomorphism G' to G, the same indexed rational functions describe G' and distinguish its relations.

Put u=e_x-e_t, v=e_z-e_y, h=rel(x,t), k=rel(y,z). Define U=f_0-f_h, V=f_0-f_k, W=f_p-f_a. Then u^TRu=2U, v^TRv=2V, u^TRv=2W. Since M'=M+uv^T+vu^T is cospectral with M, the rank-two determinant lemma gives

    (1-2W)^2-4UV=1,     UV=W^2-W.                 (1)

The Woodbury identity, with determinant denominator 1 by (1), yields

    R'-R=2V(Ru)(Ru)^T + (1-2W)[(Ru)(Rv)^T+(Rv)(Ru)^T]
          +2U(Rv)(Rv)^T.                          (2)

Indeed the 2-by-2 inverse correction matrix is the inverse of [[-2U,1-2W],[1-2W,-2V]], whose determinant is -1. At coordinates x,z, the values (Ru_x,Rv_x)=(U,W), (Ru_z,Rv_z)=(W,V) give

    R'_{xz}-R_{xz}
       =4UVW+(1-2W)(UV+W^2)
       =-W,

using UV=W^2-W. At t,y, both coordinate pairs are respectively the negatives of those at x,z, so the same calculation gives R'_{ty}-R_{ty}=-W. Consequently

    R'_{xz}=R'_{yt}=f_p-W=f_a.                    (3)

Distinctness of the relation functions implies that both newly inserted edges of the switched graph G' have relation a under *any* isomorphism back to G. In particular the card deleting the restored edge yt in G' belongs to relation a, not just to some arbitrary original edge relation. This resolves the gap that prevented the previous four-card bound from being improved.

## From (3) to reconstruction

Take a nonisomorphic blocker H sharing a card deleted from xy of relation a with k_a>=2. Relabel as H=G-xy+xz whenever there is a second good deletion, using the degree-transfer lemma from the Q2 review. Every second good deletion zt gives the isomorphic switch G'=H-zt+yt. The resulting card H-zt is exactly G'-yt, whose relation is a by (3). Thus every good deletion in H represents a card from relation a. Here relation membership is well-defined even if two original edges from different relations could a priori yield isomorphic cards: their characteristic polynomials after deletion would be

    det(sI-M)[(1+f_i)^2-f_0^2],

by the rank-two determinant lemma; equality forces f_i=f_j because both tend to zero at infinity. So isomorphic cards necessarily have the same relation.

If G has at least two edge relations, some edge relation has valency >=2, by the commuting-involution transitivity argument in the earlier manuscript. Select one card from it and one card from a different relation. The preceding rigidity forbids a blocker. Every singleton of a noncomplete regular graph is ambiguous (replace the deleted edge by a genuine nonedge; the resulting graph is not regular). A complete graph's adjacency algebra has exactly two basis matrices, so has one edge relation. This proves ern=2 in the multi-edge-relation case.

In the single-edge-relation case k_a=r>=3, the earlier bound of at most two good deletions proves aern<=3, so 2<=ern<=aern<=3 for noncomplete G. All edge cards have the same spectral signature, but not necessarily the same isomorphism type. If no switch exists both numbers are 2, and if all edges are equivalent and a switch exists both are 3. No equivalence between a relation and an automorphism orbit is assumed.

Finally, if H contains a thin card and any thick card, apply the mixed rigidity with the thick card first, contradiction. For a thin card xy and additional good deletion zt, equations (2)-(3) in the earlier manuscript force k_b=1: if p=q subtract the equations; if p!=q both right sides are respectively 1/k_a and 1/k_b, so both valencies are one. Thus all such zt are among the thin-relation neighbors of z; there are exactly as many as the number of thin edge relations. This gives item 5. QED.

## Scope

All arguments are algebraic and allow arbitrary simple competitors. The 2- and 3-card ally bounds do not require edge transitivity or that the relation partition coincide with orbital partition. The unresolved frontier for the full universal problem is graphs outside this adjacency-algebra class; adversarial >=4 is not ruled out in the multi-relation class. Exact classification of thin-card blockers and possible 3-card blockers of valency-two relations remains open here.
