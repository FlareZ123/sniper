# Uniform strict entropy gap for alternating-chord representations

Agent9, 2026-12-02, Issue #1956. Companion to [the alternating-chord lower bound](alternating-chord-entropy-agent9.md) and [the exact odd-palette strict gap](strict-alternating-entropy-agent9.md). This is an all-palette analytic improvement, not a claim that the original four Haslegrave questions gain an additional solution. Independent mathematical review and wider priority remain pending.

## Statement

For every set \(P\) of \(t\ge1000\) distinct real numbers, let \(M(P)\) be the doubled alternating closing/nonclosing path-word transfer matrix defined below. Then

\[
 \rho(M(P))< e^{-10^{-15}}\frac{t-1}{2}.
\]

Consequently for every integer \(s\ge21\), the unrestricted connected bipartite exclusive-index extremum satisfies

\[
 B(s)>1+e^{10^{-15}}2^{(s-1)/2}.
\]

In particular \(\liminf_{s\to\infty} B(s)/2^{s/2}\ge e^{10^{-15}}/\sqrt2>1/\sqrt2\). The explicit constant is deliberately conservative; the main point is a **uniform**, size-independent gap, unlike a fixed-size determinant bound. The remaining factor of order \(s\), and the exact unrestricted three-sum extremum, remain unresolved.

## 1. Stationary entropy of the transfer graph

For ordered distinct palette elements \((a,b)\), a transition to \((b,c)\), \(c\ne b\), closes if \(a-b+c\in P\). Denote the closing and nonclosing zero-one matrices by \(E,N\). Put \(D=t-1\). Their row and column sums agree at each state and equal respectively

\[
 r(a,b)=|P\cap(P+b-a)|-1,\qquad q(a,b)=D-r(a,b).
\]

Indeed the outgoing closing count is the overlap count less the excluded choice \(c=b\); the incoming closing count is the same overlap count after translation, less the excluded first color \(a\). The nonclosing degrees are the complements. Both \(r\) and \(q\) are symmetric in \(a,b\).

The doubled matrix \(M=\left(\begin{smallmatrix}0&E\\N&0\end{smallmatrix}\right)\) on states \((i,a,b)\) has edges alternating the two transition types. At every state the product of indegree and outdegree is \(rq\). The map \(R(i,a,b)=(1-i,b,a)\) reverses edges.

Assume for contradiction that \(\rho(M)\ge (D/2)e^{-\eta_0}\), where \(\eta_0=10^{-15}\). There is a stationary probability flow on directed edges with conditional entropy at least \(\log\rho(M)\) (all logarithms natural), and we may choose one invariant under edge reversal \((x,y)\mapsto(Ry,Rx)\). Here is a construction. Choose a strongly connected component attaining the positive spectral radius, with positive right and left Perron eigenvectors \(v,w\). On that component take transition probability \(M_{xy}v_y/(\rho v_x)\) and stationary probability proportional to \(w_xv_x\). The transition entropy is \(\log\rho\), since the mean of \(\log v_x-\log v_y\) vanishes by stationarity. Extend by zero off the component. Reverse the flow by the given involution, and average the two flows. This keeps both marginals equal and makes the flow reversal-invariant. Conditional entropy is concave in the joint flow: rowwise this follows from concavity of Shannon entropy applied to the two conditional distributions with weights proportional to their row masses. Reversal preserves conditional entropy because the two marginals agree. Thus the averaged flow has entropy \(h\ge\log\rho\).

Write \(\pi_x\) for its stationary mass, \(p_x\) and \(\widehat p_x\) for its forward and reverse conditional transition laws, and \(d_o(x),d_i(x)\) for the degrees in the *full* transfer graph. Positive-mass states have both degrees positive. Let \(U_o(x),U_i(x)\) be uniform distributions on the respective neighbors. Relative entropy satisfies

\[
 \log d_o(x)-H(p_x)=D_{\rm KL}(p_x\|U_o(x)),
\]

and similarly in reverse. Stationarity gives equal forward/reverse conditional entropy. Hence the deficit \(\eta=\log(D/2)-h\) obeys the identity

\[
 \eta=\sum_x\pi_x\left(\log(D/2)-\tfrac12\log(rq)\right)
 +\tfrac12\sum_x\pi_x\left(D_{\rm KL}(p_x\|U_o(x))+D_{\rm KL}(\widehat p_x\|U_i(x))\right).
\]

All terms are nonnegative, so \(0\le\eta\le\eta_0\). For \(z=r/D-1/2\), the first term inside the sum is \(-\tfrac12\log(1-4z^2)\ge2z^2\). Choose \(\delta=1/2000\), and call a pair or either of its doubled states good when \(|z|\le\delta\). Then

\[
 \pi(\text{bad})\le\eta/(2\delta^2),\qquad
 \sum_x\pi_x\operatorname{TV}(p_x,U_o(x))\le\sqrt\eta.
\]

The second inequality follows from the forward relative-entropy sum at most \(2\eta\), Cauchy--Schwarz, and \(D_{\rm KL}(p\|u)\ge2\operatorname{TV}(p,u)^2\). For completeness the latter follows by partitioning into \(A=\{p_j\ge u_j\}\) and its complement, using the log-sum inequality (convexity of \(x\log x\)). For the resulting binary relative entropy as a function of its first probability, the second derivative is \(1/a+1/(1-a)\ge4\), and both the function and first derivative vanish at the reference probability. Boundary cases follow by continuity or infinite divergence.

## 2. Near-uniformity in each local closing/nonclosing bundle

Each layer has stationary mass \(1/2\). Let \(\sigma(a,b)=2\pi_{(0,a,b)}\), with marginals \(\nu(a)=\sum_b\sigma(a,b)\), \(\mu(b)=\sum_a\sigma(a,b)\). Reversal invariance says that the normalized layer-1 law at \((b,a)\) is \(\sigma(a,b)\).

At a fixed middle color \(b\) in a closing transition, let \(\alpha_b(a)=\sigma(a,b)/\mu(b)\) when \(\mu(b)>0\). The input color \(a\) and output color \(c\) both have law \(\alpha_b\) conditional on the middle color: this follows from stationarity and reversal. Similarly in a nonclosing transition with middle color \(b\), both input and output colors have law \(\beta_b(a)=\sigma(b,a)/\nu(b)\), when \(\nu(b)>0\).

For the closing bundle at \(b\), let \(e_b\) be the \(\alpha_b\)-mass of bad input pairs plus the \(\alpha_b\)-average total-variation distance of the actual transition law from the uniform distribution on the full closing neighbors. Define \(f_b\) for the nonclosing bundle analogously with \(\beta_b\). Zero-mass bundles may be ignored. Put

\[
 e=\sum_b\mu(b)e_b,\quad f=\sum_b\nu(b)f_b,\quad \mathcal E=e+f.
\]

The two layers each have mass \(1/2\), so the bounds of Section 1 imply

\[
 \mathcal E\le\eta/\delta^2+2\sqrt\eta<7\cdot10^{-8}.
\]

Every good input state's full outdegree is at least \((1/2-\delta)D\). Write \(K=1/((1/2-\delta)D)\). Thus for every subset \(W\subseteq P\), uniform outgoing probability into \(W\) is at most \(K|W|\) from a good state. Adding the corresponding total-variation error, and allowing probability 1 from each bad state, gives

\[
 \alpha_b(W)\le K|W|+e_b,\qquad \beta_b(W)\le K|W|+f_b.
\]

Here stationarity identifies the output laws with the respective input laws. Averaging over middle colors also gives marginal caps

\[
 \nu(W)\le K|W|+e,\qquad \mu(W)\le K|W|+f.
\]

## 3. Palette order forces almost disjoint middle-color distributions

For a palette element \(b\), let \(G_b\subseteq P\setminus\{b\}\) consist of its good partners, and \(H_b=(P\setminus\{b\})\setminus G_b\). The closing relation at middle \(b\) on its other colors is \(a+c-b\in P\); the nonclosing relation is its complement. Write \(E_b(a,H_b)\), \(N_b(a,H_b)\) for their respective numbers of neighbors in \(H_b\).

For the closing bundle with positive mass, stationarity and the definition of total variation give

\[
 \sum_{a\in G_b}\alpha_b(a)\frac{E_b(a,H_b)}{r(a,b)}
 \le\alpha_b(H_b)+\sum_a\alpha_b(a)\operatorname{TV}(p_{(0,a,b)},U_o((0,a,b)))=e_b.
\]

The inequality is valid because the uniform closing probability into \(H_b\) differs from the actual probability by at most total variation, and the actual output has law \(\alpha_b\). The same proof for nonclosing gives the analogous inequality with \(\beta_b,N_b,q,f_b\). Since degrees are at most \(D\), the corresponding average neighbor *counts* over good input pairs are at most \(De_b,Df_b\).

Choose \(\gamma=3/500\). If \(|H_b|\ge\gamma D\) and both middle-color masses are positive, define

\[
 A_b=\{a\in G_b:E_b(a,H_b)\le |H_b|/3\},\qquad
 C_b=\{a\in G_b:N_b(a,H_b)\le |H_b|/3\}.
\]

These sets are disjoint, since the two counts add to \(|H_b|\). Markov's inequality and bad input masses yield \(\alpha_b(A_b)\ge1-(1+3/\gamma)e_b\) and \(\beta_b(C_b)\ge1-(1+3/\gamma)f_b\). Applying the local caps from Section 2,

\[
 2-(2+3/\gamma)(e_b+f_b)
 \le K(|A_b|+|C_b|)\le\frac{1-\gamma}{1/2-\delta}.
\]

Consequently \(e_b+f_b\ge1/C\), where

\[
 C=\frac{(2+3/\gamma)(1/2-\delta)}{\gamma-2\delta}=250749/5<50200.
\]

This controls the overlap mass on large-bad-set colors:

\[
 \sum_{b:|H_b|\ge\gamma D}\min(\mu(b),\nu(b))\le C\mathcal E.
\]

Terms with a zero marginal vanish; for the other terms multiply the lower bound on \(e_b+f_b\) by the minimum marginal and then sum.

For small-bad-set colors use a rank bound. Number palette positions from 0 to \(D\). For \(a<b\) with rank gap \(j\), the graph on \(P\) with links \(x\to x+(b-a)\) is a disjoint union of increasing paths. It has \(t-|P\cap(P+b-a)|\) components. The \(j+1\) palette elements in \([a,b]\) belong to at least \(j\) different components: the endpoints share one and all interior points are in distinct other components, since differences within the interval strictly between 0 and \(b-a\) cannot be multiples of \(b-a\). Thus for a good pair the rank gap is at most

\[
 t-|P\cap(P+b-a)|=D-r(a,b)\le(1/2+\delta)D.
\]

If \(b\) has rank \(j\) and \(|H_b|<\gamma D\), each rank farther than \((1/2+\delta)D\) from \(j\) is bad. The counts at the two ends imply \(|j-D/2|<(\delta+\gamma)D\) (rounding only reduces the possible interval). Therefore there are at most \(2(\delta+\gamma)D+1\) such colors. Their total overlap mass is at most their \(\mu\)-mass and hence at most \(K(2(\delta+\gamma)D+1)+f\).

Combining both parts, and using \(D\ge999\), we have the exact numerical bounds

\[
 \omega:=\sum_b\min(\mu(b),\nu(b))
 \le K(2(\delta+\gamma)D+1)+(C+1)\mathcal E<0.032,
 \qquad \lambda:=Kt-2<0.0041.
\]

The constants can be checked at \(D=999\), where the displayed bounds are largest. For example \(K(2(\delta+\gamma)D+1)\le27974/998001<0.0281\) and \(\lambda\le3998/998001\). A rational-arithmetic check is provided in the companion script.

## 4. Two almost-uniform half-palettes

Partition \(P=U\sqcup V\) by \(U=\{a:\nu(a)\ge\mu(a)\}\) and \(V=P\setminus U\). Then \(\nu(V)+\mu(U)=\omega\). The marginal caps give

\[
 K|U|\ge1-\nu(V)-e,\quad K|V|\ge1-\mu(U)-f.
\]

Consequently \(K|U|-1\le\lambda+\mu(U)+f\) and \(K|V|-1\le\lambda+\nu(V)+e\). Both sets are nonempty; indeed \(K|U|>0.9679\), so \(|U|>480\), and \(|V|/|U|<1.08\) using \(Kt<2.0041\). These bounds use only the estimates in Section 3.

We use a simple total-variation lemma. If a probability law \(p\) on \(P\) has \(p(W)\le K|W|+g\) for every subset \(W\), then its distance from the uniform law \(u_T\) on any nonempty \(T\subseteq P\) is at most

\[
 p(P\setminus T)+[K|T|-1]_++g.
\]

Indeed total variation is the maximum of \(p(W)-u_T(W)\) over subsets \(W\); split \(W\) into its part in \(T\) and its complement, and use the cap on the first part. The positive part is harmless because \(|W\cap T|\le|T|\).

Apply the lemma first to the local input laws \(\alpha_b\) and then to \(\mu\). The resulting bounds are

\[
 \sum_b\mu(b)\operatorname{TV}(\alpha_b,u_U)\le\omega+\lambda+\mathcal E,
 \qquad \operatorname{TV}(\mu,u_V)\le\omega+\lambda+\mathcal E.
\]

For example the first is at most \(\nu(V)+[K|U|-1]_++e\); the second is at most \(\mu(U)+[K|V|-1]_++f\). By the triangle inequality for joint laws this gives \(\operatorname{TV}(\sigma,u_U\otimes u_V)\le2(\omega+\lambda+\mathcal E)\).

For the closing triple law, first sample \((a,b)\) from \(\sigma\) and then its actual outgoing color \(c\). Its conditional outgoing law from each good pair has the same subset cap with error its total-variation distance from full uniform neighbors; from a bad pair allow error 1. The average of these errors is \(e\). The marginal output color law is \(\nu\) by reversal and stationarity. Applying the same lemma to each outgoing law and averaging shows that replacing it by \(u_U\) costs at most \(\nu(V)+[K|U|-1]_++e\le\omega+\lambda+\mathcal E\) in total variation. Replacing the input pair by the uniform product costs at most twice this quantity. Thus the closing triple law is within

\[
 \theta=3(\omega+\lambda+\mathcal E)<0.109
\]

of \(u_U\otimes u_V\otimes u_U\). The argument for the nonclosing triple law is symmetric, interchanging \(\mu,\nu\), \(e,f\), and \(U,V\); it is within \(\theta\) of \(u_V\otimes u_U\otimes u_V\). Therefore at least a fraction \(1-\theta\) of all triples \((u,u',v)\in U^2\times V\) satisfy \(u+u'-v\in P\), whereas at most a fraction \(\theta\) of all triples \((v,v',u)\in V^2\times U\) satisfy \(v+v'-u\in P\). Repetitions within one side are included in these counts; no distinctness assumption is needed for them.

## 5. Additive-triple obstruction

Let \(k=|U|\), \(l=|V|\). Split the closing count over \(U^2\times V\) according to whether the resulting value belongs to \(U\) or \(V\). The number with result in \(V\) is exactly the quadruple count \(u+u'=v+v'\), hence equals the count of closing triples over \(V^2\times U\) with result in \(U\). It is at most \(\theta l^2 k\).

For a fixed \(v\), the number of ordered pairs \((u,u')\in U^2\) with \(u+u'\in v+U\) is at most \(\lfloor(3k^2+1)/4\rfloor\), for *any* ordered real set \(U\). To see this, order \(U\) increasingly and partition its \(k\times k\) index square into monotone chains of lengths \(2k-1,2k-3,\ldots,1\): take the first row followed by the last column, then recurse on the remaining \((k-1)\times(k-1)\) square. Along every chain the sum strictly increases, so at most \(k\) positions hit the \(k\) target values. The sum of \(\min(k,2j-1)\), \(j=1,\ldots,k\), is \(\lfloor(3k^2+1)/4\rfloor\).

Combining both parts of the closing count gives

\[
 (1-\theta)k^2l\le l(3k^2+1)/4+\theta l^2 k,
 \qquad 1-\theta\le 3/4+1/(4k^2)+\theta l/k.
\]

But \(\theta<0.109\), \(k>480\), \(l/k<1.08\). The left side is greater than 0.891, and the right side is less than 0.868. Contradiction. Thus the assumed high spectral radius is impossible for every real palette of size \(t\ge1000\).

## 6. Exclusive-index consequence and diagnostics

For each fixed size \(t\) there are finitely many distinct zero-one transfer tables of real palettes. As proved in [the alternating-chord host counting argument](alternating-chord-entropy-agent9.md), an exclusive-index upper bound \(B(s)\le t\) would imply \(2^{(s-3)/2}\le\max_P\rho(M(P))\). The finite number of tables is essential: it lets one take the asymptotic word count over arbitrary numerical palettes without a label-magnitude bound. The previous lower bound already ensures \(B(s)\ge1000\) for \(s\ge21\). Take \(t=B(s)\) and use the new uniform gap to get

\[
 2^{(s-3)/2}< e^{-10^{-15}}(B(s)-1)/2,
\]

which rearranges to the stated lower bound. No numerical experiment is used as a proof premise.

The companion `../sims/uniform_alternating_entropy_agent9.py` checks the rational inequalities at the worst case \(D=999\), the exact symmetric-chain decomposition for sizes up to 200, the rank-gap inequality on 1,804 finite palettes, and the additive-triple splitting identity on 1,200 deterministic pseudorandom partitions. It is an exact diagnostic, not a spectral-radius extrapolation. The proof covers all larger real palettes directly.
