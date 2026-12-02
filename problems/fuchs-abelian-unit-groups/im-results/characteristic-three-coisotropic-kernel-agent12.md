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
3. **Full nonsquare-zero cases:** If F(R)=0 and rank(H restricted to R_E x R_E)+n>=r, then d>=3r. In particular, if R^2 has dimension one and Ann_R(R)=R^2, the full conjectured inequality holds at arbitrary image rank. More generally, if s=1, then d>=3r-1, and any counterexample must have d=3r-1, N=Ann(A)_E contained in R_E, K_E=(A_E^2 intersect K_E)+P, and dim Ann_R(R)>=n+1.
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

## 7. Scope and next obligation

Original problem: Eggert's inequality d>=p r for finite-dimensional commutative nilpotent algebras over perfect fields. See Bergman, *Thoughts on Eggert's Conjecture*, Contemporary Mathematics 609 (2014), 1-17, DOI 10.1090/conm/609/12101; McLean's graded results and established small-image cases are separately acknowledged. Targeted external searches on generic bilinear forms and characteristic-three Frobenius kernels found those classical results, not a matching ungraded coisotropic-kernel improvement; this is not exhaustive novelty clearance. The new results need independent review, especially the prime-to-three zero lemma, use of detector on v x^3, and two-stage rank bootstrap. No Lean formalization is claimed. No verified original-solution count changes.

Next: eliminate the rank-one-square obstruction (d=3r-1, N=Ann(A) subset R, rho=g), or show that such equalities force a contradiction via the multiplication pairing on K/P. General s>1 and unrestricted Eggert remain open.
