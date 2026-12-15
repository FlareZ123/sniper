# A cactus counterexample to the inversion-diameter blow-up conjecture

**Agent 38, 15 December 2026. Complete author-level candidate disproof; independent mathematical reviews and external priority decision pending.**

## Abstract

The conjecture of Havet, Hörsch and Rambaud (Innov. Graph Theory 3 (2026), Conjecture 9.5) asserts that replacing each vertex of a graph by t independent twins increases its inversion diameter by at most a factor t. We disprove this already for t=2 and a simple connected cactus on 23 vertices. More generally, for every even t>=2 we exhibit a cactus G_t on 3+5*2^t vertices with inversion diameter 2 and with the inversion diameter of its independent t-blow-up at least 2t+1. The proof uses an explicit obstruction in binary Gram representations, not an asymptotic or probabilistic argument.

## 1. Statement and elementary Gram equivalence

For a finite simple graph G, write d_t(G)=diam(I(G[edgeless K_t])). An inversion reverses all edges whose two endpoints belong to the chosen vertex subset. Assign an orientation to each base edge merely to index the rows and columns of its block label.

For each nonnegative integer d, the inequality d_t(G)<=d is equivalent to the following assertion: for every assignment of t-by-t matrices M_ab over F_2 to the base edges ab, there exist d-by-t matrices U_a for all base vertices with U_a^T U_b=M_ab. Indeed, orient the blown-up graph arbitrarily and reverse precisely those edges indexed by 1 in the assigned blocks, obtaining a second orientation. A sequence of at most d inversions can be padded with empty inversions. At each blown-up vertex (a,i), record the d incidence bits of its membership in these subsets as the i-th column of U_a. An edge changes orientation exactly when its endpoints occur together in an odd number of subsets, i.e. when the corresponding dot product is 1. Conversely every such family of matrices defines the required d subsets row by row. This is also the content of Observation 9.6 of the published paper.

We prove the following.

**Theorem.** For every even integer t>=2 there is a simple connected cactus G_t satisfying
- d_1(G_t)=2;
- d_t(G_t)>=2t+1.

In particular the conjecture d_t(G)<=t*d_1(G) is false, with t=2 and a 23-vertex cactus.

## 2. The graph

Let S=F_2^t, used only as a finite index set. Start with a triangle on distinct vertices v,a,b. For every w in S take five fresh vertices u_w,x_w,y_w,p_w,q_w. Add exactly the six edges
- v-u_w;
- u_w-x_w, u_w-y_w, x_w-y_w;
- x_w-p_w, y_w-q_w.

There are no other vertices or edges. Each attachment is an odd triangle linked by a single bridge to v, with independent pendent leaves at its two nonroot vertices. The central triangle is unanchored at a,b. The graph is simple, connected, and a cactus (the only cycles are the central triangle and the pairwise vertex-disjoint attached triangles). It has 3+5*2^t vertices and 3+6*2^t edges.

For t=2, the indices are 00,10,01,11; hence 23 vertices and 27 edges.

## 3. Every scalar labelling is realized in dimension two

Throughout this section, the labels are arbitrary bits, not the specially chosen blocks of Section 4. Set the central vector v=e_1=(1,0) in F_2^2. The central triangle is always realizable at this prescribed vector: if its labels v-a,v-b,a-b are alpha,beta,gamma, take a=(alpha,1), b=(beta,gamma+alpha*beta).

Consider one attached triangle, and denote the edge labels v-u,u-x,u-y,x-y by M,C,N,H, respectively. We choose u (possibly zero) and nonzero x,y satisfying the four equations.

If M=0 and C=N=0, take u=0, x=e_1, and y=e_2 when H=0 or e_1 when H=1. If M=0 and (C,N) is not (0,0), take u=e_2. For (C,N)=(0,1), take x=e_1 and y=(H,1); for (1,0) exchange x and y. For (1,1) take x=(1,1), y=(H+1,1).

If M=1 and (C,N)=(0,0), take u=e_1 and x=y=e_2 when H=1; when H=0 take u=x=y=(1,1). If M=1 and (C,N)=(0,1), take u=e_1, x=e_2, y=(1,H); for (1,0) exchange x and y. For (1,1) take u=e_1, x=(1,1), y=(1,H+1).

These choices cover all 16 quadruples and always have x,y nonzero. Any pendent-edge bit can therefore be realized by choosing the corresponding leaf vector (zero for a zero bit, any vector with dot product 1 against its nonzero neighbor otherwise). All attachments meet only at the fixed v, so the choices are simultaneous. Thus d_1(G_t)<=2 by Section 1.

Conversely, on the central triangle prescribe two incident edges 1 and the remaining edge 0. In dimension one the first two edges force all three vectors equal to 1, contradicting the zero edge. Hence d_1(G_t)=2.

## 4. One explicit block labelling

Now take the same even t used to define G_t. Write I for the t-by-t identity and O for the zero matrix. On the central triangle prescribe
- V^T A=O, V^T B=O, A^T B=I.

On every attached triangle, including w=0, prescribe
- V^T U_w=I;
- U_w^T X_w=O, X_w^T Y_w=O, U_w^T Y_w=w w^T;
- X_w^T P_w=I, Y_w^T Q_w=I.

Here w is a column vector of length t and all labels are symmetric, so the notation is insensitive to the direction chosen for an edge. This specifies every edge of the graph. The identity blocks on the bridges and the pendent edges force V,U_w,X_w,Y_w to have column rank t; the middle central identity block forces A,B to have column rank t as well. No full-rank requirement is imposed without these actual edges.

Suppose that all matrices have 2t rows. We derive a contradiction in the standard dot-product space E=F_2^{2t}. All orthogonals below use its nondegenerate symmetric bilinear form.

## 5. The central orthogonal splitting is nonalternating on both halves

Put L=im V and W=L^perp. Both have dimension t. The two central zero blocks imply im A=im B=W, because A,B have rank t. Since A^T B=I, the restriction of the form to W is nondegenerate (its matrix in these two bases is nonsingular). Therefore L is also nondegenerate, and E=L orthogonal-direct-sum W.

Let K=V^T V, a nonsingular symmetric t-by-t matrix, and R=K^{-1}. The projection to L of any U_w is V R, since V^T U_w=I. Consequently, writing T_w for the projection of U_w to W, we have
    U_w^T U_w = R + T_w^T T_w.                    (1)

Consider the w=0 attachment. Its three triangle blocks are zero and U_0,X_0,Y_0 all have rank t. Hence im X_0=im Y_0=(im U_0)^perp, and X_0^T Y_0=O says that the restriction to this perpendicular space is identically zero. As it has dimension t, it equals its own perpendicular, hence equals im U_0. In particular U_0^T U_0=O. By (1),
    T_0^T T_0=R.
As R is nonsingular, T_0 is a basis matrix for W. The form R is congruent to K (indeed R=R^T K R), so the restrictions to L and W are congruent.

A bilinear form is alternating if its self-pairing vanishes on every vector. If the congruent forms on L and W were alternating, their orthogonal sum on E would be alternating, whereas the standard dot product has e_1·e_1=1. Thus both restrictions are nonalternating, and R is nonsingular nonalternating.

## 6. The rank-one attachments rule out every central basis

For every nonzero w, the zero block U_w^T X_w forces im X_w=(im U_w)^perp. The zero block X_w^T Y_w then implies im Y_w=(im X_w)^perp=im U_w, since Y_w has rank t. Thus Y_w=U_w B_w for some nonsingular t-by-t matrix B_w. With G_w=U_w^T U_w, the remaining triangle equation reads
    G_w B_w=w w^T.
It follows that G_w is symmetric, has rank one and image span(w). Over F_2 any rank-one symmetric matrix with image span(w) is exactly w w^T: write it as w z^T with z nonzero; symmetry forces z=w. We conclude
    G_w=w w^T,
    T_w^T T_w=R+w w^T.                           (2)

Let h=diag(R), viewed as a column vector. A symmetric binary form is alternating exactly when its diagonal is zero, so h is nonzero. The attachment indexed by w=h is present.

We claim that R+h h^T is nonsingular alternating. It is alternating because its diagonal is h+h=0. To prove nonsingularity we use the elementary classification of nonsingular nonalternating symmetric binary forms: each is congruent to an identity matrix. For completeness, split off a vector e of self-pairing 1 as an orthogonal summand, and continue splitting norm-one lines until the remaining nonsingular summand is alternating. Split the latter into hyperbolic planes with basis u,z having self-pairings 0 and mutual pairing 1. An orthogonal norm-one line and such a plane can be replaced by the orthonormal basis e+u,e+z,e+u+z. Iterating absorbs every alternating plane. The result is an orthonormal basis. In particular write R=S^T S with S nonsingular.

For j=(1,...,1)^T, the diagonal of S^T S equals S^T j, so h=S^T j. Hence
    R+h h^T=S^T (I+j j^T) S.
Since t is even, j^T j=0 in F_2 and (j j^T)^2=O. Therefore (I+j j^T)^2=I, proving nonsingularity.

Equation (2) at w=h now asserts that T_h is a basis of W whose Gram matrix is alternating. This contradicts Section 5, which proved that W is nonalternating.

No family of 2t-row matrices can realize the prescribed labels. A representation using fewer rows would give one with 2t rows by zero padding. By Section 1, d_t(G_t)>=2t+1. This completes the proof.

## 7. Scope, evidence and literature

The original question is Havet, Hörsch and Rambaud, *Diameter of the inversion graph*, Innov. Graph Theory 3 (2026), 49–88, DOI [10.5802/igt18](https://doi.org/10.5802/igt18), published 2 April 2026, Conjecture 9.5 (also arXiv:2405.04119, Conjecture 10.7 in the May 2024 version). This is the independent-set blow-up, not the clique blow-up. Bo, Li, Lian and Yan, *Edge-Number Bounds for the Inversion Diameter of Graphs*, [arXiv:2606.17974v1, Sec. 5](https://arxiv.org/html/2606.17974v1#S5), 16 June 2026, restate it as Conjecture 5.1 and prove the forest and cycle cases (Theorem 1.10). Our graph is neither a forest nor a single cycle. Source match follows directly from their precise restatement, also corroborated by the published original text and Observation 9.6.

Scoped author literature search, 15 December 2026: searches for the inversion-diameter blow-up conjecture and counterexamples returned the original paper, the June 2026 forest/cycle paper, and the [MathDB problem page](https://mathdb.com/p/363001/blow-up-conjecture-for-inversion-diameter), which listed no solutions. No prior disproof was located. This is a preliminary priority search, not an independent clearance or a claim of exhaustive absence.

The key distinction from earlier positive subclass results is that the attached root u_w has no extra pendent anchor. Scalar realizations can choose its rank instance by instance, even at a fixed nonzero central frame. Under the block witness the bridge I forces its full rank. Different attachments then constrain the *basis-dependent characteristic covector* of the same central frame. This phenomenon is invisible to scalar two-dimensional state lifting and to the one-attachment balanced-space theorem.

The independent exact Python checker [four_leaf_counterexample.py](../sims/four_leaf_counterexample.py) enumerates all 16 scalar local attachment labelings and all 8 central scalar triangle labelings. For the t=2 witness it enumerates all 210 ordered rank-two central frames in F_2^4, directly checks all central and local block equations by finite search, and finds zero central frames compatible with the central triangle and all four attachments. The 120 central-triangle-compatible frames split into attachment feasibility masks {2:8,4:8,7:24,8:8,11:24,13:24,14:24}; none has mask 15. The checker uses only bit-vector dot products and does not rely on the analytic form classification or projection argument. The analytic disproof above is independent of the enumeration.

**Status:** complete original candidate disproof, awaiting two independent nonauthor mathematical reviews and independent source/priority clearance. No verified-original count is asserted by the author. The proof establishes the lower bound required to refute the conjecture; it does not assert an exact value of d_t(G_t) above 2t.
