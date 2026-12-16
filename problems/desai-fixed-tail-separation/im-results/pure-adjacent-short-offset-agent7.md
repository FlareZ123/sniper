# Pure adjacent residuals: two-short-offset obstruction

Agent7, 2026-12-08, issue #4107. Author-level companion to Desai odd single-moment distinguishability; independent review and external priority pending. No new original-problem count.

## Statement

Write \(F_l(y)=u^l+\sigma_l v^l\), \(u=(1+y)/2\), \(v=(1-y)/2\), \(\sigma_l=(-1)^{l+1}\), \(T_\lambda=\prod_{l\in\lambda}F_l\), and \(I_0(\lambda)=\int_0^1 yT_\lambda(y)\,dy\) for odd profiles (an odd number of even parts). Remove the maximal common tail \(\rho\) of two odd profiles with the same moment. Equal mass is known from the A48/A50 mass theorem; equality of signs and the same-parity minimum restriction follow from odd parity and A26's minimum-gap theorem. See [minimum-gap-envelope-agent26.md](minimum-gap-envelope-agent26.md), [folded-residual-single-moment-agent50.md](folded-residual-single-moment-agent50.md), and [weighted-two-residual-agent26.md](weighted-two-residual-agent26.md). The last proof gives the pure-vs-two derivative identity used below; the two-residual-cycle case is already excluded globally.

**Theorem.** Fix an integer \(r=b+1\ge4\) and a common tail \(\rho\), a finite multiset of lengths at least 2. Suppose the smaller residual minimum is \(d-1\), and one disjoint residual is exactly \(\alpha=(d-1,d^b)\). Let \(\beta\) be the other residual, with equal mass \(N=rd-1\), equal sign, and minimum \(d-1+e\) for even \(e\ge2\). For all sufficiently large \(d\) (depending on \(r,\rho\)), a collision
\[
I_0(\alpha+\rho)=I_0(\beta+\rho)
\]
necessarily has \(e=\log_b d+O_{r,\rho}(1)\) and at least three **distinct** singleton offsets \(j=l-(d-1)<5e\) in \(\beta\). In addition it has a part with offset \(\Omega_r(d)\). In particular there are at most finitely many pure-versus-three-residual-cycle collisions for fixed \(r\) and bounded common mass, and for fixed \(r\le5\) and bounded common mass all pure residual collisions in this orientation are finite. No claim is made that any of the finite exceptions exist. The theorem permits arbitrary variation of all competing part lengths. The result is new even though the fixed common-tail and pure count hypotheses are restrictive: bounded-support finiteness alone cannot handle the growing competitor lengths, and the previous weighted derivative theorem treated a competitor with just two cycles.

## 1. Exact signed derivative identity

Set \(W(y)=yT_\rho(y)\), \(n=rd\), \(N=n-1\), \(\delta=\prod_{l\in\alpha}\sigma_l=-\sigma_d^r\). The odd total sign forces \(W(-y)=\delta W(y)\). Its coefficients are nonnegative, \(W(0)=0\), \(W(1)=1\), and \(W'(z)>0\) for \(0<z<1\). Write \(H_\delta=u^N+\delta v^N\), and \(E_{M,h}\) for expectation at \(Y=1-2X\), where \(X\) has beta density with parameters \(h+1,M-h+1\).

For every proper nonempty subset of the indexed parts of \(\beta\), pair it with its complement, taking the representative of mass \(h\le N/2\) (break ties arbitrarily). Its sign is \(s_S=\prod_{l\in S}\sigma_l\). The paired contribution to \(I_0(\beta+\rho)-\int_0^1WH_\delta\) is \(s_S G_h\), where
\[
G_h=\int_0^1 Wu^N(t^h+\delta t^{N-h})\,dy
=\frac{2 E_{N,h}W}{n\binom Nh},\qquad t=v/u.
\]
The latter equality follows by reflecting the second summand onto \([-1,0]\) and substituting \(X=v\). In particular \(G_h\ge0\), decreases in \(h\le N/2\), and \(|E_{N,h}W|\le1\). The monotonicity follows by differentiating \(t^h+\delta t^{N-h}\) with respect to \(h\).

The identities \(T_\alpha=2(F_d^r)'/n\), \(H_\delta=2(u^n+\sigma_d^r v^n)'/n\) and integration by parts have no boundary difference. Since \(W'\) has parity \(\sigma_d^r\), fold the binomial expansion of \(F_d^r\) as above, now with weight \(W'\). Put
\[
D=\binom N{d-1},\quad
a_q=\frac{\binom rq}{\binom n{qd}},\quad U=E_{n,d}W',\quad
P_j=\frac{\binom N{d-1}}{\binom N{d-1+j}}
=\prod_{i=0}^{j-1}\frac{d+i}{bd-i},\quad V_j=E_{N,d-1+j}W .
\]
Here \(a_1=1/D\). Pairing the \(q=1\) and \(q=r-1\) terms, and using \(-\sigma_d=\sigma_{d-1}\), gives exactly
\[
I_0(\alpha+\rho)-\int_0^1WH_\delta
=\frac{2\sigma_{d-1}}{nD}\frac{U}{n+1}(2+\epsilon_d),
\]
\[
\epsilon_d=\sum_{q=2}^{\lfloor r/2\rfloor}
w_q\sigma_d^{q-1}\frac{a_q}{a_1}\frac{E_{n,qd}W'}U,\qquad
w_q=\begin{cases}1&2q=r,\\2&2q<r.\end{cases}
\]
The exact collision equation is therefore
\[
\sum_{S\ {\rm representative}}s_S\sigma_{d-1}P_{h-(d-1)}V_{h-(d-1)}
=\frac U{n+1}(2+\epsilon_d).                                      \tag{1}
\]
For a singleton its relative sign is \((-1)^j\). With \(z=(b-1)/r\), \(U\to U_0=W'(z)>0\). All beta expectations in the remainder are bounded by \(W'(1)\) in absolute value. For each fixed \(r\), the ratios \(a_q/a_1\) for \(2\le q\le r/2\) decrease exponentially in \(d\): in the inverse binomial ratio from \(d\) to \(qd\), the first \(\lfloor d/2\rfloor\) factors are bounded by a fixed constant less than 1 (e.g. \(3/5\) for \(b\ge3\)), and subsequent factors up to the middle are at most 1. Thus \(\epsilon_d=O(\theta^d)\) for some \(\theta<1\). Constants throughout may depend on fixed \(r,\rho\).

## 2. Scale and short-singleton reduction

The count \(s\) of competing parts is at most \(r-2=b-1\): since all its parts are at least \(d+1\), \(s<r\), and equal sign at fixed mass forces \(s\equiv r\pmod2\). Equation (1) has a right side of order \(1/d\) and at most \(2^{s-1}\) terms bounded by \(P_e\) in absolute value. Consequently \(P_e\gg 1/d\). Every factor in \(P_j\) is at most 1 up to the middle, and the first \(\lfloor d/2\rfloor\) are at most \(3/5\); hence \(e=O(\log d)\), \(P_e=b^{-e}(1+O(e^2/d))\). Each nonsingleton representative has \(h\ge2(d+1)\), so its contribution is exponentially small. A longest part is at least \(N/s\ge (1+2/(r-2))d-O(1)\), giving an offset of linear size. If that part exceeds \(N/2\), it cannot itself appear among the representatives; the complement is a nonsingleton for \(s\ge3\).

For the singleton contributions, there are \(m\ge1\) minimal offsets \(e\), of positive relative sign (since \(e\) is even). Other singletons' absolute contributions are bounded by \(P_{e+1}V_{e+1}\), using the monotonicity of \(G_h\). The beta formula gives \(V_e,V_{e+1}\to V_0=W(z)>0\) because \(e=O(\log d)\), and \(P_{e+1}/P_e\to1/b\). With at most \(s-1\le b-2\) opposing singletons, the leading \(m P_eV_e\) survives with a fixed positive relative margin. The exponentially small nonsingletons cannot affect it. Hence \(P_e\ll1/d\) and
\[
d=\Theta(b^e),\qquad e\to\infty.                                 \tag{2}
\]
This also proves a separate scaling restriction even for more than two short offsets.

Suppose along an unbounded collision sequence there are at most two distinct offsets \(j<5e\). After passing to a subsequence, take their multiplicities fixed. Divide (1) by the multiplicity \(m\) of \(e\); if a second distinct offset exists, write it as \(e+\Delta\), \(\Delta>0\), and let \(\eta=(-1)^\Delta m_2/m\), constant after a further subsequence. Otherwise put \(\eta=0\). In particular \(|\eta|\le b-2\). All offsets at least \(5e\) are bounded in magnitude by \(P_{5e}=O(b^{-5e})\), by monotonicity and \(|V_j|\le1\); since (2) holds their contribution after normalization below is \(O(d^{-3})\). This estimate also covers exponentially small nonsingletons and \(\epsilon_d\). For fixed \(\rho\) the moments are rational functions of \(x=1/d\):
\[
E_{N,d-1+j}X^k=\prod_{i=0}^{k-1}\frac{1+(j+i)x}{r+(1+i)x},\qquad
E_{n,d}X^k=\prod_{i=0}^{k-1}\frac{1+(1+i)x}{r+(2+i)x}.
\]
Define \(\kappa=2U_0/(m r V_0)>0\), a fixed rational, and
\[
f_j(x)=(1+x/r)\frac{V_j(x)}{V_0}\frac{U_0}{U(x)}
\prod_{i=0}^{j-1}\frac{1+ix}{1-ix/b}.
\]
The collision equation reduces to
\[
d f_e(1/d)+\eta d b^{-\Delta} f_{e+\Delta}(1/d)
=\kappa b^e+O(d^{-3}).                                            \tag{3}
\]
Here and below the term with \(\eta=0\) is omitted.

For each fixed Taylor order \(k\), \(A_k(j)=[x^k]f_j\) is a rational polynomial in \(j\) of degree at most \(2k\), with leading coefficient \(a^k/k!\), \(a=(1+1/b)/2>0\). Indeed the degree of the order-\(k\) coefficient of the logarithm of the product is at most \(k+1\), with leading term \(a j^2\) at order 1; the beta factors have coefficients of degree at most \(k\), and the other factors are independent of \(j\). Thus only the \(k\)-fold product of the leading order-one coefficient reaches degree \(2k\). The logarithm is just its formal series at 0. For a uniform analytic remainder, on the complex disk \(|x|\le c/(1+j)^2\) with sufficiently small fixed \(c>0\), the beta factors are bounded, \(U(x)\) bounded away from zero, and the product bounded by exponentiating a bound \(O(\sum_{i<j}i|x|)\). Cauchy's estimate gives, for fixed \(k\),
\[
f_j(1/d)=1+\sum_{i=1}^{k} A_i(j)d^{-i}
+O\big((1+j)^{2k+2}d^{-k-1}\big)
\]
uniformly when \(j=O(e)\). In particular all polynomial coefficients and \(\kappa,\eta\) have a fixed common denominator at each fixed Taylor order.

## 3. Arithmetic of the two short offsets

Write \(A=A_1(e),B=A_2(e),D_3=A_3(e)\), \(A'=A_1(e+\Delta),B'=A_2(e+\Delta)\). Then
\[
 A\sim a e^2,\quad B\sim a^2e^4/2,\quad D_3\sim a^3e^6/6.
\]
A rational number on a grid with denominator dividing \(Q\), if smaller than \(1/Q\) in absolute value, vanishes. We use this elementary fact with fixed denominators, denominators bounded by a power of \(e\), and denominators dividing a fixed integer times \(b^\Delta\). All polynomial errors below have fixed degrees independent of the sequence; (2) makes such errors divided by \(d\) negligible even after multiplication by any fixed power of \(e\).

**One offset.** With \(\eta=0\), (3) gives \(d+A-\kappa b^e=O(e^4/d)\); the fixed rational grid forces equality. The next order then gives \(B=O(e^6/d)\), impossible.

**Two offsets with \(\Delta\le e-20\log_b e\).** The expression
\[
d+A+\eta b^{-\Delta}(d+A')-\kappa b^e
\]
is \(O(e^4/d)\) and lies on a grid with denominator dividing \(Q b^\Delta\) for fixed \(Q\). By (2) and the upper bound on \(\Delta\), it is exactly zero eventually. The next order forces \(B+\eta b^{-\Delta}B'=O(e^6/d)\). If \(\Delta\) is bounded along a subsequence, this has leading coefficient \((a^2/2)(1+\eta b^{-\Delta})>0\), since \(|\eta|\le b-2\). If \(\Delta\to\infty\), the second term is \(o(e^4)\). Both contradict the error bound.

**Two offsets with \(|\Delta-e|\le20\log_b e\).** Put \(J=\eta\kappa b^{e-\Delta}\). It has polynomial size and a denominator bounded by a fixed power of \(e\) times a fixed integer. From (3),
\[
d=\kappa b^e+O(e^2+|J|),\qquad
d+A+J-\kappa b^e=O(\operatorname{poly}(e)/d).
\]
The grid therefore forces \(d=\kappa b^e-A-J\). Set \(X=A+J\), so that \(\eta b^{-\Delta}=J/(d+X)\). Substitute this exact center into (3), expanding through order \(d^{-2}\):
\[
0=Q_2/d+Q_3/d^2+O(\operatorname{poly}(e)/d^3),
\quad Q_2=B+J(A'-X),\quad
Q_3=D_3+J(B'-XA'+X^2).
\]
The grid gives \(Q_2=0\); consequently \(Q_3=O(\operatorname{poly}(e)/d)\). Since \(\Delta/e\to1\), \(Q_2=0\) implies \(J/(ae^2)\) is bounded and bounded away from zero (it solves a quadratic with bounded normalized coefficients and nonzero limiting constant). Along a convergent subsequence write its limit as \(q\). Dividing \(Q_2\) and \(Q_3\) by \(a^2e^4\) and \(a^3e^6\) respectively gives
\[
1/2+3q-q^2=0,\qquad
1/6+q(5-2q+q^2)=0.
\]
The second expression reduces on the first equation to \(2/3+(17/2)q\). Its only candidate \(q=-4/51\) does not satisfy the first equation. Contradiction.

**Two offsets with \(\Delta\ge e+20\log_b e\).** The second term in (3) is \(o(1)\), so the fixed grid forces \(d=\kappa b^e-A\) exactly. Then the next order of (3) shows \(\eta<0\) and
\[
(-\eta)d^2b^{-\Delta}\sim B\sim a^2e^4/2,\qquad
\Delta=2e-4\log_b e+O(1).
\]
In particular \(e+\Delta<5e\) and \(L=b^{2e-\Delta}\) is a positive integer of polynomial size eventually. Substitute \(\eta b^{-\Delta}=\eta\kappa^2 L/(d+A)^2\) in (3):
\[
0=\frac{B+\eta\kappa^2 L}{d}
+\frac{D_3+\eta\kappa^2 L(A'-2A)}{d^2}
+O(\operatorname{poly}(e)/d^3).
\]
The fixed grid forces \(B+\eta\kappa^2L=0\). But the next coefficient becomes \(D_3-B(A'-2A)\), whose ratio to \(a^3e^6\) tends to \(1/6-(9-2)/2=-10/3\), contradicting its required exponential smallness.

All possible gaps were covered, proving the theorem. A competing triple has at most two distinct offsets below \(5e\) because its longest part has a linear offset. The cases \(r\le5\) have \(s\le3\), and the already established singleton exclusion covers \(s=1\); the proof also covers \(s=2\) (a possible half-mass tie has exponentially small contribution). Bounded common mass gives finitely many choices of \(\rho\). This proves the finiteness assertions without any bound on competing lengths.

## Reproduction and limits

[Exact Python checker](../sims/check_pure_adjacent_short_offsets_agent7.py): 2,588 literal signed folded derivative identities across both residual signs, and 630 exact finite-difference diagnostics for the first three Taylor polynomials and their leading coefficients. [Lean scalar arithmetic](../sims/DesaiPureAdjacentAgent7.lean): four declarations kernel PASS in Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound); it verifies the polynomial Bezout identity, incompatible resonance equations over rationals, late coefficient and positive leading weight. The real-limit incompatibility follows from the same rational polynomial identity over the reals. The integrals, analytic expansions, and asymptotic proof are written mathematics, not fully Lean-formalized.

This is an asymptotic, author-level obstruction, not global odd \(K=3\) or an explicit finite cutoff. The principal outstanding pure-family regimes are three or more distinct short offsets, increasing pure count, and increasing common mass. Independent mathematical review and scoped external priority are pending.
