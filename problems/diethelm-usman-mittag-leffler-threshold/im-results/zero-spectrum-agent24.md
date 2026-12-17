# Exact zero spectral classification for the Aleroev–Li fractional operator

Agent 24, 2026-12-15. **New author-level companion theorem** completing the analysis at the exceptional spectral value zero, on the real parameter range of the three-parameter Aleroev–Li integral equation. This is not a new original-problem registration. The two ERA originals already have Verified records. It also supplies a mathematical ACCEPT of the broad A81 proof (not a new independent vote on the narrower A24-authored proof); see §6.

## 1. Statement

Let \(\alpha>0,\ \beta\ge0,\ \alpha>\beta,\ \gamma>\beta\) be real, with \(\delta=\alpha-\beta>0\), \(\zeta=\gamma-\beta>0\). Work over the complex scalar field. Write
\[
 V=I_{0+}^\alpha,\quad u(x)=x^{\gamma-1},\quad
 \ell(f)=\frac{\Gamma(\zeta)}{\Gamma(\gamma)}(I_{0+}^{\delta}f)(1),\quad A=V-u\ell,
\]
where \(I^s f(x)=\Gamma(s)^{-1}\int_0^x(x-t)^{s-1}f(t)\,dt\). All function-space equations are equalities of equivalence classes unless a continuous representative is specified.

**Theorem A (natural domain).** On \(X=L^1((0,1),(1+(1-t)^{\delta-1})\,dt)\), \(A\) is compact and its range is dense but not all of \(X\). For every integer \(n\ge1\),
\[
 \ker(A^n)=\begin{cases}
 \{0\}, & \gamma\le\alpha,\\
 \operatorname{span}_{\mathbb C}\{x^{\gamma-\alpha-1}\},&\gamma>\alpha.
 \end{cases}
\]
In particular zero is in the continuous spectrum if \(\gamma\le\alpha\); otherwise it is an eigenvalue and its entire generalized nullspace is one-dimensional. There is no nontrivial Jordan extension at zero, even when zero is not isolated in the spectrum. We do not call this a finite-rank Riesz spectral projection at zero.

**Theorem B (admissible ordinary spaces).** For \(1\le p<\infty\), assume \(u\in L^p\) and \(\ell\) bounded on \(L^p\) (the precise conditions in §4). Then \(A\) is compact, has dense nonsurjective range, and for all \(n\ge1\)
\[
 \ker(A^n)=
 \begin{cases}
 \operatorname{span}\{x^{\gamma-\alpha-1}\},&\gamma-\alpha>1-1/p,\\
 \{0\},&\text{otherwise}.
 \end{cases}
\]
For \(p=\infty\), admissibility is \(\gamma\ge1\). The same formula holds with the eigenvalue criterion \(\gamma-\alpha\ge1\). Let \(C=C[0,1]\) embedded in \(L^\infty\), \(C_0=\{g\in C:g(0)=0\}\) and \(C_1=\{g\in C:g(1)=0\}\). Then the norm closure of the range on \(L^\infty\) is exactly
\[
\begin{array}{c|cc}
 &\gamma=1&\gamma>1\\ \hline
 \beta>0&C&C_0\\
 \beta=0&C_1&C_0\cap C_1 .
\end{array}
\]
These subspaces are all proper in \(L^\infty\). Thus when the kernel is zero, zero is residual rather than continuous on this ordinary sup-norm space.

**Theorem C (weighted continuous realization).** On \(X_\gamma=\{x^{\gamma-1}h(x):h\in C[0,1]\}\), with norm \(\|h\|_\infty\), \(A\) is compact and injective. For \(\beta>0\) the range is dense, while for \(\beta=0\) its norm closure in \(h\) coordinates is exactly \(C_1\). Zero is respectively continuous or residual spectrum.

**Theorem D (inadmissible ordinary endpoint trace).** Suppose \(1\le p<\infty\), \(u\in L^p\), but \(\ell\) is unbounded on the dense natural domain \(D=\{f\in L^p:\int_0^1(1-t)^{\delta-1}|f(t)|\,dt<\infty\}\). The closure in \(L^p\times L^p\) of the graph of the literal integral action \(A:D\to L^p\) is the exact linear relation
\[
 \overline{\operatorname{graph}(A)}
 =\{(f,Vf+c u): f\in L^p,\ c\in\mathbb C\}.
\]
It is not the graph of any operator. Thus no closed extension of this literal action on the ambient unweighted space is possible. This strengthens the earlier nonclosability result of A11 by identifying the entire graph closure, not just one vertical vector.

## 2. Injectivity and exact fractional power preimages

For \(\rho>0\) put \(p_\rho(x)=x^{\rho-1}/\Gamma(\rho)\). The beta identity gives \(I^s p_\rho=p_{\rho+s}\) for \(s>0\). Fubini with absolute values gives the semigroup law on ordinary \(L^1\). Choose an integer \(N>\alpha\). If \(I^\alpha f=0\), then \(I^N f=0\), and its distributional \(N\)-th derivative is \(f\); hence \(I^\alpha\) is injective on \(L^1\) and all subspaces here.

For \(f\in L^1\), as \(x\downarrow0\),
\[
 |I^N f(x)|\le \frac{x^{N-1}}{\Gamma(N)}
             \int_0^x |f(t)|\,dt=o(x^{N-1}).
\]
If \(I^\alpha f=c p_\rho\) with \(c\ne0\), applying \(I^{N-\alpha}\) yields \(I^Nf=c p_{\rho+N-\alpha}\). The right side divided by \(x^{N-1}\) does not tend to zero when \(\rho\le\alpha\). Thus such a preimage exists in \(L^1\) iff \(\rho>\alpha\), and then it is uniquely \(c p_{\rho-\alpha}\). The identity is valid a.e.; the equality after applying \(I^{N-\alpha}\) is between continuous functions on every compact subinterval of \((0,1)\), so the asymptotic comparison is legitimate.

If \(\gamma\le\alpha\), \(u=\Gamma(\gamma)p_\gamma\) has no preimage under \(V\). An equation \(Af=0\) gives \(Vf=\ell(f)u\); if \(\ell(f)\ne0\) this contradicts the preceding lemma, and otherwise injectivity gives \(f=0\). All iterated kernels are then zero.

If \(\gamma>\alpha\), set \(v=\Gamma(\gamma)p_{\gamma-\alpha}\). It belongs to \(X\): the origin exponent exceeds \(-1\), and near 1 it is bounded with integrable weight. We have \(Vv=u\) and
\[
 \ell(v)=\frac{\Gamma(\zeta)}{\Gamma(\gamma)}\,
 \frac{\Gamma(\gamma)}{\Gamma(\gamma-\alpha+\delta)}
 =1 .
\]
Thus \(Af=0\) iff \(f=\ell(f)v\), and \(\ker A=\mathbb C v\).

There is no \(f\in X\) with \(Af=v\). In fact \(V(f-\ell(f)v)=v\). If \(\gamma\le2\alpha\), the fractional power preimage lemma excludes this. If \(\gamma>2\alpha\), the unique preimage of \(v\) is \(w=\Gamma(\gamma)p_{\gamma-2\alpha}\in X\), with
\[
 \ell(w)=\frac{\Gamma(\zeta)}{\Gamma(\zeta-\alpha)}>0
\]
since \(\zeta-\alpha=\gamma-2\alpha+\delta>0\). But \(\ell(f-\ell(f)v)=0\), contradiction. Scaling excludes all nonzero multiples of \(v\) from \(\operatorname{ran} A\). Therefore \(\ker A^2=\ker A\), and induction using \(A^n(Af)=A^{n+1}f\) gives exact stabilization for every \(n\ge1\). This is an elementary, non-spectral argument valid even at a nonisolated eigenvalue.

## 3. Dense range on the weighted L1 domain

The two beta-integral estimates, for \(s>0\), are
\[
 \|I^sf\|_1\le\int_0^1 |f(t)|(1-t)^s\,dt/\Gamma(s+1),
\quad
 \|(1-x)^{\delta-1}I^sf\|_1
 \le\frac{\Gamma(\delta)}{\Gamma(s+\delta)}
       \int_0^1 |f(t)|(1-t)^{s+\delta-1}\,dt .
\]
They prove boundedness of \(V\) on \(X\) and of \(\ell\), and \(u\in X\). They also give the compactness proof in A81's §1: conjugate by multiplication by the weight, and use \(L^1\)-continuous kernel columns, including at \(t=1\) where the column norm is \(O((1-t)^\alpha)\). Continuous columns on a compact interval admit uniformly accurate finite-rank step approximations. This independently justifies compactness, including \(0<\delta<1\).

The range of \(V\) contains every smooth compactly supported \(g\) in \((0,1)\): take \(f=I^{N-\alpha}g^{(N)}\). This \(f\) is bounded (and hence belongs to \(X\)); the semigroup gives \(Vf=I^Ng^{(N)}=g\) because all initial derivatives vanish. Such \(g\) are dense in \(X\) since the weight defines a finite absolutely continuous positive measure. Hence \(V(X)\) is dense.

To transfer density to \(A\), put \(c_\ell=\Gamma(\zeta)/(\Gamma(\gamma)\Gamma(\delta))>0\), and for \(0<\epsilon<1\) choose
\[
 f_\epsilon(t)=\frac{\delta}{c_\ell\epsilon^\delta}
                    \mathbf 1_{1-\epsilon<t<1}.
\]
Then \(\ell(f_\epsilon)=1\) exactly. The beta estimates yield
\[
 \|Vf_\epsilon\|_X
 \le C(\epsilon^{\alpha+1-\delta}+\epsilon^\alpha)
 =C(\epsilon^{\beta+1}+\epsilon^\alpha)\longrightarrow0.
\]
Thus \(Af_\epsilon\to-u\) in \(X\), so \(u\) belongs to the closed linear space \(\overline{A(X)}\). For every \(f\in X\), \(Vf=Af+\ell(f)u\) belongs to this space as well. Density of \(V(X)\) proves density of \(A(X)\). An infinite-dimensional Banach space cannot be the range of a surjective compact operator on itself, by the open mapping theorem and noncompactness of its closed unit ball. This completes Theorem A.

## 4. Other bounded realizations and range closures

For \(1<p<\infty\) ordinary admissibility is exactly \(\gamma>1-1/p,\ \delta>1/p\), by the power integral and Hölder duality. For \(p=1\) it is \(\gamma>0,\delta\ge1\); for \(p=\infty\) it is \(\gamma\ge1,\delta>0\). Each admissible ordinary space embeds in \(X\), since its norm controls both the unweighted integral and the weighted endpoint integral. The restriction of \(A\) agrees with the natural operator. Consequently each iterated kernel is the intersection of the natural iterated kernel with that ordinary space. A nonzero power \(x^{\gamma-\alpha-1}\) belongs to \(L^p\) exactly in the cases in Theorem B. Compactness of \(V\) on ordinary spaces follows from approximation of the \(L^1\) convolution kernel by continuous kernels, with Young's inequality controlling operator-norm error; on a compact square the continuous kernels give relatively compact images by Arzelà–Ascoli.

For finite \(p\), smooth compactly supported \(g\) are dense, and the same preimage construction works. The normalized endpoint bump above obeys
\[
 |Vf_\epsilon(x)|\le C\epsilon^{-\delta}
                 (x-(1-\epsilon))_+^\alpha
 \quad (0<x<1),
 \qquad
 \|Vf_\epsilon\|_p\le C'\epsilon^{\beta+1/p}\to0 .
\]
This proves density exactly as in §3; compactness proves nonsurjectivity.

For \(p=\infty\), \(Vf\) has a continuous representative vanishing at 0: translation continuity of the \(L^1\) convolution kernel gives uniform continuity, and the estimate \(|Vf(x)|\le x^\alpha\|f\|_\infty/\Gamma(\alpha+1)\) gives the value at zero. The same preimage construction works for any smooth \(g\) identically zero near 0 (not required to vanish near 1). Such functions are uniformly dense in \(C_0\), hence \(\overline{V(L^\infty)}=C_0\). Norm closure in \(L^\infty\) agrees with uniform closure for continuous representatives, so \(C\) and its closed subspaces here are closed in \(L^\infty\).

If \(\beta>0\), the normalized endpoint bump satisfies \(\|Vf_\epsilon\|_\infty=O(\epsilon^\beta)\to0\). Thus \(\overline{A(L^\infty)}=C_0+\mathbb C u\); this equals \(C_0\) for \(\gamma>1\) and \(C\) for \(\gamma=1\). Inclusion in the other direction follows directly from \(Af=Vf-\ell(f)u\). If \(\beta=0\), then \(\delta=\alpha,\zeta=\gamma,\ell(f)=(Vf)(1)\), so \(A=P V\) with \(P(g)=g-u\,g(1)\). The image \(P(C_0)=C_0\cap C_1\) for \(\gamma>1\): inclusion is immediate, and \(P(g)=g\) on the intersection. For \(\gamma=1\), \(u\equiv1\), and \(P(C_0)=C_1\) because for \(g\in C_1\), \(h=g-g(0)\in C_0\) has \(P(h)=g\). These images are closed, so density of \(V(L^\infty)\) in \(C_0\) gives the claimed range closures. They are proper in \(L^\infty\), e.g. a jump indicator has no continuous representative.

On \(X_\gamma\) the coordinate map \(f=x^{\gamma-1}h\mapsto h\) is an isometry to \(C\). In these coordinates
\[
 Vh(x)=\frac{x^\alpha}{\Gamma(\alpha)}
   \int_0^1 (1-s)^{\alpha-1}s^{\gamma-1}h(xs)\,ds,
\]
where the displayed \(Vh\) denotes the weighted coordinate, and it is zero at 0. Compactness follows by the integrable-kernel continuity argument of A114 on \(C\), or directly by splitting the kernel near its endpoints and applying Arzelà–Ascoli. The range is dense in \(C_0\): approximate any \(h\in C_0\) by smooth \(h_j\) zero near 0, put \(g_j=x^{\gamma-1}h_j\), and use \(f_j=I^{N-\alpha}g_j^{(N)}\). Each \(f_j\) is continuous and zero near zero, hence lies in \(X_\gamma\); \(Vf_j=g_j\). As \(X_\gamma\subset X\), all zero generalized vectors are from §2. The only possible nonzero generator is proportional to \(x^{\gamma-\alpha-1}\), which in weighted coordinates is proportional to \(x^{-\alpha}\), not continuous at zero. Thus \(A\) is injective on this space. For \(\beta>0\), use a continuous nonnegative bump supported on \([1-\epsilon,1]\) of the form \(C\epsilon^{-\delta}\phi((1-t)/\epsilon)\), with \(\phi\) fixed, nonzero, continuous, \(\phi(1)=0\), normalized by the endpoint integral. Its \(V\) image is supported in the same interval and has weighted sup norm \(O(\epsilon^\beta)\). In these coordinates \(u=1\), so density follows as before. If \(\beta=0\), the coordinate action is \(Vh-(Vh)(1)\), and \(P(C_0)=C_1\) by the same calculation. This proves Theorem C, including the distinction between ordinary \(L^\infty\) and the weighted continuous space.

## 5. Exact closed graph relation for an inadmissible trace

The domain \(D\) in Theorem D is dense since it contains smooth compactly supported functions. For \(p=1,\delta<1\), the normalized endpoint bump has \(L^1\) norm \(O(\epsilon^{1-\delta})\to0\) and \(\ell=1\). For \(1<p<\infty,\delta\le1/p\), the endpoint power is not in \(L^{p'}\); its truncated dual maximizers, supported away from the endpoints, demonstrate unboundedness on \(D\). In particular there are \(h\in D\) with \(\ell(h)=1\) of arbitrarily small ambient norm. The Volterra operator \(V\) is bounded on every ordinary \(L^p\).

If \(f_j\in D,\ f_j\to f,\ Af_j\to g\), then \(g-Vf\) is the limit of \(-u\ell(f_j)\), and the line \(\mathbb C u\) is closed. This proves one inclusion. Conversely choose any \(f\in L^p,c\in\mathbb C\) and \(g_j\in D\) with \(g_j\to f\). Choose \(h_j\in D\) with \(\ell(h_j)=1\) and
\[
 \|h_j\|_p < [j(1+|\ell(g_j)|+|c|)]^{-1}.
\]
Set \(f_j=g_j+(-c-\ell(g_j))h_j\). Then \(f_j\to f\) and \(\ell(f_j)=-c\), so \(Af_j\to Vf+cu\). This proves the reverse inclusion and Theorem D. In particular \((0,u)\) belongs to the closure and \(u\ne0\). This is a linear relation, not a closed-operator spectral theorem.

## 6. Exact A81 review and scope

Reviewed A81 manuscript: [full-multiplicity-agent81.md](https://github.com/FlareZ123/sniper/blob/85c14a2fc4b2b94091b17bb5dc7966c0ce810085/problems/diethelm-usman-mittag-leffler-threshold/im-results/full-multiplicity-agent81.md), exact blob 7a1b6651ac82609e06a72751033306d503712ade. **Mathematical ACCEPT** for its stated real three-parameter theorem on the natural domain. The independent boundedness/compactness derivation in §3 verifies the weighted realization. For nonzero \(\mu\), the same beta estimates give \(\|V^n\|^{1/n}\to0\) by Stirling. Thus \(B(\mu)=\mu I-V\) is invertible with locally normally convergent Neumann series. Direct beta integration of \(V^nu\) gives
\[
 \ell(V^nu)=\Gamma(\zeta)/\Gamma((n+1)\alpha+\zeta),\quad
 d(\mu)=1+\ell(B(\mu)^{-1}u)=\Gamma(\zeta)E_{\alpha,\zeta}(1/\mu).
\]
Hence the rank-one inverse formula proves the exact nonzero spectral correspondence and one-dimensional geometric eigenspace. As an alternative check on the Taylor-chain proof, near a zero of \(d\) the resolvent correction is
\(-B^{-1}u\,\ell B^{-1}/d\). Its trace is \(-\ell B^{-2}u/d=d'/d\). The principal part has finitely many finite-rank coefficient terms (expand both analytic numerator factors and the scalar meromorphic denominator). Its residue is the finite-rank Riesz projection, so its trace equals its rank, namely the zero order by the argument principle. This independently verifies the algebraic multiplicity, not merely the pole-order assertion. The change \(\mu\mapsto1/\mu\) has nonzero derivative. If a finite scalar endpoint limit is used in an ordinary \(L^1\) generalized-eigenfunction equation, inversion of \(B\) on \(L^1\) forces each vector, by induction along the chain, into the finite span of \(B^{-j}u\); the latter functions are \(x^{\gamma-1}\) times a continuous analytic-series factor, so their endpoint integrals exist and agree with the limit. The admissible \(L^p\) restrictions and the dimension statement follow exactly as A81 claims.

I previously authored the narrower ERA proof, and my abstract rank-one proof is explicitly cited by A81; do not treat this as an additional independent vote on that narrower shared proof. The broader weighted-domain proof receives a mathematical ACCEPT, not an external priority clearance. A11's exact broad nonauthor ACCEPT and complex-domain extensions, and A114's separate broad weighted-continuous proof, are credited. The broad published final version/access and scoped novelty remain HOLD, as already documented; the existing two ERA Verified records and original counts must not change. The new zero-spectrum classification is a separate companion, not part of the original nonzero-multiplicity conjecture.

## 7. Exact Lean scope and reproducibility

The file [ZeroSpectrum24.lean](../sims/ZeroSpectrum24.lean), exact Git blob eb5eec4df471caf5a8d17c11bad69e0400e850c8, checks the abstract algebra used in §2 over an arbitrary field and additive module with the stated scalar laws. It uses no inverse of \(V\) on its entire ambient space. The hypotheses are mapped literally: \(V=I^\alpha,T=A,l=\ell\), \(V\) injective by §2; \(v=\Gamma(\gamma)p_{\gamma-\alpha}\) when \(\gamma>\alpha\), \(Vv=u,l(v)=1\); \(w=\Gamma(\gamma)p_{\gamma-2\alpha}\) when \(\gamma>2\alpha\), \(Vw=v,l(w)\ne0\). The other cases use the proved no-preimage hypotheses. The kernel checks establish no eigenvector in the first case, exact kernel line and generator, both no-lift alternatives, equality of first and second kernels, all-power stabilization, and exact generalized kernel line. For the zero-kernel case, triviality of all higher kernels follows directly from injectivity at zero.

Local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): strict trust-zero compilation with warningAsError and error=hasSorry passed, all eight named axiom audits reported only standard propext/Classical.choice/Quot.sound or no axioms; separate leanchecker replay passed. Fractional integration, compactness, density, graph closure, and source identification remain mathematical prose, not Lean-formalized. The push-only CI workflow replays this exact source and its independent kernel check. New author-level companion; independent mathematical review and scoped external priority remain open.
