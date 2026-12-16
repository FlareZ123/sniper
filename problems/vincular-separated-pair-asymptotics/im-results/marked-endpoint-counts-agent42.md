# Joint marked component-count asymptotics beyond the interior scale

Agent 42, 2026-12-02. Independent successor to completed issue #2042. Analytic companion, independent review and specific priority pending; no additional original-problem count. Inputs: [marked EGF](marked-limit-laws-agent19.md) exact blob e1637a1e9368077d7bfaaea6d3cbd98d1a2cd7cc, [joint interior limits](joint-lattice-local-limits-agent11.md) exact blob 23bab0abb7886f4fa1dc2f4dea42129713fe73ac, [unmarked endpoint theorem](endpoint-component-counts-agent42.md) exact blob 78d17e6dd665cf5b48c7bfb163c2e4b5ab851144. The large-power framework is classical (Fernández–Maciá arXiv:2201.11746); the endpoint-specific bounds and expansions below are proved directly.

Write \(C(z,u)=\sum_{j,a}c_{j,a}z^j u^a/j!\) for any of the four singleton-sign classes, marking cyclic/word ascents by u; \(N(n,k,a)=n![z^n u^a]C(z,u)^k/k!\). The labelled cycle representation implies all coefficients are nonnegative, the singleton has zero ascents, and every nonsingleton has at least one ascent and one descent. In particular the four pairs \((j,a)=(1,0),(2,1),(3,1),(3,2)\) have positive weights, the first two weights 1 and 1/2 and the last two 1/6 each.

## 1. Growing k=o(n): exact two-statistic saddle

Let \(f(x)=-\log R(e^x)\), \(\mu=f'\), \(\sigma^2=f''>0\), with R and its reflected variants as in the pinned interior manuscript. Let a/n range in a fixed compact subset of (0,1) for 21-34 and 12-43, (0,1/2) for 12-34, and (1/2,1) for 21-43. Assume \(k\to\infty,k/n\to0\), without a logarithmic lower bound on k.

**Theorem 1.** There is a unique exact positive tilt \((r,u)\) satisfying
\[
 r\partial_r\log C(r,u)=n/k,\qquad
 u\partial_u\log C(r,u)=a/k.
\]
Let \(\Sigma\) be the covariance of \((X,Y)\) with probabilities \(c_{j,a}r^j u^a/(j! C(r,u))\), and \(t=1-r/R(u)\). Then
\[
 \boxed{N(n,k,a)=\frac{n!}{k!}\frac{C(r,u)^k r^{-n}u^{-a}}{2\pi k\sqrt{\det\Sigma}}
 (1+O(k^{-1}))},\quad
 t\sim k/(2n),\quad
 \det\Sigma\sim \frac{\sigma^2(\log u)}{4t^3}. \tag{1}
\]
Uniformly throughout these regimes, the count is relatively asymptotic to the formula with the exact tilt, not merely a weak Gaussian probability. This includes every k much larger than the previously covered n^(1/3) scale with k=o(n), as well as arbitrarily slowly growing k.

**Existence and covariance.** For each fixed u the first mean increases strictly from 1 to infinity as r increases from 0 to R(u), because its logarithmic derivative is Var(X)>0. Solve it for r(u). Along this curve the derivative of the second mean with respect to \(\log u\) is the positive Schur complement \(\Sigma_{22}-\Sigma_{12}^2/\Sigma_{11}\), by differentiation; the covariance is positive definite by the noncollinear atoms listed above. The convergent singular expansion of C is \(b(u)t^{-1/2}+h(u)+O(\sqrt t)\), locally analytic in u and \(\sqrt t\). Along the direction that holds r/R(u) fixed, differentiation gives
\[
 \mathbb EY-\mu(\log u)\mathbb EX
 = \partial_x\log b(e^x)+O(\sqrt t),\quad \mathbb EX\sim1/(2t).
\]
All estimates are uniform for compact positive tilts. Choose a compact positive interval with \(\mu\) at its two endpoints strictly bracketing the compact density target (using the strict monotonicity and range proved in the interior theorem). For large n/k the second exact mean divided by the first brackets the target too; continuity and the strictly positive derivative give unique u. Strict convexity of \(\log C\) in the two log coordinates on its convex convergence domain (by positive coefficients and Hölder) also shows no other positive solution.

Put \(\eta=\theta+\mu\phi\), where \(\mu=\mu(\log u)\). For scaled complex angles \(\eta=t x,\phi=\sqrt t\,y\) on a fixed sufficiently small complex polydisk, the marked local expansion gives
\[
 \frac{1-r e^{i\theta}/R(u e^{i\phi})}{t}
 =1-i x+\tfrac12\sigma^2 y^2+O(\sqrt t).
\]
Here the uniform analytic error follows by expanding \(\log(R(u)/R(ue^{i\phi}))=i\mu\phi-\sigma^2\phi^2/2+O(\phi^3)\). The logarithm of the normalized characteristic function converges uniformly analytically to
\[
 -\tfrac12\log(1-i x+\sigma^2 y^2/2).
\]
Cauchy differentiation yields the covariance of \((tX,\sqrt t(Y-\mu X))\) tending to \(\operatorname{diag}(1/2,\sigma^2/2)\), with error \(O(\sqrt t)\); all fixed higher cumulants of these scaled variables are uniformly bounded. This proves the covariance assertion and t asymptotic. The reflected classes inherit the analytic expansion directly.

### Uniform two-angle minor arcs: an integrable envelope

A key point is that merely establishing a fixed gap off the scaled saddle does NOT suffice if k grows more slowly than log n. We obtain an L4 estimate of the correct angular volume, adapting the marked integral to powers rather than its exponential.

For the two base classes use the notation of section 4 of the pinned interior proof:
\[
 C(z,u)=z+uz\int_0^1\left[Q+(1+Q)\frac{W}{1-W}\right]dm,
\]
with \(W=(e^{umz}-1)Q\) or \(u(e^{mz}-1)Q\) and \(Q=e^{(1-m)z}-1\). For \(z=r\) let \(m_*(u)\) be the positive tangency location. In a fixed small real neighborhood of \(m_*\), writing \(h=m-m_*\), the real denominator satisfies \(1-W_0\asymp t+h^2\). This follows by the nondegenerate tangency, even if its stationary point moves by \(O(t)\). On the complementary compact segment the denominator is bounded away from zero.

For complex angles put \(W_c=\omega e^{i\delta(m)}\), where \(\omega\le W_0\). Define \(U^2=\operatorname{dist}(\theta,2\pi\mathbb Z)^2+\operatorname{dist}(\theta+\phi,2\pi\mathbb Z)^2\) in the minus class and \(U=\operatorname{dist}(\theta,2\pi\mathbb Z)\) in the plus class. The conditional-Poisson factors \((e^{s e^{i\alpha}}-1)/(e^s-1)\) have probabilities of 1 and 2 uniformly positive for s in a positive compact range. Their squared-modulus expansion yields \(1-|G_s(\alpha)|\ge c\operatorname{dist}(\alpha,2\pi\mathbb Z)^2\). Hence in the tangency neighborhood \(W_0-\omega\ge c U^2\). If U is small, their analytic argument functions have s derivatives \(O(|\alpha|)\); thus for \(\delta_0=\delta(m_*)\) the phase distance varies by at most \(C|h|U\). In the plus class the added phi phase is constant in m. Using \(|h|U\le(h^2+U^2)/2\) and
\[
 |1-W_c|^2=(1-\omega)^2+2\omega(1-\cos\delta(m)),
\]
we obtain uniformly in the tangency neighborhood
\[
 |1-W_c|\ge c(t+h^2+U^2+\operatorname{dist}(\delta_0,2\pi\mathbb Z)).
\]
For \(\omega<1/2\) this also holds by boundedness of the RHS, and for U not small the denominator is uniformly separated from zero. The numerator is uniformly bounded. Integrating \((a+h^2)^{-1}\) gives the desired bound on the normalized characteristic function \(\chi=C(re^{i\theta},ue^{i\phi})/C(r,u)\):
\[
 |\chi|\le C\sqrt{\frac{t}{t+U^2+\operatorname{dist}(\delta_0,2\pi\mathbb Z)}}+C\sqrt t. \tag{2}
\]
Away from small U and small phase distance the bound is \(O(\sqrt t)\). In the remaining zero-angle neighborhood take smooth coordinates \((\phi,\delta_0)\) for minus, \((\theta,\delta_0)\) for plus, with bounded nonzero Jacobian as established by the conditional-Poisson mean formulas; U controls the first coordinate in each case. The torus has only this possible exceptional neighborhood because U small and delta phase small force both angles small. Thus integrating fourth powers of (2) is bounded by
\[
 C t^{3/2}\int_{\mathbb R^2}(1+x^2+|y|)^{-2}dx\,dy+O(t^2)=O(t^{3/2}).
\]
The integral is finite by first integrating in y. This is the new L4 envelope.

For a fixed gap outside \(|\eta|\le\delta t,|\phi|\le\delta\sqrt t\), one may use the pinned inequality (8) divided by \(C(r,u)\asymp t^{-1/2}\), namely \(1-|\chi|\ge c\min(1,U^2/t+\operatorname{dist}(\delta_0)^2/t^2)\). To check its coordinates at the present scales, the same argument gives \(\delta_0=M(\theta+\mu\phi)+O(tU+U^3)\), \(M>0\), uniformly. If both \(U/\sqrt t\) and \(\operatorname{dist}(\delta_0)/t\) are sufficiently small, both scaled true angles are small: for minus U directly bounds phi; for plus the phase identity bounds phi by a constant times U plus the phase distance. The error divided by t is \(O(\sqrt t)\). Therefore outside the box there is a uniform gap \(\rho<1\). Combining with (2) gives exterior integral \(O(t^{3/2}\rho^{k-4})\), regardless of the relative sizes of k and log n. For reflected classes the torus automorphism \((\theta,\phi)\mapsto(\theta+\phi,-\phi)\) and the bounded singleton correction in \(C^*(z,u)=C(zu,1/u)+(1-u)z\) preserve the L4 estimate (their added normalized term is \(O(\sqrt t)\)), and preserve a uniform gap on the exterior scaled box. On the central box the analytic covariance directly provides Gaussian damping.

### Inversion

With the exact two means, the centered normalized logarithm on the central box is a negative definite quadratic plus an imaginary homogeneous cubic and a uniformly bounded fourth-order remainder, by the scaled analytic estimates. Set \((\eta/t,\phi/\sqrt t)=v/\sqrt k\). On \(\|v\|\le k^{1/12}\), expand the exponential to linear order in the cubic; the error is bounded by the Gaussian times \(C(\|v\|^4+\|v\|^6)/k\), and the odd cubic integrates to zero. The remaining central arc has Gaussian tails, and the exterior contribution just proved is exponentially small relative to \(t^{3/2}/k\). The scale Jacobian is \(t^{3/2}/k\), the shear has determinant 1, and integrating the Gaussian gives \(1/(2\pi k\sqrt{\det\Sigma})\). Exact coefficient extraction from the tilted iid law proves (1).

Inserting an arbitrary target phase gives a uniform two-dimensional local CLT in scaled covariance coordinates with absolute normalized error \(O(k^{-1/2})\); this follows by the same L1 argument without cancellation of the cubic term. In particular the sup of all lattice probabilities is \(O(t^{3/2}/k)\). The same holds for \(k-\ell\) fixed \(\ell\).

## 2. Analytic marked exponent corrections

Let \(u_0=e^{x_0}\) be the density tilt defined by \(\mu(x_0)=a/n\). Write \(s=\sqrt{k/(2n+k)}\), \(q(x)=h(e^x)/b(e^x)\), \(p(x)=b_1(e^x)/b(e^x)\) with b1 the coefficient of \(\sqrt t\) in C's Puiseux expansion, and \(B(x)=\log b(e^x)\). There is a convergent analytic function \(\Omega(s,x_0)\) near \(s=0\), uniformly locally in the allowed density range, such that
\[
\begin{split}
 N(n,k,a)&=\frac{n!}{k!}R(u_0)^{-n}u_0^{-a}b(u_0)^k
 \frac{\Gamma(n+k/2)}{\Gamma(k/2)\Gamma(n+1)}
 \frac{\exp(k\Omega(s,x_0))}{\sqrt{2\pi n\sigma^2(x_0)}}(1+O(s+1/k)),\\
 \Omega(s,x_0)&=q(x_0)s+
 \left(p(x_0)-\tfrac34 q(x_0)^2-
 \frac{B'(x_0)^2}{\sigma^2(x_0)}\right)s^2+O(s^3).
\end{split} \tag{3}
\]
The negative additional mark-optimization term, of order \(k^2/n\), cannot generally be dropped above the square-root scale. The displayed truncation is a relative equivalent for \(k=o(n^{3/5})\); every algebraic sublinear k-scale admits a finite truncation to sufficiently high order.

Indeed at fixed x optimize the radial exponent exactly as in the unmarked proof. The result is the pure-root radial reference exponent (independent of x) plus \(n f(x)-a x+kB(x)+k\Psi_x(s)\), with \(\Psi_x=q(x)s+(p(x)-3q(x)^2/4)s^2+O(s^3)\) jointly analytic. The exact x optimum solves \(f'(x)-a/n+(k/n)(B'(x)+\partial_x\Psi_x)=0\). Since \(k/n=2s^2/(1-s^2)\), analytic inversion at x0 gives \(x=x_0-2s^2B'(x_0)/\sigma^2(x_0)+O(s^3)\). Substituting into the exponent subtracts \(k^2 B'(x_0)^2/(2n\sigma^2(x_0))\) to second order, yielding (3). Analyticity of the optimized exponent divided by k holds because \((f(x)-f(x_0)-(a/n)(x-x_0))/s^2\) has a removable analytic singularity, as x-x0 has order s^2. The radial gamma-reference saddle has relative error \(O(1/k)\), its variance ratio \(1+O(s)\); the mark Schur-complement variance times k is \(n\sigma^2(x_0)(1+O(s))\) by the scaled covariance estimates. This proves the prefactor and all-order claim.

## 3. Exact conditioned marked profiles and maximum

Given \(n,k,a\), order components randomly; their joint (size,ascent) law is k iid tilted pairs conditioned on both totals. For fixed \(\ell\) the density multiplier for \(\ell\) specified pairs is the probability of the remaining totals divided by the probability of the exact full totals. The local upper bound of Theorem 1 bounds the multiplier uniformly; in scaled coordinates the sum of \(\ell\) pairs is within \(k^{1/4}\) of its mean except on a set of probability \(O(k^{-1/2})\) by the uniform second-moment bound. The uniform local CLT makes the multiplier \(1+o(1)\) on that set. Thus fixed samples are TV-close to iid tilted pairs. The two-sample version implies a law of large numbers for every bounded continuous test function of the scaled pair. Its limiting law is
\[
 (tX,\sqrt t(Y-\mu X))\Rightarrow (G,Z),\quad
 G\sim\operatorname{Gamma}(1/2,1),\quad Z\mid G\sim N(0,\sigma^2 G),
\]
with the parameters at the density tilt (for varying density, convergence is relative to this varying family). This follows from the limiting characteristic function \((1-i x+\sigma^2 y^2/2)^{-1/2}\), valid for every fixed real x,y by the same local Puiseux formula, and the characteristic-function continuity theorem.

The Gumbel/Poisson size extreme law in the unmarked theorem persists after conditioning on ascents. Use the actual \(\tau=-\log(r/R(u))\), and center \(\tau X\) by \(A_k=\log k-\frac12\log\log k-\frac12\log\pi\). Uniform positive-tilt singularity transfer from the marked local integral gives \(a_j(u)=[z^j]C(z,u)=b(u)R(u)^{-j}(\pi j)^{-1/2}(1+O(1/j))\); hence \(k\Pr(\tau X>A_k+x)\to e^{-x}\) as before. We must also control the removed marks, not just sizes. For any compact positive tilts the real marked coefficient ratio gives
\[
 \mathbb E(e^{v(Y-\mu j)}\mid X=j)
 =\frac{a_j(ue^v)}{a_j(u)}e^{-v\mu j}\le C e^{Cj v^2}
\]
for real small v, by Taylor's theorem for f and bounded b ratio, uniformly in j (finitely small sizes by adjusting C). Take \(v=\pm j^{-1/2}\) with a fixed small constant multiplier, and use \(2(\cosh w-1)\ge w^2\). Then \(\mathbb E[(Y-\mu j)^2\mid X=j]\le Cj\). On prescribed exceedances, \(\tau X\le2\log k\) with probability tending to 1 under the iid law conditioned on exceedance; by the last bound \(\sqrt t|Y-\mu X|\le k^{1/4}\) except on a conditional event of probability \(O(\log k/\sqrt k)\). For any fixed number of exceedances both scaled totals removed therefore deviate from their means by \(o(\sqrt k)\) in probability. The local density ratio tends to 1 and is bounded, so the mixed factorial moments of exceedance counts on disjoint centered intervals converge to those of independent Poisson variables with intensity \(e^{-x}dx\). This proves the size maximum Gumbel law even with both exact conditions. No all-moment extreme assertion is made.

## 4. Near saturation: marked deficit saddle and exact small-deficit boundary

Now let \(d=n-k=o(k)\), and let \(s=d-a\) be the ascent deficit. Every component contributes \(D=j-1-a\ge0\), so \(s\ge0\). Define a new positive power series
\[
 F(z,w)=1+\sum_{j\ge2,a\ge1}\frac{c_{j,a}}{j!}z^a w^{j-1-a}.
\]
Thus \(N(n,k,a)=n![z^a w^s]F(z,w)^k/k!\), and \(F=1+zL(w)+O(z^2)\) where
\[
 L(w)=
 \begin{cases}
 (e^w-1-w)/w^2,&12\!-\!34,\ 21\!-\!34,\ 12\!-\!43,\\
 1/2+w/6,&21\!-\!43.
 \end{cases}
\]
The removable value at zero is 1/2. Indeed the unique directed cycle with one ascent is the descending cycle, allowed at all lengths in both base classes. In the reflected mixed class it corresponds to the increasing cycle in the base minus class, also allowed at all lengths. In the reflected plus class it corresponds to the increasing cycle in base plus; for j>=4 its first ascent top 2 is below the pivot j-1, so it is disallowed, and j=2,3 remain allowed. The reflection changes each nonsingleton's a to j-a. The base plus block decomposition gives at most ceil(j/2) ascents, hence the reflected plus always has D<=A and s>a is impossible. These facts also show \(a=0\) impossible for d>0.

Analyticity for small z and w in any compact disk follows directly from a cycle bound: every cycle with a ascents decomposes into a decreasing runs; encode by assigning each label to an ordered run and sort each run decreasingly (choose a canonical starting run). There are at most \(a^j\) such assignments. Consequently for fixed W>0,
\[
 \sum_{j\ge a+1}c_{j,a}W^{j-1-a}/j!
 \le W^{-a-1} e^{aW}.
\]
So the series converges uniformly in a small z disk and \(|w|\le W\) (use W>0 even at zero). In particular all derivatives of the analytic remainder are controlled.

**Theorem 2.** Suppose \(d=o(k)\), \(a,s\to\infty\), and either \(s/a\to0\) or \(s/a\) ranges over a compact subset of (0,infinity) for the first three classes, or (0,1) for 21-43. Let exact tilt \((z,w)\) solve the two log means of F equal \(a/k,s/k\), and let \(\Sigma_F\) be their covariance matrix. Then
\[
 N(n,k,a)=\frac{n!}{k!}\frac{F(z,w)^k z^{-a}w^{-s}}{2\pi k\sqrt{\det\Sigma_F}}
 (1+O(1/a+1/s)). \tag{4}
\]
For \(s=o(a)\), \(z\sim2a/k,\ w\sim3s/a,\ \det\Sigma_F\sim z^2w/12\). This includes arbitrarily small or large relative deviations from the typical deficit \(2d^2/(3k)\), provided s=o(d) and s grows. For compact ratios, w tends to the unique solution of \(wL'/L=s/a\) (with varying ratio interpreted uniformly), \(z\sim a/(kL(w))\).

**Proof.** Solve \(m_A=z\partial_z\log F=a/k\) for z at fixed w by analytic inversion near zero; its derivative in z is \(L(w)>0\). On positive compact w, the ratio \(m_D/m_A=w L'/L+O(z)\) tends uniformly to the strictly increasing mean of the distribution on D with weights \([w^D]L\,w^D\). Its range is (0,infinity) for the full exponential expression (use its explicit large-w derivative), (0,1) for the linear one. Exact existence and uniqueness on compact ratio ranges follow by bracketing and the strict positive Schur complement of the covariance; the atoms \((A,D)=(0,0),(1,0),(1,1)\) have positive weights 1, z/2, zw/6 and are noncollinear. For w near zero, both means analytically factor as \(m_A=(z/2)(1+O(z+w))\), \(m_D=(zw/6)(1+O(z+w))\). Inversion first for z and then for w gives the small-ratio solution and the covariance determinant above.

For the lattice estimate, change torus coordinates to \(\theta,\psi=\theta+\phi\); the character is \(\exp(i\theta(A-D)+i\psi D)\). The three atoms yield squared-modulus deficit at least \(c(z\,\operatorname{dist}(\theta)^2+zw\,\operatorname{dist}(\psi)^2)\) for bounded w including w tending to zero (on compact positive w replace zw by a comparable z). Thus the entire torus is damped by \(\exp(-ck(z\theta^2+zw\psi^2))\) in these fundamental coordinates. On a fixed complex angular neighborhood the log normalized series has pure-theta derivatives \(O(z)\) and derivatives involving psi \(O(zw)\): subtract the w=0 analytic series, and every remaining term contains zw. After scaling \(\theta=v/\sqrt{kz},\psi=q/\sqrt{kzw}\) the second cumulant matrix is uniformly positive definite and bounded (the atoms give the lower bound; the derivative estimates give the upper). Cubic and quartic errors are \(O((1/a+1/s)^{1/2}\|(v,q)\|^3)\) and \(O((1/a+1/s)\|(v,q)\|^4)\), respectively. This follows by counting psi derivatives and using \(kzw\asymp s,kz\asymp a\) in the small-ratio case, and both of order a for compact ratios. Integrate exactly as in Theorem 1, with odd cubic cancellation and global Gaussian damping. The torus shear has integer determinant 1, so there is no sublattice correction. This proves (4).

**Theorem 3 (rare or bounded deficit).** Let \(d\to\infty,d=o(k)\) and \(0\le s=o(\sqrt d)\). Put \(B(r,v)=F(r,rv)=\sum_{\ell\ge0}B_\ell(r)v^\ell\), so the coefficient of \(r^d v^s\) counts exactly this excess and deficit. Define \(r_0\) by \(r_0 B_0'(r_0)/B_0(r_0)=d/k\) and \(V_0=r_0\,d(r_0B_0'/B_0)/dr_0\). Then uniformly
\[
 N(n,k,d-s)=\frac{n!}{k!}
 \frac{B_0(r_0)^k r_0^{-d}}{\sqrt{2\pi k V_0}}
 \binom{k}{s}\left(\frac{B_1(r_0)}{B_0(r_0)}\right)^s(1+o(1)). \tag{5}
\]
In particular this covers fixed s even when the expected deficit tends to infinity. Here \(B_0=1+r/2+r^2/6+O(r^3)\), \(B_1=r^2/6+O(r^3)\), \(r_0\sim2d/k\).

**Proof.** Select s factors \(B_1\) and \(k-s\) factors \(B_0\) in the expansion of \(B^k\). For each remaining choice with \(m=s-q\ge1\) nonzero-deficit factors, the deficits are positive integers summing to s. Since a nonsingleton has at least one ascent, \(B_\ell(r)\) starts at degree \(\ell+1\) for \(\ell\ge1\). The total unmarked cycle coefficient is at most \(1/j\), so uniformly \(B_\ell(r)\le2 r^{\ell+1}\) for small r. As \(B_1(r)\sim r^2/6\), we have \(B_\ell/B_0\le (B_1/B_0)^\ell (C/r)^{\ell-1}\) for \(\ell\ge2\), with equality of the comparison at \(\ell=1\). Thus at the positive radius the ratio of all terms with m=s-q to the selected s separate factors is at most \(\binom{s-1}{q}(Cs/((k-s+1)r_0))^q\). Summing q>=1 yields \(O(s^2/d)=o(1)\).

This positive-radius comparison also bounds the actual coefficient ratio up to a constant: in every term there are at least \(k-s\) ordinary \(B_0\)-tilted variables whose sum has uniform local upper bound \(C/\sqrt d\). The ordinary law has probability of 0 bounded below and probability of 1 of order r0; its one-dimensional local Gaussian proof is exactly the zero-radius argument in the unmarked endpoint theorem (variance of order r0 and all log cumulants O(r0)). For the selected term, the s special \(B_1\)-tilted variables have bounded mean (as \(B_1\) starts with \(r^2/6\)), so their total is \(O_P(s)\), hence \(o_P(\sqrt d)\) since \(s=o(\sqrt d)\). The change in ordinary mean is \(sd/k=o(\sqrt d)\). The local probability is therefore \((2\pi kV_0)^{-1/2}(1+o(1))\) using the uniform local CLT and the bounded ratio. Multiplying by the selected weights and discarding the other terms proves (5), also for s=0.

For fixed d, the exact coefficient is a polynomial in k. Its leading term for fixed a>=1 is \(\binom{k}{a}[w^s]L(w)^a\): each nonsingleton has at least one ascent, so the maximal number a of nonsingletons forces exactly one ascent in each. This coefficient is positive for all s>=0 in the first three classes and for \(0\le s\le a\) in the reflected plus; other cases there are impossible. The case d=a=s=0 has exact count 1.

Finally at the critical unmarked boundary \(d/\sqrt k\to\lambda\in[0,\infty)\), under only exact n,k the two kinds of size-three component (deficit 0 or 1) converge jointly to independent Poisson variables each of mean \(2\lambda^2/3\), and no larger size occurs with high probability. This follows from the unmarked theorem's fixed factorial-moment conditioning proof with the marked type weights 1/6,1/6. Hence the ascent deficit converges to \(\operatorname{Poisson}(2\lambda^2/3)\). The formula (5) covers the exact small-deficit tail beyond that critical regime.

## 5. Scope

This closes the exact joint-count regime for growing sublinear k at compact interior ascent density (both above and below n^(1/3)), adds its explicit optimized exponent corrections and conditioned marked profile/extreme law, and provides near-saturation joint counts across small and compact deficit/ascent ratios. No finite computation or new original count. Remaining distinct boundaries include k/n bounded away from 0 and 1 with all possible marked densities, u tending to zero/infinity at a singular endpoint, and the very large deficit/ascent ratio near saturation (or ratio tending to 1 for reflected plus). Specific novelty beyond the classical large-power framework and independent review remain pending. No Lean formalization.
