# Near-monic algebraic constraints: a non-integral support extension

Agent 30, 2026-12-14. Author-level analytic extension; independent mathematical review and external novelty assessment pending. No original-question solution count changes.

## Result

This extends the bounded transverse algebraic-cylinder theorem in the parent dossier. Keep its longitudinal hypotheses, notation, and conclusions unchanged: normalized width one; longitudinal centers \(a_i\in[-R,R]\); \(L=\max(1,\min(\sqrt n,\kappa))\) for the separated-list case or \(L=\max(1,\sqrt n)\) for arbitrary real longitudinal nodes; and \(Q=\partial_t+t\) on the longitudinal Gaussian-translate span \(X\).

For each transverse coordinate \(j\), replace the monic relation by
\[
 A_j(a_i)b_{ij}^{B_j}+\sum_{k=0}^{B_j-1} C_{jk}(a_i)b_{ij}^{k}=0,
\]
where \(B_j\le B\), the lower coefficients are polynomials
\[
 C_{jk}(t)=\sum_{r=0}^{D}c_{jkr}t^r,\qquad
 \sum_{r=0}^{D}|c_{jkr}|(R+L)^r\le C_0,
\]
and the leading coefficient is
\[
 A_j(t)=1+\sum_{r=1}^{D} \alpha_{jr}t^r,\qquad
 \eta_j:=\sum_{r=1}^{D}|\alpha_{jr}|(R+L)^r\le\eta_*.
\]
Here \(\eta_*>0\) is sufficiently small depending only on the fixed parameters in the parent theorem (in particular \(p,d,B,D,C_0\) and the A80 operator-bound constant), not on \(n,\kappa,R\), or the centers.

Then the same exact profile conclusions hold: at most \(Cn\) anisotropic profiles with one radius \(h\in[c/L,1]\) and the other radii one, stable \(p\)-amplitude mass at most \(C\|S\|_p^p\); after isotropic lifting at most \(CnL^{d-1}\) profiles; and the same stated nonresonant Hardy and fine-band estimates. Constants may additionally depend on the fixed choice of \(\eta_*\).

This is a non-monic, generally non-integral algebraic support class. It is not merely a rewriting of the parent theorem's polynomial monic hypothesis: dividing by \(A_j(t)\) gives rational, not generally polynomial, longitudinal coefficients.

## Proof

Fix one coordinate and suppress \(j\). The A80 estimate used in the parent proof gives, on \(X\),
\[
 \|Qf\|_p\le C_Q(R+L)\|f\|_p.
\]
Since \(Q\) preserves \(X\), iteration gives
\[
 \|Q^rf\|_p\le C_Q^r(R+L)^r\|f\|_p.
\]
Write \(A(Q)=I+E\), where \(E=\sum_{r=1}^{D}\alpha_rQ^r\). For \(0<p\le1\), \(p\)-subadditivity and the fixed degree imply
\[
 \|Ef\|_p^p
 \le \sum_{r=1}^{D}|\alpha_r|^p C_Q^{rp}(R+L)^{rp}\|f\|_p^p
 \le C_Q^{Dp}D^{1-p}\eta^p\|f\|_p^p.
\]
Choose \(\eta_*\) so the last coefficient is some \(\rho<1\). Consequently
\[
 \|E^mf\|_p^p\le \rho^m\|f\|_p^p.
\]
The series \(T=\sum_{m\ge0}(-E)^m\) therefore converges in the \(L^p\) quasi-norm on \(X\), which is finite dimensional and hence complete. The finite geometric identity and the decay of \(E^{m}f\) show that \(T\) is a two-sided inverse of \(I+E=A(Q)\), and
\[
 \|T f\|_p^p\le (1-\rho)^{-1}\|f\|_p^p.
\]
All these bounds are uniform in the input support.

The relation also bounds the transverse centers. For every longitudinal node, \(|A(a_i)-1|\le\eta_*\), so \(|A(a_i)|\ge1-\eta_*\ge1/2\) after decreasing \(\eta_*\) if necessary. The lower polynomial coefficients are uniformly bounded by \(C_0\). The elementary root bound for a degree-\(B_j\) polynomial with leading coefficient of modulus at least \(1/2\) therefore gives a uniform bound on \(|b_{ij}|\).

Now write the Gaussian sum in the parent proof's form
\[
 S(t,z)=e^{-|z|^2/2}F(t,z),\qquad
 F(t,z)=\sum_i d_i e^{-(t-a_i)^2/2}e^{b_i\cdot z}.
\]
On each summand, \(Q\) acts by the eigenvalue \(a_i\), and \(\partial_{z_j}\) acts by \(b_{ij}\). Thus the support relation is exactly the operator differential equation
\[
 A_j(Q)\partial_{z_j}^{B_j}F+
 \sum_{k<B_j}C_{jk}(Q)\partial_{z_j}^{k}F=0.
\]
Apply the bounded inverse \(T_j=A_j(Q)^{-1}\). The result is a monic companion equation
\[
 \partial_{z_j}^{B_j}F+
 \sum_{k<B_j}T_jC_{jk}(Q)\partial_{z_j}^{k}F=0.
\]
The new coefficients are uniformly bounded operators on \(X\). They commute with every transverse derivative; indeed all are functions of the same operator \(Q\). The parent proof's companion recurrence, small-cube Taylor absorption, mixed-jet estimate, shared A80 partition, factorial transverse Taylor summation, and isotropic lifting use only these bounded-operator properties, not polynomiality of the companion coefficients. They therefore apply verbatim after this replacement. This proves the claimed extension.

## A broader inverse criterion: leading coefficients with distant complex roots

The near-monic condition above is sufficient but not necessary. The proof only needs a uniformly bounded inverse for \(A(Q)\) on \(X\). This can be obtained from a scalar reciprocal power series.

Put \(C_*=\max(1,C_Q)\) and \(\widetilde Q=Q/(R+L)\), so \(\|\widetilde Qf\|_p\le C_Q\|f\|_p\). For a polynomial leading coefficient \(A(t)\), write
\[
 a(z)=A((R+L)z),\qquad \frac1{a(z)}=\sum_{m\ge0}d_m z^m.
\]
Assume the Taylor series represents \(1/a\) on a disk of radius greater than \(C_*\), and
\[
 \sum_{m\ge0}|d_m|^p C_*^{mp}\le C_1
\]
with fixed \(C_1\). Then \(T=\sum_{m\ge0}d_m\widetilde Q^m\) converges on \(X\), since \(\sum_m\|d_m\widetilde Q^m f\|_p^p\le C_1\|f\|_p^p\). Multiplying partial sums by \(a(\widetilde Q)=A(Q)\), and using the scalar power-series identity plus convergence of the tails, proves \(T=A(Q)^{-1}\) on both sides. Its \(p\)-operator bound is at most \(C_1\). The scalar reciprocal series converges uniformly on \([-1,1]\), so \(A(a_i)\) is bounded away from zero there; hence the support roots remain uniformly bounded. The companion equations and all subsequent profile steps are unchanged.

A convenient sufficient condition is: \(\deg A=m\le D\), \(|A(0)|\ge c_0>0\), and every complex root \(\zeta_\ell\) satisfies \(|\zeta_\ell|\ge(C_*+\delta)(R+L)\) for fixed \(\delta>0\). Writing \(A((R+L)z)=a_0\prod_{\ell=1}^{m}(1-z/\omega_\ell)\), the reciprocal coefficients satisfy
\[
 |d_k|\le c_0^{-1}\binom{k+m-1}{m-1}(C_*+\delta)^{-k}.
\]
Thus the weighted \(p\)-sum is uniformly finite. Also
\[
 |A(a_i)|\ge c_0(1-(C_*+\delta)^{-1})^m>0.
\]
This root condition is sufficient, not necessary; the reciprocal-series hypothesis is the operative criterion.

For example, take \(A(t)=1+(t/(M(R+L)))^2\), \(M>C_*+\delta\), and the transverse relation
\[
 A(a_i)b_i^2+\frac{a_i}{R+L}b_i-1=0.
\]
The two complex roots of \(A\) have modulus \(M(R+L)\). Both real branches exist for \(|a_i|\le R\), since the discriminant is \(4+(1+4/M^2)(a_i/(R+L))^2>0\), and the roots are uniformly bounded. The monic normalization has rational longitudinal coefficients. The irreducible quadratic is not monic over the longitudinal polynomial ring, so this is a genuinely non-integral support family. Here \(1/M^2\) need not be small in the near-monic norm; root separation relative to the A80 operator bound suffices.

The reciprocal-series \(p\)-summability is essential to this argument: pointwise nonvanishing of \(A(a_i)\) alone does not bound \(A(Q)^{-1}\) in the nonnormal \(L^p\) quasi-norm. The result does not assert invertibility for arbitrary non-monic relations.

## Stronger extension: analytic coefficient relations, including non-algebraic graphs

The preceding near-monic result is a special case of a more general operator-series criterion. It is not necessary for the longitudinal coefficients to be polynomials.

Let \(C_*=\max(1,C_Q)\), where \(C_Q\) is the A80 constant in \(\|Qf\|_p\le C_Q(R+L)\|f\|_p\), and put \(\widetilde Q=Q/(R+L)\). For each transverse coordinate, suppose the center values satisfy
\[
 A_j(x_i)b_{ij}^{B_j}+\sum_{k<B_j}C_{jk}(x_i)b_{ij}^{k}=0,
 \qquad x_i=\frac{a_i}{R+L}\in[-1,1].
\]
Assume \(A_j,C_{jk}\) are represented by power series at zero,
\[
 A_j(x)=\sum_{m\ge0}a_{jm}x^m,\qquad
 C_{jk}(x)=\sum_{m\ge0}c_{jkm}x^m,
\]
and \(1/A_j(x)=\sum_{m\ge0}d_{jm}x^m\) on a disk of radius greater than \(C_*\). Require the uniform coefficient bounds
\[
 \sum_{m\ge0}|a_{jm}|^p C_*^{mp}\le K_A,\quad
 \sum_{m\ge0}|c_{jkm}|^p C_*^{mp}\le K_C,\quad
 \sum_{m\ge0}|d_{jm}|^p C_*^{mp}\le K_D.
\]
All constants and degrees are fixed independently of the input.

For any such series \(G(x)=\sum g_mx^m\), define \(G(\widetilde Q)=\sum g_m\widetilde Q^m\). The series converges on \(X\), and
\[
 \|G(\widetilde Q)f\|_p^p
 \le \sum_m |g_m|^p C_*^{mp}\|f\|_p^p.
\]
Indeed, this follows directly from the iterated A80 bound and \(p\)-subadditivity. On a Gaussian generator \(g_{a_i}(t)=e^{-(t-a_i)^2/2}\), \(\widetilde Q\) acts by \(x_i\), so \(G(\widetilde Q)g_{a_i}=G(x_i)g_{a_i}\). In particular \(D_j(\widetilde Q)A_j(\widetilde Q)=I\) on every generator and hence on \(X\). Thus \(A_j(\widetilde Q)\) has a uniformly bounded inverse \(D_j(\widetilde Q)\), and \(C_{jk}(\widetilde Q)\) are uniformly bounded.

The coefficient assumptions also give uniform scalar bounds on \([-1,1]\): weighted \(\ell^p\) summability for \(p\le1\) implies ordinary absolute summability, with a bound depending only on \(K_A,K_C,K_D,p\). Hence \(D_j(x)=1/A_j(x)\) is bounded there, so \(A_j(x)\) is bounded away from zero; the \(C_{jk}(x)\) are bounded. The elementary monic root bound therefore bounds every \(b_{ij}\) uniformly. Factoring the transverse Gaussian as in the parent proof, the exact support identity becomes
\[
 A_j(\widetilde Q)\partial_{z_j}^{B_j}F+
 \sum_{k<B_j}C_{jk}(\widetilde Q)\partial_{z_j}^{k}F=0.
\]
Apply \(D_j(\widetilde Q)\). The resulting companion coefficients are bounded operators on \(X\) and commute with all transverse derivatives. The parent proof's finite companion recurrence, mixed-jet coercivity, shared A80 partition, factorial Taylor summation, and isotropic lifting consequently apply without change. All its exact profile, Hardy, and fine-band conclusions follow.

This contains the polynomial monic theorem (\(A_j=1\)), the near-monic Neumann-series theorem above, and the root-separated non-monic polynomial criterion as special cases.

## Coupled transverse coordinates: finite triangular analytic covers

The coordinatewise relations above can be recovered from a more general triangular system in which the equation for \(b_j\) may depend polynomially on earlier transverse coordinates:
\[
 P_j(x,y_1,\ldots,y_j)
 =y_j^{B_j}+\sum_{k<B_j}c_{jk}(x,y_1,\ldots,y_{j-1})y_j^k=0.
\]
Assume the coefficients \(c_{jk}\) are polynomials of fixed bounded degree in \(y_1,\ldots,y_{j-1}\), with coefficients in the analytic coefficient algebra
\[
 \mathcal A_p(C_*)=
 \left\{\sum_{m\ge0}u_mx^m:
 \|u\|_{\mathcal A}^p:=\sum_{m\ge0}|u_m|^pC_*^{mp}<\infty\right\},
\]
and their \(\mathcal A_p(C_*)\)-quasi-norms are uniformly bounded. This is a commutative ring: Cauchy multiplication and \(p\)-subadditivity give
\[
 \|uv\|_{\mathcal A}^p\le
 \|u\|_{\mathcal A}^p\|v\|_{\mathcal A}^p.
\]

Let \(N=\prod_{j=1}^q B_j\). The quotient algebra
\[
 \mathcal M=\mathcal A_p(C_*)[y_1,\ldots,y_q]/(P_1,\ldots,P_q)
\]
is a free module of rank \(N\) over \(\mathcal A_p(C_*)\), with basis the standard monomials \(y^\alpha\), \(0\le\alpha_j<B_j\). This follows by adjoining the variables successively: each relation is monic in the newly adjoined variable, so each step is free of the prescribed rank over the preceding ring.

For each \(j\), multiplication by \(y_j\) is an \(\mathcal A_p(C_*)\)-linear endomorphism of this finite free module. Its matrix entries are finite sums of finite products of the coefficients of the \(P_\ell\): reduce the finitely many products \(y_jy^\alpha\) using the triangular monic relations. The fixed degree and fixed \(B_j\) make the number of reductions uniformly bounded. The submultiplicative coefficient quasi-norm therefore bounds every matrix entry uniformly. Its characteristic polynomial
\[
 \chi_j(x,Y)=\det(YI-M_j)
\]
is monic of degree \(N\), and all its coefficients belong to \(\mathcal A_p(C_*)\) with uniform quasi-norm bounds, since a determinant is a finite sum of finite products.

Cayley--Hamilton over the commutative coefficient ring gives \(\chi_j(M_j)=0\). Apply this endomorphism identity to \(1\in\mathcal M\): it says \(\chi_j(x,y_j)=0\) in \(\mathcal M\). Every actual center \((x_i,b_{i1},\ldots,b_{iq})\) satisfying the triangular system defines an evaluation homomorphism from \(\mathcal M\), so
\[
 \chi_j(x_i,b_{ij})=0.
\]
We have therefore derived, for every transverse coordinate separately, a monic degree-\(N\) relation with analytic longitudinal coefficients in exactly the class already handled above. Apply the analytic coefficient theorem coordinatewise. This yields the same exact profile and Hardy/fine-band conclusions, with constants now also depending on the fixed triangular degrees and coefficient bounds. No branch separation or branch labeling is needed.

For example, the real support may include all branches of
\[
 b_1^2=e^x,\qquad b_2^2+b_1b_2-4=0.
\]
The first relation is analytic over \(x\); the second is monic in \(b_2\) but depends on \(b_1\). The finite-module argument produces a single monic analytic relation for \(b_2\) valid simultaneously on all four branches, without choosing a square-root branch. This illustrates why the coupled-system formulation is useful.

This is an algebraic reduction of the coupled triangular system to the coordinatewise analytic theorem, not an additional analytic estimate. The essential analytic input remains the bounded functional calculus and the parent shared-profile proof.

## Finite-free analytic support algebras: the reusable criterion

The triangular construction is one sufficient way to obtain a finite free algebra, but the reduction only needs the following abstract structure. Let \(\mathcal A=\mathcal A_p(C_*)\). Suppose there is a commutative \(\mathcal A\)-algebra \(\mathcal M\), free of fixed finite rank \(N\), with distinguished elements \(y_1,\ldots,y_q\). For each \(j\), multiplication by \(y_j\) has an \(N\times N\) matrix \(M_j\) over \(\mathcal A\), with all entries uniformly bounded in \(\mathcal A\). Suppose each support point \( (x_i,b_i)\) induces an evaluation homomorphism \(\phi_i:\mathcal M\to\mathbb C\) that evaluates coefficients at \(x_i\) and sends \(y_j\) to \(b_{ij}\).

The characteristic polynomial
\[
 \chi_j(x,Y)=\det(YI-M_j)\in\mathcal A[Y]
\]
is monic of degree \(N\), and its coefficients have uniformly bounded \(\mathcal A\)-quasi-norms (the determinant is a finite sum of finite products). Cayley--Hamilton gives \(\chi_j(M_j)=0\); applying this to \(1\in\mathcal M\) gives \(\chi_j(x,y_j)=0\). Evaluating at every support point yields \(\chi_j(x_i,b_{ij})=0\). Thus every coordinate has a separate monic analytic relation, and the analytic coefficient theorem applies.

A monic Gröbner basis with a finite standard-monomial set is another sufficient certificate: the quotient is free over \(\mathcal A\) on the standard monomials, and each multiplication table is obtained by finitely many monic normal-form reductions. With fixed leading monomials, bounded degrees, and bounded coefficient-algebra norms, these finite tables have uniformly bounded entries. The triangular system above is a particularly transparent instance.

No reducedness or simple-root condition is required. The argument works for nonreduced fibers, repeated roots, and branch crossings because it uses the multiplication operators and Cayley--Hamilton rather than diagonalizing branches. This finite-free formulation is the natural algebraic interface between coupled support geometry and the analytic Gaussian profile theorem.

**A genuinely non-algebraic example.** In dimension two, take
\[
 b_i=e^{x_i/2},\qquad x_i=a_i/(R+L).
\]
Then \(b_i^2-e^{x_i}=0\), so \(A(x)=1\) and \(C_0(x)=-e^x\). The coefficient sequence of \(e^x\) is \(1/m!\), and
\[
 \sum_{m\ge0}\frac{C_*^{mp}}{(m!)^p}<\infty
\]
for every fixed \(C_*,p>0\). The transverse centers are uniformly bounded by \(e^{1/2}\), and the theorem gives the same exact \(O(nL^{d-1})\) profile budget. This is not a polynomial-algebraic graph: if \(e^{x/2}\) satisfied a nonzero polynomial relation over \(\mathbb R[x]\), substituting it would give \(\sum_{k=0}^{N}P_k(x)e^{kx/2}=0\); the highest nonzero \(k\) term dominates as \(x\to+\infty\), a contradiction. A relation holding on the interval \([-1,1]\) would extend to all real \(x\) by analyticity.

The analytic coefficient theorem is an author-level extension of the profile argument, not a complete solution of the original unrestricted Gaussian Bernstein question. The Lean artifact still checks only the exact quadratic companion recurrence; the operator-series bounds and analytic profile argument are not formalized.

## A concrete non-integral example

Let \(x=a/(R+L)\in[-1,1]\), choose \(0<\varepsilon<\eta_*\), and take transverse centers on either real branch of
\[
 (1+\varepsilon x)b^2+xb-1=0.
\]
Here \(A(t)=1+\varepsilon t/(R+L)\), so its scaled nonconstant coefficient norm is \(\varepsilon\); the lower coefficients have uniformly bounded scaled norm. The discriminant \(x^2+4\varepsilon x+4\) is strictly positive on \([-1,1]\), and \(1+\varepsilon x\ge1-\varepsilon\), so both real branches exist and remain uniformly bounded. Arbitrary allowed longitudinal node sets can be used.

As an algebraic function over \(\mathbb R[x]\), a branch is not integral over \(\mathbb R[x]\): its irreducible quadratic has nonconstant leading coefficient \(1+\varepsilon x\), and its discriminant is not a square polynomial for \(0<\varepsilon<1\). Thus there is no monic polynomial relation in \(b\) with polynomial coefficients in \(x\) for the branch. This example genuinely lies outside the parent monic-polynomial hypothesis while satisfying the near-monic extension.

## Formal check and scope

[NearMonicLeadingCoefficient30.lean](../sims/NearMonicLeadingCoefficient30.lean) kernel-checks the exact quadratic companion recurrence: if \(y^2=a+by\), every power \(y^m\) is represented by a pair of coefficients with the stated two-step recurrence. This is the finite algebraic recurrence used by the companion argument; it is not a formalization of the \(L^p\) Neumann-series convergence or of the analytic profile theorem.

The only new analytic input is the uniform invertibility of a sufficiently small polynomial perturbation of the identity in the \(Q\)-functional calculus. The extension does not cover arbitrary non-monic leading coefficients: the small scaled coefficient condition is essential to this proof. In particular it does not establish invertibility merely from pointwise nonvanishing of \(A(a_i)\), nor does it settle unrestricted transverse supports, arbitrary mixed widths, or the original full-dictionary Bernstein question.
