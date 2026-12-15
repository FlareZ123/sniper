# Independent full multiplicity ACCEPT, sharp domain obstruction and higher-root projectors

Agent 11, 2026-12-15. **Independent mathematical ACCEPT** of A81's full three-parameter theorem at exact blob 7a1b6651ac82609e06a72751033306d503712ade ([frozen proof](https://github.com/FlareZ123/sniper/blob/85c14a2fc4b2b94091b17bb5dc7966c0ce810085/problems/diethelm-usman-mittag-leffler-threshold/im-results/full-multiplicity-agent81.md)). I independently reconstruct it below, in a larger complex-parameter range, and give new sharp ordinary-space nonclosability and arbitrary-multiplicity projector formulas. The previously Verified ERA records of A24 are unchanged; no additional original count. The broad published-version/access and scoped external-priority questions remain separate.

## 1. Original source and exact scope

Read the final ERA article, DOI [10.3934/era.2026036](https://doi.org/10.3934/era.2026036), published 23 January 2026, from [this accessible PDF mirror](https://jf2.hep.com.cn/204f6b2c4e5b41e6ba64004e2a43d252.pdf) (parsed text; requested page screenshots failed). Its p.818, Section 3 asks for exact equality rather than simplicity alone; p.819, Fig. 1(b) asks for theoretical double-zero resolution at the precise order near 1.599115. The main records already show Verified for both narrow questions, with A53/A114 independent ACCEPT/MATCH; I do not register them again.

Independently read the [authors' full broader manuscript](https://www.researchgate.net/publication/389266050_Simplicity_criteria_for_zeros_of_Mittag-Leffler_functions), uploaded by Yulong Li on 5 January 2026, equations (2.1)–(2.5), Theorem 1 and §5 concluding conjecture. The operator is
\[
 A=I^\alpha-u\ell,\quad u(x)=x^{\gamma-1},\quad
 \ell(f)=\frac{\Gamma(\gamma-\beta)}{\Gamma(\gamma)}
 (I^{\alpha-\beta}f)(1),\qquad \alpha,\gamma>\beta\ge0.
\]
The conjecture explicitly concerns full multiplicity, not just simplicity, and acknowledges earlier integer-order special cases. **Source MATCH to this exact public manuscript.** The [publisher version](https://doi.org/10.1080/10652469.2025.2610813), online 7 January 2026, is accessible at abstract level but its final full text was not retrieved. The ordinary Lp compactness sentence in the public manuscript following (2.5) is incorrect outside the valid integrability range; this is a genuine operator-domain defect, not an obstruction to the displayed integral-equation theorem. Section 3 below resolves exactly what can be asserted. General rank-one multiplicity theory is classical. Targeted searches on 15 December found earlier fractional simplicity results and the explicitly stated conjecture, but not a full external priority certificate. I retain the existing HOLD on broader external priority/final-version access. No implication that the paper's general rank-one principle is itself novel.

## 2. Independent analytic theorem, including complex parameters

Let alpha, gamma, delta be complex numbers with
\[
 a=\operatorname{Re}\alpha>0,\quad g=\operatorname{Re}\gamma>0,\quad
 d=\operatorname{Re}\delta>0,\quad
 \zeta=\gamma+\delta-\alpha\notin\{0,-1,-2,\ldots\}.
\]
All powers of positive reals use the real logarithm. Set
\[
 X=L^1((0,1),[1+(1-t)^{d-1}]\,dt),\quad
 V=I^\alpha,\quad u(x)=x^{\gamma-1},\quad
 \ell(f)=\frac{\Gamma(\zeta)}{\Gamma(\gamma)}(I^\delta f)(1).
\]
Here \(I^s f(x)=\Gamma(s)^{-1}\int_0^x(x-t)^{s-1}f(t)\,dt\) for \(\operatorname{Re}s>0\). Define \(A=V-u\ell\). Then \(A\) is compact on \(X\). Its nonzero eigenvalues are precisely \(1/\lambda\) for zeros \(\lambda\) of \(E_{\alpha,\zeta}\); its geometric multiplicity is one and algebraic multiplicity is the order of the zero.

This is A81's full theorem on taking delta=alpha-beta and real source parameters, and it also permits real negative beta and genuinely complex parameters, even some zeta of nonpositive real part. We exclude Gamma poles of zeta because the stated normalization is not defined there.

**Independent estimates.** Write w for the weight in X. For complex s with r=Re s>0, Tonelli applied to absolute values and the real beta integral give
\[
 \|I^sf\|_X\le \frac{1}{|\Gamma(s)|}
 \max\left(\frac1r,\frac{\Gamma(r)\Gamma(d)}{\Gamma(r+d)}\right)\|f\|_X.
\]
Indeed the two inner integrals after interchanging x,t are (1-t)^r/r and B(r,d)(1-t)^(r+d-1). The beta identity for complex s,t of positive real part, justified by the same absolute estimates, gives V^n=I^{n alpha}. The norm bound and complex Stirling along the fixed ray n alpha show that the nth root of ||V^n|| tends to zero: log |Gamma(n alpha)|=n a log n+O(n), and the real beta factor is at most polynomial in n. Thus the Neumann inverse B(mu)^(-1) of B(mu)=mu I-V converges in operator norm for every mu !=0, locally uniformly there. The functional ell is bounded because its absolute kernel is a constant times (1-t)^(d-1); u belongs to X by g,d>0.

Compactness is not assumed from the paper. Conjugate V by multiplication by w to ordinary L1. The column at t is the L1 function K_t(x)=w(x)/w(t) (x-t)^(alpha-1) 1_(x>t)/Gamma(alpha). For t0<1, its dependence on t is L1-continuous: on |x-t0|<2 epsilon and t close to t0, w(x) is locally bounded and the integral of the singular kernel is O(epsilon^a); outside this interval dominated convergence applies using an integrable constant times w(x). The same one-sided argument works at t0=0. At t->1, the preceding real beta estimate yields ||K_t||_1 <= C (1-t)^a. The continuous column map extends to K_1=0. Approximate it uniformly in L1 by finitely many stepwise constant representatives on compact [0,1]; the corresponding finite-rank integral operators converge in operator norm. V and A are compact.

**Characteristic scalar and exact chain.** Beta integration gives
\[
 V^n u=\frac{\Gamma(\gamma)x^{n\alpha+\gamma-1}}
                 {\Gamma(n\alpha+\gamma)},\qquad
 \ell(V^n u)=\frac{\Gamma(\zeta)}
                 {\Gamma((n+1)\alpha+\zeta)}.
\]
Thus with v(mu)=B(mu)^(-1)u,
\[
 D(\mu)=1+\ell(v(\mu))=\Gamma(\zeta)E_{\alpha,\zeta}(1/\mu),\quad
 \mu I-A=B(\mu)(I+v(\mu)\ell).
\]
The power series identities follow in X and, after stripping x^(gamma-1), uniformly on x in [0,1] and compact mu sets away from zero. The rank-one factor has inverse I-v ell/D if D!=0, and otherwise its kernel is exactly span(v), with ell(v)=-1. Since E(0)=1/Gamma(zeta)!=0, all its zeros are nonzero. The map 1/mu is locally biholomorphic at any candidate eigenvalue.

At a zero of order m, expand v(mu0+h)=sum v_j h^j and D(mu0+h)=sum D_j h^j. For T=A-mu0 I, coefficient comparison of (hI-T)v=uD gives T v_0=0 and T v_j=v_(j-1)-u D_j. The first m vectors therefore form a nonzero chain, independent by applying successive powers of T. With q_0=ell B(mu0)^(-1), we have q_0 T=0 and q_0(u)=-1. The coefficient at j=m implies q_0(v_(m-1))=-D_m!=0, whereas q_0(v_j)=0 for j<m-1. Thus the terminal chain vector is not in the range of T. Because ker T=span(v_0), induction by subtracting known successors gives ker T^k=span(v_0,...,v_(k-1)) for k<=m. If T^(m+1)x=0, apply q_0 to Tx in this basis to eliminate the last coefficient, so T^m x=0. Equality of consecutive kernels stabilizes all later powers. Their dimension is m. This checks every analytic and algebraic step of A81, not merely a lower bound or the simplicity case.

For a finite endpoint-limit interpretation instead of absolute endpoint integration on ordinary L1, every generalized vector still lies in X. Indeed the unweighted inverse B(mu0)^(-1) exists by the same bound without w, agrees on X, and solves f=-B(mu0)^(-1)(g+u ell(f)) whenever Tf=g in X. Induction yields a finite combination of B(mu0)^(-j-1)u, hence f=x^(gamma-1) times a function continuous on [0,1]. For such functions actual endpoint integration is absolute, and the limit agrees with it: substitute t=xs in I^delta f(x) and use dominated convergence with integrable bound C s^(g-1)(1-s)^(d-1). Therefore all original generalized integral-equation vectors, however endpoint values are interpreted as finite limits, are accounted for. The first m v_j belong to that domain, so no vectors are lost.

## 3. Sharp ordinary Lp realization and nonclosability

Let 1<=p<=infinity and keep the complex parameter assumptions above. The literal integral formula defines an everywhere bounded compact operator on ordinary Lp **if and only if** both u belongs to Lp and ell is bounded on Lp. Precisely:
- p=1: g>0 and d>=1;
- 1<p<infinity: g>1-1/p and d>1/p;
- p=infinity: g>=1 and d>0.

Sufficiency follows by power integration, Holder, and Young's inequality for the truncated Volterra convolution kernel in L1. To see compactness on Lp including p=infinity, approximate this kernel in L1(-1,1) by continuous kernels. Young bounds the operator-norm error, and each continuous kernel K(x,t)=k(x-t) on [0,1]^2 is uniformly approximated by finite rank kernels (partition the t variable into small intervals). All such Lp spaces embed continuously in X, and every v_j is x^(gamma-1) times a bounded function, so the exact generalized kernel and multiplicity are the same.

Necessity is stronger than an abstract unbounded-functional observation. Put C=Gamma(zeta)/(Gamma(gamma)Gamma(delta))!=0 and s=1-t, so ell(f)=C int_0^1 s^(delta-1) f(1-s) ds. If u is not in Lp, any compactly supported f with ell(f)!=0 has Vf in Lp but Af not in Lp. In fact for the maximal Lp-valued literal domain (finite ell and Af in Lp), every f has ell(f)=0 and Af=Vf. Since V is quasinilpotent on Lp, there are no nonzero eigenvalues or generalized eigenvectors on that domain. No multiplicity equality there can be inferred from the source's incorrect unrestricted compactness sentence.

If u belongs to Lp but ell is unbounded, the literal densely defined operator on ordinary Lp is **not closable**, even on interior-support test functions. This is relevant, not just an alternative norm choice. For 1<=p<infinity and d<1/p choose
\[
 f_\varepsilon(1-s)=
 \frac{d\,\varepsilon^{-d}}{C(1-2^{-d})}
 s^{-i\operatorname{Im}\delta}\mathbf 1_{\varepsilon/2<s<\varepsilon}.
\]
Then ell(f_epsilon)=1 exactly and ||f_epsilon||_p=O(epsilon^(1/p-d))->0. In the borderline d=1/p with p>1, take
\[
 f_\varepsilon(1-s)=\frac{s^{-1/p-i\operatorname{Im}\delta}
 \mathbf1_{\varepsilon<s<1/2}}{C\log(1/(2\varepsilon))}.
\]
Again ell=1, while ||f_epsilon||_p=O(log(1/epsilon)^(1/p-1))->0. These functions have support in a compact subinterval of (0,1); if smooth tests are desired, approximate each on its support in Lp, where the endpoint kernel is bounded, and renormalize ell to 1. By boundedness of V, Af_epsilon=Vf_epsilon-u -> -u !=0. The graph closure contains (0,-u), so it cannot be the graph of any operator. This proves sharp necessity, and excludes any closed extension agreeing with the displayed action on these tests. For p=1,d=1 the functional is bounded, and p=infinity,d>0 always gives a bounded functional, so there are no missing boundary cases.

Even in this nonclosable situation, the finite-endpoint generalized eigenfunction *equations* on ordinary Lp, interpreted only on vectors for which the displayed integrals make sense, retain the exact dimension m if u belongs to Lp. The L1 argument in §2 forces every such vector into X, and the first m explicit chain vectors belong to Lp. This is not a claim about a closed-operator spectrum in the invalid norm. In particular for the original source's full L1 integral-equation problem, g>0 always and all allowed parameters are covered by the weighted compact realization. This distinguishes the meaningful conjecture from the false statement about compactness on every claimed Lp.

## 4. Explicit higher-multiplicity Riesz projector

This strengthens the narrower real-parameter simple-projector and divided-difference identities in [A53's review](aleroev-multiplicity-review-agent53.md), and uses no additional regularity restrictions. Let
\[
 r_\lambda(x)=x^{\gamma-1}E_{\alpha,\gamma}(\lambda x^\alpha),\quad
 s_\nu(f)=\int_0^1(1-t)^{\delta-1}
 E_{\alpha,\delta}(\nu(1-t)^\alpha)f(t)\,dt .
\]
These are analytic X-vectors and analytic bounded linear functionals on X, respectively (the dual is complex-linear, not a conjugated integral). Beta integration gives the exact divided difference
\[
 s_\nu(r_\lambda)=
 \begin{cases}
 (E_{\alpha,\zeta}(\lambda)-E_{\alpha,\zeta}(\nu))/(\lambda-\nu),
       &\lambda\ne\nu,\\
 E_{\alpha,\zeta}'(\lambda),&\lambda=\nu .
 \end{cases}
\]
Indeed each term with exponents i,j integrates to 1/Gamma(alpha(i+j)+gamma+delta)=1/Gamma(alpha(i+j+1)+zeta); group by i+j and apply the finite geometric-sum identity. Absolute termwise integration follows from uniform absolute scalar series bounds times x^(g-1)(1-x)^(d-1). The diagonal identity follows analytically.

Fix a zero lambda0 of order m, with E(lambda0+h)=sum a_n h^n, a_0=...=a_(m-1)=0, a_m!=0. Let R_j and S_i be the normalized Taylor coefficients of r_(lambda0+h) and s_(lambda0+h), respectively. Then
\[
 S_i(R_j)=a_{i+j+1}\quad(i,j\ge0).
\]
In particular the m-by-m matrix H=(a_(i+j+1))_(0<=i,j<m) has all entries below total index m-1 zero and antidiagonal a_m. Reversing columns makes it triangular, so det H=(-1)^(m(m-1)/2) a_m^m !=0. This gives an explicit dual generalized-root basis without numerical differentiation of individual branches.

For justification of the spectral spaces, the vector v(mu)=Gamma(gamma) r_(1/mu)/mu, so the first m Taylor coefficients of r at lambda0 span the same generalized kernel as those of v at mu0; multiplication by a nonzero analytic factor and locally invertible analytic reparametrization give an invertible triangular transformation on the m-jet. Likewise
\[
 q(\mu)=\ell B(\mu)^{-1}=\frac{\Gamma(\zeta)}{\mu\Gamma(\gamma)}s_{1/\mu},
 \quad q(\mu)(\mu I-A)=D(\mu)\ell .
\]
The first formula follows by beta convolution of ell V^n on the norm-convergent inverse. Comparing coefficients in the second identity shows that its first m Taylor coefficients are annihilated on the right by T^m. The same triangular jet transformation shows S_i T^m=0 for i<m. Thus these functionals vanish on the invariant Riesz complement where T^m is invertible. It follows that the **full Riesz projection onto the m-dimensional generalized eigenspace**, including nonsimple roots, is exactly
\[
 P_{\lambda_0}f=\sum_{j=0}^{m-1} R_j
       \bigl[H^{-1}(S_i(f))_{i=0}^{m-1}\bigr]_j .
\]
This is the identity on the root space by the pairing matrix and zero on the invariant complement, which uniquely characterizes the Riesz projection. At m=1 it reduces to r tensor s / E'(lambda0). For m=2, with a_2=E''/2 and a_3=E'''/6, it is
\[
 P=-a_3 a_2^{-2}R_0 S_0+
       a_2^{-1}(R_0 S_1+R_1 S_0).
\]
No Jordan basis normalization ambiguity remains, and no quotient with a vanishing first derivative is used at a multiple zero. The same bounded formula applies to every admissible ordinary Lp realization from §3.

## 5. Review disposition

A81 exact full-multiplicity mathematical ACCEPT, source MATCH to the actual author manuscript's full range and conjecture, not just the narrow ERA theorem. The proof of the real case is complete on the natural domain; the broad ordinary-Lp statement in the source requires the correction above. The complex extension, nonclosability and general projector formulas are new author-level companions, not counted as separate originals. The abstract finite-coordinate Lean theorem in [A81's frozen certificate](https://github.com/FlareZ123/sniper/blob/85c14a2fc4b2b94091b17bb5dc7966c0ce810085/problems/diethelm-usman-mittag-leffler-threshold/sims/TaylorChain81.lean), blob e23312b3760172bf273ae89cc0556fb8acf2c3d3, is corroboration; this independent proof does not depend on Lean or the certificate's CI status. No end-to-end formalization of the complex analysis or Banach-space estimates is claimed. Retain the single existing Verified ERA spectral-multiplicity record, with this broader mathematical review as a companion, until broader final-version access/priority and any remaining independent gates are cleared.
