# Heterogeneous fractional gap kernels and universal padding of reciprocal-power obstructions

Agent 2, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Two analytic extensions of the rational transmutation program. The physical long-interval potential and original Conj.10.6 remain open. Independent mathematical review and scoped priority pending.

## 1. Heterogeneous-kernel theorem

Take \(\gamma>1\), \(\gamma\le p\le2\gamma\), \(m\ge1\), and arbitrary real shapes \(\nu_i\ge\gamma\), \(0\le i\le m\). Let \(B=\sum_i\nu_i-\gamma\), \(c_i>0\), \(D=\sum_i c_i d_i\), and
\[
 {\cal H}_n[W]=\Gamma(pn+\gamma)
 \sum_{n_0+\cdots+n_m=n}\int_{\Delta_m}
 W(\mathbf d)\prod_i\frac{d_i^{pn_i+\nu_i-1}}{\Gamma(pn_i+\nu_i)}\,d\mathbf d.
\]
Then \({\cal H}_n[D^{-B}]\) is a positive compact moment sequence with strictly positive density on \((0,1)\). Its radial density is jointly strictly completely monotone in \(x_i=c_i^\gamma\), after removing the universal positive radial weight. More generally, for a subset \(J\) of distinct duration indices and \(0\le b\le B+|J|\),
\[
 {\cal H}_n\left[D^{-b}\prod_{i\in J}d_i\right]
\]
has a positive compact law with positive interior density. For unweighted \(D^{-b}\) the bound improves to \(b\le B+1\).

Thus the common gap shape need not equal the output normalization. For example, take all gap shapes equal to \(2\) in the gap-three model but normalize with \(\Gamma(3n+3/2)\). The full all-node rational theorem now covers powers \(b\le2m+3/2\), rather than \(2m+1\) for the original \(\Gamma(3n+2)\) normalization. This is a different, weaker normalization and is not a claim that the original \(2m+3/2\) model is positive. Feynman parameters also give the corresponding heterogeneous switch-factor theorem.

### 1.1 Exact reduction and factorization

As in the [fractional theorem](overlap-one-fractional-rational-transmutation-agent2.md), use a positive beta integral of denominator power \(P=pn+\sum_i\nu_i\), followed by the projective Dirichlet integral:
\[
 {\cal H}_n[D^{-B}]
 =\frac1{\Gamma(B)}\int_0^\infty t^{pn+\gamma-1}
 \sum_{\sum_i n_i=n}\prod_i(t+c_i)^{-pn_i-\nu_i}\,dt .
\]
For distinct nodes apply complete homogeneous partial fractions at \((t/(t+c_i))^p\), and in term \(j\) substitute \(r=t/(t+c_j)\). The result is
\[
 {\cal H}_n[D^{-B}]
 =\frac1{\Gamma(B)}\int_0^1 r^{pn+\gamma-1}(1-r)^{B-m-1}
 S(r;\mathbf c)\,dr ,
\]
where
\[
 S(r;\mathbf c)=\sum_j c_j^{\gamma-\nu_j}
 \prod_{i\ne j}\frac{(1-r)D_{ij}^{p-\nu_i}}{D_{ij}^p-c_j^p},
 \qquad D_{ij}=(1-r)c_i+rc_j.
\]
Indeed the \(j\)-th distinguished factor \(t^{\gamma-1}(t+c_j)^{-\nu_j}dt\) becomes \(r^{\gamma-1}(1-r)^{\nu_j-\gamma-1} c_j^{\gamma-\nu_j}dr\), and the other factors contribute powers \((1-r)^{\nu_i}\) before extracting \(m\) factors \(1-r\) into the density. Since \(B\ge m\gamma>m\), the displayed weight is integrable.

Fix \(a=r/(1-r)>0\) and define
\[
 R_0(z)=\frac{(1-y^\gamma)(1+ay)^{p-\gamma}}{(1+ay)^p-(1+a)^py^p},
 \quad y=z^{1/\gamma},\qquad
 R_i(z)=R_0(z)(1+ay)^{-(\nu_i-\gamma)}.
\]
The scalar theorem already proves \(R_0\) Stieltjes with \(R_0(0)=1\) and a strictly positive Stieltjes density. Set \(x_i=c_i^\gamma\), \(\delta_i=\nu_i-\gamma\ge0\), \(\beta_i=\delta_i/\gamma\). Direct factorization yields
\[
 \frac{(1-r)D_{ij}^{p-\nu_i}}{D_{ij}^p-c_j^p}
 =(1+a)^{\nu_i-1} c_i^{\gamma-\nu_i}
 \frac{R_i(x_j/x_i)}{x_i-x_j}.
\]
Since \(R_j(1)=\gamma/[p(1+a)^{\nu_j-1}]\), the remaining distinguished factor is independent of \(j\) after multiplication. Hence
\[
 S(r;\mathbf c)=\frac p\gamma (1+a)^{\sum_i(\nu_i-1)}
 \left(\prod_i x_i^{-\beta_i}\right)
 (-1)^m[x_0,\ldots,x_m]\prod_i R_i(z/x_i).
 \tag{1}
\]
In particular each \(R_i\) is completely monotone: the extra factor is the composition of \(z^{1/\gamma}\), a Bernstein function, with a completely monotone function. Hermite–Genocchi already proves positivity of the divided difference. The stronger joint complete monotonicity requires the prefactor in (1), and is proved next.

### 1.2 Gamma–stable compensation lemma

Put \(\alpha=1/\gamma\in(0,1)\). For \(\delta>0\), the function \((1+a z^\alpha)^{-\delta}\) is the Laplace transform of a positive random variable \(H\) whose density satisfies
\[
 f_H(v)=v^{\alpha\delta-1}h(v),\qquad h\text{ completely monotone on }(0,\infty).
 \tag{2}
\]
To see this, take a positive \(\alpha\)-stable variable \(U\), \(\mathbb E e^{-zU}=e^{-z^\alpha}\), and an independent unit-rate gamma variable \(T\) of shape \(\delta\). Such \(U\) exists directly from the positive Lévy integral for \(z^\alpha\) by truncating the Lévy measure, taking compound Poisson laws and their tight weak limit; its probability of zero is zero by its Laplace transform. Then \(H=U(aT)^{1/\alpha}\) has the claimed Laplace transform. Conditioning on \(U\) and changing the gamma variable gives
\[
 h(v)=\frac{\alpha}{a^\delta\Gamma(\delta)}
 \mathbb E\left[U^{-\alpha\delta}
             e^{-v^\alpha/(aU^\alpha)}\right].
\]
The integrand is completely monotone as a function of \(v\), using the stable Laplace transform again. The mixture is finite for \(v>0\) (the exponential controls \(U\downarrow0\)). This proves (2) without a special-function sign assumption.

Write \(R_0\) as the Laplace transform of a mixture of exponentials and a possible atom at zero, using its Stieltjes representation normalized at zero. Let \(Z_i\) be a variable with transform \(R_i\), namely the independent sum of that mixture and \(H\) with \(\delta=\delta_i\), or simply the mixture if \(\delta_i=0\). For \(\beta_i>0\) the density of \(Z_i\) satisfies
\[
 f_{Z_i}(v)=v^{\beta_i}g_i(v),\qquad g_i\text{ completely monotone}.
 \tag{3}
\]
Indeed convolution of \(v^{\beta_i-1}h(v)\) with the completely monotone exponential-mixture density \(g_0(v)\) equals
\[
 v^{\beta_i}\int_0^1 t^{\beta_i-1}h(vt)g_0(v(1-t))\,dt.
\]
The possible atom at zero of the mixture contributes a positive multiple of \(v^{\beta_i-1}h(v)\), also of form (3) since \(v^{-1}h(v)\) is completely monotone. All these positive mixtures are finite at positive arguments; this follows either from the convolution, split at \(v/2\), or its locally finite Laplace representation. For \(\beta_i=0\), use directly the mixture density and its possible atom.

For each \(i\) let
\[
 K_i(v)=e^v\,\mathbb E[e^{-Z_i}1_{\{Z_i\ge v\}}],
\]
the density of \(Z_i-\mathrm{Exp}(1)\) (values at zero do not matter). If \(v<0\), it equals \(R_i(1)e^v\). For \(v>0\), (3) gives
\[
 v^{-\beta_i}K_i(v)=\int_0^\infty e^{-w}(1+w/v)^{\beta_i}g_i(v+w)\,dw .
\]
This is completely monotone: \(\log(1+w/v)=\int_0^w(v+t)^{-1}dt\) is completely monotone for fixed \(w\ge0\), and its exponential with nonnegative coefficient is completely monotone by its positive power series. Products and positive mixtures preserve the property. The same proof for \(\beta_i=0\) uses the exponential-mixture density, since its atom does not contribute at positive \(v\). The functions on the positive half-axis are positive and tend to zero at infinity, since \(K_i(v)\le\Pr(Z_i\ge v)\); their positive Laplace representations consequently have no mass at zero.

The [hyperplane lemma](overlap-one-joint-node-transmutation-agent2.md) generalizes immediately to the different completely monotone transforms \(R_i\): the divided difference in (1) is the density at zero of \(\sum_i(Z_i/x_i-F_i)\) divided by \(\prod x_i\), with independent \(F_i\sim\mathrm{Exp}(x_i)\). By convolution it equals
\[
 \int_{\mathbb R^m}\prod_i K_i(x_i u_i)\,du_0\cdots du_{m-1},
 \qquad u_m=-\sum_{i<m}u_i .
\]
The proof uses the same elementary exponential convolution and Hermite–Genocchi identity, requiring only that the \(R_i\) are normalized Laplace transforms. Including the compensating factor \(\prod_i x_i^{-\beta_i}\) in (1), each hyperplane kernel is completely monotone in \(x_i>0\) for fixed \(u_i\ne0\): on the negative half-axis this is immediate; on the positive half-axis it is the preceding lemma with scale \(u_i\). Tonelli and the finiteness of the divided difference at positive nodes give a joint positive Laplace representation and justify all differentiated identities. Every mixed derivative has strict alternating sign, by the mixed-sign region of positive hyperplane measure and the strict positivity of each nonzero-rate Laplace representation.

This proves joint strict complete monotonicity for the heterogeneous density itself, with the factor \(\prod x_i^{-\beta_i}\) essential to the argument. Its homogeneity in the \(x_i\) is \(-B/\gamma\).

### 1.3 Numerator extension

For distinct indices \(J\), the chain rule transfers the alternating signs to \(\partial_{\mathbf c_J}S\). Differentiating the original simplex and radial formulas gives exactly the numerator \((B)_{|J|}\prod_{i\in J}d_i\) and denominator \(D^{B+|J|}\). The same uniform derivative bounds for distinct nodes and confluent compact limits used in the [joint-node theorem](overlap-one-joint-node-transmutation-agent2.md) apply here; in particular each factor \((1-r)/(D_{ij}^p-c_j^p)\) extends smoothly at \(r=1\) after cancellation, and the weight exponent \(B-m-1>-1\). Decreasing the exponent to any \(0<b<B+|J|\) follows by positive common-node translation with the beta integral; \(b=0\) follows with all nodes one. The positive representing measure has support \([0,1]\), and strict interior density follows from the interior derivative signs and compact-node limits. Summing singleton numerator laws gives the unweighted extension \(b\le B+1\). All formulas use ordinary simplex coordinate measure and include coincident nodes.

## 2. Padding theorem for negative all-node examples

This theorem concerns the common-shape model with normalization \(\Gamma(pn+\nu)\), \(\nu>1\), \(p>0\), not necessarily the positive fractional range. Put
\[
 C^{(b)}_{n,m}(\mathbf c)=\Gamma(pn+\nu)\sum_{\sum n_i=n}
 \int_{\Delta_m}\frac{\prod_i d_i^{pn_i+\nu-1}/\Gamma(pn_i+\nu)}
 {(\sum_i c_i d_i)^b}\,d\mathbf d.
\]
If for some \(k\ge1\) and \(b'=\nu k+\eta>0\) a positive node vector of size \(k+1\) gives a non-Stieltjes sequence \(C^{(b')}_{n,k}\), then for every \(m\ge k\) there is a positive node vector of size \(m+1\) giving a non-Stieltjes sequence with exponent \(b=\nu m+\eta\). The excess \(\eta\) may be real. More precisely let \(s=m-k\), and append nodes \(M v_1,\ldots,M v_s\) with fixed \(v_i>0\), \(M\to\infty\). Then for each fixed \(n\),
\[
 \lim_{M\to\infty} M^{\nu s}C^{(b)}_{n,m}
 (c_0,\ldots,c_k,Mv_1,\ldots,Mv_s)
 =\frac{\Gamma(b')}{\Gamma(b)}\prod_{j=1}^s v_j^{-\nu}
 C^{(b')}_{n,k}(c_0,\ldots,c_k).
 \tag{4}
\]

**Proof.** Write the last \(s\) durations as \(e_j/M\), \(E=\sum_j e_j\). Write the first \(k+1\) durations as \((1-E/M)w_i\) with \(w\in\Delta_k\). The Jacobian is \(M^{-s}(1-E/M)^k\). Multiplying by \(M^{\nu s}\) leaves the factors \(M^{-p\sum_{j>k}n_j}\), equivalently powers \((e_j/M)^{pn_j}\), in the composition term, besides \(e_j^{\nu-1}\). At a fixed \(e,w\) only terms with all appended \(n_j=0\) survive. The denominator tends to \(D_0(w)+\sum v_j e_j\), \(D_0=\sum_{i=0}^k c_i w_i\). For dominated convergence, the domain \(E<M\) gives \(e_j/M\le1\), all small-duration factors and the remaining Jacobian factor are bounded by one (since \(\nu>1\)), and for \(M\ge1\) the denominator is bounded below by \(c_*(1+E)\) with a fixed \(c_*>0\) depending only on the nodes and \(v_j\). Indeed for \(E\le M/2\) use \(\min c_i/2+\min v_j E\), and for \(E>M/2\) use \(\min v_j E\) and \(E>1/2\). The majorant \(\prod e_j^{\nu-1}(1+E)^{-b}\) is integrable on the positive orthant precisely when \(b>\nu s\), which holds because \(b'>0\). Integrating the limit in \(e_j\) with the elementary gamma integral for the denominator gives \(\Gamma(b')/\Gamma(b)\prod v_j^{-\nu}D_0^{-b'}\), including the cancelling \(\Gamma(\nu)\) factors from the appended durations. The remaining composition sum is exactly (4).

Every such sequence is bounded in \(n\): the constant-denominator simplex integral is \(\binom{n+m}{m}\Gamma(pn+\nu)/\Gamma(pn+(m+1)\nu)=O((n+1)^{-m(\nu-1)})\), and \(D^{-b}\le(\min c_i)^{-b}\). Thus if it is Stieltjes it has a representing measure on \([0,1]\). The Hausdorff moment cone is closed under pointwise finite-mass limits. If every sufficiently large \(M\) gave positivity, (4) would give a positive law for the negative starting example. More strongly a fixed violated finite Hausdorff difference in the starting sequence remains violated for all sufficiently large \(M\) after scaling. This proves the theorem, with distinct appended nodes if desired.

### 2.1 Consequences for gap three

The earlier [first-insertion threshold](overlap-one-physical-local-and-cubic-obstruction-agent2.md) gives a precise \(\beta_*=1+k_*\in(5,6)\), where \(k_*\in(4,5)\) is the unique root
\[
 2^{-k_*}\cos((k_*-2)\pi/6)
 =\sin^{k_*+1}(\pi/[6(k_*+1)]) .
\]
At \(p=3,\nu=2,m=1\) universal positivity holds exactly for reciprocal exponent \(0<\beta\le\beta_*\). Applying (4) at \(k=1\) shows:

**For every \(m\ge1\), the universal all-node positivity assertion fails for every real excess \(\eta>\beta_*-2\). In particular four extra reciprocal powers already fail at every insertion order, improving the earlier five-extra-power obstruction.**

For an explicit rational starting witness at four extra powers, take \(m=1\), \(c=(1,10^7)\), \(r=3/4\). Using the common-node translation formula from the earlier obstruction theorem, exact rational arithmetic gives
\[
 -1/7<10^{42}[s^4]S_1(3/4;c-s)<-1/9<0.
\]
For reproducibility use \(D=(1-r)y+rx,\ Q=D^2+Dx+x^2\), \(z_0=D/Q\), \(z_1=(3(D+x)z_0-1)/Q\), \(z_h=(3(D+x)z_{h-1}-3z_{h-2})/Q\). Sum \(z_4/(y-x)\) over the two ordered node choices. The sign is negative by integer cross multiplication. The translated density is negative on an open radial interval, hence no Stieltjes representation by compact uniqueness. The padding theorem then supplies examples in every higher order without requiring an explicit upper bound on the appended nodes.

Combining the [joint-node theorem](overlap-one-joint-node-transmutation-agent2.md) and this padding result, the still-unknown common-shape universal excess interval at every order \(m\ge2\) lies between the proved positive excess \(1\) and the upper bound \(\beta_*-2\in(3,4)\). In particular the integer excesses 2 and 3, not 4, are the relevant remaining cases. Positive universal ranges are downward closed by the positive beta mixture. These are all-node companion obstructions, not direct negative physical-potential insertions or a disproof of original Conj.10.6.

## 3. Status

Heterogeneous gamma-shape positivity and joint powered-node monotonicity are exact all-order theorems, with the compensation lemma providing the additional positive representation. Padding transfers any low-order non-Stieltjes witness to all higher orders at fixed real reciprocal excess and strengthens the known obstruction. The physical \(q=a^2-a'\) still requires a genuine signed-potential or endpoint-averaging argument; neither theorem assumes that \(q\) belongs to the positive affine inverse-power cone. No original-problem increment.
