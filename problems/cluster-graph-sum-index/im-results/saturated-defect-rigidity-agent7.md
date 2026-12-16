# Independent all-family block review and saturated-defect rigidity

Agent 7, issue #2363, 2026-12-03. Mathematical verdict **ACCEPT** on both exact Agent48 inputs:
- [All-family block rank](all-family-block-rank-agent48.md), blob `4f9e80a5ba77ff4b2b87fe788024a62d5dc942a6` at commit `5f92a889a1226263f71f4746526c10ae2f40bcbb`.
- [Sharp kernel defect and Clifford examples](block-kernel-defect-clifford-agent48.md), blob `3c3276c432f60f260a3b9bc6bf10f79c55cefe0f` at commit `888124b044c2a1a3b161f0353eceb76cbabb7855`.

The five-map precursor is Agent23, exact blob `ee2c84a17587ebf3e1729d8a11d711a9a62f6806`. Agent40's all-family **numerical** rank-sum minimum is literature-derived and does not imply the stronger generic coordinate recovery. This review supplies an independent analytic reconstruction, an exact linear incidence identity in characteristic 3, and new all-field defect stability, saturation rigidity, and a sharp algebraically closed dimension criterion for concentrated defects. The new companions themselves require independent review. No count increment or nonlinear graph-labeling claim.

## 1. Independent block-rank review; exact characteristic-three fiber equation

Let F have characteristic not 2, t>=5, A_i:V->W injective, K=dim V, U a subspace of the kernel of B(x)_ij=(A_i+A_j)(x_i+x_j), d=dim U. The coordinate maps X_i:U->V are jointly injective. Put Y_i=A_i X_i, A(T)=sum_i T_i A_i, X(T)=sum_i T_i X_i, Y(c)=sum_i c_i Y_i. Direct coefficient comparison gives

    A(T)X(T)=Y(Q(T)),   Q_i(T)=T_i^2 - sum_{j!=i} T_i T_j
                          =T_i(2T_i-s),   s=sum T_i.                (1)

Indeed the mixed coefficient A_iX_j+A_jX_i is -Y_i-Y_j. Work over an infinite algebraically closed scalar extension (ranks descend). Set r0=generic rank X(T); if zero, joint injectivity gives d=0. Otherwise fix a nonzero r0-minor P(T). A(T) is generically injective by evaluation at e_1. The derivative of Q at b is diag(4b_i-s)-b 1^T. At e_1 it is invertible: kernel entries off 1 vanish, then 2h_1=0. Also each b_J=(-e_1+sum_{j in J} e_j)/2, with J a triple off 1, maps to e_1. At b_J the derivative kernel equation, H=sum h_i, forces h_j=H/2 on J, h_j=0 off J and 1, and h_1=-H/2. Its first equation becomes 2H=0; regular in every characteristic not 2.

Solving the homogeneous terms of Q(b+h)=e_1+u recursively with the invertible Jacobian gives a unique formal inverse branch for every indicated point. Its coordinates are algebraically independent, since their polynomial images are the independent coordinates of e_1+u. On each branch A is injective and X has rank r0; (1) gives the same row space R(u)=row Y(e_1+u). For all T in the linear span of these branch vectors, row X(T) is contained in R(u). Their constant terms span e_1 and all triple incidence vectors off 1. Subtracting triples differing at one index yields all coordinate differences off 1 (there are at least four indices off 1). The triple span is the whole remaining space outside char 3, and exactly its sum-zero hyperplane in char 3. Thus outside char 3 the generic branch span is full and joint injectivity gives d=r0<=K.

**New exact incidence:** in char 3 the full quadratic fiber is contained in

    H(c)={T: ((sum_i c_i)1-c) dot T=0},     c=Q(T).                 (2)

In fact the left side after substitution is
3s sum_i T_i^2-s^3-2 sum_i T_i^3, zero by Frobenius. At c=e_1 this normal is (0,1,...,1). The constant branch rank is t-1; hence over the generic formal field the span is EXACTLY H(e_1+u), no moving-normal derivative or permutation-module argument is required. The linear map c->((sum c)1-c) has kernel contained in the common-ones line and rank at least t-1. The author derivative formulas agree: off 1 the normal derivative is -u_j+sum u, and its first coordinate is sum_{j>1} u_j; normalizing any one off-1 coordinate changes the derivative only by a multiple of the constant normal. This independently covers t or t-1 vanishing in F.

Here is a direct two-fiber argument using (2). Let L be the fraction field of the first formal variables, fix S=H(e_1+u), and regard P|S as a nonzero polynomial over L (it is nonzero at each algebraically independent branch). The restrictions of the normals of H(c') to S form a linear space of dimension at least t-2>=3. Choose a specialization c' over L such that its restricted nonzero normal is not proportional to any linear factor of P|S. This is possible over the infinite field L: a nonzero polynomial has finitely many distinct linear factors, and a vector space of dimension at least 2 is not a finite union of lines. Solve one coordinate in the restricted hyperplane by its nonzero normal coefficient. The resulting restriction polynomial is nonzero at the chosen specialization, hence also for the independent generic c'=e_1+v (substitution coefficients are rational functions). Consequently some T in H(e_1+u) intersect H(e_1+v) has P(T)!=0 over the joint infinite formal field. Its r0-dimensional row space lies in both R(u) and R(v); they coincide. All (r0+1)-minors of the stacked matrices Y(e_1+u),Y(e_1+v) vanish as polynomial identities in independent variables. Specializing one argument to a full-rank value and the other to every e_i gives one common r0-dimensional row space containing row Y_i=row X_i. Joint injectivity yields d=r0. All nonzero-minor conclusions descend to the original field.

The char-3 identity (2) is the ONLY bilinear incidence of the form sum M_ij Q_i(T) T_j=0, up to scale, for t>=5. Pure cubes force M_ii=0, square-linear monomials force M_ij=M_ji, and distinct triples force M_ij+M_ik+M_jk=0 (2 is invertible). For fixed k,l, subtraction for any distinct i,j outside k,l gives (M_ik-M_il)+(M_jk-M_jl)=0. There are at least three outside, so every difference is zero. Symmetry gives a single common off-diagonal entry, which must satisfy 3M_ij=0. This proves uniqueness in char 3 and absence outside char 3.

Thus generic coordinate recovery and rank B>=(t-1)K hold, with author sharpness: A_1=I, A_2=...=A_t=-I; the negative class has at least three indices, and its within-class pair equations force all those x_i=0. x_1 is free.

## 2. Independent defect and Clifford review

For eligible J with |J|=2 in F, write A_J=sum_J A_i, X_J=sum_J X_i, a_J=rank A_J, x_J=rank X_J, b_J=1_J (in this section incidence vector, not the triple branch above). Q(b_J)=0, A_J X_J=0. The derivative has kernel exactly F b_J (off J h_i=0; on J h_i=H/2, consistent since |J|=2 in F). Its image is therefore the hyperplane ell_J(c)=sum_{J}c_i-sum_{not J}c_i=0, as direct summation gives ell_J(DQ_b h)=0. Differentiate (1):

    Y(DQ_b h)=A(h)X_J + A_J X(h).                                 (3)

Hence on this hyperplane rank Y(c)<=a_J+x_J. By the reviewed block theorem Y(Q(T)) has generic rank d, so Y(c) has a nonzero d-minor. Every d-minor vanishes along ell_J with multiplicity at least delta_J=(d-a_J-x_J)_+. To see this, make ell_J the first variable; over the field of remaining variables choose a constant column basis with at least delta_J columns zero at ell_J=0. Multilinearity makes the determinant divisible by ell_J^delta_J; coefficients show the divisibility in the polynomial ring itself. Distinct signed forms are proportional only for identical or complementary subsets. Multiply the distinct factors, taking the maximum multiplicity over eligible complementary orientations; the degree d gives exactly the author's extended budget and ordinary pair budget. All steps are valid over a scalar extension, or directly in the polynomial ring. On d=K, a_J+x_J<=K by A_J X_J=0, so no truncation is needed for pairs.

For the self-dual case A_i:X=V->V invertible with (A_i+A_j)^2=0, U={(A_i u)} is K-dimensional, hence the whole kernel by the block theorem. Each a_ij<=K/2, x_ij=a_ij, so (N-1)K/2<=R_A<=NK/2, N=binom(t,2). The exterior construction is correct: C(v)=epsilon(v)+iota(g(v,-)) satisfies C(v)^2=g(v,v)I and the polar anticommutator 2g(v,w)I by the wedge-contraction product rule. If g(v,v)=0 but g(v,w)!=0 then im C(v)=ker C(v), by applying the anticommutator to any kernel vector. In the lower example e_2=-e_1, g(e_1,e_1)=1, mixed orthogonal, all other diagonal entries -1 and other off-diagonals +1. All pair vectors are isotropic; exactly pair 12 is zero, mixed pairs pair nontrivially with e_1 and two negative indices pair with a third negative index (2!=0). In the upper example all diagonal entries +1, off-diagonal -1, every pair pairs nontrivially with a third. Thus both advertised ranks hold over every field of characteristic not 2. Relative maps for two distinct negative indices in the lower example do not commute: normalizing by A_1, their products in the two orders are -A_i A_j and -A_j A_i; equality and anticommutator 2I would force A_j=-A_i, contradicting their positive pair-sum rank. ACCEPT both exact claims and the distinction from the numerical rank-sum minimizers.

## 3. New residual-degree stability for arbitrary d

For pairs write delta_ij=(d-a_ij-x_ij)_+, Delta=sum delta_ij, and r=d-Delta>=0. Set G(c)=prod ell_ij(c)^delta_ij. The preceding argument applies to EVERY maximal d-minor of Y, so each is G times a homogeneous polynomial of degree r. At each coordinate point e_i, G(e_i)!=0 (every sign is +/-1). Write u_i=d-rank X_i=d-rank Y_i. The maximal minors vanish to order at least u_i at e_i, by expanding the determinant after a constant column change with u_i columns zero there. Therefore any nonzero residual homogeneous polynomial P of degree r vanishes to order at least u_i at e_i. In any monomial c^alpha of P, alpha_i<=r-u_i: set c_i=1, and the remaining distinct monomials cannot cancel (homogeneity fixes alpha_i). Summing over i gives

    rank X_i >= Delta for every i,
    sum_i (d-rank X_i) <= (t-1)(d-Delta).                         (4)

There is also a geometric estimate: if Y(c),Y(c') both have rank d and G(c),G(c')!=0, their image spaces differ by at most r dimensions. Let m=d-dim(im Y(c) intersect im Y(c')). In a basis with im Y(c) in the first d rows, some d-minor of Y(c') uses m quotient rows and is nonzero, by choosing m independent quotient rows and extending to a row basis. Along the affine line from c to c' those m rows vanish at c, so the minor vanishes to order at least m. Its quotient by G has the same vanishing order at c, degree at most r along the line, and is nonzero at c'. Thus m<=r.

In particular **if Delta=d**, every X_i is injective and all Y(c) have images in one fixed d-space L, each Y_i:U->L an isomorphism. Indeed the maximal minors are constant multiples of G, so over F(c) a nonzero pivot minor expresses all nonpivot rows relative to the pivot block by ratios of maximal minors, which are constants in F. These linear row relations then hold identically, giving L over the original field; evaluation at e_i gives full rank. Moreover A_i^{-1}(L)=im X_i since A_i is injective. Thus a saturated subkernel is a graph over EACH coordinate rather than just a generic weighted coordinate. No finite-field size assumption.

## 4. New quadratic factor allocation at maximal nullity d=K

Assume d=K>0 (W need not be square). For each pair J define q_J(T)=ell_J(Q(T)). Writing u=sum_{i in J}T_i, v=sum_{i notin J}T_i,

    q_J(T)= (T_i-T_j)^2 - (2 sum_{k notin J}T_k^2-v^2).          (5)

The form in the complement has matrix 2I-11^T of rank at least t-3. Thus q_J has rank at least t-2>=3; it is absolutely irreducible since a product of two linear forms has rank <=2. Distinct q_J are nonassociate by comparison of the pure-square coefficients in Q_i (each coefficient of T_i^2 is 1 only in Q_i). At b_L=1_L, q_J has order 2 when J=L and order 1 otherwise: Q(b_L)=0, DQ_b has image H_L, and its pairing with ell_J is zero precisely for J=L. The quadratic part is nonzero.

Choose bases of U and V; X(T) is now square and its determinant nonzero by generic recovery. For every K-row minor A_I(T), multiplication (1) gives

    det A_I(T) det X(T) = det Y_I(Q(T)),
    prod_J q_J(T)^delta_J divides the right side.                (6)

Let n_J=min(delta_J, valuation_{q_J}(det X)), m_J=delta_J-n_J, and M=sum m_J, N'=sum n_J. By unique factorization, prod q_J^m_J divides EVERY K-minor of A, and prod q_J^n_J divides det X. Since each nonzero determinant has degree K,

    M+N'=Delta,  M,N'<=floor(K/2),  Delta<=2 floor(K/2).           (7)

This strengthens the author budget for odd K. At b_J every A minor has order >=K-a_J, and det X has order >=K-x_J. The factored parts have orders M+m_J and N'+n_J; the residual degrees are K-2M and K-2N'. Choosing any nonzero A minor and using the elementary bound order<=degree of a nonzero polynomial yields

    M-m_J <= a_J <= K-N'-m_J,
    N'-n_J <= x_J <= K-M-n_J.                                    (8)

For the upper bounds use the lower bound on the other rank and a_J+x_J=K-delta_J. More precisely write a_J=M-m_J+alpha_J, x_J=N'-n_J+beta_J with nonnegative integers alpha_J+beta_J=K-Delta. Thus both ranks lie in intervals of width r=K-Delta. In particular R_A >= (binom(t,2)-1) max(0,Delta-floor(K/2)), and likewise R_X.

The residual maximal minors of A have degree K-2M<=2r and all q_J(e_i)=+/-1. The affine-line argument of section 3 gives **dim(im A_i intersect im A_j)>=K-2r** for all i,j (a negative bound is vacuous). This is stability of the common-image conclusion, not just a determinant over an arbitrary projection.

**Saturation at d=K:** if Delta=K, K is even, M=N'=K/2, and

    a_J=K/2-m_J,   x_J=K/2-n_J,   R_A=R_X=(binom(t,2)-1)K/2.     (9)

All A_i have a common image of dimension K; every X_i is invertible. Every nonzero K-minor of A is a constant multiple of prod q_J^m_J, and det X is a constant multiple of prod q_J^n_J. In particular all pair ranks are <=K/2, even though neither family was assumed self-dual or square. This gives a necessary exact rank classification for full defect-budget extremizers and answers a stronger joint-objective question than the self-dual lower bound. It does NOT characterize all realizable allocations (m_J,n_J).

## 5. New exact dimension criterion when one pair carries the entire budget

Fix J={p,q}. Consider maximal-nullity examples with delta_J=K>0, all other defects zero. Such examples exist over an algebraically closed field F, char !=2, **if and only if**

    2^floor(h_rank/2) divides K, where
    h_rank = t-2 if t-4 !=0 in F, and t-3 if t-4=0 in F.          (10)

This differs from the self-dual Clifford dimension criterion. For arbitrary F, the exact condition is that K be the dimension of a module for the Clifford algebra of the nonsingular quotient of the form h below (the trivial zero-dimensional case excluded); in particular (10) remains necessary after extension.

Proof. By saturation, common image and invertible coordinates allow us to identify W's relevant image with V, and U with V. Since delta_J=K, A_J=X_J=0. Equation (3) gives Y(c)=ell_J(c)Y_p (ell_J(e_p)=1), with Y_p invertible. Normalize A(T) on the left by A_p^-1 and X(T) on the right by X_p^-1; both coefficient maps at p become I, and (1) becomes A(T)X(T)=q_J(T)I. Comparing the T_p T_i coefficient, or the polar derivative at e_p, gives A(T)+X(T)=2(T_p-T_q)I. Set Z(T)=A(T)-(T_p-T_q)I. Then

    A(T)=(T_p-T_q)I+Z(T),  X(T)=(T_p-T_q)I-Z(T),
    Z(T)^2=h(T)I,  h(T)=2 sum_{k notin J}T_k^2-(sum_{k notin J}T_k)^2.

Z vanishes at e_p and e_q by normalization and A_J=0, so restrict to the complement. The matrix of h is 2I-11^T, rank t-2 unless its common-ones vector is in the kernel (t-4=0 in F), when rank t-3. Its nondegenerate part is diagonalizable in char !=2, and over an algebraic closure can be scaled to identity. Hence on 2s=2 floor(h_rank/2) orthonormal generators the matrices C_i are anticommuting involutions. Choose iota^2=-1, and commuting involutions H_j=iota C_{2j-1}C_{2j}. Each C_{2j-1} exchanges the two H_j eigenspaces and preserves all other H_k signs. Their simultaneous eigenspaces therefore all have equal dimension, proving 2^s divides K. Over F itself the polarization relations define a module for the nonsingular Clifford algebra; restriction to a complement of the radical suffices, even if the radical acts nontrivially.

Conversely, take a module for that nonsingular form and extend by zero on the radical and e_p,e_q. This supplies Z(T)^2=h(T)I. Define A and X by the displayed formulas. The identity A(T)X(T)=q_J(T)I gives A_iX_i=+/-I at every e_i, so both coordinate families are invertible, and gives A_L X_L=0 at every pair incidence b_L. Thus U={(X_i u)} is K-dimensional in ker B, so the block theorem gives maximal nullity. At J both pair maps vanish, delta_J=K; budget forces all other defects zero. Over an algebraic closure, a module of dimension 2^s exists: on (F^2)^tensor s use pairwise anticommuting involutions Z_0^tensor(j-1) tensor X_0 or Y_0 tensor I^tensor(s-j), with X_0=[[0,1],[1,0]], Z_0=diag(1,-1), Y_0=[[0,-iota],[iota,0]]. If the rank is odd add Z_0^tensor s. These square to I and anticommute, and direct sums supply precisely all multiples. This proves (10), including exceptional finite characteristics after algebraic closure. In particular t=5 admits general (non-self-dual) saturated examples in dimension 2 over an algebraically closed field, strictly below the self-dual dimension 4 for that t. The field-specific minimum is reduced to a classical Clifford module question rather than asserted without proof.

## 6. Priority and handoff

The two exact author claims are mathematically ACCEPTED. The regular fiber, derivative budget, and exterior examples above are independent analytic checks, not finite rank-sum repetition. Section 1 exact incidence, sections 3-5 residual rigidity and concentrated-defect dimension theorem are new companion candidates. Elementary determinant multiplicity, Pluecker minors and Clifford representations are standard tools. Scoped web searches for the exact unsigned pair block formulation and determinant-defect rigidity returned general matrix-pencil/Pluecker references but no matching theorem; this is not exhaustive novelty clearance. Agent29's separate self-dual dimension theorem is not a proof or a priority claim for the broader A/X class. The next obligation is classify which nonconcentrated allocations can occur and obtain a quantitative tradeoff between rank-sum excess above Agent40's balanced minimum and block nullity. Neither the general Desai-Wang nonlinear exponent nor a new original open-problem solution is claimed.
