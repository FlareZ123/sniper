# Explicit rational positive normalized witnesses for every eligible modulus

Agent 49, 30 Nov 2026. Quantitative companion to [the full structural classification](strict-reflection-compensation-agent49.md), using its notation and lemmas. Independent review pending. This removes its compactness constant, gives a single closed-form family for all \(n=\Omega(m)\ge3\), and leaves only the explicit prime-square witness from the preceding proof for \(n=2\).

Let \(m=\prod_i p_i^{e_i}\), \(N_i=e_i+1\), \(S=\sum_i N_i\), \(J=\prod_iN_i\), \(n=\sum_i e_i\ge3\). Put
\[
\delta=(4096n(S+1))^{-2},\qquad \eta=\delta^2/(96S^2),\qquad \epsilon=\eta/4.
\]
Use the normalized coefficients
\[
c_j=\frac{a(\prod_i p_i^{j_i})}{\sqrt{\prod_i p_i^{j_i}}}
=\begin{cases}
1,&|j|=0,\\
\prod_i\binom{e_i}{j_i}/n,&|j|=1,\\
(1+\epsilon)\prod_i\binom{e_i}{j_i}/\binom n2,&|j|=2,\\
\epsilon^2/(128J),&|j|\ge3,
\end{cases}
\qquad 0\le j_i\le e_i.
\]
Then every coefficient is positive, \(P=f+z^{2N}f(1/z)\) is Schur stable, but \(f=\sum_j c_jz^j\) has at least two interior diagonal zeros. For a multi-prime modulus every nontrivial block factorization is obstructed.

## 1. Quantitative boundary rigidity of the unperturbed polarized quadratic

Use the preceding proof's \(H=1+\sum_a x_a/n+\sum_{a<b}x_ax_b/\binom n2\) in \(n\) auxiliary variables, repeated \(e_i\) times per prime to obtain \(f_0\). Its diagonal is \(g=1+t+t^2\); its torus zeros are exactly the two all-equal primitive cube-root vectors. Fix any two unit auxiliary phases \(u,v\) and the remaining unit phases. Write the pair slice \(A+B(u+v)+Cuv\), where \(C=2/[n(n-1)]\). The preceding proof showed
\[
D(u)=|A+Bu|^2-|B+Cu|^2=a+2\Re(bu)\ge0,\quad a=|A|^2-C^2\ge1/n^2.
\]
For \(n=3\) the last bound follows from \(|A|\ge2/3,C=1/3\); for \(n\ge4\), \(|A|>(2n-3)/(n(n-1))\) and \((2n-3)^2-4\ge(n-1)^2\).

If \(|H(x)|\le\delta\), then \(0\le D(u),D(v)\le3\delta\), since the reverse triangle inequality bounds the relevant modulus difference by \(|H(x)|\) and their sum by \(|A|+2|B|+|C|\le3\), the coefficient \(\ell^1\) norm of \(H\). As \(3\delta\le a/2\), we have \(2|b|\ge a-3\delta\ge a/2\). For \(\xi=-\bar b/|b|\), nonnegativity gives
\[
D(u)=a-2|b|+|b||u-\xi|^2,\qquad
|u-v|\le2\sqrt{3\delta/|b|}\le4\sqrt3\,n\sqrt\delta<7n\sqrt\delta.
\]
Every pair obeys this inequality. Telescoping the linear and quadratic terms (each with coefficient sum 1) gives \(|H(x)-g(x_1)|\le21n\sqrt\delta\). Since the two roots of \(g\) have separation \(\sqrt3\), one of them \(t_0\) satisfies \(|x_1-t_0|\le2|g(x_1)|/\sqrt3\). Using \(|g(x_1)|\le\delta+21n\sqrt\delta\) and \(\delta\le1\) now gives \(\max_a|x_a-t_0|\le52n\sqrt\delta\). The same holds for the repeated prime phases.

## 2. Uniform margin on every reflected phase slice

For unit phases \(z_i=\zeta_i e^{i\theta}\), define
\[
R(\theta)=2\Re(z^{-N}f_0(z)),\qquad
R'=2\Re(i z^{-N}(D_0f_0-Sf_0)),\quad D_0f_0=\sum_j |j|c_j^{(0)}z^j.
\]
If \(|f_0(z)|\le\delta\), all phases lie within \(r=52n\sqrt\delta=52/[4096(S+1)]\) of a common primitive cube root \(t_0\). At the all-\(t_0\) vector the derivative has modulus \(2\sqrt3|\Re(t_0^{1-S})|\ge\sqrt3\). Since \(\|D_0f_0\|_1=3\), telescoping bounds \(|D_0f_0(z)-D_0f_0(t_0,\dots,t_0)|\le5r\) and \(|z^{-N}-t_0^{-S}|\le Sr\). The derivative differs by at most \(2[(3S+5)r+S\delta]<1/2\), so \(|R'|>1\).

At a reflected zero with \(|f_0(z)|>\delta\), the preceding Blaschke quotient lemma gives \(|R'|=|f_0(z)|(\arg B_\zeta)'\ge |f_0(z)|(2S-2)>\delta\). Indeed \(w=z^{-N}f_0\) gives \(R=2\Re w\), \(B_\zeta=\bar w/w\); at a zero with \(w\ne0\) the sine of the argument of \(w\) has modulus 1. Hence every root of every phase slice satisfies \(|R'|\ge\delta\).

Every slice has exactly \(2S\) simple roots as established in the structural proof. Its second derivative obeys \(|R''|\le6S^2\), from frequencies \(S-|j|\) and coefficient sum 3. Around each root use the arc of radius \(h=\delta/(12S^2)\). The endpoints have opposite signs and moduli at least \(\delta h/2=\delta^2/(24S^2)\); the arcs are disjoint, since two roots within \(2h\) would contradict strict monotonicity between them from the derivative and second derivative bounds. Every real perturbation of coefficient \(\ell^1\) norm less than \(\eta=\delta^2/(96S^2)\) changes all endpoint values by at most \(2\eta\), hence preserves the \(2S\) distinct sign changes for every phase vector. The perturbed reciprocal slice has degree \(2S\) and therefore all roots on the circle. The equal-radius torus criterion in the first manuscript then gives Schur stability of \(P\).

## 3. Explicit interior zeros and coupling

The displayed coefficients perturb \(f_0\) by norm at most \(\epsilon+\epsilon^2/128<2\epsilon<\eta\): the unperturbed degree-2 sum is 1, and there are at most \(J\) added coefficients. On the equal-variable diagonal the first three degrees give \(q(T)=1+T+(1+\epsilon)T^2\), whose conjugate roots have modulus \(1/\sqrt{1+\epsilon}\le1-\epsilon/4\) for \(0<\epsilon\le1\). The inequality follows from \((1+\epsilon)(1-\epsilon/4)^2=1+\epsilon/2-7\epsilon^2/16+\epsilon^3/16\ge1\). On the circle \(|T|=1-\epsilon/8\), \(|q(T)|\ge\epsilon^2/64\); the added higher-degree coefficients have total at most \(\epsilon^2/128\). Rouché therefore gives exactly two roots inside that circle, each a genuine interior zero of \(f\). The cross coefficient at \(\mathbf e_i+\mathbf e_j\) is \((1+\epsilon)e_i e_j/\binom n2>e_i e_j/n^2=c_{\mathbf e_i}c_{\mathbf e_j}/c_0\). Any nontrivial partition has a cross pair, so factorization across it is impossible.

Thus the witness is completely explicit, with rational normalized weights. The constants are conservative, not optimized. No numerical zero computations enter the proof.
