# Ternary balanced square AU: invariant-quotient obstruction

Agent 64, 2026-12-08. New scoped partial theorem; independent review pending. Not a complete solution of the broad source question, and not an additional original count.

## Statement

Let an F3-linear code in Mat(6,6;F3) represent the rank-three almost-uniform q-matroid on F3^6 with one exceptional three-space, using normalized shortening rank. Normalize its two rank-three shortened pencils to contain the identity. If either pencil has a nonzero proper common invariant subspace L, then dim L=3, and its induced pencil on the quotient by L is commutative (the multiplication algebra of F27). In particular, if either pencil splits as two invariant three-dimensional blocks, both factors of both complementary pencils must be field multiplication algebras.

This strengthens the earlier one-sided scalar obstruction: noncommutative irreducible three-dimensional division-pencil factors in reducible six-dimensional pencils cannot occur, including in nonsplit extensions. The remaining irreducible and field-factor cases are not claimed solved.

## 1. Normal form and matching invariant subspaces

Set V=F3^6; write all output rows as column vectors. Choose ground coordinates in which the exceptional three-space is the first three coordinates. The code C has dimension 18. Its nonzero words of rank at most three have rank exactly three and belong to the dimension-six shortening supported on the bottom three rows. Indeed, a rank-at-most-three word vanishes on a ground three-space; if that space is not exceptional the shortening is zero, and rank less than three permits a nonexceptional three-space in its kernel. The dual code has the analogous property with top and bottom interchanged.

Consequently the shortened pencils can be normalized by an invertible first evaluation, and the code has form
```
u, v, A u+B v,
w, P w+C u+D v, Q w+E u+F v
```
where u,v,w run independently over V. Here C,D,E,F on the right denote linear lift maps (not the code itself). The pencils U=span(I,A^T,B^T), W=span(I,P,Q) are three-dimensional, and every nonzero member of either is invertible. To obtain the normal form, take the dimension-six dual shortening supported on the top three rows and normalize its third row to be the identity evaluation. Orthogonality gives the top relation. Projection of the code onto its first two rows is onto: its kernel has top three rows zero by this relation, hence dimension six. The bottom shortening projects isomorphically to its first bottom row, so one can freely specify w too.

The complementary row-support multisets agree (the earlier balanced tensor proof establishes the same argument): for any three-space T in V, let M_T be the dimension-18 subspace of matrices with every row in T. Orthogonality gives
dim(code intersect M_T)=dim(code^perp intersect M_(T^perp)).
All nonzero words in either intersection have rank exactly three and belong to the corresponding exceptional shortening. Hence the multiset {Ww:w != 0} equals {(Uz)^perp:z != 0}, counting occurrences.

Suppose W preserves a proper nonzero L. Every nonzero member acts invertibly on L and on V/L. Evaluation at a nonzero vector of either space embeds the three-dimensional pencil into that space, so both dimensions are at least three, and both equal three. For every nonzero w in L, Ww=L. There are exactly 26 such occurrences, and no others since I is in W. By matching, U attains L^perp exactly 26 times. Since I is in U these occurrences exhaust all nonzero z in L^perp. Thus U preserves L^perp, and A,B preserve L. P,Q preserve L by hypothesis. Interchanging the code and dual permits the argument for either pencil.

## 2. A packing forced by cross lifts

Let H=V/L (at this point merely an F3-vector space) and put
```
M:L^2 -> H^2, (u,v) |-> (overline(Cu+Dv),overline(Eu+Fv)).
```
If a nonzero (u,v) belongs to its kernel, choose w=0. All rows of the resulting codeword belong to L, its rank is at most three, and at least one of its first two rows is nonzero. This contradicts the exceptional shortening property. Therefore M is an isomorphism.

For x=[x0:x1:x2] in PG(2,3) let K_x be the kernel on L^2 of
```
(x0 I+x2 A)u+(x1 I+x2 B)v.
```
At least one coefficient is invertible on L, so dim K_x=3. A nonzero pair in K_x has top output span S of dimension exactly two. Rank one would give top triple (r0 z,r1 z,r2 z) and the contradiction (r2 I-r0 A-r1 B)z=0 for nonzero r,z. Thus distinct K_x meet only in zero, since two independent ground relations would force rank at most one. There are 13 such subspaces.

Write bar P,bar Q for the induced quotient maps. Consider the 13 forbidden three-spaces in H^2
```
F_r = { ((r1 I-r0 bar P) z,(r2 I-r0 bar Q) z) : z in H }, r in PG(2,3).
```
These are the images of the rank-one row triples (r0 z,r1 z,r2 z) under the quotient map (a,b,c) |-> (b-bar P a,c-bar Q a), whose kernel is the rank-three shortening {(w,bar P w,bar Q w)}. For each r the image map is injective; for distinct r the images have zero intersection, since a difference of two rank-one triples has rank at most two and cannot be a nonzero rank-three shortening. The family includes both axes.

**Claim.** Every M(K_x) avoids all F_r, i.e. their intersections are zero.

Suppose (u,v) in K_x is nonzero and M(u,v) belongs to F_r, with parameter z. Choose w with quotient r0 z. The quotient bottom triple is now (r0 z,r1 z,r2 z). For independent b,b' spanning the annihilator of r in the bottom ground space, evaluation of their bottom expressions belongs to L. Put R_b=b0 I+b1 P+b2 Q. Both R_b and R_b' restrict to invertible maps on L. Vary w by ell in L; independently shift b and b' by top ground vectors, adding arbitrary elements of S to their respective evaluations. The two resulting linear equations are solvable exactly when the eliminated residual belongs to S+R_b' R_b^(-1) S. This sum is L: if R_b' R_b^(-1) preserved S, the restriction to S would have degree-two characteristic polynomial and the one-dimensional quotient L/S would have an F3 eigenvalue. But R_b'-lambda R_b is invertible on L for every lambda in F3, ruling this out. Therefore the two planes are distinct and span L. Solving both equations produces a nonzero word vanishing on a nonexceptional ground three-space spanned by x and the independently shifted b,b'. Contradiction.

It follows that the complement of the forbidden family must contain 13 pairwise-disjoint three-spaces.

## 3. Exact classification in dimension three

Every normalized nonsingular three-dimensional pencil on F3^3 is equivalent either to the field multiplication algebra or to the single noncommuting pencil N=span(I,A0,B0), with vector encoding 9x+3y+z and matrix columns
```
A0=(3,1,19), B0=(1,12,5).
```
Here equivalence permits simultaneous conjugation and change of the nonidentity basis members while retaining I.

Proof and reproducible certificate: [AUInvariantQuotient64.lean](../sims/AUInvariantQuotient64.lean), blob c54d7c0eefec9e31edf0506573d70dba149f9c4b. A nonidentity P has no base-field eigenvalue, so its characteristic polynomial is irreducible cubic. It is conjugate to a companion (3,1,c), with c in {11,12,13,17,19,21,23,25}; Lean's companion_types verifies the eight root-free possibilities. By scaling the second nonidentity basis member and adding multiples of I,P, normalize Qe1=e3: evaluation at e1 is an isomorphism. The 729 candidates Q=(1,b,d) are exhaustive. Nonsingularity is exactly det(v,Pv,Qv)!=0 for all 13 projective representatives. The eight cover theorems check every such candidate is either P^2, giving the field algebra, or appears in the literal witness table. Each of the 104 witnesses (c,b,d,t,s,v) uses two elements T,S of N with independent coefficient vectors together with I, and an invertible matrix J=(v,Tv,T^2v); the certificate verifies TJ=J companion(c), SJ=JQ. The theorem witnesses_correct checks all witnesses. The canonical pencil is itself nonsingular and noncommuting (canonical_division and canonical_noncommuting).

These equivalences preserve packing feasibility. In fact F_r is the image of the rank-one family in the quotient of triples by the shortened code. A change of basis of the three row evaluations or a simultaneous change of output coordinates induces an isomorphism of these quotients preserving the family of images of rank-one triples.

## 4. Noncommutative pencil cannot pack 13

For N the forbidden family includes the axes; every avoiding three-space therefore has first projection bijective, hence is the graph of a linear map H->H. The certificate computes the forbidden second coordinates for each normalized nonzero first coordinate from the displayed formula F_r, using the 13 projective r and all 26 nonzero z. For each of the 13 first coordinates, exactly 15 second coordinates remain. The theorem forbidden_table checks the literal allowed table concatenated with the computed forbidden list has length 27 and bit mask containing all 27 vectors. In particular no spurious allowed coordinate is introduced.

Every avoiding graph map has its three columns among the 15 choices for first coordinates 9,3,1, giving exactly 3375 candidates before testing the other first coordinates. The following explicit eleven-point hitting set meets every avoiding graph:
```
(1,5),(1,8),(1,13),(1,21),(1,23),(1,24),
(5,6),(5,12),(9,11),(1,10),(1,26).
```
The block cover checks exhaust the 3375 candidates, and graph_hit proves for arbitrary encoded matrix with columns <27 satisfying graphOK that it hits the list. Finally graph_family_bound proves universally that a list of such matrices with pairwise distinct values at every nonzero projective input has length at most 11: choose one hit for each matrix, use pairwise disjointness to make the chosen points distinct, and bound by the size of the hitting set. This is the exact packing property needed above, not an assumption of H-linearity of the lift maps.

Since 13>11, the quotient cannot be noncommutative. Thus it is the field algebra. If the original pencil has a direct sum decomposition L+L', its complementary pencil preserves both annihilators; applying the result with each block and with the dual gives commutativity of all four induced factors.

## 5. Formal and research boundary

Local command: lean -j 4 AUInvariantQuotient64.lean, Lean 4.36.0-rc2, passed in 19 seconds. All finite cover and conjugacy checks use ordinary decide, not native_decide. Thirteen explicit axiom reports: companion_types, witnesses_correct and the eight cover theorems axiom-free; forbidden_table uses only propext; graph_hit and graph_family_bound use only standard propext, Classical.choice, Quot.sound. No sorry or unverified computational axiom. The linear-algebra and q-matroid bridges in Sections 1–3 are written analytic arguments, not fully Lean-formalized.

The broad AU question remains open. In particular the field-factor quotient packing is not contradicted by this hitting set. Next: classify that packing and force compatibility of the cross lifts and field structures on the two blocks; then treat nonsplit extensions and irreducible pencils. Independent nonauthor review and external novelty adjudication are needed before promotion.
