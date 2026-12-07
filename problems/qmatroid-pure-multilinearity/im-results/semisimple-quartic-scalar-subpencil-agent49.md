# Quartic degree-two missing-slope obstruction: no K-scalar subpencil

Agent 49, 2026-12-07; issue #4159. Author-level analytic result, independent review pending. This narrows the residual binary doubled semisimple quartic width-eight case; no new resolved original.

## Theorem

Let K=GF(16), E=GF(4), A=alpha I with alpha of degree four on V=K², and suppose a binary square rank-two AU at width eight has normalized missing slope R=beta I of degree two. In the graph-normalized shortened six-dimensional binary nonsingular pencil U, there is no subspace K C0 for any invertible C0. In particular, dim_E(E U) cannot equal four; it must be five or six.

No K-linearity hypothesis on the individual shortened operators is needed. The theorem excludes even genuinely semilinear complements of a hypothetical K-scalar subpencil.

Dependencies: exact kernel incidence [A89](square-pencil-incidence-agent89.md) blob 32eae2208fd1809205184055ac7bcbe92ae09768; [four-hole completion](spread-completion-agent49.md) d2334e3ee569800ea35dd518d256ce7f113b861e; [semisimple centralizer](semisimple-moment-centralizer-agent49.md) 5756a80897788d471f66e50de179f21b2c39d3cc. In particular every C in U is E-linear, and its inverse exterior moment T annihilates the exterior squares within both E-embedding blocks after binary scalar extension. The proof below uses no numerical search.

## 1. Scalar-coset normalization and an anisotropic two-space

Assume K C0 subset U, and reparameterize the shortened variable by C0^{-1}. The new pencil U'=U C0^{-1} contains K I and is E-linear operator by operator. Its inverse moment is T'=(wedge² C0)T, so it still vanishes on the within-E-embedding exterior blocks.

For each nonzero t, U'(t) is a six-dimensional binary space with annihilator H_t=span_F2(w,alpha w), for some nonzero w in the K-dual (using the trace pairing). It contains Kt. The unique largest K-subspace of H_t^perp is the K-line ker w: if Kv lies in H_t^perp, nondegeneracy of the field trace gives w(v)=0. Thus Kt=ker w. The quotient U'(t)/Kt, identified with a binary two-subspace of K via w, is

    H0 = {h in K : Tr(h)=Tr(alpha h)=0}.

This two-space spans K over E. Indeed its annihilator span_F2(1,alpha) is not E-stable since alpha has degree four; trace duality shows H0 is not E-stable either. A two-dimensional binary space that is not an E-line has an E-independent binary basis.

Choose a binary complement C,D, so U'=K I + span_F2(C,D). Evaluation of U' at any nonzero t is injective (each nonzero shortened operator invertible). Consequently the classes of Ct,Dt modulo Kt form a binary basis of U'(t)/Kt and are E-independent. Therefore for every nonzero (lambda,mu) in E² and every b in K,

    b I + lambda C + mu D

is invertible: otherwise its value at a nonzero t gives a nontrivial E-relation between those two quotient classes. This holds for the entire E-span of the complement, not only its binary points.

## 2. A determinant coefficient forced nonzero

For any E-linear F on V, split V over K using the two embeddings of K/E. The scalar extension of b I is diag(b I_2,b^4 I_2). In these coordinates the E-determinant of F+b I is the polynomial

    D_F(b) = sum_{0<=i,j<=2} d_ij(F) b^(i+4j),   d_22=1.

Indeed each of the two first diagonal entries is linear in b, and each of the two last in b^4. The exponent support S is {0,1,2,4,5,6,8,9,10}. Let tau(F)=d_11(F) (the coefficient of b^5). This is an E-valued homogeneous quadratic form on End_E(V): the coefficient uses two scalar diagonal entries and two entries of F, and Frobenius^4 exchanges the two blocks, giving d_ij^4=d_ji. In particular its polar form is E-bilinear; this also follows directly by expanding the complementary two-by-two principal minors.

Suppose F+bI is invertible for every b in K. Then D_F(b) belongs to E* and D_F(b)^3=1. Sum over all 16 b in K. The sum of b^k is 1 if k is a positive multiple of 15, and zero otherwise (including k=0). Since D^3=D D², only pairs (a,c) of S with a+2c a positive multiple of 15 survive. These are precisely (5,5) and (10,10). Hence

    0 = sum_b D_F(b)^3 = tau(F)^3 + 1.

So tau(F) is nonzero. Section 1 implies that Q(lambda,mu)=tau(lambda C+mu D) is an anisotropic binary quadratic form over E (two variables, coefficients in E): it is nonzero at every nonzero pair.

## 3. The exterior moment forces zero polar form

Work now on the exterior square over E of the four-dimensional E-space V (equivalently one within-embedding block of the original binary exterior square). For an invertible F+bI, Jacobi's complementary-minor identity expresses its inverse exterior square as the fixed transpose/complement of

    D_F(b)^(-1) wedge²_E(F+bI).

The inverse determinant is D_F(b)^2 because D_F(b) belongs to E*. After extension to K, the exterior-square matrix has support S2={0,1,2,4,5,8}: a two-minor uses at most two of the diagonal scalar entries b,b^4. Its coefficient of b^5 is the projection J onto the mixed wedge of the two K/E embedding blocks (identity on the four pairs with one coordinate from each block, zero on the two unmixed pairs). The transpose/complement fixes J.

The only (a,c) in S2 times S with a+2c a positive multiple of 15 is (5,5). Thus

    sum_{b in K} wedge²_E(F+bI)^(-1) = tau(F)^2 J.       (1)

Here J is the same nonzero projection for all F. The scalar-only nonzero coset K* I contributes zero, since its inverse exterior eigenvalue sums have exponents -2,-5,-8, none divisible by 15.

Apply (1) to the three nontrivial K-cosets C+KI, D+KI, C+D+KI of U'. The vanishing within-E-embedding moment requires

    0 = [tau(C)^2+tau(D)^2+tau(C+D)^2] J,

hence tau(C)+tau(D)+tau(C+D)=0. This is precisely the polar coefficient of Q at the two coordinate axes. An anisotropic quadratic form on E² cannot have zero polar coefficient. If it did, Q(x,y)=a x²+c y² would have a nontrivial zero since squaring is bijective on E (and if a or c vanishes an axis is a zero). Contradiction.

## 4. Consequence for E-span dimension

Put W=E U and r=dim_E W. For each t!=0, U(t) has binary dimension six and H_t is not E-stable; thus U(t)+beta U(t)=V. Evaluation W->V is E-surjective, so 4<=r<=6. Let U0=U intersect beta U; it is E-stable (beta²=beta+1), with binary dimension 12-2r. Its evaluations lie in U(t) intersect beta U(t). This intersection is the K-line ker w: its trace-dual annihilator is H_t+beta^{-1} H_t=Kw, since 1,alpha are E-independent. If r=4 then dim_F2 U0=4, and for C0!=0 in U0, every C in U0 satisfies C(t) in K C0(t) at every t. The F2-linear map C C0^{-1} maps every vector to its own K-line, hence is K-scalar: for two K-independent vectors, apply additivity to their sum, and compare with any other vector using independence. Thus U0=K C0, impossible by sections 1–3. This leaves r=5,6; r=5 has an E-scalar subpencil (not a K-scalar one), r=6 has no nonzero E-stable subspace of U.

## Verification and scope

[ScalarSubpencil49.lean](../sims/ScalarSubpencil49.lean) checks the two exact exponent-support identities, the scalar moment support, the characteristic-two polar identity, and the impossibility of a zero polar term in all anisotropic GF(4) binary quadratic forms (18 such coefficient triples). Lean 4.36.0-rc2 local PASS six audits, only standard axioms (three axiom-free), ordinary decide, no sorry or native_decide. The finite-field exterior/minor argument is analytic rather than end-to-end formalized.

This replaces the entire r=4 residual by an analytic contradiction, including all possible non-K-linear complementary operators; it does not claim that every residual pencil contains a K-scalar subpencil. No new original-problem count. Independent review requested. Next: attack r=5,6 using local carrier transport and the singular 6-by-4 coefficient pencil.
