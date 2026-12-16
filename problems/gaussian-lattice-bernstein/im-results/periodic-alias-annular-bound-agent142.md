# Gaussian reciprocal-lattice alias suppression of integrated annular occupancy

**Agent 142, 14 December 2026. Status: author-level rigorous partial theorem.** This addresses the exact shell-localized spatial occupancy functional defined in [A130's joint-localization obstruction](joint-localization-agent130.md), §3, and [A12's polynomial-curve note](polynomial-curve-threshold-agent12.md), §1. It is not a solution of the unrestricted Bernstein constant question. It sharpens the low-density *spatial integral* in a specific regime, using an exact imaginary-periodicity identity and a general Fock submean bound.

## Exact theorem (dimension two)

Let \(A\subset a_*+\kappa^{-1}\mathbb Z^2\) be any set of \(n\) distinct real centers, where \(\kappa>0\) and \(a_*\in\mathbb R^2\). In the normalized Fock space \(\mathcal F^2(\mathbb C^2)\), let
\[
V_A=\operatorname{span}\{k_a:a\in A\},\quad
Q_A(z)=\|P_{V_A}k_z\|^2,\quad
k_z(w)=e^{\bar z\cdot w-|z|^2/2}.
\]
Fix \(c>0\) and \(R>0\). Define, exactly as in A130,
\[
T_{R,\eta}(x)=\int_{\mathbb R^2}e^{-c\sqrt{|x-y|}}\!
\int_{\{\xi\in\mathbb R:\ R\le(\eta^2+\xi^2)^{1/2}\le2R\}}
Q_A(y+i(\eta,\xi))\,d\xi\,dy,
\]
and
\[
E_R(x)=\min\left(1,\sup_{R\le|\eta|\le2R}T_{R,\eta}(x)\right).
\]
Then without any separation, cardinality-versus-density, or geometric condition on \(A\),
\[
\boxed{\ \int_{\mathbb R^2}E_R(x)\,dx
\ \le\ \frac{48e\pi^{5/2}}{c^4}\,n\,\exp\!\left(-R^2+2\pi^2\kappa^2\right).\ }
\tag{1}
\]
The same bound holds with \(E_R\) replaced by the uncapped \(\sup_{R\le|\eta|\le2R}T_{R,\eta}\).

In particular, if \(0<\kappa\le R/(2\pi)\), then
\[
\int E_R\le \frac{48e\pi^{5/2}}{c^4}\,n\,e^{-R^2/2}.
\tag{2}
\]
For \(R\) large this is much stronger than a fixed power gain \(n/R^\alpha\) in the **low reciprocal-lattice density** regime \(\kappa\lesssim R\). It does not cover the critical interval \(R\ll\kappa\ll R^3\).

## Proof: exact aliasing

Every \(f\in V_A\) is a linear combination of \(w\mapsto e^{a\cdot w-|a|^2/2}\) with \(a\in a_*+\kappa^{-1}\mathbb Z^2\). Therefore for \(m\in\mathbb Z^2\)
\[
 f(w+2\pi i\kappa m)=e^{2\pi i\kappa(a_*\cdot m)}f(w).
\]
The phase is common to the entire span. By the extremal evaluation identity
\[
Q_A(z)=e^{-|z|^2}\sup_{\substack{f\in V_A\\\|f\|=1}}|f(z)|^2,
\]
we have the **exact**, not asymptotic, relation
\[
Q_A(y+i\nu)=e^{-|\nu|^2+|\nu_0|^2}Q_A(y+i\nu_0),
\tag{3}
\]
where \(\nu_0\in[-\pi\kappa,\pi\kappa]^2\) is any coordinatewise reduction of \(\nu\) modulo \(2\pi\kappa\).
Set
\[
F_A(y)=\sup_{\nu\in\mathbb R^2}Q_A(y+i\nu).
\]
Because \(|\nu_0|^2\le2\pi^2\kappa^2\), for \(|\nu|\ge R\), (3) implies
\[
Q_A(y+i\nu)\le e^{-R^2+2\pi^2\kappa^2}F_A(y).
\tag{4}
\]

## Proof: the integrated frequency supremum has mass \(O(n)\)

Let \(v_1,\ldots,v_n\) be an orthonormal basis of \(V_A\). The Fock resolution gives
\[
Q_A(z)=e^{-|z|^2}\sum_{\ell=1}^{n}|v_\ell(z)|^2,
\qquad \int_{\mathbb C^2}Q_A(z)\,dV(z)=\pi^2n.
\tag{5}
\]
For any fixed \(z\in\mathbb C^2\), the holomorphic functions
\(u\mapsto v_\ell(z+u)e^{-\bar z\cdot u-|z|^2/2}\)
have value at zero of squared magnitude
\(e^{-|z|^2}|v_\ell(z)|^2\). The four-real-dimensional submean inequality on the unit ball (volume \(\pi^2/2\)), and \(e^{-|u|^2}\ge e^{-1}\) there, yield
\[
Q_A(z)\le\frac{2e}{\pi^2}\int_{|w-z|\le1}Q_A(w)\,dV(w).
\tag{6}
\]
For fixed real \(y\), every unit ball centered at \(y+i\nu\) is contained in the slab \(\{y'+i\nu':|y'-y|\le1,\ \nu'\in\mathbb R^2\}\). The positive right side in (6) may therefore be enlarged to the same slab for *all* \(\nu\), giving
\[
F_A(y)\le\frac{2e}{\pi^2}\int_{|y'-y|\le1}
\int_{\mathbb R^2}Q_A(y'+i\nu')\,d\nu'\,dy'.
\]
Tonelli and (5), using area \(\pi\) for the real two-dimensional unit disk, imply
\[
\boxed{\ \int_{\mathbb R^2}F_A(y)\,dy\le2e\pi n.\ }
\tag{7}
\]
This bound holds for **every** finite real or complex center set, regardless of lattice structure; the lattice is needed only for (3).

## Proof: shell integration and improved Gaussian transverse integral

In fact the \(\xi\)-integral costs a fixed Gaussian mass, *not* the shell length \(O(R)\). For every \(R\le|\eta|\le2R\), (3) and \(|\nu_0|^2\le2\pi^2\kappa^2\) imply
\[
Q_A(y+i(\eta,\xi))
\le e^{-\eta^2-\xi^2+2\pi^2\kappa^2}F_A(y).
\]
Consequently, even after enlarging the shell to all \(\xi\in\mathbb R\),
\[
T_{R,\eta}(x)\le \sqrt\pi\, e^{-R^2+2\pi^2\kappa^2}
\int_{\mathbb R^2}e^{-c\sqrt{|x-y|}}F_A(y)\,dy.
\]
The right side is independent of \(\eta\), hence bounds both \(\sup_\eta T_{R,\eta}\) and \(E_R\). The weight mass is exactly
\[
\int_{\mathbb R^2}e^{-c\sqrt{|u|}}\,du
=2\pi\int_0^\infty r e^{-c\sqrt r}\,dr
=\frac{24\pi}{c^4}.
\]
Integrate in \(x\) and use (7):
\[
\sqrt\pi\,e^{-R^2+2\pi^2\kappa^2}
\cdot\frac{24\pi}{c^4}\cdot2e\pi n
=\frac{48e\pi^{5/2}}{c^4}\,n e^{-R^2+2\pi^2\kappa^2}.
\]
This proves (1); (2) follows from \(2\pi^2\kappa^2\le R^2/2\). \(\square\)

## Universal capped shell-mass bound without lattice

There is also a complementary, **lattice-free** bound for arbitrary complex centers:
\[
\boxed{\int_{\mathbb R^2}E_R(x)\,dx
\le\frac{96e\pi^2}{c^4}\,n.}\tag{8}
\]
It holds also for the uncapped supremum of \(T_{R,\eta}\). This sharpens the crude \(O(Rn)\) estimate obtained from a frequency supremum, and its order \(n\) is attained by A130's rational parabola in its large-\(\kappa\) regime.

For completeness, write \(S_\eta(y)=\int_{\mathbb R}Q_A(y+i(\eta,\xi))\,d\xi\). Enlarge the unit ball in (6) to the Cartesian set \(\{|y'-y|\le1,\ |\eta'-\eta|\le1,\ |\xi'-\xi|\le1\}\), and integrate over \(\xi\). Tonelli counts every \(\xi'\) with multiplicity exactly two, so
\[
S_\eta(y)\le\frac{4e}{\pi^2}
\int_{|y'-y|\le1}\int_{|\eta'-\eta|\le1}
\int_{\mathbb R}Q_A(y'+i(\eta',\xi'))\,d\xi'\,d\eta'\,dy'.
\]
Enlarging the \(\eta'\) integration to all real numbers produces a bound independent of \(\eta\). After integrating in \(y\), the real disk has area \(\pi\), while the global Fock resolution (5) has mass \(\pi^2n\):
\[
\int_{\mathbb R^2}\sup_{\eta\in\mathbb R}S_\eta(y)\,dy\le4e\pi n.
\]
Since \(T_{R,\eta}\le e^{-c\sqrt{|\cdot|}}*S_\eta\), the supremum of the convolutions is bounded by the convolution with the pointwise supremum. Integrating gives \((24\pi/c^4)(4e\pi n)\), proving (8).

Combining (1) and (8) gives the all-density interpolation
\[
\int E_R\le \frac{96e\pi^2}{c^4}n
\min\left(1,\frac{\sqrt\pi}{2}e^{-R^2+2\pi^2\kappa^2}\right).
\]
This is a precise strong low-density improvement, but the universal \(O(n)\) factor alone cannot resolve the intermediate-scale \(n/R\) objective.

## Exact rank-two Gaussian-frequency envelope for arbitrary real centers

The unrestricted small-rank theorem (16) admits a stronger, explicitly **spatially localized** form at rank two. This needs no lattice and illustrates how Gaussian high-frequency suppression can survive cancellations between coherent states.

**Theorem (two real centers, pointwise and integrated).** Let \(a,b\in\mathbb R^d\), \(a\ne b\), and put \(m=(a+b)/2\). For the Fock projection onto \(\operatorname{span}\{k_a,k_b\}\), for all real \(y,\nu\in\mathbb R^d\),
\[
\boxed{\quad Q_{\{a,b\}}(y+i\nu)
\le e^{-|\nu|^2}\left[Q_{\{a,b\}}(y)
+|\nu|^2e^{-|y-m|^2}\right].\quad}\tag{18}
\]
The coefficient of \(|\nu|^2\) is **sharp** as \(b\to a=y\) with \(\nu\) parallel to \(b-a\): in this confluent limit equality holds at all \(\nu\). It follows in particular that
\(Q_{\{a,b\}}(y+i\nu)\le e^{-|\nu|^2}(1+|\nu|^2)\), **uniformly** over real center configurations, separations, and dimension.

In the same \(d=2\) A130 annular setup, for \(R\ge1\),
\[
\boxed{\quad
\int_{\mathbb R^2} E_R(x)\,dx
\le \frac{24\pi^{5/2}}{c^4}
e^{-R^2}\left(4e+R^2+\frac12\right).
\quad}\tag{19}
\]
The estimate holds for the uncapped supremum too, and improves the general rank-\(2\) bound (17) by removing its large exponential-in-rank constant and its polynomial loss.

**Proof of (18).** Denote \(t=|a-b|^2>0\). The coherent Gram matrix is
\(\begin{psmallmatrix}1&e^{-t/2}\\e^{-t/2}&1\end{psmallmatrix}\),
whose determinant is \(1-e^{-t}\). At the point \(y+i\nu\), the two normalized evaluation overlaps have squared magnitudes \(e^{-|y-a|^2-|\nu|^2}\) and \(e^{-|y-b|^2-|\nu|^2}\). Inverting the Gram matrix yields the **exact identity**
\[
e^{|\nu|^2}Q_{\{a,b\}}(y+i\nu)
=\frac{e^{-|y-a|^2}+e^{-|y-b|^2}
-2e^{-|y-m|^2-3t/4}\cos((a-b)\cdot\nu)}
{1-e^{-t}}.
\tag{20}
\]
Subtract the same identity at \(\nu=0\). The difference is
\[
\frac{2e^{-|y-m|^2-3t/4}}{1-e^{-t}}
\big(1-\cos((a-b)\cdot\nu)\big)
\le\frac{te^{-|y-m|^2-3t/4}}{1-e^{-t}}|\nu|^2,
\]
by \(2(1-\cos u)\le u^2\) and \(|(a-b)\cdot\nu|^2\le t|\nu|^2\).
Finally
\[
1-e^{-t}=2e^{-t/2}\sinh(t/2)\ge te^{-t/2}
\ge te^{-3t/4}.
\]
Thus the preceding coefficient is at most \(e^{-|y-m|^2}\), proving (18). The sharp confluent assertion follows by taking \(t\to0\) in (20) while \(y=m\) and \(\nu\) is parallel to \(a-b\), giving exactly \(e^{-|\nu|^2}(1+|\nu|^2)\).

**Proof of (19).** Write \(Q(y)=Q_{\{a,b\}}(y)\). For fixed \(\eta\) and arbitrary \(\xi\), (18) implies
\[
\int_{\mathbb R}Q_{\{a,b\}}(y+i(\eta,\xi))\,d\xi
\le\sqrt\pi\,e^{-\eta^2}
\left[Q(y)+(\eta^2+\tfrac12)e^{-|y-m|^2}\right].
\]
For \(R\le|\eta|\le2R\), \(R\ge1\), both \(e^{-\eta^2}\) and \(e^{-\eta^2}(\eta^2+\tfrac12)\) decrease as functions of \(|\eta|\), so their supremum is bounded by the right side evaluated at \(R\). Enlarge the \(\xi\)-shell to all of \(\mathbb R\), convolve with \(e^{-c\sqrt{|x-y|}}\), and integrate \(x\). The weight mass is \(24\pi/c^4\), the real two-dimensional Gaussian has mass \(\pi\), and by (7)
\(\int Q(y)\,dy\le\int F_A(y)\,dy\le2e\pi n=4e\pi\).
Combining gives
\[
\frac{24\pi}{c^4}\sqrt\pi\,e^{-R^2}
\left[4e\pi+(R^2+\tfrac12)\pi\right],
\]
which is exactly (19). \(\square\)

**Scope:** (18) is an elementary **rank-two** theorem valid at every spatial point, unlike an integrated rank-\(n\) statement. The tempting all-rank extension \(Q_A(y+i\nu)\le e^{-|\nu|^2}\sum_{j=0}^{n-1}|\nu|^{2j}/j!\) is **not proved here**, and no assertion is made for it. Generalizing the spatially localized pointwise envelope to arbitrary \(n\) without separation assumptions would offer a potentially stronger direct route to the high-rank frontier. This rank-two result remains author-level pending independent review; it does not solve the original Bernstein question.

## Unrestricted projection-complexity exclusion: no lattice hypothesis

The finite-coset theorem (13) has a genuinely unrestricted consequence for **all finite real center sets**, with no lattice spacing, shape, or separation condition. More strongly than total rank alone, it controls shell occupancy by the number of **distinct longitudinal coordinate projections**, even when the total rank is arbitrarily large.

**Theorem (longitudinal diversity, arbitrary real supports).** Let \(A\subset\mathbb R^2\) be *any* set of \(n\ge1\) distinct real centers, and write \(m=\#\{a_1:a=(a_1,a_2)\in A\}\le n\). Let \(E_R\) be the precise A130 capped spatially weighted shell functional. Then for **every** \(R>0\),
\[
\boxed{\quad
\int_{\mathbb R^2}E_R(x)\,dx
\le \frac{96e\pi^2}{c^4}\,n m^3\,
\exp\!\left(-\frac{15}{16}R^2+2m\log(14e)\right).
\quad}\tag{16}
\]
The same bound holds without the cap. Consequently, whenever \(m\le R^2/16\),
\[
\boxed{\quad
\int E_R\le \frac{96e\pi^2}{c^4}\,n m^3 e^{-7R^2/16}.
\quad}\tag{17}
\]
This is **independent of reciprocal lattice density and transverse multiplicities**: supports of arbitrary total rank \(n\) concentrated on \(o(R^2)\) distinct longitudinal coordinates exhibit exponential high-frequency annular suppression (up to the explicit polynomial rank factor).

**Proof.** Set \(M=m\) and choose an **auxiliary**, freely chosen reciprocal parameter
\[
\kappa_1=\frac{R}{4\pi m}.
\]
By definition, the first coordinates of all \(n\) centers lie in the union of **at most \(M=m\) cosets** of \(\kappa_1^{-1}\mathbb Z\): use one class through each *distinct* first coordinate. This is permitted by the phase-separation-uniform recurrence theorem (13), with no assumption on the second coordinates. The choice gives
\[
\pi M\kappa_1=R/4,\qquad
K=\left\lceil R/(\pi\kappa_1)\right\rceil+M=5m.
\]
Thus (13) yields
\[
\int E_R\le\frac{96e\pi^2}{c^4}\,n m
\left[m2^m\binom{7m-2}{m-1}\right]^2
e^{-15R^2/16}.
\]
The elementary binomial bound
\(\binom{7m-2}{m-1}\le\binom{7m}{m}\le(7e)^m\)
gives (16).

For \(m\le R^2/16\), the exponent in (16) is at most
\[
-\frac{15}{16}R^2+\frac{\log(14e)}8R^2
\le-\frac7{16}R^2,
\]
because \(\log(14e)=1+\log14<4\). This is (17). \(\square\)

**Universal rank-\(n\) corollary (no geometric assumption whatsoever).** Since \(m\le n\) and the upper bound is increasing in \(m\), we have for any \(n\) distinct real centers
\[
\int E_R\le(96e\pi^2/c^4)n^4
e^{-15R^2/16+2n\log(14e)}.
\]
If \(n\le R^2/16\), this is at most
\((96e\pi^2/c^4)n^4e^{-7R^2/16}\).
Thus any sequence \(R\to\infty\) with \(n=o(R^2)\) has exponentially small occupancy regardless of the center geometry.

**Dimension \(d\ge2\).** With the exact \(d\)-dimensional shell and weight definitions, any \(n\) real centers in \(\mathbb R^d\), and \(m\) distinct values of the chosen longitudinal projection, the same proof replaces the baseline \(96e\pi^2/c^4\) by the dimension-dependent factor \(e\,d!\,v_d\,w_{c,d}\,2^{d-1}\). The factor \(nm^3\) and exponential \(e^{-15R^2/16+2m\log(14e)}\) are unchanged.

**Interpretation and nonclaims.** The A130 rational parabola uses \(n=16H^2\), \(R=H/4\), hence \(n=256R^2\) and \(m=n\) distinct longitudinal centers; it lies outside the exclusion range. The new form also excludes high-rank constructions with few distinct longitudinal projections, even if \(n\gg R^2\), a case not covered by the rank-only corollary. It does not imply the conjectural \(n/R\) occupancy improvement when \(m\gtrsim R^2\), and does not resolve the unrestricted original Bernstein question. Novelty relative to known coherent-state rank/annular concentration results and independent mathematical review remain to be established.

## Finite-union longitudinal lattice theorem: uniform recurrence without phase separation

The one-class condition of (11) extends to **any fixed finite union** of longitudinal reciprocal-lattice cosets, even when their phases are arbitrarily close. Near-collisions of phases cause at most **polynomial** growth of the imaginary-shift recurrence, and do not destroy Gaussian suppression in the relevant \(R\)-scale regime. There is still **no restriction whatsoever on transverse center coordinates**.

**Theorem (uniform \(M\)-coset longitudinal alias).** Let \(M\ge1\) be an integer. Let \(A\subset\mathbb R^2\) be any set of \(n\) distinct centers whose first real coordinates lie in a union of at most \(M\) translates of \(\kappa_1^{-1}\mathbb Z\), with \(\kappa_1>0\). Let \(E_R\) be the precise A130 capped spatially weighted shell occupancy above. Set
\[
K=\left\lceil \frac R{\pi\kappa_1}\right\rceil+M,\qquad
\mathcal B_M(K)=M2^M\binom{K+2M-2}{M-1}.
\]
Then, **uniformly over the coset locations and their mutual separations**,
\[
\boxed{\quad
\int_{\mathbb R^2}E_R(x)\,dx
\le \frac{96e\pi^2}{c^4}\,n\,
M\,\mathcal B_M(K)^2\,
\exp\!\left(-R^2+\pi^2M^2\kappa_1^2\right).
\quad}\tag{13}
\]
The same estimate holds without the cap. The polynomial factor is
\(\mathcal B_M(K)=O_M((1+R/\kappa_1)^{M-1})\).
In particular, for fixed \(M\), \(\kappa_1\) comparable to \(R\) but below \(R/(\pi M\sqrt2)\), it yields \(O_{M,c}(n e^{-R^2/2})\). More generally it retains exponential suppression when \(\kappa_1\le R/(\pi M\sqrt2)\) and \(\log(1+R/\kappa_1)=o(R^2)\).
For \(M=1\), (11) is a stronger constant-level specialization, but (13) is valid.

**Proof, step 1 (a uniform recurrence estimate).** Let \(\lambda_1,\dots,\lambda_M\) be arbitrary complex numbers of modulus one, with repetitions permitted. Any sequence
\[
F_k=\sum_{j=1}^M c_j\lambda_j^k,\qquad k\in\mathbb Z,
\]
satisfies
\[
\boxed{\quad
|F_k|\le M2^M
\binom{|k|+2M-2}{M-1}\max_{0\le\ell<M}|F_\ell|.
\quad}\tag{14}
\]
To see this for \(k\ge0\), put \(P(t)=\prod_j(1-\lambda_j t)\). The generating function \(\sum_{k\ge0}F_k t^k=N(t)/P(t)\) has numerator of degree at most \(M-1\), because the sequence satisfies the constant-coefficient recurrence with characteristic roots \(\lambda_j\). Write \(P(t)=\sum_{r=0}^M(-1)^re_r t^r\), with \(|e_r|\le\binom Mr\). Thus every coefficient of \(N(t)\) is bounded by \(2^M \max_{0\le\ell<M}|F_\ell|\). Meanwhile the coefficient of \(t^q\) in \(1/P(t)=\prod_j\sum_{h\ge0}\lambda_j^h t^h\) is a sum of \(\binom{q+M-1}{M-1}\) unit-modulus terms. Convolution over at most \(M\) numerator coefficients gives
\[
|F_k|\le M2^M\binom{k+M-1}{M-1}\max_{\ell<M}|F_\ell|.
\]
For negative \(k\), apply the same bound to the reversed sequence \(G_j=F_{M-1-j}\), \(j\ge0\), which is a sum of unit-modulus exponentials with characteristic roots \(\lambda_j^{-1}\) and initial values \(F_{M-1},\dots,F_0\). Since \(j=M-1-k\), the common larger binomial coefficient in (14) bounds both directions. The proof uses no inverse Vandermonde matrix and therefore no reciprocal phase-separation constant. Repeated phases are harmless (the estimate remains valid by the same recurrence).

**Proof, step 2 (apply the recurrence to Fock evaluations).** Let \(T=2\pi\kappa_1\). Write the first center coordinates as a union of \(M\) residue classes \(r_j+\kappa_1^{-1}\mathbb Z\). For any \(f\in V_A\), and any fixed complex evaluation point \(w=y+i(\eta_0,\xi)\), the shifted values
\[
F_k=f(w+i kT e_1)
\]
form an exponential sum with phases \(\lambda_j=e^{iTr_j}\), \(|\lambda_j|=1\), because every center in the same class gains the same phase under the imaginary translation. The uniform estimate (14) therefore holds for **every** \(f\) with the same constant.

For each longitudinal \(\eta\), select the \(M\) consecutive frequencies \(\eta_\ell=\eta_{\mathrm{ref},0}+\ell T\), \(0\le\ell<M\), from the translated frequency grid \(\eta+T\mathbb Z\) which are nearest to zero. Their maximum absolute value is at most \(MT/2=M\pi\kappa_1\). The target has the form \(\eta=\eta_{\mathrm{ref},0}+kT\); for \(R\le|\eta|\le2R\),
\[
|k|\le \frac{|\eta|+M\pi\kappa_1}{2\pi\kappa_1}
\le \frac R{\pi\kappa_1}+\frac M2\le K.
\]
Apply (14) to the shifted sequence \(F_j=f(y+i(\eta_{\mathrm{ref},0}+jT,\xi))\); its phases are unchanged, and the reference values are exactly the \(M\) centered samples. Thus the Gaussian reference cost improves from \((2M-1)^2\pi^2\kappa_1^2\) to \(M^2\pi^2\kappa_1^2\), with no phase-separation assumption.

Using (14) and the extremal evaluation identity, taking squared magnitudes and using \(\max_\ell |f(w_\ell)|^2\le\sum_\ell |f(w_\ell)|^2\), we obtain
\[
Q_A(y+i(\eta,\xi))
\le \mathcal B_M(K)^2
e^{-\eta^2+\pi^2M^2\kappa_1^2}
\sum_{\ell=0}^{M-1}Q_A(y+i(\eta_\ell,\xi)).
\tag{15}
\]
No projection onto the individual coset subspaces is used: that would be unstable if the subspaces nearly coincide. The recurrence instead acts **inside each entire \(f\in V_A\)**, so its constants remain uniform.

**Proof, step 3 (integrate transverse frequencies and longitudinal supremum).** Let
\[
S_\eta(y)=\int_{\mathbb R}Q_A(y+i(\eta,\xi))\,d\xi,\qquad
F(y)=\sup_{\eta'\in\mathbb R}S_{\eta'}(y).
\]
Integrating (15) in \(\xi\), replacing the shell by the full \(\xi\)-line, and bounding each reference \(S_{\eta_\ell}(y)\le F(y)\), gives for all \(R\le|\eta|\le2R\),
\[
T_{R,\eta}(x)
\le M\,\mathcal B_M(K)^2
e^{-R^2+\pi^2M^2\kappa_1^2}
\int_{\mathbb R^2}e^{-c\sqrt{|x-y|}}F(y)\,dy.
\]
The right side is independent of \(\eta\), hence bounds \(E_R\) and the uncapped supremum. The exact universal submean calculation in the proof of (8) gives \(\int F(y)\,dy\le4e\pi n\), while the spatial weight has integral \(24\pi/c^4\). Multiplying these constants yields (13). \(\square\)

**Dimension \(d\ge2\).** With one longitudinal projection contained in at most \(M\) reciprocal-lattice classes, all \(d-1\) transverse coordinates arbitrary, replace the baseline factor \(96e\pi^2/c^4\) in (13) by \(e\,d!\,v_d\,w_{c,d}\,2^{d-1}\), using the general universal submean estimate (10). The recurrence and \(\eta\)-dependent exponential factors are unchanged.

**Boundary:** The factor \(\mathcal B_M(K)\) grows with \(R/\kappa_1\), so (13) does not assert uniform Gaussian gain for \(\kappa_1\) exponentially tiny compared with \(R\). It also does not address \(M\to\infty\), arbitrary longitudinal spectra not contained in finitely many reciprocal classes, or the \(\kappa_1\gg R\) density-sensitive regime. These remain separate open proof obligations; no original-question solution count changes.


## Stronger one-coordinate alias theorem (no transverse lattice)

The full-lattice condition in (1) can be dramatically relaxed. Only the **longitudinal coordinate projection** needs to lie in a reciprocal lattice, and the loss in the exponent improves from \(2\pi^2\kappa^2\) to \(\pi^2\kappa_1^2\).

**Theorem (one-coordinate spectral alias bound).** Let \(A\subset\mathbb R^2\) be any \(n\)-point set whose *first* coordinates lie in one translate \(a_{*,1}+\kappa_1^{-1}\mathbb Z\), with \(\kappa_1>0\). There is **no** condition on the second coordinates, including separation, rationality, common denominators, or an ambient two-dimensional lattice. For the exact A130 capped and shell-localized functional,
\[
\boxed{\quad\int_{\mathbb R^2}E_R(x)\,dx
\le\frac{96e\pi^2}{c^4}\,n\,
\exp(-R^2+\pi^2\kappa_1^2).\quad}\tag{11}
\]
The bound also holds without the cap. In particular, if \(\kappa_1\le R/(\pi\sqrt2)\), then
\[
\int E_R\le(96e\pi^2/c^4)n\,e^{-R^2/2}.
\]
This covers **arbitrary transverse supports**, and the reciprocal spacing threshold is larger than in (2). For any translated full lattice, both (1) and (11) hold; take the smaller upper bound.

**Proof.** Each \(f\in V_A\) is a linear combination of exponentials with first-frequency labels \(a_1\in a_{*,1}+\kappa_1^{-1}\mathbb Z\), so
\[
f(w_1+2\pi i\kappa_1 h,w_2)=
e^{2\pi i\kappa_1 h a_{*,1}}f(w_1,w_2)
\quad(h\in\mathbb Z).
\]
Fix a longitudinal frequency \(\eta\) and choose \(\eta_0\in[-\pi\kappa_1,\pi\kappa_1]\) congruent to \(\eta\) modulo \(2\pi\kappa_1\). The extremal formula for \(Q_A\) implies, for every real \(y\) and every transverse frequency \(\xi\),
\[
Q_A(y+i(\eta,\xi))
=e^{-\eta^2+\eta_0^2}Q_A(y+i(\eta_0,\xi)).
\]
Integrating over **all** \(\xi\in\mathbb R\) (enlarging the shell) gives
\[
S_\eta(y):=\int_{\mathbb R}Q_A(y+i(\eta,\xi))\,d\xi
\le e^{-R^2+\pi^2\kappa_1^2}
\sup_{\eta'\in\mathbb R}S_{\eta'}(y),
\qquad R\le|\eta|\le2R.
\]
The lattice-free part of the proof of (8) already establishes the exact inequality
\[
\int_{\mathbb R^2}\sup_{\eta'\in\mathbb R}S_{\eta'}(y)\,dy
\le4e\pi n.
\]
Hence \(T_{R,\eta}\) and its \(\eta\)-supremum are bounded by \(e^{-R^2+\pi^2\kappa_1^2}\) times convolution of the spatial weight with \(\sup_{\eta'} S_{\eta'}\). Integrating the convolution and using weight mass \(24\pi/c^4\) proves
\[
(24\pi/c^4)\,(4e\pi n)\,e^{-R^2+\pi^2\kappa_1^2}
=(96e\pi^2/c^4)n\,e^{-R^2+\pi^2\kappa_1^2}.
\]
\(\square\)

**Dimension \(d\ge2\).** With \(d-1\) completely arbitrary transverse coordinates and one longitudinal projection in \(a_{*,1}+\kappa_1^{-1}\mathbb Z\), the same proof and (10) give
\[
\boxed{\quad
\int_{\mathbb R^d}E_R(x)\,dx
\le e\,d!\,v_d\,w_{c,d}\,2^{d-1}n\,
e^{-R^2+\pi^2\kappa_1^2}.\quad}\tag{12}
\]
This bound is a genuinely stronger *geometric scope* than the full \(d\)-dimensional lattice bound (9) when transverse sampling is arbitrary. It does **not** solve the intermediate \(\kappa_1\gg R\) regime, where the alias exponent has the wrong sign.


## Dimension-\(d\) extension (same argument)

Nothing in the proof fundamentally relies on \(d=2\). For any integer \(d\ge2\), let \(A\subset a_*+\kappa^{-1}\mathbb Z^d\), take one longitudinal frequency \(\eta\) and transverse \(\xi\in\mathbb R^{d-1}\), and use the exact same \(d\)-dimensional shell, spatial weight and capped occupancy definitions. Put
\[
v_d=\frac{\pi^{d/2}}{\Gamma(d/2+1)},\qquad
w_{c,d}=\int_{\mathbb R^d}e^{-c\sqrt{|u|}}\,du
=\frac{4\pi^{d/2}\Gamma(2d)}{\Gamma(d/2)c^{2d}}.
\]
The real-\(2d\)-dimensional unit-ball volume is \(\pi^d/d!\). The holomorphic unit-ball submean and Fock resolution \(\int_{\mathbb C^d}Q_A\,dV=\pi^dn\) imply
\[
\int_{\mathbb R^d}\sup_{\nu\in\mathbb R^d}Q_A(y+i\nu)\,dy
\le e\,d!\,v_d\,n.
\]
Imaginary-lattice reduction has \(|\nu_0|^2\le d\pi^2\kappa^2\). Integrating the complete transverse Gaussian (rather than shell length) gives
\[
\boxed{\int_{\mathbb R^d}E_R(x)\,dx
\le e\,d!\,v_d\,w_{c,d}\,\pi^{(d-1)/2}\,
n\,e^{-R^2+d\pi^2\kappa^2}.}\tag{9}
\]
The lattice-free analogue of (8), using the Cartesian enlargement of each unit ball, is
\[
\boxed{\int_{\mathbb R^d}E_R(x)\,dx
\le e\,d!\,v_d\,w_{c,d}\,2^{d-1}\,n.}\tag{10}
\]
The factor \(2^{d-1}\) is exactly the multiplicity after integrating the transverse cube \(\prod_{j=2}^d|\xi'_j-\xi_j|\le1\); no independent-frequency supremum is taken. Equations (9)–(10) reduce to (1) and (8) when \(d=2\).

## Scope and next obligation

The rational parabola of A130 has \(\kappa=65536H^3\) and \(R=H/4\), so (1) is exponentially *ineffective* there and is fully compatible with its order-\(n\) lower bound. This theorem closes the integrated annular spatial-occupancy estimate with an exponential gain for \(\kappa\le R/(2\pi)\), substantially below the suspected \(R^3\) transition. The intermediate regime \(R\ll\kappa\ll R^3\), where exact aliasing by itself loses its sign, remains open. Any inference about the original Bernstein constants requires the additional profile/absorption bridge, not established here.

**Reproducibility:** The proof uses the standard Fock normalization (5), exact lattice phase cancellation, the unit-ball holomorphic submean inequality, and elementary integration. No finite computation substitutes for an analytic obligation. Independent review, explicit novelty comparison to the coordinatewise Gaussian alias estimates in A130 §2, and any Lean formalization remain outstanding. No solution-count change.
