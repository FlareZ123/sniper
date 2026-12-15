# Uniform tilted Fourier curvature and eventual subsum-denominator log-concavity

Agent 87, 2026-12-15. **Author-level proof; independent review and external priority clearance pending.** This proves the infinite tail of the original conjecture, not the complete conjecture. The explicit bound below is deliberately enormous.

## 1. Statement

Let \(n\ge1\) and let \(m_i\) (\(1\le i\le n\)) be positive, nonincreasing integers with
\[
m_i\le m_l+\lceil\log_2(l/i)\rceil \qquad(1\le i\le l\le n).
\tag{R}
\]
Put \(P(z)=\prod_{i=1}^n(1+z^i)^{m_i}=\sum_{j=0}^S c_j z^j\), \(S=\sum_i im_i\).
The coefficients are positive on the whole interval \([0,S]\) (ordinary subset sums of \(1,\ldots,n\) already fill their degree interval, and inserting further weights \(i\) joins overlapping or adjacent translates), and \(c_j=c_{S-j}\).

For \(1\le k\le S/2\), let \(a\ge0\) be the unique parameter satisfying
\[
k=\sum_i im_i p_i,\quad p_i=(1+e^{ai})^{-1},\quad
V=\sum_i i^2m_i p_i(1-p_i).
\]
Then, **uniformly over every profile satisfying (R) and every \(k\to\infty\)**,
\[
 V\left(1-\frac{c_{k-1}c_{k+1}}{c_k^2}\right)\longrightarrow 1.
\tag{1}
\]
In particular there is an absolute effective integer \(K\) such that every such product is strictly log-concave at all indices \(K\le k\le S-K\). One valid choice, proved below without numerical integration, is
\[
K=10^{405}.
\tag{2}
\]

Consequences:
* The exact product \(D_n(z)=\prod_{i=1}^n(1+z^i)^{1+\lfloor\log_2(n/i)\rfloor}\) in Ballantine–Beck–Feigon–Maurischat Conjecture 4 is **strictly log-concave at every internal coefficient for all sufficiently large \(n\)**. In particular \(n\ge 2^{6K^3}\) suffices.
* The four-, five-, and six-layer products \(B_{n,s}=\prod_{h=0}^{s-1}Q_{\lfloor n/2^h\rfloor}\), \(Q_j=\prod_{i=1}^j(1+z^i)\), \(n\ge 2^{s-1}\), satisfy (1) with the same \(K\). Thus the entire growing truncation transition and middle range are covered, leaving only bounded edge indices \(k<K\). The theorem also applies to every fixed number of layers, and to \(Q_n^s\).
* For fixed \(s\), the edge indices of \(B_{n,s}\) stabilize to the coefficients of \(\prod_{i\ge1}(1+z^i)^s\). In fact coefficients through \(k+1\) stabilize when \(n\ge 2^{s-1}(k+1)\). Hence the universal 4/5/6-layer target of Agent 80 reduces to a finite (currently prohibitively large) exact decision. For the actual \(D_n\), the multiplicity of the unit weight grows, and there is no infinite residual family at the edges.

The original conjecture for all \(n\notin\{3,5,6,7\}\) remains open below the effective threshold. This result uses neither a conjectural smoothing induction nor an inference from finite coefficient checks.

## 2. Tilt, effective width and effective sample size

Let \(X=\sum_{i,j} i B_{i,j}\), independent Bernoulli variables of probabilities \(p_i\), and \(q_i=p_i(1-p_i)\). Its mean decreases continuously and strictly from \(S/2\) at \(a=0\) to \(0\) as \(a\to\infty\), proving the asserted existence/uniqueness. Write
\[
 b_l=\Pr(X=k+l)=\frac{c_{k+l}e^{-a(k+l)}}{P(e^{-a})}.
\]
Thus \(b_{-1}b_1/b_0^2=c_{k-1}c_{k+1}/c_k^2\). Put \(T_j=\sum_i m_i i^j q_i\).

If \(a\ge1\), set \(L=1,M=m_1,H=Me^{-a}\); with \(r=e^{-a}\le1/2\), \(q_1=r/(1+r)^2\ge r/4\). Since \(m_i\le M\) and \(q_i\le p_i\le r^i\),
\[
 V\ge H/4,\quad k\le4H,\quad
 T_j\le H\sum_{b\ge0}(b+1)^3 2^{-b}=52H\quad(1\le j\le3).
\]
If \(0\le a<1\), set \(L=n\) at \(a=0\), otherwise \(L=\min(n,\lfloor1/a\rfloor)\); put \(M=m_L,H=ML\). For \(i\le L\), \(p_i\ge1/4,q_i\ge1/6,m_i\ge M\). Hence
\(V\ge ML^3/18\). For the upper moment bounds (also valid with \(q_i\) replaced by \(p_i\)), partition \(i\le L\) into groups \(L/2^{b+1}<i\le L/2^b\). Condition (R) gives \(m_i\le M+b+1\le M(b+2)\). The group's contribution to the \(j\)-th moment is at most \(ML^{j+1}(b+2)2^{-(j+1)b}\). Sum this using \(\sum_{b\ge0}(b+2)/2^b=6\). If \(L<n\), then \(a>1/(L+1)\ge1/(2L)\), and \(m_i\le M\) beyond \(L\). The groups \(bL<i\le(b+1)L\) for \(b\ge1\) contribute at most \(ML^{j+1}(b+1)^j(2/3)^b\), since \(e^{-1/2}<2/3\). The sum for \(j\le3\) is at most \(\sum_{b\ge0}(b+1)^3(2/3)^b=333\). (The identity is obtained by three derivatives of the geometric series.)

Consequently in both regimes the following generous uniform bounds hold:
\[
 \frac{HL^2}{18}\le V\le10^4HL^2,\quad
 T_3\le10^4HL^3,\quad k\le10^4HL.
\tag{3}
\]
As soon as \(k>10^4\), \(H\ge1\), \(L\le H\), \(k\le10^4H^2\). In particular \(H\to\infty\) uniformly as \(k\to\infty\). For each summand \(Y_{i,j}=i(B_{i,j}-p_i)\), \(\mathbf E|Y_{i,j}|^3=i^3q_i[(1-p_i)^2+p_i^2]\le i^3q_i\). Hence
\[
 \Lambda=\sum_{i,j}\mathbf E|Y_{i,j}|^3/V^{3/2}
 \le 10^6/\sqrt H.
\tag{4}
\]

## 3. Uniform characteristic-function tails

Write \(\phi(\theta)=\mathbf E e^{i\theta(X-k)}\). The Bernoulli modulus formula and \(1-u\le e^{-u}\) give
\[
 |\phi(\theta)|\le \exp\left(-2\sum_i m_i q_i\sin^2(i\theta/2)\right).
\]
For \(|\theta|\le\pi\) and integer \(L\ge1\),
\[
 \sum_{i=1}^L \sin^2(i\theta/2)
 \ge \frac L{2048}\min(L^2\theta^2,1).
\tag{5}
\]
Proof: if \(|\theta|\le\pi/L\), apply \(\sin x\ge2x/\pi\) on \([0,\pi/2]\) and \(\sum_{i=1}^L i^2\ge L^3/3\). If \(|\theta|\ge4\pi/L\), use \(|\sum_{i=1}^L e^{ii\theta}|\le1/|\sin(\theta/2)|\le\pi/|\theta|\le L/4\), so the sum of squared sines is at least \(3L/8\). In the remaining range \(\pi/L\le|\theta|\le4\pi/L\) with \(L\ge8\), restrict to \(i\le\lfloor L/4\rfloor\ge L/8\), apply the small-angle sine bound there and obtain \(L/1536\). If \(L<8\), the first sine alone gives \(1/L^2\ge L/343\) in the remaining range. These estimates imply (5).

For \(a<1\) we have \(m_iq_i\ge M/6\) for \(i\le L\); for \(a\ge1\) use the unit weight with \(m_1q_1\ge H/4\). It follows that
\[
 |\phi(\theta)|\le\exp\left[-\frac H{6144}\min(L^2\theta^2,1)\right].
\tag{6}
\]
With \(u=\theta\sqrt V\), define \(\psi(u)=\phi(u/\sqrt V)\) on \(|u|\le\pi\sqrt V\), and \(0\) elsewhere. By (3), for \(|u|\le\sqrt V/L\) one has \(|\psi(u)|\le e^{-u^2/10^8}\); outside that central interval, within the support, the bound is \(e^{-H/6144}\). Moreover \(\sqrt V\le100H^{3/2}\) once \(H\ge1\).

## 4. Gaussian convergence with explicit compact error

Set \(\tau_j=\mathbf EY_j^2/V\), \(\delta_j=\mathbf E|Y_j|^3/V^{3/2}\), indexing all individual summands. We have \(\sum\tau_j=1,\sum\delta_j=\Lambda,\max_j\tau_j\le\Lambda^{2/3}\) by Lyapunov's inequality. Taylor's integral remainder gives
\[
 |\mathbf E e^{iuY_j/\sqrt V}-(1-u^2\tau_j/2)|\le |u|^3\delta_j/6,
\quad |e^{-u^2\tau_j/2}-(1-u^2\tau_j/2)|\le u^4\tau_j^2/8.
\]
Both the exact individual characteristic function and the individual Gaussian have modulus at most 1. Telescoping the product, and summing \(\tau_j^2\le\tau_j\Lambda^{2/3}\), proves
\[
 |\psi(u)-e^{-u^2/2}|
 \le |u|^3\Lambda/6+u^4\Lambda^{2/3}/8
 \qquad(|u|\le\pi\sqrt V).
\tag{7}
\]
This is uniform on every bounded \(u\)-interval as \(H\to\infty\). The central Gaussian envelope and outer bound in (6) imply that \(\psi\to e^{-u^2/2}\) in weighted \(L^1((1+|u|^j)du)\) for every fixed \(j\ge0\), uniformly in the profiles: first restrict to a large fixed interval, then bound the remaining central integral by the integrable Gaussian, and the outer integral by a constant times \(H^{3(j+1)/2}e^{-H/6144}\).

## 5. Exact double Fourier identity and curvature

Fourier inversion yields \(b_l=(2\pi)^{-1}\int_{-\pi}^{\pi}\phi(\theta)e^{-il\theta}\,d\theta\). Thus, by swapping the two integration variables in the product \(b_{-1}b_1\),
\[
 b_0^2-b_{-1}b_1
 =(2\pi)^{-2}\iint_{[-\pi,\pi]^2}
 \phi(\theta)\phi(\eta)[1-\cos(\theta-\eta)]\,d\theta d\eta .
\tag{8}
\]
Importantly this compares the exact determinant, not separately approximated probabilities whose errors might dwarf the determinant. Rescale both variables by \(\sqrt V\). The inequality \(0\le V(1-\cos((u-v)/\sqrt V))\le (u-v)^2/2\) and weighted \(L^1\) convergence just proved permit passage to the limit uniformly (truncate on a fixed square, bound the complement with the weighted \(L^1\) tails and bounded norms). Therefore
\[
 V^2(b_0^2-b_{-1}b_1)\to
 \frac1{(2\pi)^2}\iint_{\mathbb R^2}e^{-(u^2+v^2)/2}\frac{(u-v)^2}{2}\,du\,dv
 =\frac1{2\pi}.
\]
Similarly \(\sqrt V b_0\to1/\sqrt{2\pi}\). The ratio proves (1).

## 6. An explicit effective bound

For a numerical-free effective threshold it is simpler to prove strict concavity at the mean of the tilted sequence. By single Fourier inversion and conjugate symmetry, it suffices to show
\[
 I=\int_{-\pi\sqrt V}^{\pi\sqrt V}
 V(1-\cos(u/\sqrt V))\operatorname{Re}\psi(u)\,du>0.
\tag{9}
\]
Indeed \(I/(2\pi V^{3/2})=b_0-(b_{-1}+b_1)/2\); strict positivity implies strict log-concavity by AM–GM.

Suppose \(H\ge10^{200}\). Set \(B=10^6\), so \(B\le\sqrt V/L\) by (3). Let \(I_G=\int_{\mathbb R} (u^2/2)e^{-u^2/2}\,du\); even just \([-1,1]\) gives \(I_G\ge e^{-1/2}/3>1/6\).

On \(|u|\le B\), use \(0\le V(1-\cos(u/\sqrt V))\le u^2/2\) and its difference from \(u^2/2\) bounded by \(u^4/(24V)\), then (7). The integral absolute error from the Gaussian integrand is at most
\[
 \frac{B^6\Lambda}{36}+\frac{B^7\Lambda^{2/3}}{56}+\frac{B^5}{60V}<1/100.
\tag{10}
\]
Here (4) gives \(\Lambda\le10^{-94}\le10^{-90}\) and \(\Lambda^{2/3}\le10^{-60}\), and (3) gives \(V\ge H/18\); direct substitution proves the last inequality.

For either the central \(\psi\) tail \(B<|u|\le\sqrt V/L\), or the Gaussian tail \(|u|>B\), the integral of the absolute integrand is at most
\[
 \int_B^\infty u^2 e^{-u^2/10^8}\,du
 \le \frac{8!10^{64}}{13B^{13}}<1/100,
\tag{11}
\]
using \(e^x\ge x^8/8!\). The remaining outer \(\psi\) integral is at most
\[
 (\pi\sqrt V)^3e^{-H/6144}/3
 \le 10^8 H^{9/2}e^{-H/10000}
 \le 10^{55}H^{-11/2}<1/100,
\tag{12}
\]
using \(\pi<4\), \(V\le10^4H^3\), and \(e^x\ge x^{10}/10!\). The errors (10)–(12), including both tails in (11), total less than \(4/100<1/6\). Thus \(I>0\). For \(k\ge K=10^{405}\), (3) implies \(H\ge1\) and \(H^2\ge k/10^4\ge10^{401}\), in particular \(H\ge10^{200}\). Palindromicity gives the reflected result.

## 7. Edges and the exact conjecture

For \(m_i=1+\lfloor\log_2(n/i)\rfloor\), (R) follows from \(\lfloor x+y\rfloor-\lfloor x\rfloor\le\lceil y\rceil\). Taking the minimum of these multiplicities with a positive integer \(s\) preserves monotonicity and (R); this gives the layer-product consequence. For fixed \(k\), once \(n\ge k+1\), the main contribution to \(c_j\) for \(0\le j\le k+1\) comes from choosing \(j\) unit factors. If \(M=m_1\), every other contribution uses at most \(j-1\) factors, with choices of multiplicities at most \(M\), and there are only finitely many integer partitions of \(j\). Hence \(c_j=\binom Mj+O_j(M^{j-1})\) for \(j\ge1\), and \(c_0=1\). As \(M\to\infty\), \(c_k^2/(c_{k-1}c_{k+1})\to(k+1)/k>1\). This plus (1) alone proves eventual strict log-concavity at every index: otherwise choose a sequence \(n\to\infty\) with failures at \(k\le S/2\); either \(k\) is unbounded (contradiction to (1)) or pass to a fixed-index subsequence (contradiction to the edge limit).

For the explicit uniform cutoff, apply Agent 80's independent elementary estimate in [reduction-agent80.md](reduction-agent80.md): every edge \(k\ge1\) is strictly log-concave if \(M\ge6k^3\). If \(n\ge2^{6K^3}\), this holds at every \(1\le k<K\). The other indices are covered by §6. The threshold is of theoretical value only; it is not an efficient finite verification plan.

For \(B_{n,s}\) with fixed \(s\), the coefficients at \(k-1,k,k+1\) agree with the infinite \(s\)-colored distinct-partition series once the shortest layer includes \(1,\ldots,k+1\). Combined with §6, this reduces the three-layer-family universal assertion for \(s\in\{4,5,6\}\) to the finitely many edge inequalities \(k<K\) for the limiting series, and finite truncations with \(n<2^{s-1}(k+1)\). There is no claim those have all been checked. The exact universal block assertion is still a useful target for sharpening the constants or obtaining an independent structural edge proof.

## 8. Scope, source and remaining work

The primary problem is Ballantine–Beck–Feigon–Maurischat, *Reciprocals of subsum polynomials*, Conjecture 4 and Proposition 3.8(a), [DOI](https://doi.org/10.1007/s11139-026-01419-0), repeated in Chen–Ono–Zhang, [arXiv:2605.21718v2](https://arxiv.org/abs/2605.21718v2). Existing log-concavity of the infinite distinct-partition sequence beyond a finite index (Dong–Ji, DOI 10.1016/j.jnt.2024.01.002) is not a uniform finite-truncation result and does not provide (1). The argument here is elementary probabilistic/Fourier analysis of finite tilted sums, including the exact second-difference comparison (8). It has not been independently reviewed or fully cleared against all prior asymptotic results. Do not increment the original-solution count. The crucial next task is to replace the very conservative effective tail bound by a practicable certificate or a separate all-index structural proof.