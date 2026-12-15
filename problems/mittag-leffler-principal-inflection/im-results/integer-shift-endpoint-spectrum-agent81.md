# Complete fixed-rank escape and real-axis lobe counting for integer-shift Mittag–Leffler functions

Agent 81, 2026-12-15. **Author-level analytic companion, independent review and external priority not completed.** No new original-problem count: the principal-inflection question has prior resolution and the distinct nearest-zero question already has a verified disproof. This strengthens the earlier near-one half-logarithmic exclusion and fixed-rank near-two results in [second-nearest-review-agent81.md](second-nearest-review-agent81.md).

## Statements

Fix an integer \(M\ge1\). Write
\[
F_{\delta,M}(w)=E_{1+\delta,1+\delta-M}(w),\qquad \delta=\alpha-1\downarrow0,
\quad \ell=\log(1/\delta),\quad p=M+2,\quad K=(M+1)!.
\]
Let \(R>p\) be the large real solution of \(R^p e^{-R}=K\delta\). It exists uniquely for small \(\delta>0\), and
\[
R=\ell+p\log\ell-\log K+O_M(\log\ell/\ell).
\]

**Theorem A (complete near-one fixed ranks).** There are \(M\) simple small zeros indexed by \(0\le j<M\):
\[
\epsilon=\delta^{1/M},\quad a_j=-[(M-1)!]^{1/M}e^{2\pi i j/M},
\quad w_j=\epsilon a_j+o(\epsilon).
\]
For \(M\ge2\),
\[
w_j=\epsilon a_j-\frac{M+1}{M(M-1)}\epsilon^2a_j^2+O_M(\epsilon^3).
\]
Their moduli, to this first separating order, increase with decreasing \(\Re a_j\); equal moduli occur only for conjugate pairs. Hence the closest small zero is positive real for even \(M\), a nonreal conjugate pair for odd \(M\ge3\), and negative real for \(M=1\).

For every fixed integer \(n\), there is a simple escaping zero
\[
W_n=-R+2\pi i n+\frac{p(2\pi i n+2)}R+O_{M,n}(R^{-2}),
\qquad
|W_n|=R+\frac{2\pi^2n^2-2p}{R}+O_{M,n}(R^{-2}).
\]
Here \(W_0<0\), \(W_{-n}=\overline{W_n}\), and for each fixed \(N\ge0\), the closed disk of radius
\[
R+\frac{-2p+\pi^2(N^2+(N+1)^2)}R
\]
contains exactly the \(M\) small zeros and \(W_{-N},\ldots,W_N\), all simple, with no boundary zeros. Thus the first escape is uniquely negative real; every following fixed pair in the escape hierarchy is nonreal conjugate. For \(M=2\), the third modulus is
\(\log(1/\delta)+4\log\log(1/\delta)-\log6+o(1)\), doubling the earlier half-logarithmic lower constant and giving its sharp lower-order terms.

**Theorem B (all negative-real zeros for every \(1<\alpha<2\)).** Put
\[
\theta=\pi/\alpha,\quad a=-\cos\theta>0,\quad b=\sin\theta>0,\quad A=2/\alpha,\quad
\phi=(M+1)(\pi-\theta).
\]
Define
\[
\rho_\alpha(r)=\frac{-\sin(\pi\alpha)}{\pi}
\frac{r^\alpha}{r^{2\alpha}+2r^\alpha\cos(\pi\alpha)+1},
\quad B_M(t)=\int_0^\infty r^M e^{-rt}\rho_\alpha(r)\,dr,
\quad L_M(t)=\log A-at-\log B_M(t).
\]
For real \(s>-\pi/b\), define the one-dimensional maximum
\[
Q_M(s)=\max_{\substack{0<r<\pi/b\\s+r>0}}
\big[L_M(s+r)+\log\sin(br)\big].
\]
It is strictly concave, continuous, tends to minus infinity at both ends of its domain, and has exactly two zeros \(s_-<s_+\). For each integer \(j\), let
\[
s_j=(\phi-\pi/2+2\pi j)/b.
\]
A positive cosine lobe \((s_j,s_j+\pi/b)\cap(0,\infty)\) has exactly two simple roots \(t>0\) of \(E_{\alpha,\alpha-M}(-t^\alpha)\) if \(s_-<s_j<s_+\); one double root if \(s_j=s_-\) or \(s_+\); and none otherwise. No roots are omitted in the gaps. Therefore the exact total multiplicity of negative-real zeros of \(E_{\alpha,\alpha-M}(w)\) is
\[
N_M(\alpha)=2\,\#\{j\in\mathbb Z:s_-\le s_j\le s_+\}.
\]
The distinct count is smaller by one for each threshold attained by a lattice point. For \(M=2\) the first lobe is always active (strictly), so the formula simplifies to \(2(1+\lfloor (s_+-s_0)b/(2\pi)\rfloor)\).

For sufficiently small \(\alpha-1>0\), Theorem A's small negative zero and \(W_0\) are the only negative-real zeros; the only positive-real zero is the small positive one when \(M\) is even. All these real zeros are simple.

**Theorem C (near-two negative-real multiplicity and terminal phase).** Write \(\eta=2-\alpha\downarrow0\), \(\ell=\log(1/\eta)\), \(P=\alpha+M+1\), and
\[
D=\frac{2\pi}{\alpha\sin(\pi\eta)\Gamma(P)}.
\]
Let \(T>P/a\) solve \(aT-P\log T=\log D\). For all sufficiently small \(\eta>0\) the large solution exists uniquely, and
\[
s_+=T-\frac{\pi}{2b}+\frac{a-P/T}{2b^2}+o_M(a).
\]
In particular
\[
\eta N_M(\alpha)=\frac4{\pi^2}\left[
(M+4)\ell+(M+3)\log\ell
+(M+3)\log\frac{4(M+4)}{\pi}-\log\Gamma(M+3)
\right]+o_M(1).
\]
This covers multiplicities even exactly at a tangent terminal lobe. It does not assert monotonicity of the count as a function of \(\alpha\) away from the endpoint.

## Proof of A: coefficient perturbation, cancellation, and disk completeness

The reciprocal gamma entire function has derivative \((-1)^m m!\) at \(-m\), \(m\ge0\). At \(\delta=0\) the first \(M\) coefficients vanish and the remaining coefficients are \(1/(k-M)!\). Hence \(F_{0,M}(w)=w^M e^w\). On every compact set, Taylor expansion in \(\delta\) is valid uniformly by the reciprocal gamma derivative bounds below. With
\[
P_M(w)=\sum_{k=0}^{M-1}(k+1)(-1)^{M-1-k}(M-1-k)!w^k,
\]
the first variation \(G_M=\partial_\delta F_{\delta,M}|_{\delta=0}\) is
\[
G_M(w)=P_M(w)+w^M-w^M e^w\big[(w+M+1)(\operatorname{Ein}(w)-\gamma)+1\big],
\qquad
\operatorname{Ein}(w)=\int_0^1(1-e^{-wt})\,dt/t.
\tag{1}
\]
Indeed \(G_M=P_M-w^M(w\partial_w+M+1)(\sum_{j\ge0}(H_j-\gamma)w^j/j!)\). The harmonic exponential generating function is \(e^w\operatorname{Ein}(w)\), obtained by integrating the difference \(e^w-e^{tw}\) against \(dt/(1-t)\). Also \(w\operatorname{Ein}'(w)=1-e^{-w}\). These identities give (1).

For small zeros, uniformly for bounded \(x\), \(\delta^{-1}F_{\delta,M}(\epsilon x)\to x^M+(-1)^{M-1}(M-1)!\). The limiting polynomial has \(M\) distinct nonzero roots \(a_j\); disjoint-circle Rouché gives exactly one simple root near each, and a fixed larger circle gives exactly \(M\). For \(M\ge2\) the next coefficient of the scaled expansion is \(\epsilon(x^{M+1}+P_M'(0)x)\), with \(P_M'(0)=-2P_M(0)/(M-1)\). Substituting \(x=a_j+\epsilon c\) gives \(c=-(M+1)a_j^2/[M(M-1)]\). The Taylor error is \(O(\epsilon^2)\) in the scaled equation, since \(\delta=\epsilon^M\). Thus the displayed location and ordering follow from
\[
|w_j|=\epsilon |a_j|\left(1-\frac{M+1}{M(M-1)}\epsilon\,\Re a_j+O_M(\epsilon^2)\right).
\]
All real limiting roots give real simple branches by conjugation and uniqueness.

For the escape scale it is essential to control cancellation, not merely bound absolute values of the original power series. For \(r=|w|\ge1\), \(0\le\delta\le\delta_0\), Taylor's formula gives
\[
F_{\delta,M}(w)=w^Me^w+\delta G_M(w)+\tfrac12\delta^2 G_{2,M}(w)
+O_M(\delta^3(1+r)^{M+8}e^r),
\tag{2}
\]
where \(G_{2,M}\) is the second derivative at zero and
\[
|G_M(w)|+|G_{2,M}(w)|\le C_M(1+r)^{M+6} e^{\max(\Re w,0)}.
\tag{3}
\]
Here are explicit justifications. For \(k=M+j\), \(j\ge1\), the gamma argument \(x=j+1+(k+1)\delta\ge j+1\ge2\), so \(\Gamma(x)\ge j!\). On that half-line \(|\psi(x)|\le x\), \(\psi',\psi''\) bounded by absolute convergent reciprocal-power sums. Differentiating \(1/\Gamma\) three times and multiplying by \((k+1)^3\) gives a bound \(C_M(k+1)^6/j!\) for real \(0\le\delta\le\delta_0\); finitely many initial terms are bounded on compact real parameter intervals. Summing yields the remainder of (2). For (3), the second derivative tail is the exponential generating function of
\[
(j+M+1)^2[(H_j-\gamma)^2-\zeta(2)+H_j^{(2)}]/j!
\]
times \(w^M\). Use \(H_j=\int_0^1(1-t^j)/(1-t)\,dt\), \(H_j^{(2)}=\int_0^1(1-t^j)(-\log t)/(1-t)\,dt\) and the product double integral for \(H_j^2\). The operator \((w\partial_w+M+1)^2\) produces an exponential times a polynomial of degree at most two in \(tw\) or \(tsw\). Single differences and double differences cancel denominators \(1-t,1-s\) by integrating one or two real derivatives over the corresponding intervals. Each differentiated expression is bounded by \(C_M(1+r)^4e^{\max(\Re w,0)}\); the \(-\log t\) factor is integrable. This proves (3), including all finite initial terms. These arguments justify the required termwise expansions.

In the left sector \(z=-w\), \(\Re z\ge r/2\), the exact relation \(\operatorname{Ein}(-z)-\gamma=\log z-\operatorname{Ei}(z)\) uses the branch in \(\Re z>0\). Uniformly in that sector,
\[
e^{-z}\operatorname{Ei}(z)=\sum_{n=0}^J n!/z^{n+1}+O_J(r^{-J-2})
\tag{4}
\]
for every fixed \(J\). For completeness use \(\operatorname{Ei}(z)=\gamma+\log z+\int_0^1(e^{zt}-1)\,dt/t\): split at \(t=1/2\); the lower part times \(e^{-z}\) is exponentially small by the mean value bound. In the upper part expand \(1/t=1/(1-s)\) with \(s=1-t\) to order \(J\); the remainder has bound \(2s^{J+1}\) and integrates against \(e^{-\Re z\,s}\). Extending each polynomial integral to infinity incurs exponentially small errors. This proves (4).

Multiply (4) by \(M+1-z\). Its constant is \(-1\), and its coefficient at \(z^{-j}\) is \((M+1-j)(j-1)!\). In (1) the constant and all the nonnegative powers through \(z^0\) cancel with \(w^M\) and \(P_M(-z)\). The \(z^{-1}\) coefficient vanishes at \(j=M+1\), and the next two terms are \(-(M+1)!z^{-2}\) and \(-2(M+2)!z^{-3}\) after extracting \((-1)^M\). Precisely,
\[
G_M(w)=\frac{(-1)^{M+1}K}{w^2}\left(1+\frac{2p}{-w}+O_M(r^{-2})\right).
\tag{5}
\]
The logarithm term is exponentially small. This is the cancellation determining the exact escape scale.

On \(|w|=R+O(1)\) in the left sector, (2)–(3) give errors beyond the first variation \(o_M(\delta/R^q)\) for any fixed \(q\), because \(e^R=R^p/(K\delta)\). In the other sector \(\Re w>-r/2\), the perturbation divided by \(w^Me^w\) tends uniformly to zero: the \(\delta\) and \(\delta^2\) terms have relative bound \(O(\delta\,\mathrm{poly}(R)e^{r/2})\), and the last remainder has bound \(O(\delta^3\,\mathrm{poly}(R)e^{3r/2})\).

For bounded complex \(v\), put \(w=-R+v\). From (2) and (5),
\[
\frac{w^2F_{\delta,M}(w)}{(-1)^MK\delta}
=(1-v/R)^p e^v-1-\frac{2p}{R-v}+O_M(R^{-2})
=e^v-1-\frac{pve^v+2p}{R}+O_M(R^{-2}).
\]
The error is uniform on every fixed bounded \(v\)-disk. Around each \(2\pi i n\) Rouché gives one simple zero and expanding gives \(v=2\pi i n+p(2\pi i n+2)/R+O(R^{-2})\). Conjugation gives the reality of \(W_0\) and the pair relations. Expansion of the modulus gives the stated formula.

To prove that no additional roots intervene in the fixed-rank list, use Rouché on the circle \(r=R-4p/R\) against \(w^Me^w\). In the left sector (5) gives relative first-variation bound
\[
(1+2p/r+O_M(r^{-2}))(R/r)^pe^{r-R}
=1-2p/R+O_M(R^{-2})<1.
\]
The higher Taylor errors are smaller than the strict margin; the other sector was already bounded. Exactly \(M\) zeros lie inside. If a further zero has \(|w|\le R+C/R\), it must now be in the left sector and \(|w|=R+O(1/R)\); (2),(5) at a zero imply the magnitude equation
\[
p\log(|w|/R)+\Re w+R=O_M(1/R).
\]
Thus \(\Re w=-R+O(1/R)\), \(\Im w=O_C(1)\); its \(v\) is bounded. Uniform convergence to \(e^v-1\) excludes all points outside small neighborhoods of finitely many \(2\pi i n\), and the already established Rouché uniqueness in those neighborhoods excludes any extra zero. Choosing \(C=-2p+\pi^2(N^2+(N+1)^2)\) separates the consecutive modulus expansions by a strictly positive \(1/R\) margin. The disk statement follows. Inverting \(R-p\log R=\ell-\log K\) yields its elementary expansion.

## Proof of B: global strictly concave lobe envelope

Use the pole/cut identity proved in [principal_inflection.md](../results/principal_inflection.md), a classical representation also used in prior work:
\[
u(t)=t^{\alpha-1}E_{\alpha,\alpha}(-t^\alpha)
=-A e^{-at}\cos(bt+\theta)-B_0(t).
\]
It follows from the Laplace transform \(1/(s^\alpha+1)\), its conjugate poles \(e^{\pm i\theta}\) with residues \(-e^{\pm i\theta}/\alpha\), and its branch-cut density \(-\rho_\alpha\). For \(t>0\) differentiating under the Laplace integral is valid to every finite order. Termwise differentiation of the entire series gives
\[
(-1)^M u^{(M)}(t)=A e^{-at}\cos(bt-\phi)-B_M(t),\qquad
u^{(M)}(t)=t^{\alpha-M-1}E_{\alpha,\alpha-M}(-t^\alpha).
\tag{6}
\]
Because the measure defining \(B_M(t)\) has positive density on \((0,\infty)\), \((\log B_M)''\) is the strictly positive variance of \(r\) under its exponential tilt. Hence \(L_M\) is strictly concave. For \(M\ge1\), \(B_M(t)\to\infty\) as \(t\downarrow0\) by monotone convergence and \(r^M\rho_\alpha(r)\asymp r^{M-\alpha}\) at infinity, whose integral diverges. At infinity \(B_M(t)\ge c_{\alpha,M}t^{-\alpha-M-1}\), by restricting the integral to \(r\le1/t\). Thus \(L_M(t)\to-\infty\) at both ends.

On the positive cosine lobe starting at \(s\) the sign of (6) is the sign of \(\exp(L_M(s+r))\sin(br)-1\). The logarithm has strictly negative second derivative in \(r\) and tends to minus infinity at both endpoints of its allowed interval, including truncation at \(t=0\). Its maximum is uniquely attained in the interior. For two distinct \(s\) values, interpolate their maximizers; their interpolated \(r\)'s remain feasible. At least one of the variables \(r,s+r\) differs strictly, so strict concavity of the sum in these variables proves strict concavity of \(Q_M\) in \(s\). Its finiteness and concavity imply continuity on the open domain. As \(s\downarrow-\pi/b\), every admissible \(t=s+r\) tends to zero; as \(s\to\infty\), every admissible \(t\to\infty\). Since \(\log\sin(br)\le0\), this proves the endpoint limits.

There exists a sampled positive lobe with strictly positive maximum. The function \(u\) is positive near zero and negative for all sufficiently large \(t\); thus by the mean value theorem \(-u'\) is positive somewhere. For every integer \(M\ge1\), (6) is negative at all sufficiently large \(t\). If \((-1)^M u^{(M)}\) is positive somewhere, its negative derivative is positive somewhere later, by the mean value theorem. Induction proves the assertion for all \(M\). Therefore \(Q_M\) has exactly two zeros, is positive precisely between them, and negative outside. Strict concavity on each lobe gives two simple roots for a positive maximum, one double root at zero maximum (second derivative strictly negative), and none otherwise. The change \(w=-t^\alpha\) is regular for \(t>0\) and preserves multiplicity. For \(M=2\), at the first positive zero \(T_0'\) of \(u\), the boundary-curvature identity in [principal_inflection.md](../results/principal_inflection.md) gives \(u''(T_0')>0\). Also \(T_0'<(3\pi/2-\theta)/b\); the phase \(bT_0'+3\theta\) is below \(7\pi/2\) and above \(3\theta>3\pi/2\). The positive lobe containing it is exactly \(j=0\); no previous lobe intersects \(t>0\). This proves the simplified count.

As \(\delta\downarrow0\), the two negative zeros from A have \(t=O_M(\log(1/\delta))\), hence lie in the initial positive lobe (which starts before \(0\) for small \(\delta\)). There cannot be further roots there. Every later positive lobe has \(t\ge(\pi/2+\phi)/b\ge 1/(2\delta)\), using \(b\le\pi\delta\). For small \(\delta\), \(a\ge1/2\), and restricting \(B_M\) to \(0<r<1/t\) gives \(B_M\ge c_M\delta\, t^{-M-3}\) for \(t\ge1\) (use \(-\sin\pi\alpha=\sin\pi\delta\ge2\delta\) and denominator at most 4). Thus \(A e^{-at}< B_M(t)\) uniformly for \(t\ge1/(2\delta)\), excluding all later lobes. On the positive \(w\)-axis the first \(M\) coefficients are \(O_M(\delta)\), the coefficient at \(M\) is bounded below by a positive constant, and all later coefficients are positive. On \([C\epsilon,1]\) the \(M\)-th term dominates all potentially negative terms for sufficiently large fixed \(C\); on \([1,\infty)\) use the bound \(O_M(\delta)w^{M-1}\) for their absolute sum. All positive real zeros thus lie in the small disk, where A determines their exact number.

## Proof of C: late-lobe threshold near order two

Uniformly for \(\alpha\) near 2 and \(t\to\infty\), scaling \(r=y/t\) in the defining integral gives
\[
B_M(t)=\frac{\sin(\pi\eta)}{\pi}\Gamma(P)t^{-P}(1+O_M(t^{-\alpha})).
\tag{7}
\]
Indeed \(\cos(\pi\alpha)\ge0\) near 2, the denominator is at least one, and \(1-1/(1+x)\le x\) for \(x\ge0\) bounds the difference by the gamma moments at powers \(\alpha,2\alpha\). The same estimate for \(B_{M+1},B_{M+2}\) proves
\[
L_M(t)=L_0(t)+O_M(t^{-\alpha}),\quad
L_M'(t)=-a+P/t+O_M(t^{-\alpha-1}),\quad L_M''(t)=O_M(t^{-2}),
\qquad L_0(t)=-at+P\log t+\log D.
\]
The equation \(L_0(T)=0\) has a unique large solution above \(P/a\), since \(L_0(P/a)\to+\infty\) and \(L_0\) decreases thereafter. Write \(y=aT\). As \(a\sim\pi\eta/4\) and \(P=M+3-\eta\),
\[
y-P\log y=(M+4)\ell-\log\Gamma(M+3)-(M+3)\log(\pi/4)+o_M(1).
\]
Inverting gives \(y=(M+4)\ell+(M+3)\log\ell+(M+3)\log[4(M+4)/\pi]-\log\Gamma(M+3)+o_M(1)\).

For \(s+\pi/(2b)=C=T+O(1)\), the maximizing \(r\) in \(Q_M(s)\) satisfies \(b\cot(br)+L_M'(s+r)=0\), so \(r=\pi/(2b)+O_M(a)\). Taylor expansion at \(C\), using \(\log\cos(bh)=-b^2 h^2/2+O(h^4)\) and \(L_M''=O(t^{-2})\), gives
\[
Q_M(s)=L_M(C)+\frac{L_M'(C)^2}{2b^2}+O_M(a^4+a^2/T^2).
\]
For example, the derivative equation yields \(h=L_M'(C)/b^2+O(a^3+a/T^2)\); substituting proves the error bound. At \(C=T\pm1\), the maxima have opposite strict signs, since \(L_0'(T)\sim-a\), and \(T^{-\alpha}=o(a^2)\) (here \(T\asymp\ell/a\), \(a\asymp\eta\), and \(\eta^{-\eta}\to1\)). Thus this is the upper threshold. First \(Q=0\) implies \(C-T=O(a)\), then Taylor at \(T\) gives
\[
0=L_0'(T)(C-T)+L_0'(T)^2/(2b^2)+o_M(a^2).
\]
This is the asserted terminal correction.

The first active sampled lobe has bounded start as \(\alpha\uparrow2\): choose any fixed full positive lobe away from zero at the limiting phase \((M+1)\pi/2\); its midpoint changes continuously and \(B_M(t)\to0\) there by dominated convergence at \(t>0\). Since the lattice step is \(2\pi/b\), counting all lattice starts between the two thresholds gives \(N_M=b\,s_+/\pi+O_M(1)\), with multiplicity two at either kind of active lobe. Finally \(b=1+O(\eta^2)\), \(a=\pi\eta/4+O(\eta^2)\), and \(\eta\ell\to0\), so multiplying the count by \(\eta\) yields the full displayed expansion.

## Evidence and limits

The disk isolation and real-axis counts are analytic, not inferred from samples. [M=2 diagnostic](../sims/ml_escape81.py) and [general shift diagnostic](../sims/ml_shift_escape81.py) check first-variation identities, exact finite algebraic cancellations, and high-precision roots at several near-one scales. Local tests passed. These use mpmath 1.3.0 and are explicitly not interval root certificates. Push-only replay of both scripts: [commit d07fc4fa](https://github.com/FlareZ123/sniper/commit/d07fc4faac9b09e8ea6a8b5b1a0f80490c37a7f2), matched [run 49469322748](https://github.com/FlareZ123/sniper/actions/runs/49469322748), queued at 05:15 UTC. No end-to-end Lean claim. Remaining questions include uniform-in-rank near-one escape, monotonicity/uniqueness of births as \(\alpha\) varies, and external priority for the new companion. 
