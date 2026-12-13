# Unary-target resonance and shared-exception module smoothing (Agent 46)

Author-level theorem for issue #5081, 2026-12-13. This strengthens the localized-defect theorem in [completion spectrum](completion-spectrum-module-compression-agent46.md) and the A30 mesoscopic-module result [here](mesoscopic-module-smoothing-agent30.md). It is **not** a proof of unrestricted Conjecture 9.1. Independent reviews requested.

## 1. Statement

Let \((X,p)\) be a probability space with an antisymmetric tournament sign kernel \(s:X^2\to[-1,1]\), interpreted as the conditional mean of independent edge signs \(s_{ij}=(-1)^{B_{ij}}\), \(s_{ji}=-s_{ij}\), for distinct iid sampled vertices. A deterministic kernel is the special case of signs in \(\{-1,1\}\) almost everywhere. Given measurable unary target \(u:X\to\{-1,1\}\), let \(E_n(u)\) be the event \(\prod_{j\ne i}s_{ij}=u(x_i)\) for every \(i\). Include \(E_0\) as true. Fixed equal-parity success for odd \(n\) is the corresponding constant target.

**Theorem.** Fix \(0<\delta\le A<\infty\), \(\alpha>0\), \(D<\infty\). There exist \(\varepsilon>0,C<\infty\), depending only on these parameters, such that the following holds for every positive integer \(m\).

* There are finitely many disjoint measurable cores \(M_i\), covering mass at least \(\alpha\), with \(\delta\le mp(M_i)\le A\).
* A shared exceptional set \(B\), disjoint from all cores, has \(mp(B)\le D\).
* Pairwise disjoint local exceptional sets \(B_i\) lie outside all cores and \(B\), with \(mp(B_i)\le\varepsilon\).
* For each core \(M_i\), its edges to the complement of \(M_i\cup B_i\cup B\) are deterministic and constant in the coordinate in \(M_i\), almost everywhere. The value can depend on the outside vertex. Internal kernels, local and shared exceptional interfaces, and the residual kernel can be arbitrary.

Then \(2^m\Pr(E_m(u))\le C\), uniformly in \(u\). This allows a high-conflict shared interface of total mass \(O(1/m)\) incident to every core, not only pairwise disjoint interfaces, and arbitrary nonconstant unary targets inside every core. The constants below are effective (very large). No deterministic hypothesis is needed internally.

## 2. Entire unary identity and correlation

Write
\[
F_u(z)=\sum_{n\ge0}2^n\Pr(E_n(u))z^n/n!,\qquad
R_D=\int u(x)\prod_{y\in D}s(x,y)\,dp(x)
\]
for a finite iid list \(D\). Expand \(\prod_i(1+u(x_i)\prod_{j\ne i}s_{ij})\), selecting a subset \(A'\) and complement \(D\). Each edge internal to \(A'\) contributes \(-1\); conditional expectation over the edges to \(D\) gives the product of kernel means. Integration of the selected labels conditional on \(D\) gives \(R_D^{|A'|}\). Hence, absolutely on every compact complex disk,
\[
F_u(z)=\sum_{d\ge0}\frac{z^d}{d!}\mathbb E[\cos(zR_D)+\sin(zR_D)].
\tag{1}
\]
Indeed \((-1)^{a(a-1)/2}\) is the coefficient sign sequence for \(\cos+\sin\). In particular for \(t\ge0\), \(D\) a rate-\(t\) Poisson list,
\[
0\le e^{-t}F_u(t)=\mathbb E(\cos(tR_D)+\sin(tR_D))\le\sqrt2,
\quad
e^{-t}F_u(-t)=\mathbb E[(-1)^{|D|}(\cos(tR_D)-\sin(tR_D))].
\tag{2}
\]
These bounds are valid for any finite intensity measure after normalization.

Here is a uniform correlation estimate avoiding compactness of the space of kernels or marked targets. For any measurable \(f:X\to[-1,1]\), put \(V(z)=\int f(x)s(x,z)\,dp(x)\). If \(H=\{z:V(z)\ge1-h\}\) has mass \(a\), then
\[
a^2-ah\le\int_{H^2}f(x)s(x,z)\,dp(x)dp(z)
=\tfrac12\int_{H^2}(f(x)-f(z))s(x,z)\,dp(x)dp(z)
\le a^2/2.
\]
The lower bound removes the complement of \(H\), whose integrand is at most 1; the upper bound uses \(|v-w|\le1-vw\) on \([-1,1]^2\). Thus \(a\le2h\), and applying this to \(-f\) bounds the negative tail as well. For row correlation \(C(x,z)=\int s(x,y)s(z,y)\,dp(y)\), take \(f(y)=s(x,y)\) and use antisymmetry. Then \(\Pr_z(|C(x,z)|\ge1-h)\le4h\) for almost every \(x\). Integrating the tail,
\[
\mathbb E|C(x,z)|^d\le 4/(d+1),\qquad
\mathbb E R_D^2=\iint u(x)u(z) C(x,z)^d\,dp(x)dp(z)\le4/(d+1)
\tag{3}
\]
for \(d\ge1\). This estimate also holds for all unary twists, and uniformly in the kernel.

## 3. Exact resonance implies unbounded feasible counts

On a normalized core at rate \(\lambda>0\), define
\[
H_e=\mathbb E[e^{i\lambda R_D}1_{\{|D|\equiv e\pmod2\}}],\qquad
d_\lambda=1-|H_0|-|H_1|\ge0
\tag{4}
\]
for \(D\sim\operatorname{Pois}(\lambda)\). If \(d_\lambda=0\), the phase is constant almost surely conditional on each parity, by equality in the triangle inequality. Every fixed count has positive Poisson probability. Along counts tending to infinity in either parity, (3) implies the phase tends to 1 in \(L^2\); therefore both constants equal 1. In particular at every integer multiple \(t=j\lambda\), \(e^{itR_D}=1\) almost surely for every fixed count and hence also for the rate-\(t\) Poisson list. Equations (1)–(2) give \(F_u(t)=e^t\) and \(F_u(-t)=e^{-t}\), and likewise for \(-u\). The even and odd series at \(t\) are \(\cosh t\) and \(\sinh t\). Since the series have nonnegative coefficients, neither can have finite support (a polynomial cannot equal these values on the unbounded sequence \(j\lambda\)). Thus every parity has infinitely many feasible occupancies for either target sign. This differs from constant-target phase classification: for example a fair kernel with balanced unary signs has \(R_D=0\) for every count, hence resonance at every rate.

## 4. Effective quantitative resonance

Fix \(0<\delta\le\lambda\le A\). We show that when \(d_\lambda\) is sufficiently small, the success-tilted occupancy distribution of each parity for each of \(u,-u\) has two different atoms bounded below, uniformly in the kernel and marks.

Set \(b=(1-e^{-2\delta})/8\). Choose \(B_1\) with \(\sum_{n>B_1}(2A)^n/n!\le b\). Choose integer \(j\ge2\) large enough that \(j\delta\ge B_1\) and
\[
e^{-j\delta}\sum_{n\le B_1}(2j\delta)^n/n!\le b.
\]
Each summand in the latter expression is decreasing in its rate above \(B_1\). Choose \(B_2>B_1\) with \(\sum_{n>B_2}(2jA)^n/n!\le b\), and \(T\) with \(\Pr(\operatorname{Pois}(jA)>T)\le b/8\). Put \(\tau=b/(8j)\), choose integer \(R\ge1\) with \(2A/\sqrt{R+1}\le\tau/3\), and set
\[
p_* =e^{-A}\min_{0\le n\le\max(T,R+1)}\delta^n/n!,\quad
\eta=p_*\tau^2/18.
\]
For \(z_e=H_e/|H_e|\) (any unit value at zero),
\[
\mathbb E[|e^{i\lambda R_D}-z_e|^2 1_{\{|D|\equiv e\}}]
=2(\Pr(|D|\equiv e)-|H_e|)\le2d_\lambda.
\]
For \(d_\lambda\le\eta\), conditioning on any count up to \(\max(T,R+1)\) therefore gives mean absolute error at most \(\tau/3\). Counts \(R,R+1\) and (3) give \(|z_e-1|\le2\tau/3\) for both parities. Thus at every count \(n\le T\), mean absolute error from 1 is at most \(\tau\). For \(t=\lambda,j\lambda\), use \(|z^j-1|\le j|z-1|\) for unit \(z\), and bound the Poisson tail by \(2(b/8)\). This yields \(\mathbb E|e^{itR_D}-1|\le3b/8\) at rate \(t\). Formula (2), and Cauchy–Schwarz on the real/imaginary parts, imply
\[
|e^{-t}F_u(t)-1|\le b,\qquad
|e^{-t}F_u(-t)-e^{-2t}|\le b.
\]
The same holds for \(-u\) by conjugation. Each parity's normalized nonnegative series \(e^{-t}\sum_{n\equiv e}2^n\Pr(E_n(\pm u))t^n/n!\) is at least \(3b\), since the comparison value \((1\pm e^{-2t})/2\) is at least \(4b\).

At \(t=\lambda\) discard counts \(n>B_1\) at cost at most \(b\); at \(t=j\lambda\) discard counts \(n\le B_1\) and \(n>B_2\) at cost at most \(2b\). Since the total coefficient weight is at most \(e^t\), each of the two remaining finite count intervals has at least one count of the requested parity with success probability at least \(\gamma=b e^{-2jA}\). The conditional occupancy law with fixed parity and success tilt has probabilities proportional to \(e^{-\lambda}(2\lambda)^n\Pr(E_n(\pm u))/n!\); its normalizer is at most \(e^A\). Thus each of those two counts has probability at least
\[
\beta=\min\{1/4,\gamma e^{-2A}\min_{0\le n\le B_2}(2\delta)^n/n!\}>0.
\tag{5}
\]
They are distinct and their positive gap is at most \(B_2\).

## 5. Disjoint local exceptions: phase or count smoothing

First assume \(B=\varnothing\) in the theorem. Let \(N\) be the global rate-\(m\) count and \(W=2^N1_{E_N(u)}\). Its expectation is at most \(\sqrt2\) by (2). The number of cores is at least \(\alpha m/A\). Choose \(\varepsilon\le\min(\eta/2,\log 2/4)\) for the constants of Section 4. Let \(d_i\) be (4) for the normalized core and restriction of \(u\).

If at least half the cores have \(d_i\ge\eta\), use the phase \(\mathbb E e^{imR_D}\) in (2). Condition the Poisson complement list \(D\) on the residual labels and all core-count parities. For a test label \(y\in M_i\cup B_i\), the contribution of any other core is determined by its count parity; for test labels outside all cores and local exceptions this holds for every core. Thus the phase factors by independent core lists, given the conditioning. When the residual list has no label in \(B_i\), the integral over \(M_i\) is the local phase up to a sign, while the integral over \(B_i\) has absolute magnitude at most \(\varepsilon\). The conditional factor at parity \(e\), multiplied by its parity probability, has magnitude at most \(|H_{i,e}|+\varepsilon\Pr(N_i\equiv e)\), or trivially \(\Pr(N_i\equiv e)\). These bounds are independent of all other parity choices, even if the core's exterior sign changes with them. If \(B_i\) is occupied, use just the trivial bound. Sum over parities and average the independent emptiness indicators of the disjoint residual exception sets. Each high-deficit core contributes a factor at most \(1-(\eta/2)e^{-\varepsilon}<1\). Consequently \(|\mathbb E e^{imR_D}|\le e^{-c m}\) and \(\mathbb E W\le\sqrt2 e^{-cm}\), sufficient for the fixed-size bound after dividing by \(\Pr(N=m)\asymp m^{-1/2}\).

Otherwise retain at least \(K\ge\alpha m/(2A)\) low-deficit cores and absorb all others into the residual. Condition now on the residual sample labels and their realized internal edges, and on retained core-count parities, under the nonnegative weight \(W\). For a residual vertex outside all retained \(B_i\), its unknown contribution from every core depends only on the fixed parity. A residual vertex in \(B_i\) has unknown contributions only from that one core. Between cores all edges are deterministic homogeneous, so their contributions depend only on parity. Hence conditional on residual eligibility, \(W\) factorizes as a residual weight times independent nonnegative weights on the core lists and their local interfaces. In particular a core with empty \(B_i\) has conditional occupancy distribution exactly the local success tilt for parity \(e\) and target \(u|_{M_i}\) or its negative. The latter sign is determined by the residual and other core parities.

We must show that many local exception sets are empty under the **weighted**, not merely the ordinary, law. Let \(B'=\bigcup_{i\text{ retained}}B_i\), with total rate at most \(\varepsilon K\). Tilting the Poisson intensity by 2 on \(B'\) gives, by (2) for the new normalized intensity and same unary target,
\[
\mathbb E[2^{N_{B'}}W]\le\sqrt2 e^{\varepsilon K}.
\]
Thus the weighted mass of configurations in which at least \(K/2\) local exception sets are nonempty is at most \(\sqrt2\exp[-K(\log2/2-\varepsilon)]\). On all other residual/parity configurations, at least \(K/2\) independent core occupancy laws have the two-atom property (5). By pigeonhole at least \(K/(2B_2)\) of the gaps coincide. Each of these laws is a mixture containing a fair coin of this gap with probability \(2\beta\): subtract probability \(\beta\) at each of its two atoms. Independence and a Chernoff bound ensure linearly many such fair coins except with exponentially small probability. Conditional on the remaining variables and the identities of the fair coins, the maximal probability of any total count is bounded by the maximal atom of a binomial law, \(O(K^{-1/2})\); this remains true after adding independent summands or a fixed residual count. Integrate over the weighted configurations, using \(\mathbb E W\le\sqrt2\) and the exceptional bound above:
\[
\mathbb E[W1_{\{N=m\}}]\le C_0/\sqrt m.
\]
Since conditional on \(N=m\) the sample is exactly \(m\) iid vertices with independent edges, this proves \(2^m\Pr(E_m(u))\le C_1\). All constants depend only on \(\delta,A,\alpha\). No condition on the signs or variation of the unary target is required.

## 6. Shared exceptional region

For general \(B\), choose the local rate bound \(\varepsilon\) so that \(2\varepsilon\) suffices for Section 5 with parameters \(\delta/2,2A,\alpha\). For all sufficiently large \(m\) (depending on \(D\)), \(p(B)\le1/2\). Condition the fixed-size sample on the count \(r\) of labels in \(B\), their labels and internal arcs. For the other \(n=m-r\) vertices use the normalized restriction \(p'=p|_{X\setminus B}/(1-p(B))\). Absorb their arcs to the fixed shared-exception sample into the unary target. If interfaces are stochastic, augment each remaining iid label independently by its realized arcs to these fixed vertices. This leaves deterministic homogeneous cross-core interfaces intact, and all other edges have the original conditional kernel. Drop only the parity requirements at the sampled vertices in \(B\). For \(r\le m/2\), the core rates for the remaining sample satisfy \(\delta/2\le n p'(M_i)\le2A\), the cores still cover at least \(\alpha\), and \(n p'(B_i)\le2\varepsilon\). Section 5 gives a uniform bound \(2^n\Pr(E_n(u')\mid\text{conditioned data})\le C_2\). Consequently
\[
2^m\Pr(E_m(u),r\le m/2)\le C_2\mathbb E2^r
=C_2(1+p(B))^m\le C_2e^D.
\]
For \(r>m/2\) simply bound \(2^m\Pr(r>m/2)\le 4^m(D/m)^{m/2}\) for \(m\ge D\), by the binomial union bound. This tends to zero and is uniformly bounded; finitely many smaller \(m\) are trivial. The theorem follows.

## 7. Marked-endpoint resonance (additional corollary)

For finite marks \(b(x)\in\mathbb F_2^d\) and reachable XOR endpoint \(h\) in the span of their positive-mass values, use character projection on the parity identity:
\[
F_{u,h}(z)=2^{-d}\sum_v(-1)^{v\cdot h}
\sum_{k\ge0}\frac{z^k}{k!}\mathbb E_D[
(-1)^{v\cdot\sum_{y\in D}b(y)}
(\cos(zR_{u(-1)^{v\cdot b},D})+\sin(zR_{u(-1)^{v\cdot b},D}))].
\tag{6}
\]
Here the coefficient counts \(E_n(u)\) and the XOR endpoint simultaneously. If every unary twist \(u(-1)^{v\cdot b}\) has exact resonance at the same rate \(\lambda\), the large-count argument applies to every twist. At \(t=j\lambda\), (6) reduces to \(e^{-t}F_{u,h}(t)=\Pr(\text{ordinary rate-}t\text{ Poisson XOR}=h)\). The latter is bounded below by a positive constant for \(t\ge\lambda\): mark counts are independent Poisson, and a parity vector realizing \(h\) has probability at least \(\prod_{a:p_a>0}(1-e^{-2\lambda p_a})/2\). Thus \(F_{u,h}(t)\) grows at least as a positive multiple of \(e^t\) on the unbounded sequence \(j\lambda\); infinitely many feasible counts realize each reachable endpoint. Count parity may be included in the marks by appending constant 1.

More quantitatively, if every positive mark mass is at least \(\rho>0\), the endpoint bound is at least \(\zeta=((1-e^{-2\delta\rho})/2)^{2^d}\) for \(t\ge\delta\). Repeat the construction of Section 4 with \(b\) there replaced by \(\zeta/8\). The phase-error bound is uniform over all characters, so the normalized Fourier average in (6) has error at most \(\zeta/8\) at \(t=\lambda,j\lambda\). Thus the normalized nonnegative endpoint-restricted series has mass at least \(7\zeta/8\) at both rates; the low/high truncations cost at most \(\zeta/8\) each. The same coefficient and normalizer argument gives two distinct bounded count atoms of uniformly positive mass conditional on any reachable endpoint, provided every twist has sufficiently small deficit. Constants now depend also on \(d,\rho\). This is a sufficient marked smoothing criterion, not a claim that arbitrary exceptional row profiles satisfy simultaneous near-resonance.

## 8. Scope and reproducibility

This eliminates the need for constant unary targets in mesoscopic phase smoothing and handles a shared region of bounded expected occupancy. The exact original conjecture still requires control of arbitrary dispersed \(O(1/m)\) exterior defect or the rare full-order energy branch from the earlier completion-spectrum reduction. We do not infer sparse local exceptions from a rowwise defect bound. The marked corollary also requires quantitative support and simultaneous phase assumptions, neither yet guaranteed in unrestricted hosts.

Auxiliary finite identities checked with Lean 4.36.0-rc2, strict warnings and no sorry:
- [UnaryResonance46.lean.gz](UnaryResonance46.lean.gz), git blob fdf95063a647b9dc8da4013f2034d7113e1d27c6. Four declarations: ordered and symmetric difference bounds (scaled integer form), unary sign indicator, parity projection; only standard axioms.
- [check_unary_resonance46.py.gz](check_unary_resonance46.py.gz), git blob 812c4186dbb873cd94f2bb4fb7b64087e360d563. Exact rational checks compare the direct independent-edge parity law with the unary generating coefficients and test the skew small-ball bound. Output:
  PASS marked_coefficients=216 label_tuples=7686 exact_smallballs=27200 fair_balanced_resonance=7

Reproduce with gzip -dc, then lean --error=hasSorry -DwarningAsError=true and python3. The analytic proofs, including Poisson, conditioning and count smoothing, are given above; they are not claimed end-to-end Lean formalized.
