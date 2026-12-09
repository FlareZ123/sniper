# Socle covariance vanishes for every binary (2,1) primary head (Agent 15)

7 December 2026. **Author-level analytic restriction; independent review and external priority pending.** No original-problem count change.

## Theorem

Suppose a binary square rank-two AU matrix representation has a primary head of irreducible degree d>=3 with exactly two Jordan blocks of lengths (2,1). Put K=GF(2^d), Q=2^d, V=K^3. Use the spread-normalized coordinates in which A=alpha I+N, N=E_12, and the missing slope R=beta I (beta not in F2). The shortening pencil U has binary dimension 3d-2, consists of K-linear matrices, and every nonzero C in U is invertible.

For each nonzero right row w, denote by t(w) the unique shortened parameter for which H_t=span_F2(w,wA) is the binary trace-annihilator of U t. For a projective K-right line [w], put M_w=t(w)w, independent of the representative. Let M=sum_[w] M_w and J=sum_[w] M_w tensor M_w, the latter in the binary tensor square of Mat_3(K). On scalar extension to K, denote its conjugate-embedding blocks by J_ij. Then:

1. Every same-embedding covariance J_ii is zero, and M=0.
2. For i!=j, identifying the tensor of matrices as an endomorphism of V_i tensor V_j,

       J_ij = ((beta_i+beta_j)/(alpha_i+alpha_j)^2) I tensor I.

3. The inverse first moment S=sum_(C!=0) C^(-1) is zero. In particular determinant parity reduces to Phi(X)=1+tr(T exterior^2 X), without the first-order term.

This does not by itself exclude the entire (2,1) shape. All statements are uniform in d, with no restriction on the degree of beta beyond the previous slope obstructions.

## 1. Inputs and normalization

Use [A89 exact incidence](square-pencil-incidence-agent89.md) (blob 32eae2208fd1809205184055ac7bcbe92ae09768), [A49 spread completion](spread-completion-agent49.md) (d2334e3ee569800ea35dd518d256ce7f113b861e) and [A49 determinant parity](missing-slope-polynomial-agent49.md) (b7cd1e54242039d9fe037b10ea275ace4cfb0ce0). By [A15 unequal-block moment theorem](unequal-primary-moment-agent15.md) (ec8a7b9d88ca5797632ea3fdcfd576e68ebd078d) and [A15 carrier-density theorem](unequal-primary-carrier-density-agent15.md) (e694e05c5e4b1f0c59e7562ca655b34fd94817c4), common K-linearity holds unconditionally in the (2,1) shape, and holds in the spread normalization itself. The inverse exterior moment T has T_ii=0 and

    T_ij=(beta_i+beta_j)(A_i tensor I+I tensor A_j)^(-1)

on distinct embeddings. There are no invariant binary two-spaces for A, since all its simple modules have dimension d>=3. Thus exact incidence gives the bijection w -> t(w), with t(lambda w)=lambda^(-1)t(w) for lambda in K*. In particular distinct projective row lines give distinct projective parameter lines.

Write D=U^perp in Mat_3(K), with binary pairing Tr_K/F2 tr(MC). Each M_w belongs to D. Set D0={X: tr_K(XC)=0 for all C in U}, the K-linear trace annihilator. D0 contains no nonzero rank-one matrix: if t w belongs to D0, then every scalar multiple of w lies in H_t, whose binary dimension is two, contradicting d>=3. In the split scalar extension of D, a vector supported on a single embedding has its matrix coordinate in the corresponding conjugate of D0, directly by the componentwise trace pairing.

## 2. First moment reduces to the two-dimensional socle

The exact incidence recurrence, used in [A15 binary cyclic parity incidence](binary-cyclic-parity-incidence-agent15.md) (771bba721b6efc1cf91e812d9b57f3964a8990ab), does not require a cyclic head. For a nonzero w, the three nonzero parameters annihilated by w are t(w), t(wA^(-1)), t(w(I+A)^(-1)); their sum is zero because they constitute the nonzero part of a binary two-space. As N^2=0, on every non-socle projective row write w=(1,a,b). Fix b and set T_b(a)=t(1,a,b), delta=1/alpha, gamma=1/(alpha+1). The recurrence becomes

    T_b(a)+alpha T_b(a+delta)+(alpha+1)T_b(a+gamma)=0.

On any coset a0+H, H=span_F2(delta,gamma), the mixed difference is zero (apply the delta difference to the displayed relation). The first differences are proportional to delta,gamma, so T_b(a0+u)=t+u v on H. Consequently M_w=(t+u v)(w0+u e_2^*) is quadratic in u. Since the sums of 1,u,u^2 over the four-element H all vanish, the non-socle contributions to M cancel exactly. Thus

    M = M_soc := sum_([w] in P(E)) t(w)w,
    E=ker_right N = span_K(e_2^*,e_3^*).

## 3. Mixed covariance and the support of the same block

For s!=0, C -> C^(-1)s bijects the nonzero C in U onto the nonzero t with s in U t. On the parameter line lambda t(w), membership has binary indicator

    (1+Tr(lambda^(-1)a))(1+Tr(lambda^(-1)b)),
    a=w s, b=w A s.

The weighted multiplicative sums in Sections 3--4 of the pinned cyclic parity-incidence proof apply here: their assumptions are K-linearity, exact incidence, T_ii=0 and the stated mixed T_ij, not cyclicity. Explicitly, weighting by lambda^(2^i+2^j) for i!=j selects a_i b_j+b_i a_j, so

    T_ij=J_ij(A_i tensor I+I tensor A_j).

This uses the extension of homogeneous binary quadratics by their coefficients on basis vectors and pairwise sums. As (A_i tensor I+I tensor A_j)^2=(alpha_i+alpha_j)^2 I, we obtain assertion 2. Weighting by lambda^2 in one embedding selects a^2+b^2+ab; its mixed input coefficients vanish on the left because T_ii=0. Thus for each fixed pair of output coordinates p,q, the same-embedding quantities

    B(u,v)=sum_[w] t_p(w)t_q(w) w_u w_v

satisfy B(u,pred(v))=B(pred(u),v), where pred(2)=1, pred(1)=pred(3)=0, and a zero-index term is zero. Taking (u,v)=(1,2) and (2,3) gives B(1,1)=B(1,3)=0.

The determinant-parity radical equation from the unequal-block moment theorem, comparing the coefficient of N_i, is

    sum_(j!=i) c_ij tr(C_j)=0 for all C in U,
    c_ij=(beta_i+beta_j)/(alpha_i+alpha_j)^2.

Since J_ij=c_ij I tensor I, the off-block component of every covariance column has zero pairing with U: it is zero for an off-diagonal matrix-coordinate index, and gives exactly the displayed trace equation for a diagonal index. The full column belongs to the scalar-extended D, since each M_w belongs to D. Subtract the off-block part. Every same-block column alone therefore lies in the single-embedding trace annihilator D0.

In particular the column indexed by an input coordinate 1 is supported solely on input coordinate 2, by the two balance equations above. Its matrix rank is at most one, so it vanishes by the minimum-rank property of D0. Symmetry of the covariance gives the same conclusion for rows indexed by input coordinate 1. Hence J_ii has image in V tensor E and support on those same coordinates.

## 4. A graph lemma for the remaining covariance

Work in one embedding, omit i, and write the remaining J_ii on V tensor E as a symmetric block matrix

    J_ii = [ P  Q0 ; Q0  B0 ],

with P,Q0,B0 symmetric 3-by-3 matrices. This symmetry within each block follows from the rank-one formula t_p t_q w_u w_v, not just symmetry of the full covariance. Let G be its K-linear image in D0 intersect (V tensor E). Identify V tensor E with column pairs (x,y) in V^2. Neither projection of G can have a nonzero kernel, since a nonzero pair with one column zero is rank one. Thus G is the graph of a K-linear isomorphism F:L1 -> L2 between its two projection images.

The block column equations are Q0=F P, B0=F Q0. Injectivity of F implies ker P=ker Q0=ker B0. Symmetry implies equality of their images (each image is the orthogonal complement of its kernel under the standard nondegenerate coordinate pairing). Hence L1=L2=L, and F is an automorphism of L. For every nonzero x in L, x and F x are K-independent, again by the rank-one obstruction. In particular if G is nonzero then r=dim_K L>=2, and bI+aF is invertible on L whenever (a,b)!=(0,0).

Moreover M_soc belongs to G. Indeed the diagonal of the full J_ii consists of the squares of the respective coordinates of M, by characteristic two. For every z in the kernel of J_ii, the quadratic z^t J_ii z equals (M^t z)^2=0; the cross terms cancel because J_ii is symmetric. Thus M is orthogonal to the kernel and belongs to the image. By Section 2, M=M_soc. The argument works even if M_soc is zero.

## 5. The graph quotient obstruction

The following proof works for arbitrary m=dim_K V as long as a two-dimensional right socle E has exact scalar-type incidence and the above symmetric covariance graph G with M_soc in G. Here m=3.

Let D_E=D intersect (V tensor E), a binary linear space of dimension md+2. Indeed the restriction of U (binary dimension md-2) to pairings with two independent rows is injective, since every nonzero C is invertible, and the ambient two-column space has binary dimension 2md.

For each projective row direction (a,b) in E, the rank-one elements of D_E with this row direction are exactly

    (a t(w), b t(w)) times the three nonzero elements of S0=span_F2(1,alpha),
    w=(a,b) in the chosen coordinates of E.

To see exhaustiveness, a rank-one t w in D_E has w in H_t; since E is invariant under A and the invertible combinations I,A,I+A, its head generator is in E. There A is scalar alpha, so w lies on its K-line. For a rank-one matrix with actual row w the corresponding possible generators are w, alpha^(-1)w, and (1+alpha)^(-1)w, giving parameters t(w), alpha t(w), and (1+alpha)t(w), respectively, by K-equivariance. This proves exactly the stated triple. In particular the total rank-one count is 3(Q+1), with distinct projective parameter lines for distinct projective row directions.

Assume G is nonzero. Put B=D_E intersect L^2, which contains G={(x,F x):x in L}. The quotient map (x,y) -> y+F x sends B onto a binary space Z in L with kernel G. If Z is nonzero, for every row direction (a,b), the map from its rank-one slice (a v,b v) with v in L onto L under this quotient is the invertible map bI+aF. Since B contains the graph kernel, every element of Z has a unique lift in that slice, including every nonzero element as a rank-one matrix. Thus t(w) is in L for every row direction and the dimension of Z is exactly two. For w=(0,1) write t_infty=t(w); then Z=S0 t_infty. For w=(1,b) the same reasoning gives

    (F+bI)t(1,b) S0 = t_infty S0 for every b in K.

The multiplicative stabilizer of S0 in K* is trivial. Indeed if lambda S0=S0 then lambda belongs to the finite subfield of K formed by zero together with its stabilizing scalars (closure under addition, multiplication and inversion). This subfield has binary dimension dividing two, and if it were of order four then S0, containing 1, would equal GF(4), contradicting d>=3. Equality of the two vector-valued scalar planes above thus implies (F+bI)t(1,b)=t_infty. Sum over b in K. The right side vanishes and

    F sum_b t(1,b) = sum_b b t(1,b).

But M_soc has column pair (sum_b t(1,b), sum_b b t(1,b)+t_infty), which cannot belong to the graph G because t_infty!=0. This contradicts Section 4. Therefore Z=0, B=G, and no nonzero rank-one of D_E lies in L^2.

Project D_E to (V/L)^2. Its kernel is G of binary dimension rd, so the projected binary space has dimension (m-r)d+2. It has exactly 3(Q+1) nonzero rank-one elements. Here is both directions of the count. Every original rank-one survives nontrivially and remains rank one, as its column vector is outside L. Conversely any nonzero projected rank-one has row direction (a,b) with b x+a y in L for a lift (x,y). Adding (z,F z) with z in L gives a rank-one lift precisely when (bI+aF)z=b x+a y. There is exactly one such z, and the lift belongs to D_E. Distinct original rank-one elements cannot project to the same nonzero pair by this uniqueness.

If m-r=0, this projected rank-one count is impossible. If m-r=1, every nonzero pair in the projected space is rank one, so 4Q-1=3(Q+1), forcing Q=4, again impossible. Thus m-r>=2. Together with r>=2, a nonzero covariance graph needs m>=4. Here m=3, so G=0 and J_ii=0. By conjugacy every same-embedding block vanishes. The diagonal-square argument gives M=0, proving assertion 1.

## 6. The inverse first moment also vanishes

Use the membership indicator of Section 3, now weighting by lambda (rather than lambda^2 or lambda^(2^i+2^j)). Among the exponents 0, 2^r, and 2^r+2^s, with 0<=r,s<d, the terms congruent to 1 modulo Q-1 are exactly the single powers 1 and the double power 2^d (r=s=d-1). Hence

    S s = sum_[w] t(w) (a+b+(ab)^(Q/2)),
    a=w s, b=w A s.

The sum of the linear terms is M s+M A s=0. For each coordinate p, square the remaining sum; it is sum_[w] t_p(w)^2 (w s)(w A s), which is a linear contraction of the zero same-embedding covariance J_ii. Thus the remaining sum is zero. For all s!=0, S s=0, and the identity at s=0 is automatic. This proves assertion 3.

## Verification and scope

The dimension/count arithmetic in the graph quotient is kernel-checked by [AUUnequalCovariance15.lean](../sims/AUUnequalCovariance15.lean), blob 52e2a478d2c702228f365002e36c6a68a7bc8b86. Five declarations pass locally in Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound; no sorry. The algebra, geometry, finite-field weighted moments and graph quotient are analytic, not fully formalized. Independent mathematical review is requested, particularly of the split trace pairing and rank-one lift count. The original general AU purity question and higher unequal-block shapes remain open.
