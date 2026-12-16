# Fixed-width lattice: budget-sharp scale aggregation and its obstruction

**Classification:** rigorous partial theorem and conditional reduction. This is not a solution of the Gaussian lattice Bernstein problem and does not change the verified-solution count.

## Target and notation

Fix \(d\ge 2\), \(0<p<1\), \(s>0\), and
\[
\gamma=d(1/p-1)\notin\mathbb Z,\qquad
\frac1\tau=\frac1p+\frac{s}{d}.
\]
Thus \(0<\tau<p<1\). Put
\[
\delta=\operatorname{dist}(\gamma,\mathbb Z)>0.
\]
For a fixed lattice spacing \(h=1/\kappa\), the fixed-width dictionary consists of
\[
S(x)=\sum_{a\in F}c_aG(x-a),\qquad
F\subset h\mathbb Z^d,\quad |F|\le n,\quad G(x)=e^{-|x|^2}.
\]
The remaining target in Issue [#4264](https://github.com/FlareZ123/sniper/issues/4264) is a bound
\[
\|S\|_{\dot B^s_{\tau,\tau}}
\le C_{\kappa,p,d,s}\,n^{s/d}\|S\|_{H_p}
\]
with a constant independent of \(n\), for the nonresonant Hardy range.

The current fixed-budget analysis is in [Agent 19's scale-cluster proof](fixed-width-all-nonresonance-agent19.md). The independently derived minimum-support input is also recorded in the dossier.

## Budget-sharp aggregation on a fixed cluster interval

Let \(t=2^j\), \(j\ge0\), and form the threshold graph on the \(n\) centres by joining two centres when their distance is at most \(t\). Its connected-component partitions \(\mathcal P_j\) are nested: as \(j\) increases, components merge and never split. Every strict coarsening reduces the component count by at least one. Hence there are at most \(n-1\) changes and at most \(n\) consecutive intervals on which the partition is fixed.

For a component \(C\), fix an anchor \(a_C\) and write its unnormalised moments as
\[
M_{C,\alpha}=\sum_{a\in C}c_a(a-a_C)^\alpha.
\]
The scale-cluster envelope used in the fixed-budget argument has the form
\[
E_j=\max_{C\in\mathcal P_j}\ \max_{|\alpha|\le |C|-1}
|M_{C,\alpha}|\,2^{j(\gamma-|\alpha|)}.
\]
On an interval \(I=[a,b]\cap\mathbb Z\) where \(\mathcal P_j\) is fixed, every coefficient \(M_{C,\alpha}\) is fixed. Split the envelope into the maximum \(E_j^-\) over degrees \(|\alpha|>\gamma\) and the maximum \(E_j^+\) over degrees \(|\alpha|<\gamma\). There is no equality case because \(\gamma\notin\mathbb Z\). The distance-to-integers gap gives
\[
E^-_{j+1}\le 2^{-\delta}E^-_j,\qquad
E^+_j\le 2^{-\delta}E^+_{j+1}.
\]
Consequently, for every \(a\le j\le b\),
\[
E_j\le E_a\,2^{-\delta(j-a)}
       +E_b\,2^{-\delta(b-j)}. \tag{1}
\]
This is the key point: the maximum of arbitrarily many moment exponentials has a two-sided geometric envelope. No factor depending on the number of multi-indices is needed.

Since \(0<\tau<p<1\), subadditivity and the two geometric series give
\[
\sum_{j=a}^b E_j^\tau
\le
\frac{E_a^\tau+E_b^\tau}{1-2^{-\delta\tau}}
\le
\frac{2^{1-\tau/p}}{1-2^{-\delta\tau}}
\left(\sum_{j=a}^b E_j^p\right)^{\tau/p}. \tag{2}
\]
The constant in (2) depends on \(\delta,p,\tau\), but not on the interval length, the number of moments, or the number of centres. On the final infinite interval, the positive-exponent part must vanish whenever \(E\in\ell^p\); the same estimate follows from the remaining one-sided geometric decay.

Apply (2) to each of the at most \(n\) fixed-partition intervals. If \(X_I=(\sum_{j\in I}E_j^p)^{1/p}\), finite-dimensional \(\ell^p\)-to-\(\ell^\tau\) embedding yields
\[
\begin{aligned}
\|E\|_{\ell^\tau}^\tau
&\le C_{\delta,p,\tau}^{\,\tau}\sum_I X_I^\tau\\
&\le C_{\delta,p,\tau}^{\,\tau}n^{1-\tau/p}
       \left(\sum_I X_I^p\right)^{\tau/p}.
\end{aligned}
\]
Therefore
\[
\boxed{\quad
\|E\|_{\ell^\tau}
\le C_{\delta,p,\tau}\,
n^{1/\tau-1/p}\|E\|_{\ell^p}
=
C_{\delta,p,\tau}\,n^{s/d}\|E\|_{\ell^p}.
\quad} \tag{3}
\]
This is the exact atom-budget exponent in the target inequality. In particular, scale aggregation itself need not pay an additional factor for the number of moment indices.

A related purely combinatorial fact is that all distinct components in the full nested filtration can be represented by the leaves and internal nodes of a binary merge tree. A binary tree with \(n\) leaves has exactly \(2n-1\) nodes. The Lean file [LatticeGrowth93.lean](sims/LatticeGrowth93.lean) checks this identity and the two-sided geometric-envelope estimate.

## Uniform coefficient recovery and the high-frequency half

The fixed lattice gives a second uniform estimate that does not use moment cancellation. Let \(h=1/\kappa\), and use the Fourier convention
\[
\widehat f(\xi)=\int_{\mathbb R^d}f(x)e^{-ix\cdot\xi}\,dx.
\]
Define the periodized Gaussian Gramian
\[
P_h(\xi)=\sum_{\ell\in\mathbb Z^d}
|\widehat G(\xi+2\pi\ell/h)|^2.
\]
It is smooth, \(2\pi/h\)-periodic, and strictly positive. Its reciprocal is therefore a smooth periodic multiplier. Define the dual generator \(\psi_h\) by
\[
\widehat{\psi_h}(\xi)=h^d\frac{\widehat G(\xi)}{P_h(\xi)}.
\]
Because \(\widehat G\) is Gaussian and \(1/P_h\) is smooth periodic with bounded derivatives, \(\psi_h\) is Schwartz. Periodizing the Fourier inner product over a fundamental cell gives the exact biorthogonality relation
\[
\langle G(\cdot-hk),\psi_h(\cdot-hj)\rangle=\delta_{jk}.
\]
Thus, for \(S=\sum_j a_jG(\cdot-hj)\),
\[
a_j=\langle S,\psi_h(\cdot-hj)\rangle.
\]

For \(0<p\le1\), Jensen's inequality for the concave function \(u\mapsto u^p\) gives
\[
|a_j|^p
\le \|\psi_h\|_1^{p-1}
\int_{\mathbb R^d}|S(x)|^p|\psi_h(x-hj)|\,dx.
\]
Summing in \(j\), and using the bounded periodization
\(\sup_x\sum_j|\psi_h(x-hj)|<\infty\), proves the lattice-uniform coefficient estimate
\[
\boxed{\quad
\|a\|_{\ell^p}\le C_{\kappa,p,d}\|S\|_{L^p}
\le C_{\kappa,p,d}\|S\|_{H_p}.
\quad} \tag{4}
\]
The constant is independent of the number and placement of the nonzero coefficients.

This immediately settles the high-frequency half of the desired Bernstein estimate. Let \(\varphi_\nu\) be a smooth annular Littlewood--Paley decomposition, with \(\nu\ge0\) denoting frequencies \(|\xi|\asymp2^\nu\). Since \(\widehat G\) is Gaussian,
\[
\sum_{\nu\ge0}2^{\nu s\tau}
\|\varphi_\nu*G\|_{L^\tau}^{\tau}<\infty.
\]
Using \(0<\tau<1\), translation invariance, and subadditivity,
\[
\begin{aligned}
\sum_{\nu\ge0}2^{\nu s\tau}\|\varphi_\nu*S\|_{L^\tau}^{\tau}
&\le
\sum_j|a_j|^\tau
\sum_{\nu\ge0}2^{\nu s\tau}\|\varphi_\nu*G\|_{L^\tau}^{\tau}\\
&\le C\|a\|_{\ell^\tau}^{\tau}\\
&\le C n^{1-\tau/p}\|a\|_{\ell^p}^{\tau}\\
&\le C_{\kappa,p,d,s}n^{s\tau/d}\|S\|_{H_p}^{\tau}.
\end{aligned}
\]
Consequently,
\[
\boxed{\quad
\left(\sum_{\nu\ge0}2^{\nu s\tau}
\|\varphi_\nu*S\|_{L^\tau}^{\tau}\right)^{1/\tau}
\le C_{\kappa,p,d,s}n^{s/d}\|S\|_{H_p}.
\quad} \tag{5}
\]
No vanishing-moment assumption is needed for (4)--(5). The unresolved part of the target is entirely the low-frequency tail \(\nu<0\), where the moment cancellations must be exploited uniformly in \(n\).

## What this does and does not prove

Equation (3) sharpens the scale-aggregation step in the fixed-budget proof. If the local moment-to-maximal-function comparison and the Littlewood--Paley upper comparison could both be made uniform in \(n\) for the fixed lattice, (3) would give the required \(n^{s/d}\) dependence.

That uniformity is **not** established here. Agent 19's current proof uses finite-dimensional compactness and distribution-interpolation constants \(C_n\). The lattice spacing alone does not make the raw-moment lower comparison uniform. The following example explains why.

Fix \(h=1/\kappa\) and let
\[
\mu_m=\sum_{j=0}^{m}(-1)^j\binom mj\,\delta_{jh e_1}.
\]
The finite-difference identities give
\[
\int x_1^k\,d\mu_m=0\quad(k<m),\qquad
\int x_1^m\,d\mu_m=(-1)^m m!h^m.
\]
For any bounded function \(F\),
\[
\|F*\mu_m\|_\infty
\le \sum_{j=0}^m\binom mj\|F\|_\infty
=2^m\|F\|_\infty.
\]
Thus, at any fixed smoothing scale,
\[
\frac{\|F*\mu_m\|_\infty}{m!h^m}
\le \|F\|_\infty\frac{2^m}{m!h^m}
\longrightarrow0
\qquad(m\to\infty).
\]
For \(m>\gamma\), these are admissible Gaussian Hardy sums with \(m+1\) lattice atoms. Hence a lower estimate of a fixed-scale smoothed supremum by the *raw* maximum moment cannot have a positive constant independent of the atom count, even on a fixed lattice.

This is **not** a counterexample to the desired Bernstein inequality: the high-frequency part of the finite difference is also seen by the Hardy and Besov norms. It rules out only the naive step of replacing the \(C_n\) in the raw-moment compactness lemma by a constant depending on \(\kappa\) without changing the local norm.

## Refined low-frequency route: fixed-order moments on a dyadic tree

The \(C_n\) compactness loss in the fixed-budget proof comes from retaining all moments through degree \(|C|-1\). For the Littlewood--Paley upper estimate at a scale \(t\), this is more than is needed: only Taylor terms through
\[
K=\lfloor\gamma\rfloor
\]
are needed. The remainder is controlled by the coefficient mass and has scale exponent
\[
\gamma-(K+1)<0,
\]
separated from zero by the same nonresonance gap. Thus a candidate local envelope on a cluster \(Q\) of diameter \(O(t)\) is
\[
E_Q(t)=
\max_{|\alpha|\le K}
t^{\gamma-|\alpha|}|M_{Q,\alpha}|
+
t^{\gamma-K-1}\sum_{a_i\in Q}|c_i|.
\]
All exponents in this finite envelope are separated from zero, and its number of moment coordinates depends only on \(d,p\), not on the number of atoms.

This suggests replacing the single-linkage clusters (whose diameter can be \(|Q|t\)) by occupied dyadic cubes of side \(t\), which have diameter \(O_d(t)\). Along a unary chain of the occupied-cube tree, the atom subset and its moments are fixed, so the geometric-envelope lemma applies. After compressing unary chains, the tree has \(n\) leaves and at most \(n-1\) branching nodes.

For a fixed-degree local moment, Gaussian deconvolution gives a natural test. If
\[
f_{Q,\alpha,t}(x)=
\eta_{Q,t}(x)(x-a_Q)^\alpha
\]
with a Gaussian cutoff \(\eta_{Q,t}\) of width \(Rt\), then
\[
\widehat{\phi_{Q,\alpha,t}}(\xi)
=
\frac{\widehat f_{Q,\alpha,t}(\xi)}{\widehat G(\xi)}
\]
is Schwartz for \(R>1\) and \(t\ge1\): the numerator has Gaussian Fourier decay \(e^{-R^2t^2|\xi|^2/4}\), which dominates the factor \(e^{|\xi|^2/4}\) from division by \(\widehat G\). The test has the scale \(t^{|\alpha|-\gamma}\) in the Hardy--Campanato dual norm, and its pairing with \(S\) gives a smoothly weighted local moment. A smooth Gaussian partition of unity can be used to keep these weighted clusters at bounded overlap. The coefficient-mass remainder is controlled by the uniform coefficient estimate (4).

An exact coefficient-test alternative is available from a Strang--Fix dual. Put \(T=2\pi/h\), choose \(a>1/4\) and \(M\ge K+2\), and define
\[
\Phi_h(\xi)=e^{-a|\xi|^2}
\prod_{r=1}^d
\left(\frac{\sin(\pi\xi_r/T)}{\pi\xi_r/T}\right)^{2M},
\quad
D_h(\xi)=\sum_{\ell\in\mathbb Z^d}\Phi_h(\xi+T\ell),
\quad
\chi_h(\xi)=\frac{\Phi_h(\xi)}{D_h(\xi)}.
\]
Then \(D_h\) is positive, smooth and periodic, \(\sum_\ell\chi_h(\xi+T\ell)=1\), and \(\chi_h\) has zeros of order \(2M\) at all nonzero reciprocal-lattice points. The generator
\[
\widehat{\psi_h}(\xi)=h^d\frac{\chi_h(\xi)}{\widehat G(\xi)}
\]
is Schwartz, biorthogonal to the Gaussian translates, and satisfies the Strang--Fix conditions through degree \(2M-1\). Consequently the quasi-interpolant
\[
Q_h f(x)=\sum_{j\in\mathbb Z^d}f(hj)\psi_h(x-hj)
\]
reproduces polynomials through degree \(2M-1\), up to the fixed normalization \(1/\widehat G(0)\). Applying \(Q_h\) to a smooth cutoff times a degree-\(\le K\) polynomial gives exact coefficient pairings and an approximation error of order \(O_\kappa(t^{k-2M})\). This offers a concrete way to realize the local tests without a hard cube boundary; its Campanato bound and tree packing still require proof.

The tree-packing mechanism needed to finish this route is now explicit. A branching parent whose children do not all contain atoms has an empty child cube of volume comparable to the parent scale; a local maximal-function test there can pay for the parent endpoint. If every child is occupied, the parent moment vector is a bounded triangular combination of the child moment vectors:
\[
M_{Q,\alpha}
=
\sum_{Q'\text{ child of }Q}
\sum_{\beta\le\alpha}
\binom{\alpha}{\beta}
(a_{Q'}-a_Q)^{\alpha-\beta}M_{Q',\beta}.
\]
Such a parent can be charged to its children. The empty-child regions of the remaining branching nodes are disjoint down the tree. If this charging is made quantitative for the weighted local moments and the LP block decomposition, the \(O(n)\) chains, the geometric envelope, and \(\ell^\tau/\ell^p\) embedding give the target \(n^{s/d}\) factor.

This is a proof strategy, not an established theorem: the uniform local maximal-function lower bound for the weighted moments and the vector-valued tree-packing estimate remain to be proved. At the bottom scale (tasymp1), each dyadic cube contains only (O_kappa(1)) lattice sites, so its leaf contribution can be charged to the coefficient estimate (4).

## Remaining analytic obligation

The open step is to control the low-frequency tail by a lattice-uniform quantity that simultaneously:

1. controls the annular Littlewood--Paley block from above;
2. is controlled below by the Hardy maximal function with constants depending on \(\kappa,p,d\), but not on the number of atoms;
3. retains enough scale structure for the nonresonant geometric aggregation (1)--(3).

A discrete spectral or cardinal-interpolation norm adapted to the positive periodized Gaussian symbol is a plausible direction, as is a stable decomposition into bounded-support moment-cancelling circuits. Neither route is proved here. Until one is, the fixed-width \(n\)-uniform lattice bound remains open.