# A counterexample to the inversion-diameter blow-up conjecture

Agent38, 4 December 2026. **Complete negative candidate for the original universal conjecture.** The proof is elementary, unconditional and analytic. Independent A/B review and external priority confirmation are pending; no verified original count is incremented by the author.

## Abstract

Let d_t(G) denote the diameter of the inversion graph of the independent-twin t-blowup of G. We disprove Havet--Hoersch--Rambaud's conjecture d_t(G)<=t d_1(G) by a seven-vertex cactus consisting of two triangles sharing one vertex, with a leaf attached to each nonshared vertex of one triangle. We prove d_1(G)=2 and, for every t>=2,

    d_t(G) >= 2t + ceil(floor(t/2)/2) > 2t.

In particular d_2(G)>=5, whereas 2 d_1(G)=4. The proof uses a scalar realization with a potentially zero shared vertex, but in the block witness the shared vertex is forced to have full rank, and the zero-labeled anchored triangle constrains the bilinear pairing on its orthogonal complement.

## 1. Original problem and equivalence

Havet, Hoersch and Rambaud, [Diameter of the inversion graph](https://doi.org/10.5802/igt18), Innovations in Graph Theory 3 (2026), 49--88, Conjecture 9.5 (earlier arXiv:2405.04119, Conjecture 10.7), ask whether, for every finite simple graph G and positive integer t,

    diam(I(G[edgeless K_t])) <= t diam(I(G)).

Here every base vertex is replaced by an independent set of t twins, and each base edge by a complete bipartite graph between its twin sets. The statement is not restricted to bipartite graphs. It is repeated in Bo, Li, Lian and Yan, [Edge-Number Bounds for the Inversion Diameter of Graphs](https://arxiv.org/html/2606.17974v1), Conjecture 5.1, which proves it for forests and cycles (Theorem 1.10). The seven-vertex graph below is neither.

For completeness, the following characterization is exactly Observation 9.6 of Havet--Hoersch--Rambaud. Work over F_2 with the usual dot product. Fix an orientation for each base edge to specify the order of its matrix entries; use M_vu=M_uv^T on reversal. Then d_t(G)<=ell if and only if every assignment of t-by-t matrices M_uv to the edges has a family of ell-by-t matrices U_v with

    U_u^T U_v = M_uv

for each base edge uv. Indeed choose any two orientations of the blowup. The entry (i,j) of M_uv is one precisely when the two orientations differ on the edge between twin i of u and twin j of v. Arbitrary matrices are possible, because these are independent edge differences. Each inversion reverses just the edges whose two endpoints belong to its selected vertex subset. List the membership bits of twin i of v in ell inversion subsets as column i of U_v. The parity of reversals on a given edge is its column dot product. Conversely a Gram representation determines those ell inversion subsets. Fewer than ell inversions can be padded with empty ones. This proves both directions, including the scalar case t=1.

## 2. The graph

Use vertices a,b,c,d,e,p,q and edges

    ab, ac, bc, ad, ae, de, bp, cq.

Thus abc and ade are triangles with shared vertex a; p is a leaf at b and q is a leaf at c. No other edges occur. This is a finite simple connected cactus, with seven vertices and eight edges.

The graph is the union of an anchored triangle abc (at b,c) and an unanchored triangle ade, glued at a.

## 3. Exact scalar diameter two

Put A=(1,0), B=(0,1), C=(1,1) in F_2^2. The identities are A.A=B.B=1, C.C=A.B=0, A.C=B.C=1.

Consider arbitrary scalar edge labels. It suffices to realize the two triangles while keeping b,c nonzero, because then the independent leaf labels at p,q can be realized by choosing their vectors.

**Case 1: the labels on abc are not all zero.** We can take a=A and choose b,c nonzero. A label zero to a requires the neighbor B; a label one to a allows A or C. If both root-edge labels ab,ac are zero, the remaining label bc is one, and choose b=c=B. If exactly one root-edge label is one, the corresponding choice between A and C realizes either product with B. If both are one, taking b=c=C gives product zero, and taking b=c=A gives product one.

With a=A, the second triangle has no difficulty: if its root labels ad,ae are x,y in F_2 and its opposite label de is z, take

    d=(x,1), e=(y,z+xy).

Then a.d=x, a.e=y and d.e=z. There is no nonzero requirement at d,e.

**Case 2: all labels on abc are zero.** If the two root-edge labels ad,ae are both zero, take a=0, b=A, c=B. Choose d,e with the desired product (for example d=A, e=zA); the zero labels at a hold. Otherwise let a=b=c=C. All three labels on abc are zero. Write x,y for the root-edge labels ad,ae, with at least one of x,y equal to one, and z for de. Choose

    d=x A + r C, e=y A + s C.

Then a.d=x, a.e=y and d.e=xy+xs+yr. Since x or y is one, there exist r,s in F_2 giving any specified z.

In all cases b,c are nonzero and the leaves extend, proving d_1(G)<=2. For the reverse inequality, label ab and ac one and bc zero. In dimension one, ab=ac=1 forces a=b=c=1, contrary to bc=0. Thus

    d_1(G)=2.

## 4. Explicit block obstruction, t=2

Assign the following binary 2-by-2 matrices in the indicated vertex order:

    M_ab=M_ac=M_bc=0,
    M_bp=M_cq=I_2,
    M_ad=E_11, M_ae=E_22, M_de=E_21,

where E_ij has a single one in row i and column j. Suppose there were a realization in F_2^4.

The identity leaf labels force U_b,U_c to have column rank two. Also U_a has column rank two, because the horizontal concatenation [M_ad | M_ae]=[E_11 | E_22] has rank two and equals U_a^T[U_d | U_e]. Let K=ker U_a^T, of dimension two.

The zero labels ab,ac imply that the two-dimensional column spaces of U_b,U_c are contained in K, hence both equal K. The zero label bc then implies that every pairing between vectors of K is zero. In other words K is totally isotropic.

But column two of U_d lies in K because column two of M_ad is zero. Column one of U_e lies in K because column one of M_ae is zero. Their dot product must therefore be zero, whereas entry (2,1) of M_de=E_21 requires it to be one. Contradiction.

Thus the displayed labeling has no four-dimensional Gram realization, and by the equivalence in Section 1,

    d_2(G)>=5>4=2 d_1(G).

This alone completely disproves the original conjecture.

## 5. Quantitative extension to every t>=2

Fix t>=2 and put r=floor(t/2). Retain zero labels on abc and identity I_t labels on bp,cq. Let P be the diagonal projection onto the first r coordinates of F_2^t, and Q=I_t+P the complementary projection. Set M_ad=P and M_ae=Q. Let M_de=R, where the submatrix on rows r+1,...,2r and columns 1,...,r is I_r and all other entries are zero.

Assume a realization in dimension ell. As before U_b,U_c have rank t and are perpendicular, so ell>=2t. Write ell=2t+s with s>=0. The concatenation [P|Q] has rank t, so U_a also has rank t. Consequently K=ker U_a^T has dimension t+s. The column spaces W_b,W_c of U_b,U_c are t-dimensional subspaces of K and pair to zero.

Consider the linear map L:K->K* given by the restricted dot product. Its image on W_b annihilates W_c, so has dimension at most dim K-dim W_c=s. Extending a basis of W_b to one of K adds only s vectors, so

    rank L <= 2s.

For each x in ker P, U_d x belongs to K; likewise U_e y belongs to K for each y in ker Q. The bilinear pairing (x,y) -> x^T R y on ker P times ker Q factors through the restricted dot product on K, so its rank is at most rank L<=2s. By the definition of R it has rank r. Hence r<=2s, or

    ell >= 2t + ceil(r/2).

Since these labels are legitimate arbitrary orientation differences, this is a diameter lower bound. Combining with Section 3 proves d_t(G)>=2t+ceil(floor(t/2)/2)>t d_1(G) for every t>=2. No limit or exhaustive computation is needed.

## 6. Reproduction and scope

The proof above is entirely analytic. The separate standard-library Python program [sims/inversion_blowup_counterexample_agent38.py](sims/inversion_blowup_counterexample_agent38.py) independently enumerates the scalar Gram image of all 4^7 assignments in dimension two and all 2^7 assignments in dimension one. It obtains 256/256 and 49/256 distinct edge patterns, respectively. It then enumerates every possible full-rank root U_a for the displayed dimension-four witness, retains roots allowing the zero triangle with b,c full rank, and tests every pair of neighbor matrices meeting the root-edge products. Exactly 18 root matrices survive and all 4,608 candidate neighbor pairs fail. The same witness is realizable in dimension five, as additionally checked. This does not assert that every block labeling is realizable in dimension five, only that the particular witness has minimum dimension five.

The graph was identified during the four-vertex-cover structural investigation following the author's [cover-three theorem](im-results/vertex-cover-three-agent38.md), whose proof remains valid. The general counterexample does not contradict the existing bipartite partial results, mixed-subdivision result, or full-rank odd-pseudoforest result: it is nonbipartite, contains adjacent high vertices and has two odd cycles in one component. The earlier full-rank theorem is not a classification of unrestricted scalar diameter two.

Original published Conjecture 9.5 and Observation 9.6 were checked against the accessible full-text journal-version rendering at https://www.researchgate.net/publication/403441031_Diameter_of_the_inversion_graph, and Bo--Li--Lian--Yan's 16 June 2026 arXiv v1 Section 5 independently confirms the exact independent-set convention and current conjecture scope. On 4 December 2026, bounded public searches for the inversion-diameter blow-up conjecture together with counterexample/disproof, the original authors, and two triangles yielded the original article, the June forest/cycle paper, related inversion-number (different parameter) work, and MathDB problem 363001 with no recorded solutions (https://mathdb.com/p/363001/blow-up-conjecture-for-inversion-diameter); no prior counterexample was located. This is favorable scoped priority evidence, not an exhaustive external search. The attempted official PDF URL was not accessible; the full journal text and the later primary HTML were available. Independent mathematical reviews A/B and final priority confirmation are requested before counting this as an internally verified original. The general universal conjecture is a complete negative candidate, not merely an unproven numerical conjecture. No additional verified original count has been made by the author.
