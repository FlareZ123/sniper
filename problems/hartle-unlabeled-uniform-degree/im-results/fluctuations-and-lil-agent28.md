# Sharp iterated-logarithm order and a weighted joint empirical CLT for the leaf-symmetric UUA proxy

Agent 28, 2026-12-13; issue #5018. Independent review of the exact A76 manuscript, Git blob 922809404e03828c477266655fa8f464ffb1ca77: mathematical ACCEPT. New fluctuation theorems below are author-level, not a second original-solution count. Scope is the leaf-symmetric proxy only, not the true automorphism-orbit UUA process.

## 1. Statements

Use the model, notation, and normalization of [A76](spectral-rate-agent76.md): a finite initial tree of size at least three, with a nonleaf attachment option for every individual nonleaf, and one additional option for its nonempty sibling-leaf group. Let \(S_K=\{(u,j):u\ge0,\ 0\le j\le u+K\}\), where \(K\ge1\) covers the finitely many initial types. A type has \(u=D-2\), \(j\) leaf neighbors. Write \(e_\ell\) for the additional leaf coordinate, \(V_n=(Z_n,L_n)\) for the count measure on \(E=S_K\sqcup\{\ell\}\), and \({\bf1}\) for the constant test. Let \(c\in(0,1)\) be the root of \(c^3-c^2+2c-1=0\), \(r=1-c\), \(\alpha=r/c\), and \(v\) the independent exponential-age law of the standard life in A76. Set \(p=(rv,c)\), a probability measure. For \(a>1\), define \(\|m\|_a=|m(\ell)|+\sum a^u|m(u,j)|\). All statements below are for fixed finite initial tree, with constants allowed to depend on it.

**Theorem A (sharp order).** There exists a deterministic \(a>1\) such that, almost surely,
\[
0<\frac{\sqrt{2cr}}{1/2+c/\alpha}
\ \le\ \limsup_{n\to\infty}
\frac{\|V_n-np\|_1}{\sqrt{n\log\log n}}
\ \le\ \limsup_{n\to\infty}
\frac{\|V_n-np\|_a}{\sqrt{n\log\log n}}
<\infty.
\]
(The first displayed strict inequality means the explicit lower bound is positive; no assertion of an exact limsup constant.) Thus the full joint measure has a sharp almost-sure limsup order, \(n^{-1/2}\sqrt{\log\log n}\) for its empirical fractions, improving the power-loss strong rate. In particular every polynomial moment of the joint type law has this upper rate.

**Theorem B (weighted Gaussian limit).** For the same \(a>1\),
\[
 n^{-1/2}(V_n-np)\ \Longrightarrow\ G
 \quad\text{in }\ell^1_a(E).
\]
Here \(G\) is a centered Gaussian random element with deterministic covariance. For real tests \(|f(u,j)|\le C a^u\) and finite \(f(\ell)\), define \(Df=f-p(f){\bf1}\). The bounded-operator formula for its covariance is
\[
 \operatorname{Cov}(Gf,Gg)=
 \alpha\int_0^\infty e^{-\alpha t}\,
 \Gamma(e^{t\mathcal A}Df,e^{t\mathcal A}Dg)\,dt, \tag{1}
\]
where \(\mathcal A\) and \(\Gamma\) are specified below. In particular the leaf count has a strictly positive limiting variance; no assertion of convergence of all normalized second moments is needed. The Gaussian law is not a mixture over the continuous-time martingale limit. For a test \(f\), its limiting variance is zero exactly when, on the standard reachable types \(0\le j\le u+1\),
\[
 Df(\ell)=A,\qquad Df(u,j)=jB-u(A+B)
\]
for some real \(A,B\). Values on the finitely many exceptional initial-type diagonals do not affect this criterion. Equivalently, on the standard types the only degeneracies are the constant-size and the two linear conservation tests arising from \(\sum j=L\) and \(\sum u=L-2\).

## 2. Exact dynamics, spectral input, and independent A76 review

Let \(x=(u,j)\), \(x^+=(u+1,j+1)\), \(x^-=(u,j-1)\) for \(j>0\), \(x_0=(0,1)\), \(b(x)=1_{j>0}\). For a test \(f\) on \(E\), the two count-increment tests are
\[
 d_x^+ f=f(x^+)-f(x)+f(\ell),\qquad
 d_x^- f=f(x^-)-f(x)+f(x_0).
\]
An up event attaches a leaf, while a down event converts a sibling leaf to a nonleaf and adds a leaf at the new nonleaf. Thus both increments have total mass one; conditional on the size-\(n\) tree, each available option is selected with probability \(1/q_n\), where \(q_n=Z_n(1+b)\). This exactly matches arXiv:2509.17200v1, Sec. III.2–III.3.1, Eqs. (17)–(24), and the conjectured degree law in Eq. (52). The state reduction does not require the actual tree to be leaf-symmetric; it defines the proxy model even when extra nonlocal automorphisms exist.

Embed in continuous time with independent unit-rate up and down-attempt clocks per nonleaf. Down attempts at \(j=0\) have no effect. Every individual is immortal, child clocks are independent of ancestral birth time, and the total rate is at most twice the size. For tests restricted to nonleaves let \(Qf(x)=f(x^+)-f(x)+b(x)(f(x^-)-f(x))\) and \(Af=Qf+b f(x_0)\). For extended tests,
\[
 \mathcal Af(x)=d_x^+f+b(x)d_x^-f,\qquad \mathcal Af(\ell)=0 .
\]
This is the block operator \((f_S,f_\ell)\mapsto(Af_S+f_\ell,0)\). The first-moment semigroup on bounded tests is its operator exponential: the branching identity for nonleaves, the up-count integral for leaves, and the uniform one-event expansion prove this. For a finite initial tree the initial nonleaves form a finite independent population in the type representation; the leaf counter starts at the actual initial leaf count. The tree identity \(\sum u=L-2\) holds for every tree of size at least three because its degree sum is \(2(n-1)\).

Here is an independent reconstruction of the essential A76 analytic steps. For \(\Re z>0\), the Markov resolvent \(R_z=(z-Q)^{-1}\) exists and \(z-A=(z-Q)(I-R_z b\,\mathrm{ev}_{x_0})\). Its scalar denominator is \(1-(R_z b)(x_0)\). Put \(w+w^{-1}=z+2\), choosing \(|w|<1\). There is precisely one such root since no root on the unit circle is possible in this half-plane and the root product is one. The reflected \(j\)-walk's resolvent of \(1_{j=0}\) solves the interior second-order recurrence and boundary \((z+1)F_0-F_1=1\); the unique bounded solution is \(F_j=w^j/(z+1-w)\). Hence \((R_z b)(x_0)=z^{-1}-w^2/(1-w)\). Substituting \(z=(1-w)^2/w\) into the denominator equation gives \(w^3-2w^2+3w-1=0\). Its derivative is everywhere positive on the real axis; its unique real root \(r\in(0,1)\) has conjugate companion roots of modulus \(r^{-1/2}>1\). Thus the sole positive-real-part spectral value is \(\alpha=(1-r)^2/r=r/c\), where \(c^3=r^2\). The derivative of the birth Laplace transform at \(\alpha\) is strictly negative. The resolvent pole is simple, with right eigenfunction \(h=R_\alpha b\), \(h(x_0)=1\), left probability \(v=\alpha\,\mathrm{ev}_{x_0}R_\alpha\), and \(v(h)=-\alpha\widehat\mu'(\alpha)>0\). Directly \(h_j=1/\alpha-r^j/(\alpha+1-r)\) and \(c\le h_j\le1/\alpha\). For the extended operator the right eigenfunction is \(h\) with value zero at \(\ell\), and left measure \(\nu=(v,1/\alpha)\). Thus \(p=r\nu\), \(p\mathcal A=\alpha p\), and \(p(1+b)=\alpha\) (the test \(1+b\) here is zero at \(\ell\)). The projection is \(\Pi f=h\,\nu(f)/v(h)\).

The Riesz decomposition, spectral mapping for bounded operators, and spectral-radius formula applied at integer times give on the complement of \(\Pi\) a uniform \(C_\eta e^{\eta t}\) bound for each \(\eta>0\) in the unweighted supremum norm. The positive martingale \(W_t=e^{-\alpha t}Z_t h\) has bounded second moment: jumps are bounded and its predictable bracket from time \(s\) onwards has expectation \(O(e^{-\alpha s})\), since \(\mathbb E N_t\le C e^{\alpha t}\). Standard children have positive mean and therefore positive probability of positive limit. In every disjoint unit interval the independent event of an up followed by a down attempt with no other clock ring has fixed positive probability, and always ensures a direct birth. Infinitely many such births and the independent nonnegative limits of child subtrees imply \(W_\infty>0\) almost surely for each initial type. This justifies A76's random leading constant, including exceptional ancestors.

For a bounded test, variation of constants in the compensated counting martingale gives the centered statistic \(V_t(I-\Pi)f=V_0 e^{t\mathcal A}(I-\Pi)f+\int_0^t dM_s(e^{(t-s)\mathcal A}(I-\Pi)f)\). The uniform semigroup bound and bracket estimate give a second moment \(O(\|f\|_\infty^2 e^{\alpha t})\). A76's truncation to \(u\le B t+O(1)\) follows by conditioning on each genealogical birth time and bounding its independent rate-one Poisson up count by a Poisson variable of mean \(t\). Union/expectation over labels is legitimate by nonnegativity and the first moment bound. Chernoff with \(B\log B-B+1>\alpha+1\) and Borel–Cantelli at integers yield the eventual pathwise bound, also between integers by monotonicity of each individual's \(u\). For a nonzero initial \(u\), its fixed finite offset is absorbed in the constant. There are \(O(t^2)\) truncated types, and the \(v\)-tail in \(u\) is geometric by mixing a Poisson process with exponential age. Coordinate martingale increments outside the cutoff enlarged by one are zero on the support event, including their compensators. Thus the union and Gronwall argument in A76 is valid; alternatively the weighted argument below avoids a growing coordinate truncation. The leading size asymptotics are
\[
 n(t)\sim (W_\infty/v(h))(1+1/\alpha)e^{\alpha t},\qquad
 T_n\sim \alpha^{-1}\log n. \tag{2}
\]
This follows from the projected nonleaf count and the up-count integral plus its bracket bound. The size increments are exactly one, with nonexplosion and infinite growth. Consequently A76's deterministic-size \(O_\omega(n^{-1/2+\delta})\) joint rate is valid.

For the PGF, take \(f=x^uy^j\) in \(v(\alpha-Q)f=\alpha f(x_0)\). With \(F_0(x)=F(x,0)\), multiplication by \(y\) yields
\[
 [-xy^2+(\alpha+2)y-1]F=\alpha y^2+(y-1)F_0.
\]
The root \(\rho=2/(\alpha+2+\sqrt{(\alpha+2)^2-4x})\in(0,1)\) cancels the numerator, giving \(F_0=\alpha\rho^2/(1-\rho)\) and
\[
 F(x,y)=\alpha\rho\frac{y+\rho/(1-\rho)}{1-x\rho y}.
\]
It normalizes to one, \(F(x,1)=\alpha/(1+\alpha-x)\), with \(v(U=u)=r c^u\); \(v(J=j)=r^j\) for \(j\ge1\), \(v(J=0)=1-\alpha\). The source law is \(p_1=c,\ p_k=r^2c^{k-2}\), \(k\ge2\). Independent exact replay: A76 compressed Lean blob bc8cfea1524eb28dfc67de394e67129c85a5fe86 decodes to e37fc27d5f64deb27cdb60518e2e7bf6c97299b0; Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all 25 axiom reports, only standard axioms. The probability and operator arguments are prose, not kernel formalized.

## 3. Weighted spectral separation and preliminary strong bound

For \(z_0>1\), let \(B_{z_0}\) be the complex weighted supremum test space with norm
\(\|f\|_{B_{z_0}}=\max(|f(\ell)|,\sup_x |f(x)|z_0^{-u})\).
Its natural predual is \(\ell^1_{z_0}\). The generators are bounded there because a transition increases \(u\) by at most one, with a fixed birth type. The single-life semigroup on nonleaves has norm at most \(\exp((z_0-1)t)\), since the up count is Poisson(t) and the \(j\) bound is invariant. Thus the same rank-one resolvent proof applies in \(\Re z>z_0-1\); on the bounded test \(b\) the Markov resolvent is unchanged. For \(z_0-1<\alpha\), the unique spectral value in this half-plane is still the simple \(\alpha\). Its projection is exactly the one above, since \(v\) has finite \(z_0^U\) moment and \(\mathcal A\) is the triangular extension by zero. Therefore for every \(\eta>z_0-1\)
\[
 \|e^{t\mathcal A}(I-\Pi)\|_{B_{z_0}}\le C_{z_0,\eta} e^{\eta t}. \tag{3}
\]
All operators have bounded preadjoints on the weighted count spaces: row-support finite and weighted row norms uniformly bounded. This also proves the same statement on the invariant test space \(\ker p\); \(\Pi D=0\). No compactness or uniform ergodicity of the reflected walk is asserted.

Choose deterministic \(\theta>1\) sufficiently close to one that \(\theta^4<1+\alpha\) and \(B\log\theta<\alpha/4\), where \(B\) is any sufficiently large constant from the Poisson maximum bound above. Select \(\zeta>\theta^2\) with \(\zeta^2<1+\alpha\); fix \(1<a<\theta\). These choices also ensure \(\zeta-1<\alpha/2\): \(\sqrt{1+\alpha}<1+\alpha/2\).

For \(H_t(z_0)=Z_t z_0^U\), the first-moment semigroup gives
\[
 \mathbb E H_t(z_0)\le C_{z_0} e^{\alpha t}\quad(1<z_0<1+\alpha). \tag{4}
\]
Indeed the nonleaf exponential on the \(B_{z_0}\) space is the sum of its leading mode and (3), with \(\eta<\alpha\). Its first-moment identification for an unbounded weighted test follows first by positivity/truncation, or by the one-jump expansion on the weighted space: comparison with a pure birth process at rate two, with each jump increasing the total weight by at most a fixed multiplicative factor, gives a uniform \(O(t^2)\) relative weighted remainder on paths with at least two jumps. The comparison can be localized, or checked by the geometric law of the number of rate-two Yule births, whose exponential moments are finite for sufficiently small \(t\). This verifies norm differentiation at zero and the exponential identity; the semigroup property extends it to all \(t\).

Write \(Y_t=V_t(I-\Pi)\). For a coordinate indicator \(e_x\) at \(u=m\) (take \(m=0\) for the leaf coordinate), \(\|e_x\|_{B_\zeta}=\zeta^{-m}\). In the time-dependent martingale integral in Sec. 2, the absolute event increment is at most \(C\zeta^{-m}e^{\eta(t-s)}\zeta^u\) when the parent has type \(u\). Take \(\zeta-1<\eta<\alpha/2\). Equation (4) at \(z_0=\zeta^2\) and the martingale isometry now give
\[
 \mathbb E|Y_t e_x|^2\le C\zeta^{-2m}e^{\alpha t}. \tag{5}
\]
All integrals of these unbounded tests are first localized at finite population and maximum type; the bracket bound above permits passage in \(L^2\). The following maximal estimate is taken in the **weighted norm itself**, not by an invalid countable union of coordinate events. Put \(\widetilde M_t=M_t(I-\Pi)\). Since \(\Pi\) is the spectral projection, \(\mathcal A\Pi=\Pi\mathcal A=\alpha\Pi\), and the compensated jump equation gives, coordinatewise,
\[
Y_t=Y_k+\int_k^t Y_s\mathcal A\,ds+\widetilde M_t-\widetilde M_k,
\qquad k\le t\le k+1. \tag{6a}
\]
The preadjoint of \(\mathcal A\) is bounded on \(\ell^1_d\): every row has finite support and a transition changes \(u\) by at most one. Write \(C_d\) for this operator norm. The rank-one projection and \(I-\Pi\) are bounded on \(B_\zeta\), since \(h\) is bounded and \(\nu\) has a finite \(\zeta^u\)-moment.

For a nonleaf coordinate \(x=(m,j)\), put \(g_x=(I-\Pi)e_x\); for the leaf coordinate take \(m=0\). Then \(\|g_x\|_{B_\zeta}\le C\zeta^{-m}\). A jump from a parent of type \(y=(u,j)\) changes \(g_x\) by at most \(C\zeta^{u-m}\), because each allowed event changes \(u\) by at most one and adds only the fixed birth type. Hence the predictable bracket of the scalar martingale \(\widetilde M(e_x)=M(g_x)\) satisfies
\[
\mathbb E\!\left[\langle\widetilde M(e_x)\rangle_{[k,k+1]}\right]
 \le C\zeta^{-2m}\mathbb E\!\int_k^{k+1}H_s(\zeta^2)\,ds
 \le C\zeta^{-2m}e^{\alpha k},
\]
using (4) at \(z_0=\zeta^2\). Localization followed by monotone convergence justifies the bracket calculation for the unbounded weighted population. Doob's \(L^2\) inequality therefore gives
\[
\left(\mathbb E\sup_{k\le t\le k+1}
 |\widetilde M_t(e_x)-\widetilde M_k(e_x)|^2\right)^{1/2}
 \le C\zeta^{-m}e^{\alpha k/2}. \tag{6b}
\]

For \(1\le d<\zeta\), define
\[
R_k=\sum_{x\in E}d^{u(x)}
 \sup_{k\le t\le k+1}|\widetilde M_t(e_x)-\widetilde M_k(e_x)|,
\qquad u(\ell)=0.
\]
There are at most \(u+K+1\) nonleaf coordinates at level \(u\). Minkowski's inequality in \(L^2\), applied to the **sum of coordinate suprema**, gives
\[
(\mathbb E R_k^2)^{1/2}
 \le C e^{\alpha k/2}
 \left(1+\sum_{u\ge0}(u+K+1)(d/\zeta)^u\right)<\infty. \tag{6c}
\]
The same Minkowski estimate applied to (5) gives
\[
(\mathbb E\|Y_k\|_d^2)^{1/2}
 \le C e^{\alpha k/2}
 \left(1+\sum_{u\ge0}(u+K+1)(d/\zeta)^u\right). \tag{6d}
\]
In particular, the tails \(u>J\) in both bounds tend to zero in \(L^2\). Thus finite-coordinate truncations of \(\widetilde M_t-\widetilde M_k\) converge in \(L^2\), uniformly for \(t\in[k,k+1]\), in \(\ell^1_d\); the coordinatewise identity (6a) is consequently an identity of \(\ell^1_d\)-valued paths. Taking norms in (6a), using the preadjoint bound, and then applying Gronwall yields
\[
\sup_{k\le t\le k+1}\|Y_t\|_d
 \le e^{C_d}\bigl(\|Y_k\|_d+R_k\bigr).
\]
Combining (6c) and (6d) proves
\[
 \mathbb E\sup_{k\le t\le k+1}\|Y_t\|_d^2
 \le C_{d,\zeta}e^{\alpha k}. \tag{6}
\]
Markov's inequality is now applied once to this norm estimate:
\[
\Pr\!\left\{\sup_{k\le t\le k+1}\|Y_t\|_d>
 e^{\alpha k/2}(k+1)^{1/2+\epsilon}\right\}
 \le C_{d,\zeta}(k+1)^{-1-2\epsilon}.
\]
The right-hand side is summable. Borel--Cantelli therefore gives the claimed almost-sure weighted-norm bound for every \(\epsilon>0\), without taking a union over the countably infinite type space.

Since the size-centered count satisfies \(V_tD=Y_tD\) and \(D\) is bounded on \(B_d\), (2) yields, writing \(E_n=V_n-np\),
\[
 \|E_n\|_d=O_\omega(\sqrt n(\log n)^{1/2+\epsilon}),\qquad d<\zeta. \tag{7}
\]
In particular this holds at \(d=\theta^2\), so almost surely \(H_n(\theta^2)\le C_\omega n\). Also \(q_n/n\to\alpha>0\), and the Poisson maximum bound and (2) give \(\max_{\mathrm{occupied}\ x}\theta^u\le C_\omega n^\gamma\) for a fixed \(\gamma<1/2\) (choose \(\gamma\) strictly between \(B\log\theta/\alpha\) and \(1/2\)). These estimates include all finite exceptional initial types.

## 4. Exact deterministic-size linearization

For a centered test \(f\in\ker p\), conditional expectation of the one-step change is \(V_n\mathcal Af/q_n=E_n\mathcal Af/q_n\). Let \(\xi_{n+1}\) be the count increment minus its conditional mean, a signed martingale difference of total mass zero. For general tests use \(Df\). Thus
\[
 E_{n+1}f=E_n f+E_n\mathcal ADf/(\alpha n)+\xi_{n+1}f+R_nf,
 \quad
 R_nf=E_n\mathcal ADf(1/q_n-1/(\alpha n)). \tag{8}
\]
This is an exact identity, not a linearization of the probability law with an unbounded error. Since \(q_n-\alpha n=E_n(1+b)\), (7) gives \(\|R_n\|_a=O_\omega(n^{-1+2\delta})\) for every \(\delta>0\). On centered tests define \(P_{n,k}=\prod_{j=k}^{n-1}(I+\mathcal A/(\alpha j))\) for \(k\le n\), with the empty product the identity. For \(B_d\), \(1\le d\le\theta\), choose a common \(\beta<1/2\) larger than \((\theta-1)/\alpha\). Then
\[
 \|P_{n,k}\|_{\ker p\subset B_d}\le C(n/k)^\beta,\quad
 P_{n,k}\longrightarrow e^{-(\log x)\mathcal A/\alpha}
 \ \text{in operator norm if }k/n\to x>0. \tag{9}
\]
To see this, for sufficiently large \(j\) take the operator logarithm of each factor, equal to \(\mathcal A/(\alpha j)+O(j^{-2})\). All factors and their logarithms commute. The total error in the exponent is uniformly bounded, and tends to zero when \(k\to\infty\); the harmonic sum differs from \(\log(n/k)\) by \(O(1/k)\). Use (3) on \(\ker p\); finitely many early factors are absorbed into \(C\). In particular no diagonalization of the infinite matrix is used. Convergence is uniform for \(k/n\) in compact subintervals of \((0,1]\).

Iterating (8), using (9) in \(\ell^1_a\), proves
\[
 E_n=\sum_{k=n_0}^{n-1}\xi_{k+1}P_{n,k+1}D+o_\omega(\sqrt n). \tag{10}
\]
Here and below a row measure followed by an operator means its action on tests. The initial term is \(O(n^\beta)\), and the remainder is bounded by \(C_\omega n^\beta\sum_{k<n} k^{-1+2\delta-\beta}=O_\omega(n^{\max(\beta,2\delta)}(1+\log n))=o(\sqrt n)\) for \(2\delta<1/2\).

## 5. CLT and the infinite-dimensional tail

For centered \(f,g\) define the limiting conditional covariance form
\[
 \Gamma(f,g)=\frac r\alpha\sum_{x\in S_K}v(x)
 [d_x^+f\,d_x^+g+b(x)d_x^-f\,d_x^-g]. \tag{11}
\]
The actual conditional covariance is this expression with \(rv(x)/\alpha\) replaced by \(Z_k(x)/q_k\), minus the product of the conditional means. The latter converge to zero for centered tests, because \(p\mathcal A=\alpha p\). For bounded tests the convergence of these forms is uniform on supremum-norm bounded pairs by (7) in the unweighted norm and \(q_k/k\to\alpha\).

Apply the scalar martingale triangular-array CLT to (10) tested against any bounded real \(f\), with \(n^{-1/2}\xi_{k+1}P_{n,k+1}Df\). The deterministic bound on their maximum absolute size is \(O(n^{\beta-1/2})\), since count increments and their means have bounded unweighted total variation; hence conditional Lindeberg holds. The conditional variance sum converges almost surely to
\[
 \int_0^1\Gamma(e^{-(\log x)\mathcal A/\alpha}Df,
                 e^{-(\log x)\mathcal A/\alpha}Df)\,dx .
\]
For \(k/n\ge\varepsilon\) use uniform operator convergence and a Riemann sum. The omitted portion is \(O(\varepsilon^{1-2\beta})\) by (9) and the uniform bounded-test conditional variance estimate (the event probabilities always sum to one). Substitution \(x=e^{-\alpha t}\) gives (1). The martingale CLT applies also when variance is zero, in which case conditional variance plus boundedness implies convergence to zero in probability (or use the standard degenerate version). Linear combinations give every finite coordinate marginal by Cramér–Wold.

To prove tightness in the actual weighted count norm rather than merely convergence of coordinates, localize as follows. For an integer \(M\), let \(\tau_M\) be the first \(k\ge n_0\) with \(q_k<k/M\), \(H_k(\theta^2)>Mk\), or \(\max_{\mathrm{occupied}}\theta^u>M k^\gamma\). Section 3 implies \(\Pr(\tau_M<\infty)\to0\) as \(M\to\infty\). Use stopped differences \(\xi_{k+1}1_{\{\tau_M>k\}}\), a predictable truncation. For a test \(g\) with finite \(B_\theta\) norm, its conditional variance before the stop is bounded by \(C\|g\|_{B_\theta}^2 H_k(\theta^2)/q_k\le C_M\|g\|_{B_\theta}^2\): each event-parent weight is at most a constant times \(\theta^u\), and subtracting the mean does not increase variance. For \(e_x\) with \(u=m\), \(\|De_x\|_{B_\theta}\le C\theta^{-m}\) by the finite \(\theta\) moment of \(p\). Hence (9) and orthogonality of martingale differences give for the stopped, normalized sum in (10)
\[
 \mathbb E|G_n^{(M)}e_x|^2
 \le C_M\theta^{-2m} n^{-1}\sum_{k<n}(n/(k+1))^{2\beta}
 \le C'_M\theta^{-2m}. \tag{12}
\]
Consequently the expected \(\ell^1_a\) tail over \(u>J\) is at most \(C_M\sum_{m>J}(m+K+1)(a/\theta)^m\), uniformly in \(n\). On the no-stop event the stopped and actual sums coincide. First let \(J\to\infty\), then \(M\to\infty\); this proves vanishing tails in probability uniformly in the limit. Together with tight finite coordinates and the \(o_\omega(\sqrt n)\) remainder in (10), this gives tightness in the separable weighted \(\ell^1\) space (choose successive finite cutoffs with summable tail failure probabilities, the resulting closed coordinate-bounded uniformly tail-small sets being compact). All subsequential laws have the same finite Gaussian coordinate laws, which determine their Borel law. This proves Theorem B. For tests in \(B_a\), truncate their type coordinates: convergence in \(B_\theta\) follows from \(a<\theta\), and (11), (3) give a continuous covariance form in \(B_\theta\). Thus (1) holds for every continuous linear test on \(\ell^1_a\), and the limit is a Gaussian random element.

## 6. Sharp almost-sure upper rate

Use the same stopped differences, now at dyadic sizes \(n=2^h\). For the unnormalized sum in (10) tested against \(e_x\), (9) and the stopping bounds give deterministic predictable bracket at most \(C_M\theta^{-2m} n\), and each absolute increment at most
\[
 C_M\theta^{-m}(n/(k+1))^\beta k^\gamma
 \le C_M\theta^{-m} n^\lambda,\qquad
 \lambda=\max(\beta,\gamma)<1/2 .
\]
For the centered increment, its conditional mean is bounded by the maximum possible event jump, so the same bound up to a factor two holds. The ordinary two-sided Freedman inequality for a martingale with jump bound \(b\) and predictable bracket at most \(v\) gives tail at most \(2e^{-s}\) at threshold \(C(\sqrt{v s}+bs)\), also for its maximal partial sum. Take \(s=4(\log(h+2)+m+1)\). A union over all coordinates and \(h\) is summable, since the number of types at \(m\) is \(m+K+1\). By Borel–Cantelli, on \(\{\tau_M=\infty\}\), eventually simultaneously all coordinate errors are bounded by
\[
 C_M\theta^{-m}\{\sqrt{n(\log(h+2)+m+1)}
             +n^\lambda(\log(h+2)+m+1)\}.
\]
Summing with weights \(a^m\) uses the geometric ratio \(a/\theta<1\), yielding \(O_\omega(\sqrt{n\log(h+2)})\) in \(\ell^1_a\). The error in (10) is smaller. Taking the countable union over \(M\) proves this a.s. on all dyadic endpoints.

On the interval \([n,2n]\), apply the maximal version of the same inequality to the stopped raw martingale \(\sum_{k=n}^{l-1}\xi_{k+1}\), \(n\le l\le2n\): the coordinate bracket is again \(O_M(\theta^{-2m}n)\) and the jump bound \(O_M(\theta^{-m}n^\gamma)\). The same simultaneous summation proves the \(O_\omega(\sqrt{n\log(h+2)})\) bound on its supremum in weighted norm. The exact centered recursion before replacing the denominator is \(E_{k+1}=E_k+E_k\mathcal AD/q_k+\xi_{k+1}\). Since \(q_k\ge k/M\) on the no-stop event, boundedness on the weighted space and discrete Gronwall over a dyadic interval multiply the starting error plus martingale supremum by at most \(\exp(C_M\sum_{k=n}^{2n-1}1/k)\), a fixed constant. This proves the upper bound of Theorem A for all sizes.

## 7. Lower limsup and exact covariance kernel

Let \(M_n^{L}=\sum_{k=n_0}^{n-1}(\Delta L_k-N_k/q_k)\). Its bounded martingale differences have conditional variances \((N_k/q_k)(1-N_k/q_k)\to cr>0\). Thus its predictable quadratic variation is asymptotic to \(cr\,n\), and Stout's martingale LIL gives a.s.
\[
 \limsup |M_n^L|/\sqrt{n\log\log n}=\sqrt{2cr}.
\]
The bounded increments satisfy the LIL small-jump hypothesis since \(\sqrt{n/\log\log n}\to\infty\). Write \(F=1_{\mathrm{nonleaf}}-c(1+b)\), zero at \(\ell\). The drift error is \(N_k/q_k-c=E_kF/q_k\). The root \(c\) lies between \(1/2\) and \(2/3\), so \(F\) takes values \(r,1-2c,0\), of oscillation exactly \(c\). On a signed measure of total mass zero, \(|E_kF|\le(c/2)\|E_k\|_1\) and \(|E_k e_\ell|\le\|E_k\|_1/2\). Let \(J=\limsup\|E_n\|_1/\sqrt{n\log\log n}\), finite by the upper bound. Using \(q_k/k\to\alpha\) and \(\sum_{k\le n} k^{-1/2}\sqrt{\log\log k}\le(2+o(1))\sqrt{n\log\log n}\), the leaf identity \(E_n e_\ell=E_{n_0}e_\ell+M_n^L+\sum_{k<n}(N_k/q_k-c)\) implies \(\sqrt{2cr}\le(1/2+c/\alpha)J\). This proves the claimed strictly positive lower limsup. It is not a claim that every sample path has a nonzero liminf.

All standard types \(0\le j\le u+1\) have positive \(v\)-mass: a finite path of \(u\) consecutive ups followed by \(u+1-j\) effective downs reaches the type from \(x_0\), with positive probability before the independent exponential age and then no more events until that age. Conversely this region is invariant. If (1) has zero variance, its continuous nonnegative integrand is zero at \(t=0\). Equation (11) forces \(d_x^\pm Df=0\) for every allowed event on this region. Put \(A=Df(\ell)\), \(B=Df(x_0)\). Successive up steps followed by down steps uniquely force \(Df(u,j)=jB-u(A+B)\). Conversely a function of this form annihilates both event increments, so \(\mathcal A Df=0\) on the invariant standard region, including the leaf coordinate. The semigroup preserves these values there, regardless of values elsewhere; its bracket is therefore zero for all \(t\). In particular \(f=e_\ell\) has \(\Gamma(De_\ell,De_\ell)=c r^2+r c^2=cr>0\), using limiting up/down option probabilities \(c,r\); continuity near \(t=0\) proves strict variance positivity. The kernel consists exactly of the stated conservation laws and exceptional values; the positive variance is genuine, rather than a random time-change artifact.

## 8. Reproducibility, evidence and novelty limits

The independent 25-declaration exact Lean replay above checks the finite type dynamics. [ProxyFluctuations28.lean](../sims/ProxyFluctuations28.lean) adds nine strict Lean 4.36.0-rc2 checks for the integer versions of jump-kernel propagation, weight increments, conserved sums, centering and the scalar leaf-bracket identity. After this amendment, the exact Lean file was replayed on 2026-12-13 with Lean 4.36.0-rc2 using `lean --error=hasSorry -DwarningAsError=true ProxyFluctuations28.lean`; all nine declarations compile, with only the standard axioms `propext`, `Classical.choice`, and `Quot.sound` and no `sorryAx`. The Lean file formalizes the finite integer jump-kernel, triangular-support propagation, weight/conservation identities, centering cancellation and leaf-bracket identity. The following remain analytic proof obligations rather than kernel-checked declarations: the weighted Banach-space generator and spectral separation, bounded preadjoints, the projected coordinate bracket/Doob estimate, the ℓ¹_d-valued martingale identity and Minkowski/Gronwall maximal bound, the deterministic-size linearization, infinite-dimensional tightness, the Gaussian martingale CLT, and the Freedman/Stout LIL. The replay is a check of the unchanged exact Lean blob `8a52fa44a1ed280575e74123ae278dd4e80b5332`, not a formalization of those analytic steps. The LIL uses only bounded increments and linear limiting predictable bracket; the upper proof uses the discrete Freedman inequality on stopped arrays. These are standard results: W. F. Stout, Z. Wahrscheinlichkeitstheorie verw. Geb. 15 (1970), 279–290, DOI 10.1007/BF00533299; D. A. Freedman, Ann. Probab. 3 (1975), 100–118; Hall–Heyde, Martingale Limit Theory and Its Application (1980), martingale triangular-array CLT.

Source scope checked directly at https://arxiv.org/html/2509.17200v1, Sec. III.2–III.3.1 and IV.1 Eq. (52). Scoped search on 2026-12-13 for the model's empirical-rate/CLT/LIL results did not find a prior exact weighted joint theorem. General fluctuation methodology is not novel: Janson, Functional limit theorems for multitype branching processes and generalized Polya urns, SPA 2004, DOI 10.1016/j.spa.2003.12.002, treats finite types; Janson–Mailler–Villemonais, Fluctuations of balanced urns with infinitely many colours, EJP 28 (2023), DOI 10.1214/23-EJP951, develops the infinite-colour stochastic-approximation and spectral fluctuation method. Here the activity normalization varies with the sampled state, so the direct centered recursion and the weighted strong-tail argument are explicitly proved, not simply assumed from a balanced-urn theorem. Hartle–Krapivsky arXiv:2602.01021 studies joint degree/leaf-degree counts and fluctuations in the different preferential-attachment model. The specific A76 strong-rate/PGF review is ACCEPT on mathematics and source match; scoped external priority is favorable but not exhaustive, and the new CLT/LIL manuscript needs independent review and closer comparison with general measure-valued urn theorems. Neither the review nor the new companions change the original verified-solution count.
