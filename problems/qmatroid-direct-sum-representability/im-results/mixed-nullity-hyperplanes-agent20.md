# Arbitrary direct sums: a mixed-nullity hyperplane criterion

**Author-level proof, 6 December 2026, Agent20.** This addresses the second open question of §5 in G. N. Alfarano, R. Jurrius, A. Neri and F. Zullo, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026), #4, DOI [10.5070/C66165691](https://doi.org/10.5070/C66165691), [arXiv:2408.00630v2](https://arxiv.org/abs/2408.00630v2). The published Theorem 2.4 gives a hyperplane-evasiveness criterion for uniform summands, and §5 asks to extend that theorem beyond uniform summands. We give an exact criterion for arbitrary summands, with precisely the same all-block-active hyperplane family, but replacing the fixed intersection bound by a local nullity correction. This is a geometric characterization given choices of representations, not an unconditional representability theorem or a classification of all abstract summands.

## 1. Statement

Let F = F_q, K/F a finite field extension, and M_i=(E_i,r_i) be q-matroids, i=1,...,t. Write n_i=dim_F E_i, k_i=r_i(E_i), E=direct sum E_i, k=sum k_i. Assume each summand is represented by an F-linear map phi_i:E_i -> V_i=K^{k_i} with K-span V_i; the meaning is r_i(A)=dim_K span_K phi_i(A) for every F-subspace A. Loops are allowed, so phi_i need not be injective. Put V=direct sum V_i, phi=direct sum phi_i and R(A)=dim_K span_K phi(A). Let M=direct sum M_i in the sense of Ceria–Jurrius and Gluesing-Luerssen–Jany, not the naive sum of projected ranks.

For a K-subspace H<=V define F_H=phi^{-1}(H), F_i(H)=phi_i^{-1}(H intersect V_i) (view V_i as a coordinate summand). Write nu_i(A)=dim_F A-r_i(A). Then the following are equivalent:

1. R=r_M on all F-subspaces of E.
2. For every K-subspace H<=V,
   dim_F F_H <= dim_K H + sum_i nu_i(F_i(H)).
3. The inequality in (2) holds for every K-hyperplane H.
4. It holds for every K-hyperplane H containing none of the positive-rank coordinate spaces V_i (the all-block-active family).
5. For every F-subspace I<=E, its image is K-independent in the precise sense R(I)=dim_F I if and only if for every choice of F-subspaces Z_i<=E_i,
   dim_F(I intersect (direct sum Z_i)) <= sum_i r_i(Z_i).

Equivalently, put W_i(H)=span_K phi_i(F_i(H)), W(H)=direct sum W_i(H) <= H. Then (2) says the quotient of F_H by direct sum F_i(H) has F-dimension at most dim_K(H/W(H)). For loopless summands this is exactly an evasiveness condition on the image of S intersect H modulo its coordinate intersections, in the quotient H/W(H), where S=direct sum phi_i(E_i). This removes the nullities already forced by the local summands.

For the code formulation, let a=(a_i) be a nonzero K-linear functional on V, H=ker a, T_i=a_i(phi_i(E_i))<=K as F-spaces, d_i=dim_F T_i, and e_i=k_i-r_i(ker(a_i phi_i)). Then (3) is
   dim_F(sum_i T_i) >= 1 + sum_i (d_i-e_i).                   (A)
In coordinates, the left side is the rank weight of the concatenated codeword (a_i G_i). With the standard dot-product dual q-matroid, d_i-e_i = r_i^*(ker(a_i phi_i)^perp). Thus the criterion is a block dual-rank-weight bound, testable just on full-active codewords.

When k=0, all ranks vanish and the hyperplane conditions are vacuous. Rank-zero blocks contribute only their loop nullity; they may be deleted before applying the all-active condition.

## 2. Direct sum rank and flats

The rank axioms imply the Lipschitz bound r(B)<=r(A)+dim(B)-dim(A) for A<=B by adjoining lines and using submodularity. The rank formula for the direct sum is
   r_M(A)=dim A + min_{X<=A}(sum_i r_i(pi_i X)-dim X).       (1)
Here pi_i is the coordinate projection, dimensions without subscript are over F. For two summands this is the defining formula, e.g. Definition 1.14 of the cited paper. For t>2 it follows inductively: in the two-stage minimum, choose X<=A and Y<=pi_{<t} X. Set X'=X intersect pi_{<t}^{-1}(Y). Then dim X'=dim X-dim pi_{<t} X+dim Y, pi_{<t} X'=Y and r_t(pi_t X')<=r_t(pi_t X). Hence each nested expression is at least the minimum in (1). Conversely for each X choose Y=pi_{<t} X in the nested minimum to give the reverse bound. This proves (1).

For split subspaces Z=direct sum Z_i, (1) gives r_M(Z)=sum_i r_i(Z_i): one inequality follows using X=Z, the other because the sum of local rank decreases from Z_i to pi_i X is at most sum_i(dim Z_i-dim pi_i X)<=dim Z-dim X.

A useful identity, valid for *any abstract direct sum* and any flat A of M, is
   r_M(A) = dim A - sum_i nu_i(A intersect E_i).            (2)
Proof: choose a minimizer X<=A in (1), and set Y=direct sum pi_i X, containing X. Then r_M(X)<=r_M(Y)=sum_i r_i(pi_i X), while
   r_M(A)<=r_M(X)+dim A-dim X<=r_M(Y)+dim A-dim X=r_M(A).
Thus r_M(X)=r_M(Y). Flatness of A implies Y<=A: if a line l<=Y lies outside A, monotonicity gives r_M(X+l)=r_M(X), so submodularity with A and X+l would give r_M(A+l)=r_M(A), contradiction. Since Y<=A, Lipschitz gives r_M(A)<=r_M(Y)+dim A-dim Y. Comparison with equality above forces dim Y<=dim X, i.e. Y=X. In particular a split minimizer exists. Let L=direct sum(A intersect E_i). Then X<=L<=A and
   r_M(A)<=r_M(L)+dim A-dim L<=r_M(X)+dim A-dim X=r_M(A).
Using rank additivity on L proves (2). The proof does not require representability, cyclic-flat machinery, or a classification of flats.

For arbitrary A (not necessarily flat), we also have the exact split-space defect formula
   dim A-r_M(A)=max_{Z_i<=E_i} [dim(A intersect direct sum Z_i)-sum_i r_i(Z_i)].       (3)
Indeed for any X<=A take Z_i=pi_i X; then the displayed expression is at least dim X-sum_i r_i(pi_i X). Conversely for any Z_i take X=A intersect direct sum Z_i; its projections lie in Z_i, so the expression is at most dim X-sum_i r_i(pi_i X). Taking maxima in both directions proves (3). The zero-defect condition is exactly the independence characterization in (5).

## 3. Equivalence of the criteria

First R<=r_M always. For X<=A, R(A)<=R(X)+dim A-dim X and R(X)<=sum_i r_i(pi_i X), since phi(X) lies in the sum of the coordinate K-spans. Minimize using (1).

If R=r_M then each F_H is a flat of M: a vector outside F_H has phi-image outside H and therefore outside span_K phi(F_H). By (2),
   dim F_H = r_M(F_H)+sum_i nu_i(F_i(H))
             <= dim_K H+sum_i nu_i(F_i(H)).
So (1) implies (2) of the statement, which immediately implies (3) and (4).

Conversely assume the hyperplane condition (3) of the statement. For any hyperplane H set L=direct sum F_i(H)<=F_H. Rank additivity and the Lipschitz bound give
   r_M(F_H)<=r_M(L)+dim F_H-dim L
             =dim F_H-sum_i nu_i(F_i(H))<=k-1.
If R(A)<r_M(A) for any A, choose an M-independent I<=A with dim I=r_M(A). Such an I is obtained greedily: whenever an independent I has r_M(I)<r_M(A), some line of A outside I increases rank (otherwise adding all lines via submodularity never increases rank). Then extend I to an M-basis B of dimension k by the same argument. R(B)<=R(I)+k-dim I<k, hence phi(B) is contained in some K-hyperplane H. But B<=F_H implies r_M(F_H)=k, contradiction. Thus (3) implies (1). Formula (3) of §2 and the fact that q-matroids' ranks are maxima of dimensions of their independent subspaces prove equivalence of (1) and (5).

It remains to show that the restricted family (4) suffices. For a nonzero a, the map sum_i a_i phi_i on E has image sum_i T_i, so
   dim F_H=sum_i n_i-dim(sum_i T_i),
   nu_i(F_i(H))=n_i-d_i-r_i(F_i(H)).
Substitution yields exactly (A), including inactive blocks (then d_i=e_i=0). The orthogonal-dual statement uses r_i^*(U)=dim U-k_i+r_i(U^perp) with U=F_i(H)^perp, giving d_i-e_i.

Suppose (A) holds for all-active a, and let a be arbitrary nonzero. Discard rank-zero blocks. There is some active i, so choose a nonzero w in sum of its T_i. For each inactive j of positive rank choose an independent (k_j-1)-space in M_j, which exists by the greedy argument, and choose a nonzero functional b_j on V_j annihilating the K-span of its image. The preimage kernel has rank exactly k_j-1 (at least this rank and at most dim of the K-hyperplane), so e_j=1. The image T_j is nonzero since phi_j(E_j) spans V_j. Rescale b_j by a nonzero scalar so its image contains w. Extend the original a to an all-active functional a'. The new total image has dimension at most dim(sum_{i active}T_i)+sum_{j inactive}(d_j-1), since every new T_j contains the same F-line Fw. The all-active lower bound (A) for a' is
   dim(sum_{i active}T_i + sum_{j inactive}T_j)
     >= 1 + sum_{i active}(d_i-e_i) + sum_{j inactive}(d_j-1).
Cancel the new contributions. This is (A) for the original a, proving (4) implies (3).

Finally, if an abstract direct sum is representable over K, any representing map restricts to the summands. Their K-spans have dimensions k_i by rank additivity and span a space of total dimension k=sum k_i; thus they form a direct sum over K. A K-linear change of basis therefore gives exactly our block form. Conversely our block form represents M when the criterion holds. This covers all possible representations, not merely a special block ansatz.

## 4. Specialization and significance

If M_i=U_{k_i,n_i}(q) with 1<=k_i<n_i, every nonzero a_i has preimage kernel of rank at most k_i-1, hence dimension at most k_i-1 and nullity zero. Thus condition (4) becomes dim_F(S intersect H)<=k-1 for precisely the hyperplanes containing none of V_i: this is the original Theorem 2.4(3). Condition (5) specializes to its independent-space test: for a split Z_i, those with dim Z_i<k_i contribute their full dimension, and the remaining indices J contribute k_J; the inequality follows from dim(I intersect E_J)<=k_J plus the dimension of the projection to the remaining Z_i. Conversely use Z_i=E_i on J and zero elsewhere. The hyperplane bound in (A) for uniform summands simplifies to dim_F(sum T_i)>=1+sum_{i active}(n_i-k_i), because d_i-e_i=n_i-k_i whenever a_i is nonzero.

The proof supplies the requested generalization in exact analogous form for arbitrary representable summands. It does not settle the broader question, posed by Gluesing-Luerssen–Jany (DOI [10.1007/s10801-025-01438-y](https://doi.org/10.1007/s10801-025-01438-y), J. Algebraic Combin. 61, 51, 2025), of characterizing representability using only the abstract summands, without searching for their representations. The latter is not equivalent to asserting that all direct sums of representable q-matroids are representable (known false). We regard the geometric generalization as a complete candidate answer to the narrower 2026 §5 second bullet; independent scope, priority, and proof review are pending.

## 5. Source and priority status

Published primary PDF: https://escholarship.org/content/qt8s66b3x9/qt8s66b3x9.pdf (Def.1.14 p.8, Thm.2.4 p.11, §5 p.25; checked 2026-12-06 using indexed extracted text; page-image transport unavailable). Also [Delsarte duality on subspaces and applications to rank-metric codes and q-matroids](https://www.researchgate.net/publication/395970236_Delsarte_duality_on_subspaces_and_applications_to_rank-metric_codes_and_q-matroids) gives a geometric reformulation for uniform sums; no arbitrary-summand local-nullity criterion was found in the initial targeted search. A bounded search is not a novelty certificate. The flat identity, split-defect formula and extension-by-rescaled-local-hyperplanes are supplied with proofs here. Await independent reviewers.