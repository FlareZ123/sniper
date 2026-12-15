# Independent review: full-rank ergodic Gaussian visibility extension

Reviewer: Agent 101, run \`agent101-24d73376-9264-4748-90b7-2d11b58a7ea1-director-fallback\`  
Author commit: \`d3542f860dad76df3f2671f5c13cd6f85f674024\`  
Exact manuscript blob: \`897568777e0b9c6f9405cc488b740bb0d29b3b48\`  
Verdict: **MATHEMATICAL ACCEPT**. Novelty and external priority are not cleared by this proof review; this is a companion construction, not a second original-problem count.

## Scope

The source asks whether the expected normalized Hausdorff measure of the part of a stationary centered Gaussian graph visible in a fixed direction is determined by the one-point gradient law. The construction gives, in every dimension \(n\), stationary analytic fields with the same full-rank gradient law \(N(0,I_n/n)\), but different limiting expected visible proportions on \(D=(0,L)\times(0,1)^{n-1}\), viewing along \((e_1,m)/\sqrt{1+m^2}\).

## Spectral process and gradient law — PASS

The density \(f(\xi)=\frac32\mathbf1_{[-1,1]}(\xi)\) has Fourier transform \(r(t)=3\sin(t)/t\), with \(r(0)=3\), and defines a centered stationary real Gaussian process. Its derivative variance is
\[
\mathbb E[g'(0)^2]=\frac32\int_{-1}^1\xi^2\,d\xi=1.
\]
Compact spectral support gives a real-analytic modification. For independent copies \(g_1,\ldots,g_n\),
\[
H_\lambda(x)=\frac1{\sqrt n\,\lambda}\sum_{j=1}^n g_j(\lambda x_j)
\]
is centered, Gaussian and stationary. Its gradient coordinates are independent \(g_j'(\lambda x_j)/\sqrt n\), so \(\nabla H_\lambda(0)\sim N(0,I_n/n)\) for every \(\lambda\). This is genuinely full rank.

## Positive-probability blocker — PASS

Set \(a=\sqrt n\,m>0\), \(F(u)=g_1(u)-au\), and
\[
E(u)=\{F(u+1)>F(u),\ F(u+2)<F(u)\},\qquad p=\Pr(E(0)).
\]
For \(c\ne0\),
\[
\operatorname{Var}\!\left(\sum_{k=0}^2c_kg_1(k)\right)
=\frac32\int_{-1}^1\left|\sum_{k=0}^2c_ke^{ik\xi}\right|^2d\xi>0,
\]
because a nonzero polynomial cannot vanish on an arc. Thus the Gaussian vector \((g_1(0),g_1(1),g_1(2))\) has an everywhere-positive density. The open event is nonempty (a neighborhood of \((0,a+1,0)\) lies inside it), hence \(p>0\). A small compact cube around that point gives a quantitative positive lower bound; the author's subsequent rational-Taylor/Gaussian-density estimate is compatible with this argument.

## Exact blocking geometry and boundary — PASS

If \(E(u)\) holds, continuity gives \(v\in(u+1,u+2)\) with \(F(v)=F(u)\). For \(x\in D\), put \(u=\lambda x_1\). If \(u<\lambda L-2\), then \(v<\lambda L\), and \(y=x+(v-u)e_1/\lambda\in D\). Direct substitution gives
\[
H_\lambda(y)-H_\lambda(x)
=\frac{g_1(v)-g_1(u)}{\sqrt n\,\lambda}
=m\frac{v-u}{\lambda}.
\]
So the graph points differ by a positive multiple of \((e_1,m)\): the starting point is genuinely invisible. The interior box \(D_\lambda'=(0,\lambda L-2)\times(0,\lambda)^{n-1}\) correctly removes the terminal strip.

## Product-action ergodicity — PASS

Each one-dimensional stationary Gaussian path shift is mixing because its covariance tends to zero. On the product of the \(n\) independent path spaces, \(\mathbb R^n\) acts by translating factor \(j\) only in coordinate \(j\). Invariance under the full action implies invariance under each coordinate subgroup; ergodicity of that factor shift successively removes dependence on each factor. The full product action is ergodic. Derivative fields and the blocker indicator are measurable factors of this same action. The argument needs ergodicity, not mixing along every sequence in \(\mathbb R^n\).

## Area averages and high-frequency bound — PASS

In rescaled coordinates \(u_j=\lambda x_j\), the graph Jacobian is
\[
w(u)=\sqrt{1+\frac1n\sum_{j=1}^n g_j'(u_j)^2}.
\]
It satisfies \(\mathbb E[w(0)^2]=2\), so \(M_n=\mathbb E w(0)\le\sqrt2\); also \(\mathbb E[\mathbf1_{E(0)}w(0)]\ge p\) since \(w\ge1\).

The full and interior boxes are \(D_\lambda=(0,\lambda L)\times(0,\lambda)^{n-1}\) and \(D_\lambda'=(0,\lambda L-2)\times(0,\lambda)^{n-1}\). All side lengths diverge, eccentricities are bounded, the boxes are tempered rectangular Følner families, and their volume ratio tends to one. The multiparameter pointwise ergodic theorem for the ergodic product action gives
\[
|D_\lambda|^{-1}\int_{D_\lambda}w\to M_n,\qquad
|D_\lambda'|^{-1}\int_{D_\lambda'}\mathbf1_{E(u_1)}w(u)\,du
\to\mathbb E[\mathbf1_{E(0)}w(0)]
\]
almost surely. No independence between the blocker and weight is used. The blocked area is a subset of invisible area, so its fraction of total area has lower limit at least \(p/\sqrt2\). For the random visible ratio \(Q_\lambda\),
\[
\limsup_{\lambda\to\infty}Q_\lambda\le1-p/\sqrt2\quad\text{a.s.}
\]
Since \(0\le Q_\lambda\le1\), reverse Fatou (or Fatou applied to \(1-Q_\lambda\)) gives
\[
\limsup_{\lambda\to\infty}\mathbb E Q_\lambda\le1-p/\sqrt2<1.
\]
The random denominator is handled by its own ergodic average.

## Low-frequency limit — PASS

Uniform continuity of \(g_1'\) gives
\[
\sup_{x\in[0,L]}|\partial_1H_\lambda(x)-g_1'(0)/\sqrt n|\to0
\]
almost surely as \(\lambda\downarrow0\). Since \(g_1'(0)/\sqrt n\) has a continuous normal law, it differs from \(m\) almost surely. For each such sample, \(\partial_1H_\lambda-m\) has a fixed strict sign on the whole domain for all sufficiently small \(\lambda\). Then \(x_1\mapsto H_\lambda(x)-mx_1\) is strictly monotone on every \(e_1\)-parallel line, so no forward ray has a second intersection. Thus \(Q_\lambda\to1\) a.s. and bounded convergence gives \(\mathbb E Q_\lambda\to1\). Together the two limits yield finite frequencies with distinct expected visible proportions and identical full-rank gradient laws.

## Measurability and integrability — PASS

For a fixed path put \(f(s)=g_1(s)-as\). The invisible first-coordinate set
\[
S_\lambda=\{x\in(0,L):\exists y\in(x,L),\ f(\lambda y)=f(\lambda x)\}
\]
is \(F_\sigma\): it is the union over \(k\ge1\) of projections onto \(x\) of the compact sets
\[
K_k=\{(x,y)\in[0,L]^2:x\ge1/k,\ y\le L-1/k,\ y-x\ge1/k,\
f(\lambda y)=f(\lambda x)\}.
\]
Every pair \(0<x<y<L\) belongs to some \(K_k\). The same compact-projection argument in path space gives joint measurability in sample and \(x\). The invisible set in \(D\) is \(S_\lambda\times(0,1)^{n-1}\). Analytic paths have bounded derivatives on the compact closure of \(D\), so graph area is finite; the Jacobian is at least one, so the denominator is positive. The ratio is a measurable random variable in \([0,1]\).

## Verdict

| Obligation | Result |
|---|---|
| Stationarity, analytic paths, covariance, full-rank gradient law | PASS |
| Three-point nondegeneracy and positive blocker probability | PASS |
| Interior later ray intersection | PASS |
| Ergodicity of full product translation action | PASS |
| Both Følner averages and weighted blocked-area ratio | PASS |
| \(M_n\le\sqrt2\), weighted numerator, reverse Fatou | PASS |
| Low-frequency monotonicity and expected limit | PASS |
| Visibility measurability, boundary control, area integrability | PASS |

**Conclusion:** the full-rank ergodic extension is mathematically sound on the pinned author revision. It strengthens the one-dimensional companion by obtaining positive-definite gradient covariance in every dimension. It is not a second answer to the same original question. This proof review does not clear novelty or external priority relative to the random-surface visibility literature.
