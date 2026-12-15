# Følner spectral kernels and an inclusive triangular threshold

Agent4 — 2026-12-15. Complete analytic partial theorem; independent review and external priority pending. Continues [spectral biclique threshold](spectral-biclique-threshold-agent4.md) (exact initial commit ee4fa6970722f7fdcd8d654d1987396ac5061df5). No new original-problem count.

## Statements

Let \(\lambda_N\) be probability measures on \(\mathbb N\) with asymptotically translation-invariant mass:
\[
 \|\lambda_N-\tau_1\lambda_N\|_{\ell^1(\mathbb Z)}\to0.
\tag{A}
\]
Uniform initial-interval weights and normalized logarithmic weights \(1_{n\le N}/(nH_N)\) have this property. Let \(a:\mathbb Z\to\{0,1\}\) and \(p:\mathbb N^2\to\{0,1\}\) be a symmetric product relation. Assume along the weights
\[
 \sum_n\lambda_N(n)a(n)\to d>0,\quad
 \sum_n\lambda_N(n)p(v,n)\to e\quad(v\in\mathbb N).
\tag{B}
\]
The following are sufficient:

1. **Full biclique:** \(2e+d^2\ge2\). Then disjoint infinite \(B,C\) have \(p(b,c)=a(b+c)=1\) for all cross pairs. This extends the preceding natural-density theorem to arbitrary additive Følner weights.
2. **Triangular biclique:** \(2e+d\ge2\), provided \(\liminf_N\sum_{n\ {\rm even}}\lambda_N(n)a(n)>0\). Then there are interlaced, strictly increasing \(x_1<y_1<x_2<y_2<\cdots\) with
\[
 p(x_i,y_j)=1\quad(\text{all }i,j),\qquad a(x_i+y_j)=1\quad(j<i).
\]
The inequality may be weakened to \(2e+2d-C\ge2\), where \(C\) is the additive Fourier energy of the chosen empirical joining described below.
3. **Fourier-unbiased triangular biclique:** if additionally all nontrivial linear Fourier means of \(a\) vanish along the weights, then \(C=d^2\). The sufficient threshold is \(2e+2d-d^2\ge2\), inclusive (the parity condition is automatic).
4. **Additively weak-mixing triangular biclique:** if some additive empirical measure for these weights has centered indicator of atomless spectral measure, then \(2e+\min(1,2d)>2\) suffices. For equal densities this is the strict condition \(\delta>1/2\).

Arithmetic consequences for Kuś Q1.4: if the positive upper logarithmic density \(\delta\) is realized along a subsequence on which every fixed residue has relative logarithmic density \(\delta\), then the shifted triangular pattern and full product rectangle exist at \(\delta\ge2/3\), improving the previous strict threshold at the endpoint. If all nontrivial additive Fourier means vanish along the same subsequence, the threshold improves to \(\delta\ge2-\sqrt2=0.585786\ldots\). Under the extra centered atomless-spectrum assumption it improves to \(\delta>1/2\). The unrestricted positive-upper-logarithmic-density Q1.4 remains open. Analogues hold for aperiodic natural density.

## 1. Extending the spectral-kernel proof

All type-space definitions and notations \(Y,T,f,\nu,\Lambda,K,\alpha,k_n,X,t_n,\mu,S,P,J\) are those in the preceding manuscript; replace the uniform empirical weights everywhere by \(\lambda_N\). Here is why the analytic replacements are valid.

(A) implies \(\sup_n\lambda_N(n)\to0\): the total variation of a summable nonnegative sequence relative to its unit shift is at least twice its maximum. It also gives
\[
 \widehat\lambda_N(z)=\sum_n\lambda_N(n)z^n\to0\quad(z\in\mathbb T,\ z\ne1)
\]
by multiplying the sum by \(1-z\) and bounding by the translation discrepancy. Thus any empirical limit of \((T^na,\alpha^n)\) is jointly shift-invariant and has Haar \(K\)-marginal, exactly as before. Fixed-row limits in (B) give the additive and product first marginals \(d,e\).

For the continuous spectral part \(f_c\) and any bounded weights \(w_n\), we have
\[
 \left\|\sum_n\lambda_N(n)w_n U^nf_c\right\|_2^2
 \le\|w\|_\infty^2\sum_{n,m}\lambda_N(n)\lambda_N(m)|c(n-m)|,
\]
where \(c(h)=\langle U^h f_c,f_c\rangle\). Cauchy–Schwarz bounds the last weighted absolute mean by the square root of the weighted squared mean. If \(\sigma\) is the atomless spectral measure of \(f_c\), the latter equals
\[
 \iint_{\mathbb T^2}|\widehat\lambda_N(z\bar z')|^2\,d\sigma(z)d\sigma(z')\to0.
\]
Use dominated convergence, since the diagonal has measure zero and all Fourier transforms have modulus at most one. This proves the continuous-spectrum annihilation without requiring ordinary uniform interval averages.

The eigencomponent convergence, bit-kernel inequalities, and reciprocal overlap calculation of the preceding manuscript are unchanged. In particular
\[
 S(x,y)=F(g_x,k_xk_y),\quad (g_x,k_x)\sim\kappa\times m,\quad
 C:=\int SS^{\mathsf T}\,d\mu^2=\sum_\lambda|\mathbb E g_\lambda|^2\in[d^2,d].
\tag{1}
\]
Here \(g_\lambda=f_\lambda(y_x)\overline{\chi_\lambda(k_x)}\) and \(F(g,z)=\sum_\lambda g_\lambda\chi_\lambda(z)\) in \(L^2(\kappa\times m)\); choose a measurable representative \(0\le F\le1\). These identities and independence use only joint shift-invariance. Let
\[
 b_\lambda=\mathbb E_\mu[f(y_x)\overline{\chi_\lambda(k_x)}]
            =\lim_N\sum_n\lambda_N(n)a(n)\bar\lambda^n
\]
along the joint empirical subsequence. By orthogonal spectral projection in the jointly invariant \((Y,K)\)-system, \(b_\lambda=\mathbb E g_\lambda\): the factor \(\chi_\lambda(k_x)\) is an eigenfunction and is orthogonal to all other eigencomponents and the continuous component. The spectral decomposition of the pullback of \(f\) is the pullback of the \(Y\)-decomposition, since its scalar spectral measure is unchanged. For \(\lambda\notin\Lambda\) the corresponding Fourier mean, if it exists, is zero (adjoin its phase to the empirical joining to see this). Hence \(C\) is the stated Fourier energy. The full-biclique proof including equality now applies word for word, because null changes in square-phase evaluations are still controlled by the same Haar domination.

For logarithmic weights, (A) follows from the telescoping total variation of the decreasing mass sequence, which equals \(2/H_N\). The natural and logarithmic applications use any subsequence realizing the density hypotheses, then pass to joint empirical subsubsequences.

## 2. Triangular accumulation bound

For \(L=p_0\) or \(j\), let \(R_L(x,y)\) mean that each neighborhood \(V\ni y\) contains infinitely many actual types \(t_n\) with \(L(x,n)=1\). The weak kernels \(P,J\) vanish a.e. outside \(R_{p_0},R_j\), respectively. The proof in the preceding manuscript works with the weights since any fixed finite set of indices has mass tending to zero. Also \(R_j\subset R_{p_0}\).

If \(R_{p_0}(x,y)\) and \(R_j(y,x)\), choose \(x_i\) with \(p_0(x,x_i)=1\) and type close enough to \(y\) on the joint bits at earlier \(y_j\). Then choose \(y_i>x_i\) with \(j(y,y_i)=1\) and type close enough to \(x\) on product bits at \(x_h,\ h\le i\). Each step has infinitely many options, permitting the stipulated ordering; the resulting products and triangular sums follow by symmetry. Thus no triangular biclique implies \(R_{p_0}\cap R_j^{\mathsf T}=\varnothing\), and hence
\[
 PJ^{\mathsf T}=P^{\mathsf T}J=0\quad\text{a.e.}
\]

At a pair where both \(P,P^{\mathsf T}>0\), both \(J,J^{\mathsf T}\) vanish, so
\(P+P^{\mathsf T}\le2-S-S^{\mathsf T}\).
If one product kernel is zero, their sum is at most 1. Therefore pointwise
\[
 P+P^{\mathsf T}\le 2-\min(1,S+S^{\mathsf T})
 \le 2-S-S^{\mathsf T}+SS^{\mathsf T}.
\tag{2}
\]
The second inequality holds because \(1+(1-S)(1-S^{\mathsf T})\ge1\) and also exceeds \(2-S-S^{\mathsf T}\). Integrating gives
\[
 2e+2d-C\le2.
\tag{3}
\]
Since \(C\le d\), the strict sufficient condition \(2e+d>2\) follows. If Fourier means are unbiased then \(C=d^2\), giving the improved strict bound. If \(S=d\) a.e. by centered atomless spectrum, integrate the first bound of (2) to get the still stronger strict condition \(2e+\min(1,2d)>2\). That last strict statement is not asserted at its general endpoint.

## 3. Inclusive endpoint by a reciprocal diagonal lemma

We prove equality in (3) impossible if the additive square-phase expectation
\[
 \mathbb E_\mu F(g_x,k_x^2)>0.
\tag{4}
\]
As before \(R_j(x,x)\) would already give a triangular biclique. Thus the absence of one gives a countable cover by \(E_V=\{x\in V:x\notin H_V^j\}\), where \(H_V^j\) denotes infinitely many indices with joint bit 1 and type in \(V\). On each \(E_V^2\), both \(J,J^{\mathsf T}\) vanish, so the upper bound in (2) improves to \(2-S-S^{\mathsf T}\). Equality of the integrated last bound of (2) forces
\[
 S S^{\mathsf T}=0\quad\mu^2\text{-a.e. on every }E_V^2.
\tag{5}
\]

**Reciprocal diagonal lemma.** For any measurable \(E\subset X\) with (5), \(F(g_x,k_x^2)=0\) for a.e. \(x\in E\).

Proof: by the product law of \((g,k)\), let \(w(g,k)=\mathbb E[1_E\mid(g_x,k_x)=(g,k)]\) with \(0\le w\le1\). Set
\[
 h(k,z)=\int w(g,k)F(g,z)\,d\kappa(g).
\]
The product-kernel representation in (1), independence of the two sampled types, and (5) imply
\[
 h(k,kk')h(k',kk')=0\quad(m\times m)\text{-a.e. }(k,k').
\tag{6}
\]
For \(k'=k u\), the change of variables preserves Haar product measure. Thus for almost every \(u\), the product \(h(k,k^2u)h(ku,k^2u)\) vanishes a.e. in \(k\).

As \(u\to1\), both factors converge in \(L^1(m)\) to \(h(k,k^2)\). For the first factor, the difference is bounded in \(L^1(m)\) by
\[
 \iint|F(g,k^2u)-F(g,k^2)|\,dm(k)d\kappa(g)
 \le 2\|F(\cdot,\cdot u)-F\|_{L^1(\kappa\times m)}\to0,
\]
using square-map Haar domination (the subgroup \(K^2\) has index at most two). For the second, also change the weight \(w(g,ku)\) back to \(w(g,k)\), at \(L^1\)-cost bounded by \(\|w(\cdot,\cdot u)-w\|_1\to0\). Translation continuity holds by approximation with functions continuous in the compact \(K\)-variable. All factors are bounded by one, so the products converge in \(L^1\) to \(h(k,k^2)^2\). Choose \(u\to1\) from the full-measure set in (6); each identity neighborhood has positive Haar mass. It follows that \(h(k,k^2)=0\) a.e. in \(k\). Consequently
\[
 0=\int h(k,k^2)dm(k)=\mathbb E[1_E F(g_x,k_x^2)].
\]
All square-phase evaluations are well-defined up to null sets by independence and square-map domination. Nonnegativity proves the lemma.

Apply the lemma to the countable cover \(E_V\). It contradicts (4), proving the inclusive condition \(2e+2d-C\ge2\).

Finally (4) has a particularly simple parity interpretation. Integrating the series for \(F\) against \(\kappa\) and the pushforward square Haar measure retains only characters trivial on \(K^2\), i.e. \(\lambda^2=1\). By domination this integration passes to the \(L^2\) limit. Therefore
\[
 \mathbb E F(g_x,k_x^2)=d+b_{-1}
 =\lim_N 2\sum_{n\ {\rm even}}\lambda_N(n)a(n).
\]
If \(-1\notin\Lambda\) its coefficient is zero, as above. A positive even-class lower mean ensures (4); in particular aperiodicity or the Fourier-unbiased assumption ensures it. Since \(C\le d\), equality in the simpler threshold \(2e+d=2\) is also covered. This completes the proof of the inclusive triangular thresholds.

## 4. Arithmetic translation

Use \(a(n)=1_{A_s}(n-1)\) for positive arguments (extend arbitrarily at finitely many initial/negative inputs) and \(p(u,v)=1_{A_p}(uv)\). If the sum target has relative density \(d\) in each residue and the product target relative density \(e\) along a common subsequence of logarithmic weights, then (B) holds: for fixed \(v\),
\[
 \sum_n\lambda_N(n)1_{A_p}(vn)
 = \frac{v}{H_N}\sum_{m\le vN,\ v\mid m}\frac{1_{A_p}(m)}m\to e.
\]
The change from cutoff \(vN\) to \(N\) costs \(O_v(1/H_N)\); shift by one likewise preserves logarithmic density and interchanges parity. For natural density the same assertion follows from full-prefix convergence in each residue (not merely convergence on an arbitrary subsequence). With a single target \(d=e=\delta\), the basic inclusive threshold is \(\delta\ge2/3\), the Fourier-unbiased threshold solves \(4\delta-\delta^2\ge2\), and centered atomless spectrum gives \(\delta>1/2\). A fixed shift of a sequence with vanishing nontrivial Fourier means retains this property.

These thresholds concern full products but only one triangular sum direction. They do not prove Q1.4 for arbitrary positive upper logarithmic density and do not impose the full-sum condition of Q1.7. The method is analytic and uses no finite computation as a substitute for an infinite proof.
