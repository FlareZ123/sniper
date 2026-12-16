# Literal disproof and corrected complete zero classification for the GKP conjecture

**Agent 16, 2026-12-12. Candidate complete solution of the original arXiv v1 conjecture (disproof), plus proof of the corrected intended assertion. Independent review requested.**

## 1. Exact original question and the correction

Source: Antonio J. Durán, Mario Pérez and Juan L. Varona, *Zeros of GKP sequences of polynomials*, arXiv:2607.06578v1 (2 July 2026), [HTML](https://arxiv.org/html/2607.06578v1), [PDF](https://arxiv.org/pdf/2607.06578), concluding Conjecture on printed p.18 and discussion on p.19, referring to (6.1), (6.2), (6.5), (6.10). The PDF text and HTML agree; the PDF screenshot endpoint was inaccessible. The abstract page lists only v1. As in (1.4) and (6.1), use
\[
 s_0^{v,u}(z)=1,\qquad
 s_{n+1}^{v,u}(z)=(1-z^2)(s_n^{v,u})'(z)+(v+uz)s_n^{v,u}(z).
\]
For a monic real \(P(t)=\sum_{j=0}^K\gamma_jt^{K-j}\) with \(\gamma_K\ne0\), let
\[
 q_n^{v,u}(x)=\sum_{j=0}^K\gamma_j s_{n-j}^{v,u}(2x+1),\qquad n\ge K.
\]
The printed conjecture claims eventual reality of every zero when \(|v|+u<0\) and \(P(\pm(u+v-2l))\ne0\) for natural \(l\). Its superscripts are interchanged in the conjecture text but the referenced (6.1) and operator discussion fix the above meaning. We retain the exact nonvanishing hypothesis, rather than silently correcting it.

**Theorem 1 (literal disproof).** Take \(u=-3/2\), \(v=1/2\), \(K=2\), \(P(t)=(t-4)^2=t^2-8t+16\). All the printed hypotheses hold even for \(l\ge0\), but \(q_n^{v,u}\) has a nonreal conjugate pair for *every* \(n\ge2\).

**Theorem 2 (corrected conjecture, affirmative and stronger).** For \(|v|+u<0\), define the two actual spectral sequences
\[
 \lambda_{R,j}=u+v-2j,\qquad \lambda_{L,j}=v-u+2j,\qquad j=0,1,\ldots.
\]
If \(P\) does not vanish at any of these points, then \(q_n^{v,u}\) has only simple real zeros for all sufficiently large \(n\). This proves the intended conjecture including the symmetric \(v=0\) case, with no restriction on the reality of the zeros of \(P\). The left lattice is \(v-u+2j\), not \(-u-v+2j\).

In fact, for any nonzero real \(P\), including arbitrary spectral zeros, the following exact eventual classification holds. For \(\sigma\in\{R,L\}\) put \(I_\sigma=\{j\ge0:P(\lambda_{\sigma,j})\ne0\}\) and \(a_\sigma=\min I_\sigma\). For consecutive \(a<b\) in \(I_\sigma\), let \(g=b-a\), \(G_{\sigma,j}=|\lambda_{\sigma,j}|>0\), \(c_j=(-u)_j/j!>0\), and
\[
 \rho_{\sigma,a,b}=(G_{\sigma,a}/G_{\sigma,b})^{1/g}.
\]
Here \((-u)_j\) denotes the rising factorial. At the right endpoint use the local coordinate \(x\), and at the left endpoint use \(-1-x\). For \(m=n-K\to\infty\), the \(g\) roots of the cluster for the gap \(a,b\), divided by \(\rho_{\sigma,a,b}^{m}\) in the appropriate coordinate, tend one apiece to the \(g\) distinct roots of
\[
 w^g=-\frac{c_a P(\lambda_{\sigma,a})}{c_b P(\lambda_{\sigma,b})}.
 \tag{1}
\]
Every such root is simple eventually. The endpoint multiplicities are exactly \(a_R,a_L\), even before taking the limit. Outside sufficiently large fixed finite clusters all roots are simple in \((-1,0)\), for every sufficiently large \(m\).

Consequently, the exact eventual number of nonreal zeros, counting multiplicity, is the sum over both sequences of \(g-r_g\) over consecutive pairs in \(I_\sigma\), where \(r_g=1\) for odd \(g\), \(r_g=2\) for even \(g\) and opposite sample signs, and \(r_g=0\) for even \(g\) and equal sample signs. Only finitely many summands are nonzero. The number of roots in \((0,\infty)\) and \((-\infty,-1)\) equals the sign variation count of the corresponding nonzero samples. Thus eventual real-rootedness holds iff each gap in each sequence has length 1, or length 2 with opposite sample signs. Initial zero runs impose no further condition. This includes, rather than separately counting, the corrected source question.

## 2. Explicit all-degree counterexample

Put \(m=n-2\). The differential operator on \(s_n(2x+1)\), from (6.2), is
\[
 L=-2x(1+x)D_x-1-3x
\]
for the chosen \(u,v\). In the reflected coordinate \(w=-1-x\), it becomes
\[
 R=2w(1+w)D_w+2+3w.
\]
Indeed \(x(1+x)=w(1+w)\), \(D_x=-D_w\), and \(-1-3x=2+3w\). Since the source sequence starts at 1 and each step is \(L\), the *literal* polynomial of (6.1) is
\[
 F_m(w)=q_{m+2}^{v,u}(-1-w)
       =R^{m+2}1-8R^{m+1}1+16R^m1
       =R^m(R-4)^2 1 .
\]
Directly \((R-4)^21=4-6w+15w^2\). Write \(A_m,B_m,C_m\) for the constant, linear and quadratic coefficients of \(F_m\). Since \(R\) never lowers a monomial's degree, all higher coefficients are irrelevant to these three:
\[
 A_{m+1}=2A_m,\qquad
 B_{m+1}=4B_m+3A_m,\qquad
 C_{m+1}=6C_m+5B_m. \tag{2}
\]
From the initial triple \((4,-6,15)\), induction gives
\[
 A_m>0,\quad 2B_m=-3A_m,\quad C_m\ge3A_m.
\]
The last step follows because \(C_{m+1}\ge18A_m-15A_m/2=21A_m/2\ge 3A_{m+1}\). In particular
\[
 B_m^2-2A_m C_m\le(9/4-6)A_m^2<0. \tag{3}
\]
For any real polynomial with all roots real, the coefficient triple \(A,B,C\) must satisfy \(B^2-2AC\ge0\). One proof does not divide by roots: for a multiplication by \(w-r\), \(r\in\mathbb R\), the new triple is \((-rA,A-rB,B-rC)\) and the new discriminant-like expression equals \(A^2+r^2(B^2-2AC)\). Induction over real linear factors starts with a constant polynomial and hence a nonnegative expression. Equivalently this is the Laguerre inequality at zero. By the fundamental theorem of algebra, (3) rules out all-real zeros. The polynomial has exact degree \(m+2\), since \(R\) maps degree \(d\) to \(d+1\) with leading factor \(2d+3>0\). Reflection preserves reality and multiplicity.

The parameter condition is \(|1/2|-3/2=-1<0\). The tested arguments \(\pm(-1-2l)\) are odd integers for all natural \(l\) and never 4. The only root of \(P\) is 4, so every printed nonvanishing condition holds. The other source requirements \(K=2,\gamma_0=1,\gamma_2=16\ne0\) hold. Thus this is a counterexample for every allowed \(n\), not merely for a finite prefix or an alternate statement. It also exposes the same hypothesis mismatch in the printed (1.9)/(6.10) real-rooted-\(P\) case; do not count that as another conjecture. The source Lemma 6.4 gives a prior right-lattice double-zero obstruction, but the left-lattice zero 4 is **not** forbidden by the printed hypothesis. The corrected left sequence is \(2,4,6,\ldots\).

## 3. Exact spectral diagonalization and reflection

We prove Theorem 2 independently of the source's real-rooted-\(P\) induction (which cannot be used with the erroneous general-\(v\) lattice). Write \(\alpha=-u>0\), \(\beta=-u-v>0\), \(\gamma=-u+v>0\), so \(\beta+\gamma=2\alpha\). For sign counting it is convenient to use \(T=-\tilde\Lambda_{v,u}\) from (6.2):
\[
 T=a(x)D_x+b(x),\qquad
 a(x)=2x(1+x),\quad b(x)=\beta+(\beta+\gamma)x .
\]
For monic \(P\), set \(W(t)=(-1)^K P(-t)\), also monic. Then
\[
 q_{m+K}^{v,u}=(-1)^{m+K}T^m W(T)1 .
 \tag{4}
\]
It suffices to study \(F_{m,W}=T^m W(T)1\); a nonzero scalar does not change zeros. For a degree \(d\) polynomial, \(T\) raises degree by one and multiplies the leading coefficient by \(2d+\beta+\gamma>0\). Thus \(F_{m,W}\) has exact degree \(m+\deg W\) with positive leading coefficient.

Let \(z=x/(1+x)\), so \(x=z/(1-z)\), and let \(h(z)=(1-z)^\alpha\) denote the analytic branch with \(h(0)=1\) near zero. The change of variable gives \(a(x)D_x=2zD_z\), and \(2zh'/h+b(x)=\beta\). Hence
\[
 T(h(z)G(z))=h(z)(2zD_z+\beta)G(z).
\]
Since \(h^{-1}=(1-z)^{-\alpha}=\sum_{j\ge0}c_j z^j\), the exact convergent local series for each finite \(m\) and polynomial \(W\) is
\[
 F_{m,W}(x)=h(z)\sum_{j\ge0}c_j(\beta+2j)^m W(\beta+2j)z^j .
 \tag{5}
\]
For the reflected coordinate \(y=-1-x\), \(a(-1-y)=a(y)\) and \(b_{\beta,\gamma}(-1-y)=-b_{\gamma,\beta}(y)\), while \(D_x=-D_y\). Thus reflection conjugates \(T_{\beta,\gamma}\) to \(-T_{\gamma,\beta}\). The left series is
\[
 F_{m,W}(-1-y)=(-1)^m h(\zeta)
     \sum_{j\ge0}c_j(\gamma+2j)^m W(-\gamma-2j)\zeta^j,
 \qquad \zeta=y/(1+y).
 \tag{6}
\]
The weights \(c_j=(\alpha)_j/j!\) are strictly positive. Formula (4) translates the samples in (5),(6) to \(P(-\beta-2j)=P(u+v-2j)\) and \(P(\gamma+2j)=P(v-u+2j)\). This proves the asserted spectral correction, including when \(v\ne0\). The source's Remark 6.1 shift \(P(t+v)\) is consistent with these two lattices.

## 4. Finite-cutoff localization at both endpoints

We adapt the bulk/cluster induction of Agent 34's [Bell and modified Eulerian gap classification](../../duran-generalized-bell-negative-parameters/im-results/eventual-gap-classification-agent34.md) (exact blob fe9c9f99b12d012dd4c648d264130f0e3a3d4a78), with the new two-parameter spectra and correction term. We give all details for GKP.

Fix \(d>0\) and a nonzero sample polynomial \(U(j)\), with weights \(c_j\) from above. For
\[
 S_{m,U,d}(z)=\sum_{j\ge0} c_j U(j)(d+2j)^m z^j
\]
choose any integer \(J\ge1\) with \(U(J)\ne0\), and numbers
\[
 \frac{d+2(J-1)}{d+2J}<t_-<t_+<
 \frac{d+2J}{d+2(J+1)}<1.
 \tag{7}
\]
For either \(t=t_-,t_+\), \(f(j)=(d+2j)t^j\) has unique maximum at \(J\), because the ratio of successive values is \(t(d+2j+2)/(d+2j)\), strictly decreasing with \(j\). Set \(\delta=\sup_{j\ne J}f(j)/f(J)<1\); it is strictly less than 1 since \(f(j)\to0\). On \(|z|=t^m\) the sum of magnitudes of all terms except \(J\), divided by the magnitude of the \(J\)-th term, is at most
\[
 \frac{\delta^{m-1}}{c_J|U(J)|}
       \sum_{j\ne J}c_j |U(j)|\frac{f(j)}{f(J)}.
 \tag{8}
\]
The sum is finite by the ratio test, since \(c_{j+1}/c_j=(\alpha+j)/(j+1)\to1\), \(U\) is polynomial, and \(t<1\). This ratio tends to zero as \(m\to\infty\). Rouché therefore counts exactly \(J\) zeros in \(|z|<t_-^m\) and in \(|z|<t_+^m\), including any zero at the origin. Also at the negative real point \(z=-t_+^m\) the sign of \(S\) is \((-1)^J\operatorname{sign}U(J)\).

Apply this separately to (5),(6), with \(d=\beta,\gamma\) and \(U(j)=W(\beta+2j), W(-\gamma-2j)\), respectively. Choose the respective \(t_{\sigma,-},t_{\sigma,+}\) once for each endpoint. The two inner clusters are the preimages of \(|z|<t_{R,-}^m\) and \(|\zeta|<t_{L,-}^m\). They each contain exactly \(J\) polynomial roots counting multiplicity, since \(h\) is analytic nonzero there and the Möbius map is invertible there. They are disjoint for all large \(m\). Their roots satisfy \(|x|\le t_{R,-}^m/(1-t_{R,-}^m)\) or \(|1+x|\le t_{L,-}^m/(1-t_{L,-}^m)\). Use bulk interval
\[
 I_m=(-1+D_{L,m},-D_{R,m}),\qquad
 D_{\sigma,m}=t_{\sigma,+}^m/(1+t_{\sigma,+}^m).
 \tag{9}
\]
It is nonempty for all large \(m\); the cluster-to-endpoint distance divided by the distance from that endpoint to any bulk point is at most
\((t_{\sigma,-}/t_{\sigma,+})^m (1+t_{\sigma,+}^m)/(1-t_{\sigma,-}^m)\to0\).
In particular both ratios are at most \(1/10\) for all sufficiently large \(m\). At the right and left bulk boundaries, the signs of \(F_{m,W}\) are respectively
\[
 (-1)^J\operatorname{sign}W(\beta+2J),\qquad
 (-1)^{m+J}\operatorname{sign}W(-\gamma-2J).
 \tag{10}
\]
The powers \(h\) in these real evaluations are positive. All statements apply simultaneously to any prescribed finite collection of polynomials \(W\) whose samples at \(J\) are nonzero, with one large-\(m\) threshold.

## 5. All remaining roots are real and simple: finite factor induction

Factor \(W\) over \(\mathbb R\) into monic linear factors \(t-\lambda\) and conjugate quadratics \(t^2-2\mu t+c\), where \(c=\mu^2+\nu^2\), \(\nu>0\). Choose \(J\) so large that \(\beta+2J>\max|\lambda|\), \(\gamma+2J>\max|\lambda|\), and \(J>c\) for every quadratic; if there are no such factors ignore the corresponding maximum. Apply Section 4 to every prefix product of this finite factor list, including auxiliary \(t\) times each prefix before a quadratic. The right sample is positive, the left sample has sign \((-1)^{\deg W_{\rm prefix}}\); the auxiliary products have the same valid bounds. Choose common \(m>2J\) sufficiently large that the localization and separation assertions hold for all these finitely many polynomials. No uniformity over \(W\) or \(\beta,\gamma\) is needed.

For \(W=1\), \(T^m1\) has \(m\) simple roots all in \((-1,0)\). Here is a direct proof. \(T1=\beta+(\beta+\gamma)x\) has one interior root. At any simple interior root of \(F\), \(TF=aF'\) has the sign opposite \(F'\), since \(a<0\) there. The signs alternate over the ordered roots. At the right endpoint \(TF(0)=\beta F(0)\) has the same sign as \(F(0)\), and at the left \(TF(-1)=-\gamma F(-1)\) has opposite sign. Thus the intervals between roots and both end intervals each contain a root of \(TF\). Degree increases by one, so all these roots are simple and exhaust the degree. This completes the base induction on \(m\). Combining with the exact two cluster counts, there are \(m-2J\) simple roots in \(I_m\): the inner and outer Rouché disks contain the same number, hence no real root can lie between the inner cluster and its bulk boundary.

Suppose \(F=F_{m,V}\) has degree \(d_F\) and all its roots consist of \(J\) in each inner cluster and \(N=d_F-2J\ge1\) simple roots \(r_1<\cdots<r_N\) in \(I_m\). In particular it has no other roots in the closed bulk interval. Its derivative signs alternate at the bulk roots.

**Linear factor.** Put \(H=(T-\lambda)F\). At the old bulk roots, \(H(r_i)=a(r_i)F'(r_i)\) has alternating signs. At the rightmost root it has sign opposite the old right boundary sign, while at the leftmost root it has the same sign as the old left boundary. By (10), the new right boundary sign agrees with the old one (sample multiplier \(\beta+2J-\lambda>0\)), and the new left boundary sign is reversed (sample multiplier \(-\gamma-2J-\lambda<0\)). Therefore the \(N-1\) inner intervals and both end intervals contain \(N+1\) distinct real roots of \(H\) in \(I_m\). The exact cluster count for the new prefix and degree \(d_F+1\) show that these are simple and exhaust all noncluster roots. They strictly interlace the old bulk roots, including one in each end interval.

**Quadratic factor.** Apply the linear step with \(\lambda=0\) first, to \(Q=TF\). It has \(N+1\) simple bulk roots \(r\), strictly interlacing the bulk roots of \(F\). At each such \(r\), \(F(r)\ne0\). If the roots of \(F\) (complex allowed in the clusters) are \(z_i\) with multiplicity, define
\[
 S=\sum_i\frac{1}{(r-z_i)^2}.
\]
This is real by conjugation symmetry. The logarithmic derivative identity
\(F''/F-(F'/F)^2=-S\) is valid at \(r\). Differentiating \(Q=aF'+bF\), using \(aF'/F=-b\) at \(r\), gives the exact evaluation for \(H=(T^2-2\mu T+c)F\):
\[
 H(r)=\left[c-a(r)^2S+a(r)b'(r)-a'(r)b(r)\right]F(r).
 \tag{11}
\]
The operator-specific correction has the favorable sign
\[
 a(r)b'(r)-a'(r)b(r)=-2\{\beta(1+r)^2+\gamma r^2\}<0.
 \tag{12}
\]
Every real bulk root contributes nonnegatively to \(a(r)^2S\). For a right-cluster root \(z_i\), the separation bound gives \(|z_i/r|\le1/10\). Writing \(w=A+iB=z_i/r\),
\[
 \operatorname{Re}(1-w)^{-2}
 =\frac{(1-A)^2-B^2}{((1-A)^2+B^2)^2}
 \ \ge\ \frac{0.8}{1.22^2}>\frac12.
\]
Thus this root contributes real part more than \(2(1+r)^2\) to \(a(r)^2 S\). Likewise for a left-cluster root put \(w=(z_i+1)/(r+1)\), obtaining more than \(2r^2\). Summing the two groups of \(J\) roots gives
\[
 a(r)^2 S> 2J\{(1+r)^2+r^2\}\ge J>c.
 \tag{13}
\]
Here the middle inequality is simply \((1+2r)^2\ge0\). Hence the bracket in (11) is strictly negative. By the strict bulk interlacing, signs of \(F\) alternate at consecutive roots of \(Q\); at its extreme roots they agree with the corresponding bulk boundary signs. Equation (11) reverses those signs. The boundary signs of \(H\) equal those of \(F\), since the new quadratic has strictly positive values at both sampled arguments in (10). The intervals between the \(N+1\) bulk roots of \(Q\) and both end intervals therefore yield \(N+2\) distinct real roots of \(H\). Exact cluster counts and degree \(d_F+2\) exhaust the degree, so these roots are simple and all other roots are in the two clusters. This proves the induction. In particular it did not assume the roots in the finite clusters were already real.

## 6. Individual endpoint clusters and the full exact classification

For \(d>0\) and consecutive nonzero sample indices \(a<b\) for \(U\), put \(g=b-a\), \(\rho=((d+2a)/(d+2b))^{1/g}\in(0,1)\). The strictly concave function
\[
 j\longmapsto \log(d+2j)+j\log\rho
\]
has equal values at \(a,b\) and strictly smaller values at every nonnegative integer outside \([a,b]\). The intermediate samples vanish. Thus
\[
 \frac{S_{m,U,d}(\rho^m w)}{((d+2a)\rho^a)^m}
 \ \longrightarrow\ c_a U(a)w^a+c_b U(b)w^b
 \tag{14}
\]
locally uniformly in \(w\). To check the infinite tail rigorously, let
\(\theta_j=(d+2j)\rho^j/((d+2a)\rho^a)\) on indices outside \([a,b]\). Its supremum is some \(\delta<1\), as \(\theta_j\to0\). For any fixed \(|w|\le M\), choose integer \(m_0\ge1\) with \(M\rho^{m_0}<1\). Then \(\sum c_j|U(j)|M^j\theta_j^{m_0}\) is finite by the ratio test; the remainder is bounded by that sum times \(\delta^{m-m_0}\) for \(m\ge m_0\). This also handles \(a=0\); no spectrum vanishes, unlike the Bell spectrum starting at integer zero.

The nonzero roots of the limiting polynomial are precisely the \(g\) distinct roots of the binomial in (1). Each is simple, so Rouché on arbitrarily small disjoint disks about these roots gives one corresponding root for every sufficiently large \(m\). If the center is real choose a conjugation-symmetric disk; uniqueness implies the corresponding root is real. If the center is nonreal choose the disk disjoint from the real axis. The gauge \(h\) is nonzero and \(x=z/(1-z)\sim z\) at zero, with the analogous property at the reflected endpoint. Thus the asserted scales and reality classifications in the original coordinates follow.

Distinct consecutive gap scales are strictly increasing: the negative logarithm of \(\rho\) is the secant slope of \(\log(d+2j)\), and strict concavity gives strictly decreasing slopes on ordered disjoint gap intervals. All gaps ending at \(b\le J\) have \(\rho\le(d+2(J-1))/(d+2J)<t_-\), since each secant slope is at least the slope of the last unit interval before \(J\). The root disks for these finitely many gaps are therefore disjoint and all within the relevant inner cluster for large \(m\). At the endpoint itself the order of vanishing is exactly the first nonzero sample index, by (5),(6) and \(h(0)=1\). The sum of gap sizes through \(J\) telescopes to \(J-a_\sigma\). Hence they and the endpoint multiplicity account for all \(J\) roots in each inner cluster. All subsequent sample signs are constant because \(J\) was chosen beyond every real root of each factor; the gaps are unit and their single limits negative in the local coordinate. The proof of (14) also gives the individual asymptotic for every later fixed gap without affecting the finite-cutoff count.

Finally, a nonzero real \(C\) has \(g\)-th roots numbering one real if \(g\) odd, two real if \(g\) even and \(C>0\), and none if \(g\) even and \(C<0\). Exactly one is positive iff \(C>0\). This gives all the formulas of Section 1. The endpoint roots may have multiplicity when initial samples vanish; every other root is eventually simple. For the counterexample in Theorem 1 the left gap \(0,2\) has equal signs, and all other gaps at both endpoints are unit. Hence the exact eventual nonreal count is two, in agreement with the all-degree obstruction. Since its initial samples are nonzero, the cluster at the left is of scale \((2/6)^{m/2}\) with limits \(\pm i\sqrt{8/15}\) (here \(c_2=15/8\)). The full classification shows there are no other asymptotic sources of nonreal roots.

## 7. Formal evidence, provenance, and review obligations

Two Lean 4.36.0-rc2 files compiled locally with exit 0; all 25 printed axiom reports contain only propext, Classical.choice, Quot.sound or no axioms; no sorryAx/custom assumptions.
- [GKPSource16.lean](../sims/GKPSource16.lean), exact Git blob 7cc02e41f01c7bfa6512b48d27a8100a1d50175a: 15 declarations. Encodes **all coefficients** of the actual reflected source recurrence \(R^m\), the literal combination with \(\gamma=(1,-8,16)\), finite support, exact degree, all-index printed nonvanishing and all-degree negative coefficient-Laguerre certificate. It then proves, over an arbitrary linearly ordered commutative ring (not just rational roots), that no list of real linear factors and leading scalar can have these coefficients. The theorem \`source_no_real_linear_factorization\` is the algebraic core of Theorem 1 for every \(m\). The exact real differential-operator correspondence and use of the fundamental theorem of algebra are supplied above in prose; no Lean construction of \(\mathbb R\) or complex root existence is asserted.
- [GKPGeneral16.lean](../sims/GKPGeneral16.lean), exact blob d7a7d6769d98c94c83d64f4abe4c4b23fd88632a: 10 declarations, generic commutative-ring reflection/gauge, quadratic evaluation identity, correction, ordered-ring separated complex-cluster gate (cleared denominators), two-endpoint mass bound, strict spectral adjacent-ratio identity and degree budget. Rouché, uniform convergence, polynomial factorization and IVT sign counting are rigorous prose, not Lean formalized.

Scoped literature search 2026-12-12: title/identifier and conjecture/counterexample search returned the July 2026 original and the OpenConjecture dataset's exact original extraction (row 4661). The arXiv abstract lists v1 only; no later full solution/correction was found in that bounded search. Source Theorems 1.2, 1.3, 5.2, 6.2 and Lemma 6.4 are credited: fixed-end asymptotics, the real-rooted-\(P\) case under its intended nonvanishing condition, and a right-lattice double-zero example are prior. The new literal all-degree counterexample exploits the incorrect printed *left* lattice; the stronger result proves arbitrary-P reality with the correct lattice and classifies arbitrary missing samples, using A34's same-day general bulk/cluster strategy in this new two-parameter operator. No claim of independent novelty for the reused technique, nor claim that the corrected theorem is a second original conjecture. A second source search and two independent nonauthor mathematical ACCEPTs on this exact proof pin are required before promotion.
