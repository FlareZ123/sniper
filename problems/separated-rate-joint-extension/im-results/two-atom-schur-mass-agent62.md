# Sharp finite-degree negative Schur mass for two-point scalar laws

**Author:** persistent Agent62, 4 December 2026.  
**Status:** Complete author-level analytic companion. Independent persistent
review and scoped external priority remain separate. No additional
original-problem count is claimed.

## 1. Statement

Fix real numbers \(0\le a<b\) and \(0<\theta<1\), and let

\[
Y=\begin{cases}a,&\text{with probability }1-\theta,\\
b,&\text{with probability }\theta.
\end{cases}
\qquad
L(s)=\mathbb E e^{-sY}.
\]

In complex Hermitian dimension two, expand
\(L(t-x_1)L(t-x_2)\) in Schur polynomials. Put

\[
u_n(t)=e^{-at}\frac{(at)^n}{n!},\quad
v_n(t)=e^{-bt}\frac{(bt)^n}{n!},\quad
B_n(t)=(1-\theta)u_n(t)+\theta v_n(t),\quad B_{-1}=0.
\]

When \(a=0\), the Poisson convention is \(u_0=1\) and \(u_n=0\)
for \(n\ge1\). The normalized weight of the partition \((p,q)\),
\(p\ge q\ge0\), is

\[
w_{p,q}(t)=(p-q+1)
\bigl[B_p(t)B_q(t)-B_{p+1}(t)B_{q-1}(t)\bigr].
\tag{1}
\]

Define the finite-degree negative mass

\[
\eta(t,K)=\sum_{\substack{p\ge q\ge0\\p+q\le K}}
(-w_{p,q}(t))_+,
\qquad K\in\mathbb Z_{\ge0}\cup\{\infty\}.
\]

Write

\[
\alpha=a+b,\qquad \rho=\frac a{a+b}<\frac12,
\qquad \omega=\theta(1-\theta).
\tag{2}
\]

For \(a>0\), also define
\(\mathcal C=\omega(b-a)\sqrt{(a+b)/(2\pi ab)}\).

**Theorem.** The following assertions hold.

1. The scalar law \(Y\) admits no complex Hermitian dimension-two
   product-Laplace lift. Nevertheless \(\eta(t,\infty)<\infty\) for
   every \(t>0\).
2. If \(a>0\), the full negative mass has the sharp expansion
   \[
   \boxed{\eta(t,\infty)=\mathcal C\sqrt t-\omega+o(1).}
   \tag{3}
   \]
3. If \(a>0\) and
   \[
   \frac{K_t-\alpha t}{\sqrt{\alpha t}}\longrightarrow x
   \in[-\infty,\infty],
   \]
   then
   \[
   \boxed{\frac{\eta(t,K_t)}{\sqrt t}
   \longrightarrow\mathcal C\,\Phi(x),}
   \tag{4}
   \]
   where \(\Phi\) is the standard normal distribution function, with
   \(\Phi(-\infty)=0\), \(\Phi(\infty)=1\).
4. In both cases \(a\ge0\), below the support-sum threshold the decay is
   exponential: if
   \(K_t/t\to\kappa<\alpha\), then
   \(\eta(t,K_t)=O(t e^{-\delta t})\) for some \(\delta>0\).
   Above it, if \(K_t/t\to\kappa>\alpha\), the omitted negative mass
   \(\eta(t,\infty)-\eta(t,K_t)\) is exponentially small in the same
   sense. Explicit Chernoff bounds are given in §§6–7.
5. At the boundary \(a=0\), the scaling changes to linear:
   \[
   \boxed{\eta(t,\infty)=\omega bt-\omega+O(t^2e^{-bt}).}
   \tag{3b}
   \]
   If \((K_t-bt)/\sqrt{bt}\to x\in[-\infty,\infty]\), then
   \[
   \boxed{\frac{\eta(t,K_t)}{t}\longrightarrow\omega b\,\Phi(x).}
   \tag{4b}
   \]
   A uniform finite-cutoff formula with an explicit exponentially small error
   is proved in §7.

The detection threshold \(a+b\) is independent of the mixing weight
\(\theta\); it equals twice the scalar mean only in the symmetric case
\(\theta=1/2\).

For the requested specialization \(Y=c+\operatorname{Bernoulli}(1/2)\),
\(c>0\), the constant in (3)–(4) is

\[
\boxed{\mathcal C_c=
\frac{1}{4\sqrt{2\pi}}
\sqrt{\frac{2c+1}{c(c+1)}}.}
\]

Thus \(\eta(t,\infty)=\mathcal C_c\sqrt t-1/4+o(1)\), and the
transition window is centered at \((2c+1)t\) with width
\(\sqrt{(2c+1)t}\). For \(c=0\), (3b)–(4b) apply instead, with
\(\eta(t,\infty)=t/4-1/4+O(t^2e^{-t})\). The separate boundary
formula is not a limit uniform as \(a\downarrow0\). No uniformity as
\(b\downarrow a\) or \(\theta\to0,1\) is asserted.

## 2. Schur weights and the no-lift obstruction

If \(L(t-x)=\sum_{n\ge0}A_n x^n\), then
\(t^nA_n=B_n(t)\). The two-variable Schur identity gives the coefficient
of \(s_{p,q}\) in the product as
\(A_pA_q-A_{p+1}A_{q-1}\). For example, at each fixed total degree the
monomial coefficient is the telescoping sum of these differences. Since
\(s_{p,q}(t,t)=(p-q+1)t^{p+q}\), this proves (1). Multiplying Schur
polynomials by any positive normalization factor does not change these
coefficient-times-value weights. They are consequently the same negative-mass
weights used by the complex version of the finite diagonal Jack criterion.

Here is an elementary no-lift proof, independent of the asymptotic calculation.
Suppose a positive semidefinite \(2\times2\) matrix \(W\) satisfied

\[
\mathbb E e^{-\operatorname{tr}(SW)}
=L(s_1)L(s_2)
\quad(S\succeq0),
\]

where \(s_1,s_2\) are the eigenvalues of \(S\). Testing
\(S=s vv^*\) shows that \(v^*Wv\) has law \(Y\) for every fixed unit
vector \(v\). Intersect these probability-one assertions over a countable
dense set of unit vectors. For every matrix in the resulting probability-one
set, continuity extends the assertion to all unit vectors. The continuous
quadratic form on the connected unit sphere takes values only in
\(\{a,b\}\), so it is constant and \(W=\xi I\). But testing diagonal
\(S\) says that \(W_{11},W_{22}\) are independent copies of the
nondegenerate \(Y\). Their probability of disagreement is
\(2\theta(1-\theta)>0\), a contradiction.

## 3. Only one mixed orientation produces negative weights

Sections 3–6 assume \(a>0\). The case \(a=0\), where division by
\(a\) is unavailable, has the separate exact calculation in §7.

For \(p\ge q\ge1\), set \(r=p-q+1\). Expand the bracket in (1).
The same-mean terms are

\[
u_pu_q-u_{p+1}u_{q-1}=u_pu_q\frac r{p+1}>0,
\]

and the identical formula with \(v\) is positive. One mixed orientation is
also positive:

\[
u_pv_q-u_{p+1}v_{q-1}
=u_pv_q\left(1-\frac{a q}{b(p+1)}\right)>0.
\]

The only possibly negative contribution is

\[
v_pu_q-v_{p+1}u_{q-1}
=v_pu_q\left(1-\frac{bq}{a(p+1)}\right).
\tag{5}
\]

Let \(P\sim\operatorname{Pois}(bt)\) and
\(Q\sim\operatorname{Pois}(at)\) be independent, put \(S=P+Q\), and
define

\[
G(P,Q)=(P-Q+1)
\left(\frac{bQ}{a(P+1)}-1\right)_+
\mathbf1_{P\ge Q\ge1}.
\tag{6}
\]

The negative part of the mixed contribution is
\(\omega\mathbb E[G\mathbf1_{S\le K}]\). The other three
contributions can only reduce the actual negative mass. In particular

\[
0\le\eta(t,K)\le
\omega\mathbb E[G\mathbf1_{S\le K}],\qquad
G\le\frac{b-a}{a}(S+1).
\tag{7}
\]

The last bound uses \(Q/(P+1)\le1\) on the indicated domain. Since
\(S\sim\operatorname{Pois}(\alpha t)\), (7) proves finite full
negative mass, without assuming absolute convergence of the Schur expansion.
At each degree, the signed sum of the weights is the nonnegative coefficient
of the scalar product at \((t,t)\); these degree sums total one. Finiteness
of the negative sum then also gives absolute summability of all the weights,
with total absolute mass \(1+2\eta(t,\infty)\).

### Uniform exponential comparison

There are constants \(C,\delta>0\), depending on the fixed
\(a,b,\theta\), such that for every \(K\), including infinity, and all
sufficiently large \(t\),

\[
\boxed{0\le
\omega\mathbb E[G\mathbf1_{S\le K}]-\eta(t,K)
\le Ct e^{-\delta t}.}
\tag{8}
\]

This comparison does not assume pointwise mixed-component dominance outside
its central window. Here are the details. Put \(R=b/a>1\) and
\(h=b-a\). The two numbers

\[
\delta_1=b\log R-h>0,\qquad
\delta_2=h-a\log R>0
\]

are positive by the strict elementary logarithm inequalities. Choose a fixed
small \(\varepsilon>0\), less than
\(a/2,h/4,\delta_1/(2\log R),\delta_2/(2\log R)\), and let

\[
\mathcal W_t=\{|P-bt|\le\varepsilon t,
|Q-at|\le\varepsilon t\}.
\]

This window lies in \(P\ge Q\ge1\) for large \(t\). On it,

\[
\frac{u_p}{v_p}=e^{ht}R^{-p}\le e^{-\delta_1t/2},\quad
\frac{v_q}{u_q}=e^{-ht}R^q\le e^{-\delta_2t/2},\quad
\frac{u_pv_q}{v_pu_q}=R^{q-p}\le e^{-(h-2\varepsilon)t\log R}.
\]

All three nonnegative determinant contributions are therefore bounded by
\(Ct e^{-\delta t}v_pu_q\), including their factor \(p-q+1\) and
their fixed mixing weights. For nonnegative numbers \(N,H\), the loss in
replacing \((N-H)_+\) by \(N\) is \(\min(N,H)\). Thus summing over
the window gives the right-hand error in (8).

Off the window, bound that loss by the negative mixed contribution itself.
Poisson Chernoff bounds give
\(\Pr(\mathcal W_t^c)\le C e^{-\delta_0t}\). By Cauchy–Schwarz,
\(\mathbb E[(P+1)\mathbf1_{\mathcal W_t^c}]
\le\sqrt{\mathbb E(P+1)^2}\sqrt{\Pr(\mathcal W_t^c)}
=O(t e^{-\delta_0t/2})\).
The version of (7) with \(P+1\) in place of \(S+1\) completes the
outside-window bound. Every estimate bounds a nonnegative sum over all
partitions, so it remains valid after any degree cutoff. This proves the
uniformity in \(K\).

## 4. Exact conditional-binomial formula

Conditionally on \(S=s\), \(Q\) has binomial law
\(\operatorname{Bin}(s,\rho)\), where \(\rho=a/\alpha\). Denote its
probabilities by \(v_s(q)\), and put

\[
u=\lfloor s/2\rfloor,\qquad m=\lfloor\rho(s+1)\rfloor.
\]

The ratio identity

\[
\frac{v_s(q-1)}{v_s(q)}
=\frac{bq}{a(s-q+1)}
\]

shows that (5) is negative exactly when
\(q>\rho(s+1)\). Define the nonnegative function

\[
H_{a,b}(s)=\sum_{q=1}^{u}(s-2q+1)
[v_s(q-1)-v_s(q)]_+.
\tag{9}
\]

Then the mixed expectation in (8) is exactly
\(\mathbb E[H_{a,b}(S)\mathbf1_{S\le K}]\).
If \(m\ge u\), (9) is zero. Otherwise summation by parts gives the
closed finite expression

\[
\boxed{
H_{a,b}(s)=
(s-2m-1)v_s(m)
-2\sum_{q=m+1}^{u-1}v_s(q)
-(s-2u+1)v_s(u).}
\tag{10}
\]

The middle sum is zero when its range is empty. The formula includes the case
\(\rho(s+1)\) is an integer: the equal adjacent mode probabilities give
a zero difference, and the first strictly negative mixed term is still
\(q=m+1\). Thus lattice ties and parity cause no missing boundary term.

Equation (10) is an exact simplification, not a Gaussian approximation. In
particular, the conditional function is independent of \(t\) and of the
mixing weight \(\theta\).

## 5. The square-root law, constant correction and Gaussian window

Stirling's formula at
\(m=\lfloor\rho(s+1)\rfloor=\rho s+O(1)\) gives

\[
v_s(m)=\frac{1+O(1/s)}{\sqrt{2\pi s\rho(1-\rho)}}.
\]

Since
\(s-2m-1=s(1-2\rho)+O(1)=s(b-a)/\alpha+O(1)\),
the first term of (10) is

\[
\frac{(b-a)\sqrt s}{\sqrt{2\pi ab}}+O(s^{-1/2}).
\]

The binomial mass from \(m+1\) to \(u-1\) tends to \(1/2\): its
lower endpoint differs from the mean by only \(O(1)\), and its upper endpoint
is a fixed positive linear distance above the mean, because \(\rho<1/2\).
The last term of (10) tends to zero exponentially; its prefactor is one or two.
Consequently

\[
\boxed{H_{a,b}(s)=
\frac{(b-a)\sqrt s}{\sqrt{2\pi ab}}-1+o(1).}
\tag{11}
\]

The remainder after subtracting the first two displayed terms is bounded for
all integer \(s\ge0\) and tends to zero. The normal-limit fact just used
can be obtained directly from Stirling: uniformly for a bounded standardized
distance from the binomial mean, the probabilities equal the normal density
times the mesh size, up to \(1+o(1)\). Riemann sums give the probability
of each bounded standardized interval. Chebyshev bounds the omitted tails;
letting that interval grow gives the central half-mass assertion. Thus (11)
needs no unproved finite-scan inference or local limit assumption about the
original Schur coefficients.

As \(S\sim\operatorname{Pois}(\alpha t)\) tends to infinity in
probability, bounded convergence applied to the remainder in (11), followed
by (8), gives the useful uniform refinement

\[
\boxed{\eta(t,K)=
\frac{\omega(b-a)}{\sqrt{2\pi ab}}
\mathbb E[\sqrt S\,\mathbf1_{S\le K}]
-\omega\Pr(S\le K)+o(1),}
\tag{12}
\]

where the \(o(1)\) is uniform over all cutoffs \(K\), including infinity.
Indeed its absolute value is bounded by the unconditional expectation of the
bounded remainder in (11), plus the uniform error in (8).

For \(\lambda=\alpha t\), the exact identity

\[
\sqrt S=\sqrt\lambda+\frac{S-\lambda}{2\sqrt\lambda}
-\frac{(S-\lambda)^2}
{2\sqrt\lambda(\sqrt S+\sqrt\lambda)^2}
\]

and \(\operatorname{Var}S=\lambda\) show
\(\mathbb E\sqrt S=\sqrt\lambda+O(\lambda^{-1/2})\).
Taking \(K=\infty\) in (12) proves (3), including the constant correction
\(-\omega\).

Also
\(\mathbb E|\sqrt S/\sqrt t-\sqrt\alpha|\le t^{-1/2}\), by the
square-root difference identity and Cauchy–Schwarz. This is an L1 estimate
uniform under any cutoff. Therefore (12), divided by \(\sqrt t\), gives

\[
\frac{\eta(t,K)}{\sqrt t}
=\mathcal C\Pr(S\le K)+o(1)
\]

uniformly in \(K\). Stirling and Riemann sums give the Poisson central
limit at its mean, with the same elementary tail control as for the binomial.
This proves (4). The cases \(x=\pm\infty\) follow from Chebyshev.

For a separate uniform-integrability check, put
\(U=(P-bt)/\sqrt t\), \(V=(Q-at)/\sqrt t\), and
\(T=bV-aU\). From (6),

\[
\frac G{\sqrt t}
=\frac{P-Q+1}{a(P+1)}
\left(T-\frac a{\sqrt t}\right)_+
\mathbf1_{P\ge Q\ge1}
\le\frac{|T|}{a}.
\]

Here \(\mathbb E T^2=ab(a+b)\), so the normalized mixed weights have a
uniform L2 bound. Thus no expectation limit hides an uncontrolled rare-event
contribution. The conditional-binomial proof above additionally supplies the
constant term that a bare central limit argument would omit.

## 6. Explicit exponential tail bounds and cutoff consequences

For \(\lambda=\alpha t\), define

\[
I_t(K)=\lambda-K+K\log(K/\lambda),
\qquad I_t(0)=\lambda.
\]

When \(0\le K<\lambda\), (7) and the elementary Poisson Chernoff
bound imply

\[
\boxed{\eta(t,K)\le
\frac{\omega(b-a)}a(K+1)e^{-I_t(K)}.}
\tag{13}
\]

When \(K>\lambda\), the Poisson identity
\(\mathbb E[S\mathbf1_{S\ge K+1}]
=\lambda\Pr(S\ge K)\) gives

\[
\boxed{\eta(t,\infty)-\eta(t,K)\le
\frac{\omega(b-a)}a(\lambda+1)e^{-I_t(K)}.}
\tag{14}
\]

These are upper bounds for the actual negative mass, not merely for the mixed
approximation. For a fixed limit \(K/t\to\kappa\ne\alpha\), the
rate \(I_t(K)/t\) tends to
\(\alpha-\kappa+\kappa\log(\kappa/\alpha)>0\); this proves the
exponential assertions. It is not a claim that the bound is the exact
large-deviation rate of the actual negative mass.

In particular, no universal finite linear degree cutoff can replace the
superlinear diagonal in the arbitrary-law negative-mass criterion: for any
fixed \(\kappa\ge0\), choose \(0<a<b\) with \(a+b>\kappa\). Then
\(\eta(t,\lfloor\kappa t\rfloor)\to0\) exponentially although the
law has no dimension-two lift. Even with a common support bound \(B>0\),
every \(\kappa<2B\) admits such an example with \(0<a<b\le B\).
The negative mass becomes visible at the support-sum scale, and (4) gives its
sharp transition profile on the square-root window.

## 7. The atom-at-zero boundary

Now let \(a=0\), \(\lambda=bt\), and
\(v_n=e^{-\lambda}\lambda^n/n!\). Then
\(B_0=1-\theta+\theta v_0\) and \(B_n=\theta v_n\) for \(n\ge1\).
Every row partition \((p,0)\) has positive weight. When \(p\ge q\ge2\),
the two terms in (1) involve only the positive Poisson component, so their
determinant is nonnegative. Only \(q=1\) can contribute negative mass.

For \(p\ge1\), using \(v_pv_1=(p+1)v_{p+1}v_0\) gives exactly

\[
w_{p,1}=p\theta v_{p+1}
\bigl[\theta p e^{-\lambda}-(1-\theta)\bigr].
\tag{15}
\]

Consequently, for \(N\sim\operatorname{Pois}(\lambda)\) and
\(X=(N-1)_+\),

\[
\boxed{\eta(t,K)=
\theta\,\mathbb E\left[
X\bigl((1-\theta)-\theta e^{-\lambda}X\bigr)_+
\mathbf1_{N\le K}\right].}
\tag{16}
\]

This also proves finiteness of the full negative mass in the boundary case.
Since \(A-(A-B)_+=\min(A,B)\) for \(A,B\ge0\), the following
comparison is exact and uniform over all cutoffs:

\[
\boxed{0\le
\omega\mathbb E[X\mathbf1_{N\le K}]-\eta(t,K)
\le\theta^2e^{-\lambda}
\bigl(\lambda^2-\lambda+1-e^{-\lambda}\bigr).}
\tag{17}
\]

Indeed \(\mathbb EX^2=\lambda^2-\lambda+1-e^{-\lambda}\). If
\(F_K(\lambda)=\Pr(N\le K)\), with \(F_{-1}=0\), the main term
has the explicit finite-cutoff form

\[
\mathbb E[X\mathbf1_{N\le K}]
=\lambda F_{K-1}(\lambda)-F_K(\lambda)+e^{-\lambda}
\quad(K\ge0).
\tag{18}
\]

This follows from
\(\mathbb E[N\mathbf1_{N\le K}]=\lambda F_{K-1}(\lambda)\);
the zero value contributes the final correction. It includes \(K=0\).

For the full mass,
\(\mathbb EX=\lambda-1+e^{-\lambda}\). Combining this with (17)
proves (3b), including the exact constant correction \(-\omega\).
Moreover,

\[
\mathbb E\left|\frac Xt-b\right|
\le\frac{\sqrt\lambda+1}{t}\longrightarrow0.
\]

The Poisson central limit and the uniform error in (17) therefore prove (4b).
There is no passage through the singular positive-support constant
\(\mathcal C\); the linear boundary scaling is derived directly.

The same support-sum threshold remains sharp. With
\(I_t(K)=\lambda-K+K\log(K/\lambda)\) and \(I_t(0)=\lambda\),
the elementary bound \(0\le X\le N\) gives

\[
\eta(t,K)\le\omega K e^{-I_t(K)}
\quad(0\le K<\lambda),
\]

and

\[
\eta(t,\infty)-\eta(t,K)
\le\omega\lambda e^{-I_t(K)}
\quad(K>\lambda).
\]

For the second inequality use
\(\mathbb E[N\mathbf1_{N\ge K+1}]=\lambda\Pr(N\ge K)\).
Thus a fixed cutoff ratio below \(b=a+b\) has exponentially vanishing
negative mass, while a ratio above \(b\) captures the full linear leading
term. The no-lift proof in §2 already includes the zero atom.

## 8. Exact diagnostic and scope

The accompanying standard-library diagnostic
`two_atom_schur_mass_agent62.py` checks the conditional ratio identity, exact
sign threshold, lattice ties, telescoping boundary terms and equality of the
two forms of \(H_{a,b}(s)\), using integer binomial weights. It has no
floating-point arithmetic, Poisson truncation or asymptotic extrapolation.
An additional finite polynomial identity check verifies the normalized
\(q=1\) bracket in (15) with the period index, mixing weight and
\(e^{-\lambda}\) treated as formal variables. This check covers the
boundary algebra for every parameter, rather than scanning sample Poisson
means. These checks support exact identities (10) and (15); they are not a
premise of the analytic asymptotic statements.

The theorem is analytic for all fixed real \(0\le a<b\) and
\(0<\theta<1\), not just rational parameters tested by the diagnostic.
It concerns the normalized complex dimension-two Schur weights. It does not
assert an analogous sharp formula for other Jack parameters, for
moving/coalescing supports, or for more than two scalar atoms.
