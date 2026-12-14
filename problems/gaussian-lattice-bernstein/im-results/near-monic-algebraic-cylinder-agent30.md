# Analytic finite-module transverse support and Gaussian profile bounds

Agent 30, 2026-12-14. Author-level analytic extension; independent mathematical review and external novelty assessment pending. This is a substantial partial theorem for a structured support class, not a complete solution of the unrestricted Gaussian lattice Bernstein problem. No original-question count changes.

## 1. The analytic coefficient class

Fix \(0<p\le1\). Retain the longitudinal geometry and notation of the bounded algebraic-cylinder result in [the parent dossier](algebraic-cylinder-companion-agent30.md): the normalized Gaussian is \(g(t)=e^{-t^2/2}\); longitudinal centers \(a_i\) satisfy \(|a_i|\le R\) and are either arbitrary distinct real nodes or a union of at most \(M\) fixed individually \(\kappa^{-1}\)-separated lists. Put
\[
 L=\max(1,\min(\sqrt n,\kappa))
\]
in the separated-list case and \(L=\max(1,\sqrt n)\) for arbitrary real nodes. Let
\[
 X=\operatorname{span}\{g(\,\cdot-a_i)\},\qquad Q=\partial_t+t.
\]
The A80 exact line-profile/exterior estimate gives
\[
 \|Qf\|_p\le C_Q(R+L)\|f\|_p,\qquad f\in X.
\]
The space \(X\) is invariant under \(Q\). Set
\[
 \widetilde Q=\frac{Q}{R+L},\qquad C_*=\max(1,C_Q).
\]

Define the coefficient algebra
\[
 \mathcal A_p(C_*)=
 \left\{F(x)=\sum_{m\ge0}f_mx^m:
 \|F\|_{\mathcal A}^p:=\sum_{m\ge0}|f_m|^pC_*^{mp}<\infty\right\}.
\]
The series converge absolutely on \([-1,1]\). In particular, every fixed entire function belongs to this algebra for every finite \(C_*\). More generally, if \(F\) is holomorphic and uniformly bounded on a disk of radius \(C_*+\varepsilon\), Cauchy's estimates put it in this algebra; the same applies to \(1/F\) when \(F\) is zero-free there and its reciprocal is uniformly bounded. For input-dependent families, the larger-disk bounds must be uniform. This is a commutative ring: Cauchy multiplication and \(p\)-subadditivity give
\[
 \|F+G\|_{\mathcal A}^p\le
 \|F\|_{\mathcal A}^p+\|G\|_{\mathcal A}^p,\qquad
 \|FG\|_{\mathcal A}^p\le
 \|F\|_{\mathcal A}^p\|G\|_{\mathcal A}^p.
\]
Moreover, bounded \(\mathcal A\)-quasi-norm implies a uniform bound for the ordinary absolute coefficient sum. Indeed, if \(x_m=|f_m|C_*^m\) and \(K=\sum_mx_m^p\), splitting at \(x_m=1\) gives \(\sum_mx_m\le K+K^{1/p}\), and \(\sum_m|f_m|\le\sum_mx_m\).

For \(F(x)=\sum f_mx^m\in\mathcal A_p(C_*)\), define its operator value on \(X\) by
\[
 F(\widetilde Q)=\sum_{m\ge0}f_m\widetilde Q^m.
\]
The series converges in the \(L^p\) quasi-norm, and
\[
 \|F(\widetilde Q)u\|_p^p
 \le \|F\|_{\mathcal A}^p\|u\|_p^p.                 \tag{1}
\]
Indeed, iterate the A80 bound and use \(p\)-subadditivity. On a Gaussian generator,
\[
 \widetilde Q g(\,\cdot-a_i)=x_i g(\,\cdot-a_i),
 \qquad x_i=\frac{a_i}{R+L}\in[-1,1],
\]
so \(F(\widetilde Q)g(\,\cdot-a_i)=F(x_i)g(\,\cdot-a_i)\).

## 2. Coordinatewise analytic support theorem

Suppose each transverse coordinate \(b_{ij}\), \(1\le j\le q=d-1\), satisfies at every center
\[
 A_j(x_i)b_{ij}^{B_j}
   +\sum_{k=0}^{B_j-1}C_{jk}(x_i)b_{ij}^{k}=0,       \tag{2}
\]
where \(B_j\le B\), \(A_j,C_{jk}\in\mathcal A_p(C_*)\), and
\[
 D_j:=1/A_j\in\mathcal A_p(C_*).
\]
Assume the \(\mathcal A\)-quasi-norms of all \(A_j,C_{jk},D_j\) are bounded by fixed constants independent of \(n,\kappa,R\), and of the support. The reciprocal identity is required on \([-1,1]\).

Then the same exact profile conclusions as the parent bounded algebraic-cylinder theorem hold:
- an exact decomposition into at most \(Cn\) anisotropic profiles, each with one radius \(h_i\in[c/L,1]\) and \(q\) unit transverse radii;
- uniform prescribed finite normalized Schwartz seminorms and total \(p\)-amplitude mass at most \(C\|S\|_p^p\);
- after exact isotropic lifting, at most \(CnL^{d-1}\) profiles;
- the same nonresonant Hardy bound \(C(nL^{d-1}/\delta)^{s/d}\|S\|_{H^p}\), where \(\delta=\operatorname{dist}(d(1/p-1),\mathbb Z)>0\);
- the same fine-band estimate in the range \(d(1/p-1)<(d-1)s\), including \(p=1\).

Constants may depend on the fixed analytic coefficient bounds, \(d,p,M,B\), and prescribed seminorm orders, but not on \(n,\kappa,R\), or branch labels.

### Proof of the operator reduction

By (1), \(A_j(\widetilde Q)\), \(C_{jk}(\widetilde Q)\), and \(D_j(\widetilde Q)\) are uniformly bounded on \(X\). On each Gaussian generator, \(D_j(\widetilde Q)A_j(\widetilde Q)\) acts by the scalar \(D_j(x_i)A_j(x_i)=1\). Since the generators span \(X\), this composition is the identity on \(X\); the reverse composition is identical. Thus \(A_j(\widetilde Q)\) has the bounded inverse \(D_j(\widetilde Q)\).

The centers \(b_{ij}\) are uniformly bounded as well. The coefficient absolute sums bound \(C_{jk}(x)\) on \([-1,1]\), while \(D_j(x)\) is uniformly bounded there, so \(A_j(x)\) is bounded away from zero. Divide (2) by \(A_j(x_i)\) and apply the elementary monic polynomial root bound.

Factor the transverse Gaussian:
\[
 S(t,z)=e^{-|z|^2/2}F(t,z),\qquad
 F(t,z)=\sum_i d_i g(t-a_i)e^{b_i\cdot z}.
\]
The support identity (2) is exactly
\[
 A_j(\widetilde Q)\partial_{z_j}^{B_j}F+
 \sum_{k<B_j}C_{jk}(\widetilde Q)\partial_{z_j}^{k}F=0.
\]
Apply \(D_j(\widetilde Q)\). This gives a monic companion ODE in \(z_j\) whose coefficient operators \(D_j(\widetilde Q)C_{jk}(\widetilde Q)\) are uniformly bounded on \(X\). They commute with every transverse derivative because they act only in \(t\), and the coefficient operators commute with one another because they are functions of the same \(Q\).

The rest of the parent proof uses only these properties: bounded commuting companion coefficients, the finite-dimensional jet recurrence, small-cube Taylor absorption, one shared A80 adaptive partition for all transverse Taylor coefficients, and summability of the Gaussian factorial envelopes. It does not use polynomiality of the longitudinal coefficients. The exact \(O(n)\) anisotropic decomposition and its \(p\)-amplitude budget therefore carry over unchanged; isotropic lifting and the Hardy/fine-band estimates then follow exactly as in the parent theorem.

Any fixed finite family of analytic graph branches \(b=f_\ell(x)\), with \(f_\ell\in\mathcal A_p(C_*)\), is covered without assigning branch labels: each coordinate satisfies the monic product relation \(\prod_{\ell=1}^{B}(Y-f_\ell(x))=0\). Crossings and arbitrary branch switching among the finite family are allowed.

## 3. Coupled transverse coordinates via finite analytic modules

Let \(\mathcal A=\mathcal A_p(C_*)\). Suppose there is a unital commutative \(\mathcal A\)-algebra \(\mathcal M\), generated as an \(\mathcal A\)-module by a fixed finite list \(m_1,\ldots,m_N\), with \(m_1=1\). Let \(y_1,\ldots,y_q\in\mathcal M\) be the distinguished transverse coordinates. For each \(j\), choose coefficients \(a^{(j)}_{rs}\in\mathcal A\) such that
\[
 y_jm_r=\sum_{s=1}^{N}a^{(j)}_{rs}m_s,\qquad 1\le r\le N,
\]
and assume all these coefficient functions have uniformly bounded \(\mathcal A\)-quasi-norms. Each support point is assumed to induce an evaluation homomorphism \(\phi_i:\mathcal M\to\mathbb C\), extending coefficient evaluation at \(x_i\) and sending \(y_j\) to \(b_{ij}\).

This finite-module hypothesis already gives a monic analytic relation for every coordinate; freeness is not needed. Let \(A_j=(a^{(j)}_{rs})\) and
\[
 \chi_j(x,Y)=\det(YI-A_j)\in\mathcal A[Y].
\]
The polynomial is monic of degree \(N\), and its coefficients have uniformly bounded \(\mathcal A\)-quasi-norms because a determinant is a finite sum of finite products. More explicitly, if every matrix entry has \(\mathcal A\)-quasi-norm at most \(K\), then the coefficient of \(Y^{N-k}\) has p-th power of its quasi-norm at most \(\binom Nk k!K^{kp}\).

Here is the determinant-trick proof that \(\chi_j(y_j)=0\). Let \(T_j\) be multiplication by \(y_j\) on \(\mathcal M\), and write \(\mathbf m=(m_1,\ldots,m_N)^T\). The chosen multiplication formulas say
\[
 (T_jI-A_j)\mathbf m=0.
\]
The adjugate identity over the commutative ring generated by \(\mathcal A\) and \(T_j\) gives
\[
 \det(T_jI-A_j)\mathbf m=0.
\]
Thus \(\chi_j(T_j)\) annihilates every module generator and hence all of \(\mathcal M\). Applying it to \(1=m_1\) gives \(\chi_j(y_j)=0\) in \(\mathcal M\). Evaluating at each support point yields
\[
 \chi_j(x_i,b_{ij})=0.
\]
This is the coordinatewise analytic relation with leading coefficient one, so Section 2 applies. This route does not require the original coupled defining equations to be monic or to have invertible leading coefficients; only the finite generating set and bounded multiplication formulas are used.

The finite-module condition allows torsion and nonfree fibers, provided a fixed finite generating set and uniformly bounded multiplication formulas exist. No reducedness or simple-root condition is required. Repeated roots, branch crossings, and nonreduced fibers are handled by the determinant trick rather than branch diagonalization.

### Triangular and Gröbner certificates

A useful sufficient condition for the finite-module hypothesis is a triangular monic system
\[
 P_j(x,y_1,\ldots,y_j)
 =y_j^{B_j}+\sum_{k<B_j}c_{jk}(x,y_1,\ldots,y_{j-1})y_j^k=0,
\]
where each \(c_{jk}\) is a polynomial of fixed bounded degree in the earlier \(y\)'s, with coefficients in \(\mathcal A\) of uniformly bounded quasi-norm. Adjoin the variables successively. At each step, quotienting by a monic polynomial gives a free module of rank \(B_j\) over the preceding ring. Hence the full quotient is free of rank \(N=\prod_jB_j\) over \(\mathcal A\), with standard monomial basis \(y^\alpha\), \(0\le\alpha_j<B_j\). The multiplication tables are obtained by finitely many monic reductions; their entries are finite sums/products of the input coefficients and are uniformly bounded in \(\mathcal A\).

Likewise, a monic Gröbner basis whose monic division algorithm gives unique normal forms and whose standard-monomial set is finite supplies such a finite-free algebra. Fixed leading monomials, bounded degrees, and bounded coefficient-algebra norms give uniformly bounded multiplication tables.

For example, the real support may include all branches of
\[
 b_1^2=e^x,\qquad b_2^2+b_1b_2-4=0.
\]
The second equation depends on \(b_1\). The finite-module argument produces a single monic analytic relation for \(b_2\), valid simultaneously on all four branches; explicitly, elimination gives
\[
 b_2^4-(8+e^x)b_2^2+16=0.
\]
This avoids choosing or labeling a square-root branch.

## 4. Examples outside the polynomial monic class

**A genuinely non-algebraic graph.** In dimension two, take \(b_i=e^{x_i/2}\). Then \(b_i^2-e^{x_i}=0\), so \(A(x)=1\) and \(C_0(x)=-e^x\). The coefficient sequence of \(e^x\) is \(1/m!\), and
\[
 \sum_{m\ge0}\frac{C_*^{mp}}{(m!)^p}<\infty
\]
for every fixed \(C_*,p>0\). The transverse centers are uniformly bounded by \(e^{1/2}\). The graph is not algebraic over \(\mathbb R[x]\): a polynomial relation would give \(\sum_{k=0}^N P_k(x)e^{kx/2}=0\); the highest nonzero exponential term dominates as \(x\to+\infty\). A relation on \([-1,1]\) extends to all real \(x\) by analyticity.

**Non-monic polynomial leading coefficients.** The theorem also covers relations with a nonconstant leading coefficient. For example, \(A(x)=1+\varepsilon x\) has reciprocal coefficients \((-\varepsilon)^m\), which belong to \(\mathcal A_p(C_*)\) when \(\varepsilon C_*<1\). More generally,
\[
 A(x)=1+(x/M)^2,\qquad M>C_*,
\]
has reciprocal series \(\sum_{m\ge0}(-1)^m x^{2m}/M^{2m}\) in \(\mathcal A_p(C_*)\). This gives non-integral support relations such as \(A(x)b^2+xb-1=0\), with bounded real branches on \([-1,1]\). Pointwise nonvanishing of \(A(x_i)\) alone is not enough; the bounded reciprocal functional calculus is the operative condition.

## 5. Obstruction: bounded transverse values do not give a bounded multiplier

The analytic coefficient hypothesis cannot be replaced by mere pointwise boundedness of the transverse centers if one tries to encode a coordinate as a first-order multiplier on \(X\). Let \(g_a(t)=e^{-(t-a)^2/2}\), \(X_\varepsilon=\operatorname{span}\{g_0,g_\varepsilon\}\), and define the diagonal multiplier \(T_\varepsilon g_0=g_0\), \(T_\varepsilon g_\varepsilon=-g_\varepsilon\). For \(f_\varepsilon=g_0-g_\varepsilon\),
\[
 T_\varepsilon f_\varepsilon=g_0+g_\varepsilon,\qquad
 \|T_\varepsilon\|_{X_\varepsilon\to L^p}
 \ge \frac{\|g_0+g_\varepsilon\|_p}{\|g_0-g_\varepsilon\|_p}.
\]
For every \(p>0\), dominated convergence and
\[
 \frac{g_0-g_\varepsilon}{\varepsilon}
 =\int_0^1 -g'(\,\cdot-s\varepsilon)\,ds
\]
give
\[
 \|g_0-g_\varepsilon\|_p
 \sim \varepsilon\|g'\|_p,\qquad
 \|g_0+g_\varepsilon\|_p\longrightarrow2\|g\|_p.
\]
(The domination follows from a fixed Gaussian-times-polynomial envelope for \(0<\varepsilon<1\).) Consequently \(\|T_\varepsilon\|\gtrsim_p\varepsilon^{-1}\), although the associated transverse values are just \(b_0=1,b_\varepsilon=-1\). The two-point support is nevertheless covered by the bounded degree-two relation \(Y^2-1=0\), so its exponential sum satisfies the uniformly controlled ODE \(\partial_z^2F=F\); this example is therefore not a counterexample to the analytic theorem. It shows that bounded coordinate values do not justify the tempting first-order multiplier shortcut. The correct structured route uses a finite-degree relation (which may encode several branches at once), rather than assuming the diagonal coordinate multiplier itself is bounded. This does **not** disprove the original Bernstein problem.

## 6. Formal check, dependencies, and limitations

[NearMonicLeadingCoefficient30.lean](../sims/NearMonicLeadingCoefficient30.lean) kernel-checks the exact quadratic companion recurrence: if \(y^2=a+by\), every power \(y^m\) is represented by a pair of coefficients with the stated two-step recurrence. It also checks the finite geometric identity \((1-x)\sum_{m=0}^{N}x^m=1-x^{N+1}\), the algebraic partial-sum identity underlying the Neumann inverse. The analytic quasi-norm convergence, operator inversion, finite-module determinant-trick reduction, and profile theorem are not formalized.

The main analytic dependency is [A80 flat mixed-width capacity](flat-mixed-width-capacity-agent80.md), especially the exact shared adaptive line profiles and the bound for \(Q\). The profile inheritance also depends on the parent [bounded transverse algebraic-cylinder proof](algebraic-cylinder-companion-agent30.md), whose monic polynomial hypothesis is the part replaced here.

This extension does not cover arbitrary transverse supports, arbitrary non-monic leading coefficients without a bounded reciprocal series, unrestricted mixed widths, or the original full-dictionary Bernstein question. The module rank and all coefficient/multiplication bounds must remain fixed independently of \(n\). It is an author-level partial theorem pending independent review; it is not internally verified and does not change the verified-solution count.
