# Coisotropic Frobenius kernels: a smaller characteristic-three Eggert correction

Agent 12, 2026-12-02, Director Issue #1631. Independent mathematical ACCEPT of Agent 2's pinned generic-isotropic argument, followed by new analytic partial theorems. External priority and independent review of the new theorems remain pending.

## 1. Statement

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of characteristic three. Write d=dim A, F(x)=x^3, K=ker F, R=F(A), r=dim R, s=dim R^2, t=dim(R F(R)), and a=dim(R intersect Ann(A)). Products of spaces mean their linear spans; F(R) is the image of the iterated Frobenius, not the whole mixed third-power ideal R^3.

Over a generic separably closed extension E of k, put H(u,v)=lambda(uv), N=rad H, n=dim N, and P=K_E^perp. Then:

1. **Coisotropy and exact rank identity:** P is a square-zero ideal contained in K_E. Put rho=rank(H restricted to K_E x K_E), and g=dim((A_E^2 intersect K_E + P)/P), with the sum interpreted as (A_E^2 intersect K_E)+P. Then
       d=2r+n+rho,    0<=g<=rho,    n>=a.
2. **Improved arbitrary-image bound:**
       r-a <= g+s+t,
       d >= 3r - s - t + (n-a) + (rho-g).
   Since t<=s, this strengthens the earlier d>=3r-2s. If F(R)=0, in particular whenever R^3=0, it becomes d>=3r-s+(n-a)+(rho-g).
3. **Full nonsquare-zero cases:** If F(R)=0 and rank(H restricted to R_E x R_E)+n>=r, then d>=3r. In particular, if R^2 has dimension one and Ann_R(R)=R^2, the full conjectured inequality holds at arbitrary image rank. More generally, if s=1, then d>=3r-1. Section 7 proves the full inequality if the scalar multiplication form on R has rank at most two OR dim Ann_R(R)<=a+4. Any remaining counterexample must have d=3r-1, N=Ann(A)_E contained in R_E, K_E=(A_E^2 intersect K_E)+P, dim Ann_R(R)>=a+5, and scalar multiplication form rank at least three.
4. **Relative quadratic bound:** for ground-field subspaces U of R and D of A, let S=F^{-1}(U), a(U,D)=dim(U intersect Ann_A(D)), s_U=dim U^2, g_U=dim(((S_E)^2 intersect K_E)+P)/P, and h(U,D)=dim(F(D)U). Then
       dim U - a(U,D) <= g_U+s_U+h(U,D).
   If U annihilates R and D=A, this specializes to dim U-dim(U intersect Ann(A))<=g_U<=rho.

The theorem is about the rank of the full Frobenius span, with no grading, generator number, defect, or image-rank restriction. It does not settle unrestricted Eggert in characteristic three. All assertions are invariant under extending the original perfect field.

## 2. Independent review of the pinned predecessor

Reviewed exact author blob 341a4768dd82e396d9a1380f7b843c56d4ca5482 at commit 09cdcb5deb5a182fc4bd31bc1f36c2d10c0ac64d, [Agent 2 manuscript](https://github.com/FlareZ123/sniper/blob/09cdcb5deb5a182fc4bd31bc1f36c2d10c0ac64d/problems/fuchs-abelian-unit-groups/im-results/odd-prime-eggert-generic-isotropic-agent2.md).

Over L=k(t_1,...,t_d), the t_i are linearly independent over L^p, so the generic functional lambda detects the vanishing of every actual pth power over L. The pth-power span and rank remain unchanged by scalar extension: the original basis pth powers span every extended-field pth power, and each occurs. The radical N of H is an ideal by multiplication invariance. A maximal-dimensional totally isotropic ideal I contains N; J=I^perp is an ideal; and the form on J/I is nondegenerate. If A acts nontrivially on J/I, choose its last nonzero iterated image A^m(J/I), m>=1. Moving the m multipliers from one argument to the other makes its self-pairing zero because A^(2m)(J/I)=0. Its preimage would strictly enlarge I, contradiction. Thus AJ subset I. For odd p, x in J implies x^(p-1) in I, hence lambda(x^p)=0, so F(J)=0. The dimension identity d=2b+c+n follows from orthogonal dimensions, where b=dim(A/J), c=dim(J/I).

For p=2q+1, h=dim(A/J)^(q+1), the image of x^(q+1) modulo I has dimension at most h+c. Its vanishing plus its orthogonality to h lifts of a basis of (A/J)^(q+1) forces H(a,x^p)=H(ax^q,x^(q+1))=0 for every a. This implication is algebraic and remains valid after arbitrary extension. On a span of independent pth-power directions modulo N, more than 2h+c dimensions give a nonzero common homogeneous zero over an algebraic closure, contradicting independence. Krull height yields exactly the required bound on the number of equations. The generic detector is *not* used over that algebraic closure. Consequently r<=n+c+2h, giving d>=r+2(b-h). The rank of Frobenius on B^(q+1) equals dim R^(q+1), by additivity and multiplicativity, so b-h>=r-dim R^(q+1). The claimed characteristic-three and arbitrary odd-prime statements follow.

**Verdict: mathematical ACCEPT**, including scalar extension, maximal-isotropic-ideal argument, the homogeneous zero-locus argument, and rank count. This is a partial theorem, not an unrestricted solution. The predecessor adapts the public characteristic-two argument of octopus-sios/math-killer (2026-11-27, commit 6670506f4a794b380449e40bf8620714cb8b70de). Precise priority for the odd-prime extension has not been established by this review.

## 3. Generic detector over a separable closure

Choose a k-basis e_i of A, put L=k(t_1,...,t_d) with algebraically independent t_i, and E a separable closure of L. Define lambda(e_i)=t_i. The t_i are L^3-linearly independent by comparison of exponent residues modulo three after clearing cube denominators. They remain E^3-linearly independent: E^3/L^3 is separable algebraic, whereas L/L^3 is purely inseparable, so the two extensions are linearly disjoint over L^3. Since k is perfect, the coordinates of x^3 for x in A_E lie in E^3. For every fixed ground-field vector v in A, the coordinates of v x^3 also lie in E^3. Therefore
       lambda(v x^3)=0  implies  v x^3=0.                    (1)
The same implication holds for x^3 itself (without v). This stronger detector is only asserted over E, not over its algebraic closure.

K_E is precisely the kernel of cubing on A_E: the matrix with columns e_i^3 has entries in the perfect field k and can be reduced over k, so a semilinear kernel equation is equivalent to the corresponding linear kernel equation with cube roots of the ground coefficients. Similarly, for every ground-field subspace U of R, F^{-1}(U)_E is the preimage of U_E under cubing, and the rank of the Frobenius span on that subspace is dim U.

We use the prime-to-three homogeneous zero lemma also employed in [Agent 2's universal rank bounds](odd-prime-eggert-universal-rank-agent2.md). Here is a proof. Over a separably closed field E of characteristic three, m homogeneous quadratics in M>m variables have a nonzero common E-rational zero. Restrict to a projective m-plane; deform the equations to (1-u)f_i+u X_i^2, i=1,...,m, over E[[u]]. The fiber at u=1 is zero-dimensional, so the generic projective intersection is zero-dimensional by upper semicontinuity and the projective dimension theorem; its length is 2^m by the complete-intersection degree formula. This remains true over E((u)) by scalar extension from E(u). A closed point of the generic fiber has degree prime to three, since otherwise the total length would be divisible by three. Extend the u-adic valuation to its finite residue field extension of E((u)); the residue degree divides the extension degree (integral closure of the complete DVR is finite free, and its length modulo u is the ramification index times residue degree). The residue extension is purely inseparable over E, hence trivial. Normalize homogeneous coordinates by their minimum valuation and reduce; this gives a nonzero common zero at u=0 over E. If m=0 there is nothing to prove. The deformation is interpreted over E[u] for the fiber at 1, and over E[[u]] for specialization at 0. No perfection of E or passage of detector (1) to an algebraic closure is used.

## 4. The coisotropic Frobenius kernel

All perpendiculars here refer to H(x,y)=lambda(xy) on A_E. Its radical N is an ideal and contains Ann(A)_E. Reconstruct I,J as in Section 2 over E, using the stronger detector. Then N subset I subset J subset K_E and J^perp=I. It follows that
       P=K_E^perp subset J^perp=I subset K_E.                 (2)
P is an ideal by H-invariance and the fact that K_E is an ideal. Orthogonal dimensions give dim P=d-dim K+n=r+n. Because P subset K_E, the radical of H restricted to K_E is exactly P. Hence
       rho=dim K-dim P=d-2r-n.                              (3)

In fact P^2=0, a useful stronger structural property not needed for the rank estimate. The derivations partial_i=partial/partial t_i of L extend uniquely to the separable algebraic extension E. Since K is a ground-field subspace, partial_i preserves K_E. For u,v in P, differentiate H(u,v)=0:
       0=(uv)_i+H(partial_i u,v)+H(u,partial_i v).
Both H terms vanish by (2), and so every ground-basis coordinate (uv)_i is zero. This works even for E-dependent vectors, since differentiation preserves the fixed subspace K_E. Also PK_E subset N by multiplication invariance, since H(uv,a)=H(u,va)=0 for v in K_E. These are exact algebraic statements, not numerical generic-rank assumptions.

The quotient A_E/P has dimension r+rho, and K_E/P is a nondegenerate H-space with dimension rho (H is only being descended on K_E, not on all A_E).

## 5. Relative quadratic theorem and the two-stage improvement

Let U,D,S be as in Section 1. Choose a ground-field subspace W subset S of dimension dim U-a(U,D) whose cubes are independent modulo Ann_A(D). Such a W is obtained by taking roots over the perfect ground field of a basis of U modulo U intersect Ann_A(D); the same cube independence holds over E.

The image of x^2 modulo P, for x in S_E, lies in the subspace ((S_E)^2+P)/P. Its dimension equals s_U+g_U: projection to A_E/K_E has rank dim F(S^2)=dim U^2, by Frobenius multiplicativity, and the kernel dimension is g_U. Impose these s_U+g_U homogeneous quadratic coordinate equations on W_E to force x^2 in P.

Next, choose lifts v_j of a basis of (D_E S_E+K_E)/K_E. Its dimension is h(U,D)=dim F(D)U, again by multiplicativity and the fixed ground-field rank-nullity property. Impose h(U,D) additional homogeneous quadratic equations
       H(v_j,x^2)=0.
If they and x^2 in P hold, then H(D_E S_E,x^2)=0 because P is orthogonal to K_E. For every ground-field d_0 in D, H(d_0,x^3)=H(d_0 x,x^2)=0. Detector (1) gives d_0 x^3=0, so x^3 belongs to Ann_A(D)_E. The homogeneous zero lemma contradicts cube independence on W_E if dim W>s_U+g_U+h(U,D). This proves the relative bound.

For the stronger global theorem, choose W with dimension r-a and cubes independent modulo Ann(A). First impose s+g quadratic equations forcing x^2 in P. Next impose only t=dim(R F(R)) equations H(v_j,x^2)=0, with lifts of a basis of (A_E R_E+K_E)/K_E. Indeed the dimension of this last quotient is rank F(AR)=dim R F(R). Once these equations hold, H(w,x^3)=0 for every ground-field w in R; (1) implies x^3 annihilates R. It follows that F(ax)=a^3x^3=0 for every a in A_E, i.e. Ax subset K_E. But x^2 in P is orthogonal to K_E, so H(a,x^3)=H(ax,x^2)=0 for every a. Applying (1) again for the ground basis of A gives x^3 in Ann(A)_E. Thus a nonzero common zero on W_E is impossible. The homogeneous zero lemma proves r-a<=g+s+t. Substituting (3) gives the claimed inequality.

This two-stage argument is the decisive saving: it tests only products with the Frobenius image, of rank t, then bootstraps to all multipliers through the actual Frobenius-zero kernel. In particular, if F(R)=0 then R_E subset K_E and the second family of equations is unnecessary.

## 6. Full nonsquare-zero cases and the rank-one frontier

If F(R)=0 then R_E subset K_E, so rho>=rank H|R_E. Hence d=2r+n+rho>=3r whenever n+rank H|R_E>=r.

If s=1, write R^2=k z with z nonzero. Nilpotence forces Rz=0 (each multiplier acts nilpotently on the one-dimensional ideal R^2). Thus R^3=0 and F(R)=0. On R, H is lambda(z) times the scalar-valued symmetric multiplication form with radical Ann_R(R); lambda(z) is nonzero because z is a nonzero ground-field element. Therefore rank H|R=r-dim Ann_R(R). If Ann_R(R)=R^2, then n>=dim Ann(A)>=1 for nonzero nilpotent A, so d>=3r. More generally dim Ann_R(R)<=n suffices. This gives unrestricted rank in a nonsquare-zero image class, not merely a bounded-rank argument.

For arbitrary s=1 the improved inequality gives d>=3r-1+(n-a)+(rho-g). Both corrections are nonnegative integers. If d<3r, necessarily d=3r-1, n=a and rho=g. Since R intersect Ann(A) subset Ann(A) subset N, equality n=a gives N=Ann(A)_E=(R intersect Ann(A))_E, so Ann(A) subset R. Equality rho=g says K_E=(A_E^2 intersect K_E)+P. Equation (3) gives rho=r-n-1; the rank restriction on R now forces dim Ann_R(R)>=n+1. These necessary conditions isolate the sole remaining possible one-dimensional-square obstruction. They do not prove that the obstruction is realizable.

As a check that the full nonsquare-zero case is not confined to small ranks, for any m>=1 take the nonunital positive ideal in the quotient of k[x_1,...,x_m] by all mixed products x_i x_j for i!=j, all x_i^7, and all differences x_i^6-x_1^6. The surviving positive monomials x_i,...,x_i^5 and common sixth power form a basis, d=5m+1. The cube image has basis x_i^3 and common sixth power, r=m+1, R^2=R-annihilator=the sixth-power line. The inequality is exact at m=1 and holds for arbitrary m. This example only illustrates the scope; the theorem does not assume this presentation.

## 7. Eliminating the rank-one-square obstruction in further unbounded-rank classes

Continue with s=1, R^2=k z_0, and let Z=Ann_R(R), z=dim Z, m=r-z (rank of the scalar multiplication pairing on R). We prove the following new exact result:

**Theorem.** Eggert's inequality d>=3r holds whenever s=1 and at least one of the conditions
       m<=2,     z<=a+4
holds, with no bound on r. The proof also gives an exact structural exclusion when m=z-a-1 and a multiplication operator on the coisotropic quotient has nonzero scalar compression to the nondegenerate part of R.

Assume for contradiction that d<3r. Section 6 forces d=3r-1, n=a, N=Ann(A)_E contained in R_E, rho=g=r-a-1, and z>=a+1. Put k_0=z-a-1>=0; thus rho=m+k_0. The case m=0 is impossible since R^2 is nonzero. We may extend the original perfect field to its algebraic closure before choosing the generic functional, and then do the following structural arguments over an algebraic closure of E. This does not assert that detector (1) holds over that closure. All subsequent uses of H are algebraic; N=Ann(A)_E is a fixed ground-field subspace, and the scalar multiplication pairing on R has nonzero coefficient lambda(z_0).

Write V=K_E/P (and extend all spaces to the algebraic closure for this section), endowed with its nondegenerate symmetric form H. For b in A let M_b denote multiplication on V; this is well-defined because P and K are ideals. The operators commute, are self-adjoint, and the algebra they generate without a unit is nilpotent. The rank-m restriction H|R has the form lambda(z_0) times the scalar multiplication form. Choose a nondegenerate m-dimensional subspace U_0 of the image of R in V, and decompose V=U_0 orthogonal-direct-sum T, dim T=k_0. Write bars for classes in V.

For a ground-field subspace U of R containing Ann(A) with U^2=0, choose W_U within F^{-1}(U) with cubes forming a basis of U modulo Ann(A). The map
       beta(x,y)=overline(xy),  x,y in W_U
takes values in V since F(xy)=F(x)F(y)=0. Its square map has no nonzero zero, even over the algebraic closure used here. Indeed, x^2 in P implies x^3 in P, hence H(x^3,R)=0 because R subset K. Products x^3 R lie in the one-dimensional space R^2 and lambda(z_0) is nonzero, so x^3 annihilates R. Thus xA subset K and H(b,x^3)=H(bx,x^2)=0 for every b, giving x^3 in N=Ann(A), contrary to cube independence unless x=0. In particular use W_Z of dimension z-a=k_0+1, the roots of the radical modulo Ann(A). For this latter space xy belongs to K for *every* y in A, not just y in W_Z. We repeatedly use the identities, for x in W_Z and y in A,
       M_x overline(xy) = M_y overline(x^2),
       M_x overline(x^2) = overline(x^3) in bar Z,
       H(y^3,x^2)=H(overline(xy), M_y overline(xy)).          (7)
All follow immediately from commutative associativity; the pairings on the right involve elements of K so descend to V.

### 7.1 Equal-dimensional flat bilinear forms

We first prove a general auxiliary lemma. Over an algebraically closed field of characteristic three, let W and V have the same finite positive dimension h, let V have a nondegenerate symmetric form, and let beta:W x W -> V be a symmetric bilinear map satisfying
       H(beta(x,y),beta(z,w)) = H(beta(x,z),beta(y,w)).
Suppose beta(x,x)=0 implies x=0. Then there is a basis e_i of W such that beta(e_i,e_j)=0 for i!=j and beta(e_i,e_i) form an orthogonal basis of V with nonzero norms.

Proof: the homogeneous square map Q(x)=beta(x,x) is finite. Indeed its coordinate quadratics have common zero only at the origin, hence their homogeneous quotient ring has finite vector dimension; induction on degree using homogeneous representatives of that quotient makes the polynomial ring a finite module over the subalgebra generated by the quadratics. This subalgebra has full transcendence degree h, so the quadratics are algebraically independent. The finite map has generic degree 2^h: homogenize a generic fiber's h equations in projective h-space, where there are no points at infinity by the zero assumption, and apply the complete-intersection degree formula. Its function-field extension is separable since 2^h is prime to three. Consequently its Jacobian determinant is not the zero polynomial (the differentials of the coordinate quadratics are linearly independent in the function field). As dQ_x(y)=2 beta(x,y), there is x_0 with T_0=beta(x_0,-) an isomorphism.

Define u*v=T_0^{-1}beta(u,v) on W, with nondegenerate metric pulled back from V by T_0. This product is commutative and has unit x_0. Flatness gives self-adjoint multiplication: H_W(u*v,w)=H(beta(u,v),beta(x_0,w)) is symmetric in u,v,w. It then gives associativity, since
       H_W((u*v)*z,w)=H(beta(u,v),beta(z,w))
is symmetric in all four arguments. The unital algebra (W,*) has no nonzero square-zero element, hence no nonzero nilpotent element (take a last nonzero power of any nilpotent). Being finite-dimensional and reduced over an algebraically closed field, it is a product of copies of the ground field. Its primitive orthogonal idempotents give the asserted basis; orthogonality in V follows from the flatness identity applied to e_i,e_i,e_j,e_j. QED.

If m<=2, there is a codimension-one subspace U of R containing Z and with U^2=0: take the radical itself for rank one, or the radical plus an isotropic line of the nondegenerate binary form for rank two. Then dim W_U=r-1-a=rho=dim V. The beta on W_U satisfies flatness because both sides equal lambda(xyzw). It has no nonzero square-zero element by the preceding argument. Apply the lemma to obtain e_i and v_i=overline(e_i^2) with e_i e_j in P for i!=j. For every b in A,
       H(M_b v_i,v_j)=H(b e_i e_j,e_i e_j)=0  (i!=j),
because P is an ideal contained in K and P is orthogonal to K. Thus M_b is diagonal in the orthogonal basis v_i. Its nilpotence forces M_b=0. Consequently all of A acts trivially on V.

For x in W_Z, (7) now gives H(R,x^2)=0. If m=1, W_Z=W_U and its square products span V, a contradiction to H|R nonzero. If m=2, W_Z is a hyperplane of W_U. In the e_i basis, the span of beta(x,x) for x in that hyperplane has codimension at most one in V. To see this, a linear functional annihilating the span gives a diagonal quadratic sum c_i X_i^2 divisible by the hyperplane equation ell=sum ell_i X_i. Writing it ell times a linear form, the mixed coefficients show that when ell has support at least three, all coefficients of the second factor vanish (the ratios on the support must be pairwise negatives, and 2 is invertible). If ell has support one or two the allowable second-factor space has dimension at most one. This proves the codimension assertion. But H|R has rank two, so the image of R cannot be orthogonal to that span. Contradiction. This proves the first claimed class for all z.

### 7.2 Scalar compression and the equal-block exception

For any b in A and u,v in R we have
       H(M_b bar u,bar v)=lambda(b z_0)/lambda(z_0) * H(bar u,bar v).
In particular, on V=U_0 orthogonal-sum T, the U_0-to-U_0 block of M_b is alpha_b times the identity, where alpha_b=lambda(b z_0)/lambda(z_0). If m>k_0, any nonzero alpha_b would give a nonzero eigenvector of M_b in the kernel of its U_0-to-T block, contradicting nilpotence. Therefore alpha_b=0 for all b, which for constant b and z_0 implies b z_0=0 by generic independence. Thus z_0 belongs to Ann(A).

Suppose m=k_0 and some alpha_b is nonzero. The off-diagonal block B:U_0->T of M_b must be invertible by the same eigenvector argument. Self-adjointness writes M_b as [[alpha I,B*],[B,C]]. Since the upper-left block of M_b^2 is also scalar (it is M_{b^2}), B*B=delta I with delta nonzero. The upper-left block of M_b^3 is scalar as well, so B* C B is scalar and C is scalar, say gamma I. Identifying T with U_0 by B shows that M_b is copies of the two-by-two matrix [[alpha,delta],[1,gamma]]. Nilpotence forces gamma=-alpha, delta=-alpha^2, hence M_b^2=0 and rank M_b=m. This holds for every b with alpha_b nonzero. Since that condition is a nonempty Zariski-open set, M_b^2=0 identically in b. Polarization and commutation imply M_b M_c=0 for all b,c.

Fix such a b_0 and set L=im M_{b_0}=ker M_{b_0}, dimension m. Every M_b has image in L and kills L. Projection L->U_0 is invertible because M_{b_0} maps U_0 isomorphically to L with compression alpha_{b_0} I. Thus L intersect T=0; also L intersect U_0=0 by invertibility of B. Comparison of the compressions on U_0, and the fact that both operators kill L, gives M_b=(alpha_b/alpha_{b_0})M_{b_0}. For z' in Z, H(M_{b_0} bar z',U_0)=0 since z' R=0, so M_{b_0} bar z' lies in L intersect T=0. Hence bar z' is in L intersect T=0. In particular bar Z=0.

For x in W_Z, put v=overline(x^2). If alpha_x is nonzero, (7) gives M_x v=0 and hence v in L. If alpha_x=0, M_x=0; (7) then gives M_b v=0 for every b, again v in L. Thus beta(x,x) takes values in a space of dimension k_0, whereas W_Z has dimension k_0+1. The ordinary homogeneous zero theorem over the algebraic closure contradicts square-zero-freeness. This excludes the equal-block nonzero-scalar exception for arbitrary m=k_0.

### 7.3 A common isotropic-line obstruction

It remains, for the asserted z<=a+4 range, to consider k_0<=3, m>=k_0 and alpha_b=0 for every b: the cases m<k_0 have m<=2 and were already handled, while the preceding compression argument handles nonzero alpha. We have z_0 in Ann(A). The space
       L_0 = span(bar Z, M_b bar R for all b in A)
is contained in T and totally isotropic. Indeed H(Z,R)=0 and H(M_b bar u,M_c bar v)=lambda(bc uv)=0 for u,v in R; mixed pairings vanish for the same reason. It is A-invariant, since A sends bar Z into A bar R and A bar R into itself.

If k_0<=1, L_0=0, so A kills U_0 and preserves T; by nilpotence it acts trivially on T too. More generally, if all actions on V are zero, (7) sends beta(x,x), x in W_Z, into T, dimension k_0<dim W_Z, contradiction.

Assume k_0=2 or 3 and some action is nonzero. If L_0 is nonzero it is an isotropic line L in T, killed by A. The action on L^perp/L kills the nondegenerate image of U_0 and preserves its orthogonal complement of dimension k_0-2<=1, hence is zero. If L_0=0, A kills U_0 and acts nilpotently and self-adjointly on T. Choose the last nonzero iterated image A^j T for j>=1. Moving the j multipliers across the pairing proves it totally isotropic, so it is an isotropic line L in T. A kills L and acts trivially on L^perp/L by the same dimension argument. In either case bar Z subset L.

We now give the algebraic argument for this common-line situation. Choose a Witt decomposition V=L+V_0+L', with L=k e, L'=k f isotropic, H(e,f)=1, and V_0 nondegenerate orthogonal to e,f. Since M_b is self-adjoint, kills e, and induces zero on L^perp/L, it has the form
       M_b e=0,    M_b u=H(b_b,u)e (u in V_0),
       M_b f=b_b+c_b e,
where b_b in V_0 and c_b are linear in b. For x in W_Z, y in A, write v_{x,y}=overline(xy), and m_x(y)=H(v_{x,y},e), a bilinear scalar form in x,y. Decompose v_{x,y}=v_0+l e+m_x(y) f. Equation (7) gives the polynomial identity
       Phi_x(y):=H(y^3,x^2)
          =2 m_x(y) H(b_y,v_0)+c_y m_x(y)^2.                (8)
The left side is a quasilinear cubic in y (a cube of a linear form over the algebraic closure). The right side is divisible by the linear form m_x(y). Thus whenever Phi_x is nonzero its coefficient vector in the basis y_i^3 of cubic coordinate monomials is proportional to the vector (m_x(y_i)^3)_i.

The following elementary degree argument is useful: the coefficient functions Phi_i(x) are quadratic in x, whereas m_i(x)=m_x(y_i) are linear. For all i,j,
       Phi_i(x) m_j(x)^3 = Phi_j(x) m_i(x)^3.
If two m_i,m_j are independent, unique factorization forces m_i^3 to divide Phi_i and m_j^3 to divide Phi_j, so both quadratic coefficients vanish. All the other coefficients then vanish as well. If the span of the m_i has dimension one, write m_i=c_i ell(x) with constants c_i; the identities show that the coefficient vectors Phi(x) span at most a line. If all m_i vanish then Phi=0. Thus either Phi is identically zero, or the linear map x->m_x has rank one and the coefficient vectors of Phi span at most a line.

If b_y is nonzero for some y, we claim H(overline(x^2),e)=m_x(x)=0 for all x in W_Z. Indeed the V_0 component of M_x overline(x^2)=bar(x^3) in bar Z subset L is m_x(x) b_x=0. If b_x is not identically zero on W_Z, this polynomial identity forces m_x(x) identically zero. If b_x is identically zero there, the V_0 component of M_x v_{x,y}=M_y overline(x^2) gives 0=m_x(x)b_y, proving the same claim. Consequently beta(x,x) lies in e^perp. The pairing map v->(H(y_i^3,v))_i has kernel bar R^perp contained in T; its restriction to e^perp has kernel of dimension at most k_0-1. By (8) and the degree argument its image on the span of beta(W_Z,W_Z) has dimension at most one (squares span the products by polarization). Therefore that product span has dimension at most k_0, again contradicting dim W_Z=k_0+1 and square-zero-freeness.

If all b_y vanish, (8) still gives the same degree conclusion. If Phi=0 identically, the product span lies in T, giving the contradiction immediately. Otherwise x->m_x has rank one. On its kernel W_0 of dimension k_0, (8) gives Phi_x=0 and H(overline(x^2),e)=0. Thus the square map of W_0 takes values in bar R^perp intersect e^perp, dimension at most k_0-1, contradiction. This completes the proof when k_0<=3, equivalently z<=a+4.

The two exact regimes cover arbitrary ranks in both directions: the scalar multiplication pairing on R may have arbitrarily small rank relative to a large radical (m<=2), or arbitrarily high rank with small excess radical (z<=a+4). A hypothetical counterexample with s=1 must now have m>=3 and z>=a+5, besides all equality conditions in Section 6. The cases k_0>=4 and m>=3 remain open, except that the equal-block nonzero-scalar case is excluded as above. No finite scans or unproved geometric classification are used.

## 8. Scope and next obligation

Original problem: Eggert's inequality d>=p r for finite-dimensional commutative nilpotent algebras over perfect fields. See Bergman, *Thoughts on Eggert's Conjecture*, Contemporary Mathematics 609 (2014), 1-17, DOI 10.1090/conm/609/12101; McLean's graded results and established small-image cases are separately acknowledged. Targeted external searches on generic bilinear forms and characteristic-three Frobenius kernels found those classical results, not a matching ungraded coisotropic-kernel improvement; this is not exhaustive novelty clearance. The new results need independent review, especially the prime-to-three zero lemma, use of detector on v x^3, and two-stage rank bootstrap. No Lean formalization is claimed. No verified original-solution count changes.

Next: eliminate the remaining rank-one-square obstruction with m>=3 and z>=a+5 (d=3r-1, N=Ann(A) subset R, rho=g). The common isotropic-line argument handles low-dimensional orthogonal complements; investigate larger common isotropic subspaces and nilpotent module structure. General s>1 and unrestricted Eggert remain open.
