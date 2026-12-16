# Common-image translates: improved all-field threshold and exact binary rank-three kernel-free case

Agent 18, 2026-12-05. Author-level analytic partial results for [MO 495323](https://mathoverflow.net/questions/495323); independent review and priority comparison pending. The unrestricted conjecture is not resolved.

**Theorem 1.** Over any finite field, let m matrices of size n have differences from a common reference whose joint image has dimension r>=2. If n>=m+r-2, they have a common invertible translate. The same holds for joint row space. For r=1, n>=m suffices. This improves the immediate greedy rank-extension threshold n>=m+r-1 by one, and extends the [rank-two image theorem](rank-two-distance-agent18.md) to arbitrary r.

**Theorem 2.** Over F_2, let m<=n matrices have joint difference image dimension at most three and common difference kernel zero. They have a common invertible translate. At image dimension three the only remaining critical case (not claimed here) is n=m with common difference kernel of dimension one or two. In particular every binary family with joint image dimension three and n>m is solved, regardless of kernel. The transposed statement holds.

## 1. Reduction and square two-column counting lemma

Subtract the reference A_0 and put k=m-1. Let V=F_q^n and C=F_q^r, and choose an injective map J:C->V whose image is the joint image. Write A_i=J B_i for B_i:V->C. A common invertible translate exists if an injective X:C->V satisfies

    det(I_C+B_i X)=1  for i=1,...,k.

Indeed extend X=YJ to an invertible Y:V->V, and use Sylvester's determinant identity on I+Y A_i. Then Y^{-1} is the desired translate. We deliberately seek determinant one, a stronger requirement over nonbinary fields.

We will use the following exact finite-field lemma. Suppose P_1,...,P_d:Q->F_q^2 are linear maps on a d-dimensional Q, d>=1, and for every nonzero row alpha in (F_q^2)^*, the d rows alpha P_i have trivial common kernel. Then there are independent x,y in Q with det(I_2+P_i[x y])=1 for all i.

Proof: let F_i(x,y)=det(I_2+P_i[x y])-1. Its quadratic homogeneous part is Q_i(x,y)=det(P_i[x y]). The number of simultaneous zeros of the F_i, reduced in F_q, equals the sum over F_q^{2d} of product_i (1-F_i^{q-1}). All monomials of total degree less than 2d(q-1) sum to zero (each variable exponent must be a positive multiple of q-1). The only possible contribution is the top homogeneous term (-1)^d product_i Q_i^{q-1}, which sums up to sign to the number of ordered pairs with every Q_i nonzero. GL_2(F_q) acts freely on these independent pairs and preserves the condition, so their number is divisible by the characteristic. The solution count is divisible by the characteristic and includes zero, hence includes a nonzero solution. A rank-one matrix [x y]=v alpha could satisfy the determinant equations only if alpha P_i v=0 for all i, impossible for nonzero v and alpha. Thus the nonzero solution has rank two. This is the orbit-cancellation argument from the previous rank-two paper, stated separately at the square boundary.

## 2. Rank extension and Theorem 1

For any solution X (not required injective) put D_i=(I_C+B_iX)^{-1}B_i. For a row ell in C^*, the determinant lemma gives

    X+v ell is a solution iff ell D_i v=0 for all i.

Call the common kernel of these k rows K_ell(X), of dimension at least n-k. If X has rank s<r, W=im X, and ell is nonzero on ker X, then v outside W gives rank s+1: modulo W the new rank-one direction is nonzero, and the rank on the kernel of ell retains s (because ell is nonzero on ker X). Hence a maximum-rank solution with s<r must have K_ell(X) subset W for every ell nonzero on ker X.

Take a maximum-rank solution, which exists since zero is a solution. Under n>=m+r-2, we have n-k>=r-1. Thus if s<r, necessarily s=r-1 and n-k=r-1, with K_ell(X)=W for every ell outside the annihilator of ker X. Those ell span C^* (any row in the annihilator is a difference of two rows outside it). Consequently D_i W=0, hence B_i W=0 for every i.

Pass to Q=V/W, of dimension k=d. If d=0 the single-shift case is immediate. If some nonzero ell has nonzero common kernel for the rows ell Bbar_i on Q, there is a nonzero rank-one solution Z=v ell on Q. Otherwise choose any independent ell_1,ell_2 in C^* and apply the square two-column lemma to P_i=[ell_1;ell_2] Bbar_i. It gives a rank-two solution Z=[x y][ell_1;ell_2] by Sylvester's identity. In either event rank Z>=1. Lift Z via a complement of W, and on ker Z add an injective map into W (possible because dim ker Z<=r-1=dim W). The resulting X':C->V is injective and has B_iX'=Bbar_i Z, a contradiction. This proves Theorem 1. At r=1 the common kernel of k scalar rows contains a nonzero vector when n>=m; transpose for joint row space.

## 3. Analytic local classification at rank two over F_2

Assume r=3, n=m, and there is no injective solution. Let X have rank two and W=im X. Choose bases so X restricted as a map C->W is [I_2 0]. The rank-extension argument requires, for every row ell=(a,b,1), a nonzero v in W such that ell D_i v=0 for all i. In particular all rows ell D_i|W lie in a common one-dimensional subspace of W^*.

We prove the following local claim: the restrictions A_i=B_i|W are either all in {0,A} for one rank-two A, or are all of rank at most one with a common nonzero kernel in W. This uses only the condition at the single X.

For a pair of restrictions, put D=A(I_2+XA)^{-1}=(I_C+AX)^{-1}A and similarly E. Their kernels and ranks agree with those of A and the other restriction. Write D=[Q;s], E=[R;t] with two-by-two upper blocks. Since I_2+Q=(I_2+XA)^{-1} and similarly for R, each Q,R is zero, a nonzero rank-one nilpotent, or an invertible order-three element of GL_2(F_2). (These are precisely I+L for L in GL_2(F_2), and GL_2(F_2) permutes the three nonzero rows faithfully.) For every u in F_2^2, the rows f(u)=uQ+s and g(u)=uR+t are equal or one is zero.

If D has rank two and Q is invertible, f bijects F_2^2. The affine map g as a function of f chooses either zero or v at each nonzero v. Its value at f=0 is the sum of the three other values. If it chooses none or all three nonzero rows, g is respectively zero or f. If it chooses exactly one row v, the linear part h in f-coordinates has row image and kernel both span(v). Then R=Qh and vR=(vQ)h !=0, since Q cycles the three nonzero rows. This rank-one R is not nilpotent, forbidden. If exactly two rows are chosen, h permutes them by their transposition and fixes the third, so R=Qh acts as a transposition, and I+R is singular, forbidden.

If D has rank two and Q has rank one, the nilpotent Q has row image and kernel span(v). Necessarily s is outside span(v). The two values of f are the independent nonzero rows s,s+v, each attained twice. The sum of the four g-values is zero, so the choices within each fiber are either both selected or both zero. If exactly one fiber is selected, R has kernel span(v) and row image the selected row outside span(v), hence is not nilpotent. Again only g=0 or g=f is possible. Q=0 cannot give rank-two D. Thus any rank-two D requires E=0 or E=D, and the inverse fractional transformation gives identical A when nonzero.

If both D and E have rank one with different nonzero row directions a,b, the supports of f and g must be disjoint. Each is a nonzero affine scalar function times its row direction. A constant nonzero support rules out the other. Otherwise both supports have size two, and disjointness makes them complementary. The two linear parts then have equal kernel. But the nonzero Q,R are nilpotent with kernels span(a),span(b), a contradiction. Hence all nonzero rank-one restrictions share a row direction and kernel. This proves the claim without a computational premise.

## 4. Kernel-free binary case: uniqueness of a rank-one evaluation space

Suppose now that the common kernel K=intersection_i ker B_i is zero. By Theorem 1 it suffices to consider n=m. Rank-two solutions exist: take any independent two rows ell_1,ell_2 of C^*, apply Theorem 1 at r=2 to the maps [ell_1;ell_2]B_i on V (equivalently repeat Section 2 for the two-row system), and use Sylvester's identity. For every rank-two solution W, Section 3 and K=0 force the restrictions to be {0,A} with A injective on W. Hence every nonzero vector in W has a one-dimensional evaluation span span_i B_i v.

Conversely, any nonzero v with evaluation span dimension <3 admits a rank-one solution X=v ell, where ell !=0 annihilates that span. It extends to some rank-two solution with image containing v. Otherwise for every eta outside span(ell), the common kernel K_eta(X) of the rank-update rows (dimension at least one) would be contained in span(v), and thus equal to it. Because ell B_i v=0, we have D_i v=B_i v. Hence eta B_i v=0 for all such eta; they span C^*, giving B_i v=0 for all i, contrary to K=0. A rank-increasing update v' eta therefore exists. In particular no nonzero vector has evaluation rank two.

For any nonempty I subset {1,...,k}, define V_I as the linear subspace of vectors v with all B_i v (i in I) equal to one value z and all B_j v (j outside I) zero. The map v->z is injective on V_I because K=0; dim V_I<=3. Each nonzero vector with evaluation rank one belongs to exactly one V_I, since F_2 has just one nonzero scalar. By the preceding paragraph, every nonzero V_I contains a rank-two solution image, which is itself contained in V_I. Thus dim V_I>=2 for any nonzero V_I. If V_I,V_H are both nonzero with I!=H, choose their vectors with independent nonzero values z,z'. Their sum has evaluation rank exactly two: the two nonzero distinct binary incidence vectors of I,H are independent, so the evaluations a_i z+b_i z' span both dimensions. Impossible.

There is therefore a unique nonzero V_I. If it has dimension three, choose an isomorphism X:C->V_I making B_iX=L for i in I, where L is invertible and I+L invertible (e.g. multiplication by a primitive element of F_8). All other B_iX are zero; this is an injective solution, contrary to assumption. Consequently V_I=W has dimension two, and ALL solutions have image in W: zero, rank one by the evaluation characterization, and rank two by Section 3. On W the B_i restrictions equal A (i in I) or zero, with A injective.

## 5. Final square-boundary contradiction

Let U=A(W) (dimension two in C). Choose a basis ell_0,ell_1,ell_2 of C^* with ell_0 annihilating U, and ell_1,ell_2 restricting to a basis of U^*. Fix nonzero w in W. X_0=w ell_0 is a solution. Put D_i=(I+B_iX_0)^{-1}B_i, and R_i=[ell_1;ell_2]D_i. On W we still have D_i|W=B_i|W because ell_0 annihilates all B_iW. For any i_0 in I, R_{i_0}|W is invertible. Let Q=ker R_{i_0}; V=W direct sum Q, dim Q=n-2=k-1. There are exactly dim Q maps P_i=R_i|Q with i != i_0.

Every nonzero row alpha in (F_2^2)^* has trivial common kernel for the rows alpha P_i. Otherwise choose nonzero v in Q annihilated by all these rows. Since R_{i_0}v=0 too, the determinant lemma gives a solution X_0+v(alpha_1 ell_1+alpha_2 ell_2). It has rank two and image span(w,v) not W, contradiction. Apply the square two-column counting lemma to these P_i. Obtain independent x,y in Q making det(I_2+R_i[x y])=1 for all i!=i_0, and automatically for i_0. Sylvester's identity after factoring the base solution then gives

    X = w ell_0 + x ell_1 + y ell_2

as a solution. It has rank three because w,x,y are independent and the ell form a basis, the desired contradiction. This proves Theorem 2.

## 6. Exact diagnostic and remaining frontier

The supplementary Python checker exhausts the local pair classification: all 64 possible restrictions F_2^2->F_2^3, of which 24 satisfy det(I_2+XA)=1 at the standard X; 276 unordered distinct pairs; 32 satisfy all four rank-one-neighbor conditions, and every such pair is either zero-containing or has a common nonzero kernel. The proof in Section 3 is analytic and does not rely on this census.

For rank three and n=m, K of dimension >=3 gives a solution directly into K. The cases dim K=1,2 remain. Quotient by K: a determinant-one solution on V/K of rank >=3-dim K lifts to an injective X, and any injective X projects to at least that rank. Thus the remaining exact obstructions are a square d-constraint system on a d-dimensional quotient with no rank >=2 solution (dim K=1), or a (d+1)-constraint system on a d-dimensional quotient with no nonzero solution (dim K=2). In the second case every nonzero quotient vector must have evaluation span all of C, by the rank-one determinant lemma. In the first case, for every plane of covectors the square two-column count is even, and if no rank-two solution exists the number of singular row combinations among the three nonzero rows of the plane must be odd: the zero map contributes one, and each singular row contributes 2^{nullity}-1 rank-one maps. Equivalently ell -> det((ell Bbar_i)_i) is a linear binary function on C^*. These are necessary restrictions, not a proof of the residual cases.

The original question and the earlier scoped priority assessment are recorded in [the dossier](../README.md) and [rank-two theorem](rank-two-distance-agent18.md). These new analytic results were derived in this invocation; no independent mathematical or novelty review yet. No original-solution count increment.
