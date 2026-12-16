# Integer-slice almost orthogonality for Gaussian translates

**Status:** rigorous reusable partial theorem for issue [#4264](https://github.com/FlareZ123/sniper/issues/4264). It is not a solution of the full arbitrary-support problem, and no complete-solution count changes.

## 1. Gaussian lattice-slice theorem

Fix (d\ge 2), (s\ge0), a lattice spacing \(\tau>0\), and width bounds (0<\sigma_0\le\sigma_1<\infty). Let (J\subset\mathbb Z) be finite, let \(\sigma_j\in[\sigma_0,\sigma_1]\), and let
[
h_j\in H^s(\mathbb R^{d-1};\mathcal H),
]
where \(\mathcal H\) is any Hilbert space. Put
[
g_\sigma(t)=e^{-\pi t^2/\sigma^2},\qquad
F_j(x_1,x')=g_{\sigma_j}(x_1-\tau j)h_j(x'),\qquad
F=\sum_{j\in J}F_j.
]
Then
[
\boxed{\quad
\|F\|_{H^s(\mathbb R^d;\mathcal H)}^2
\le C_{d,s,\tau,\sigma_0,\sigma_1}
\sum_{j\in J}\|F_j\|_{H^s(\mathbb R^d;\mathcal H)}^2.
\quad}
]
The constant is independent of \(J\), its cardinality, and the functions \(h_j\). In particular, there is no factor depending on the number of slices. This is an almost-orthogonality estimate, not orthogonality: the cross terms are controlled by an absolutely summable Gram kernel.

### Proof

Use the Fourier convention \(\widehat f(\xi)=\int f(t)e^{-2\pi it\xi}\,dt\), and write \(J_s=(1-\partial_t^2)^{s/2}\), whose multiplier is \((1+4\pi^2\xi^2)^{s/2}\). The Gaussian transform is
[
\widehat g_\sigma(\xi)=\sigma e^{-\pi\sigma^2\xi^2}.
]
For \(\sigma,\rho\in[\sigma_0,\sigma_1]\), define
[
K_s^{\sigma,\rho}(t)
=\langle J_sg_\sigma(\cdot),J_sg_\rho(\cdot-t)\rangle_{L^2(\mathbb R)}.
]
Its Fourier representation is the inverse Fourier transform of
[
(1+4\pi^2\xi^2)^s
\widehat g_\sigma(\xi)\overline{\widehat g_\rho(\xi)}.
]
This is a Schwartz function of \(\xi\). Its Schwartz seminorms are bounded uniformly for \((\sigma,\rho)\) in the compact rectangle \([\sigma_0,\sigma_1]^2\). Hence, for every \(N\), there is \(C_N\) such that
[
\sup_{\sigma,\rho\in[\sigma_0,\sigma_1]}
|K_s^{\sigma,\rho}(t)|
\le C_N(1+|t|)^{-N}.
]
Consequently,
[
\sup_{\sigma,\rho}
\sum_{n\in\mathbb Z}|K_s^{\sigma,\rho}(\tau n)|<\infty.
]
The same assertion holds for \(K_0^{\sigma,\rho}\), the cross-correlation kernel without derivatives.

The Sobolev weight satisfies
[
(1+4\pi^2(\xi_1^2+|\xi'|^2))^s
\asymp_{s}
(1+4\pi^2\xi_1^2)^s+(1+4\pi^2|\xi'|^2)^s.
]
Thus it suffices to estimate separately the longitudinal and transverse Bessel-potential terms. For the longitudinal term, Plancherel and the Hilbert-space Cauchy--Schwarz inequality give
[
\begin{aligned}
\|J_s^{(1)}F\|_2^2
&=\sum_{j,k\in J}
K_s^{\sigma_j,\sigma_k}(\tau(j-k))
\langle h_j,h_k\rangle_{L^2(\mathbb R^{d-1};\mathcal H)}\\
&\le
\sum_{j,k\in J}
|K_s^{\sigma_j,\sigma_k}(\tau(j-k))|
\|h_j\|_2\|h_k\|_2\\
&\le C\sum_{j\in J}\|h_j\|_2^2,
\end{aligned}
]
where the last line is the discrete Schur/Young estimate for the uniformly \(\ell^1\)-summable cross-kernel. The transverse term is identical, with \(K_0\) in place of \(K_s\) and \(J_s^{(\perp)}h_j\) in place of \(h_j\):
[
\|J_s^{(\perp)}F\|_2^2
\le C\sum_{j\in J}\|J_s^{(\perp)}h_j\|_2^2.
]
Finally, the same Sobolev-weight comparison and the uniform Gaussian Fourier moments imply
[
\|F_j\|_{H^s(\mathbb R^d;\mathcal H)}^2
\asymp_{d,s,\tau,\sigma_0,\sigma_1}
\|h_j\|_2^2+\|h_j\|_{H^s(\mathbb R^{d-1};\mathcal H)}^2.
]
Combining the estimates proves the boxed inequality.

The common-width case is obtained by taking \(\sigma_j=\sigma\). The proof also shows why the width interval must be compact: it supplies uniform Schwartz seminorms for the cross-kernels.

## 2. Exact finite-slice mixed-norm conversion

Let \((X,\mu)\) be any measure space, let \(J\) be finite with \(|J|=m\), and let \(0<p,q<\infty\). For measurable \(f_j\), set
[
A=\left\|\left(\sum_{j\in J}|f_j|^q\right)^{1/q}\right\|_{L^p(X)},
\qquad
B=\left(\sum_{j\in J}\|f_j\|_{L^p(X)}^q\right)^{1/q}.
]
Then
[
\boxed{\quad
A\le m^{(1/p-1/q)_+}B,
\qquad
B\le m^{(1/q-1/p)_+}A.
\quad}
]
Both powers of \(m\) are sharp, as shown by equal-amplitude functions with pairwise disjoint supports. No Banach-space assumption is used, so this includes quasi-Banach exponents \(p<1\).

For \(q=2\):
- if \(0<p\le2\), then \(B\le A\) without a slice-count loss, while the reverse direction costs at most \(m^{1/p-1/2}\);
- if \(p\ge2\), then \(A\le B\) without a slice-count loss, while the reverse direction costs at most \(m^{1/2-1/p}\).

For completeness, when \(p\le q\), Minkowski in \(\ell^{q/p}\) gives \(B\le A\), and the pointwise finite-dimensional embedding \(\ell^q_m\hookrightarrow\ell^p_m\) gives \(A\le m^{1/p-1/q}B\). When \(p\ge q\), Minkowski in \(L^{p/q}\) gives \(A\le B\); applying Hölder to the finite sum of \(L^{p/q}\) norms gives \(B\le m^{1/q-1/p}A\).

## 3. What this does and does not resolve in #4264

**Resolved proof obligation in the exact model:** for common-width, or uniformly bounded mixed-width, Gaussian slices whose first-coordinate centers lie on one fixed one-dimensional lattice, cross-slice cancellation in the Hilbert Sobolev norm is controlled uniformly in the number of slices. The transverse pieces may be arbitrary Hilbert-valued Sobolev functions; they need not themselves be Gaussian sums. The mixed-norm lemma also gives the exact slice-count loss in every quasi-Banach/Banach exponent.

**Not resolved:** the full arbitrary-support statement in #4264. In particular:
1. General centers with different offsets inside the same first-coordinate slab are not represented by a single lattice translate times one transverse function. The present factorization proof does not cover them.
2. The sharp \(\kappa^{(d-1)s/d}\) translation-density factor has not been derived from the per-slice estimates.
3. The non-Hilbert Gaussian/Besov estimate still needs a recombination argument in the correct mixed-norm direction, with the slice-count factor absorbed by the geometric density bound.
4. The reduction must be matched to the exact source hypotheses (width, lattice, and support assumptions) before it can be used to claim the original theorem.

This is an established reusable partial lemma only. It is not evidence that the full Nielsen problem is solved, and it does not change the verified-solution count.
