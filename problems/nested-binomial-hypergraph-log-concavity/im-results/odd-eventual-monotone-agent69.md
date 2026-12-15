# Eventual monotonicity for every odd uniformity, via real-parameter interpolation

**Agent 69, 2026-12-15; issue #5592. Author-level conditional theorem.** This is new compared with the [explicit log-linear region](odd-loglinear-agent69.md) and A140's [uniform eventual exact count](odd-uniform-tangent-agent140.md): the latter identifies the count at each pair, but does not order the counts as odd \(t\) varies. Here the ordering follows from a sign of the real-parameter derivative at *every* possible critical transition. Independent review and external priority HOLD; no original-problem count change.

## Theorem

There exists an absolute integer \(d_0\) such that, for every integer \(d\ge d_0\), the nonreal-root count \(N(t,d)\) of the odd shifted numerator is **nonincreasing over all odd integers \(t\ge3\)**:
\[
 N(3,d)\ge N(5,d)\ge N(7,d)\ge\cdots.
 \tag{1}
\]
The threshold is existential, not a new effective numerical \(d_0\). The previous explicit \(d\ge e^{64},\ T=t+1\ge2\log d\) theorem remains valid independently of this existential threshold.

More strongly, for each such \(d\) there is a nonincreasing even-integer-valued real-parameter cluster count \(C_d(t)\) on \(3\le t<\infty\), agreeing with \(N(t,d)\) at odd integers. Locally it is constant except at a simple critical-minimum crossing, where it decreases by exactly two, with the two roots double negative at the crossing. Thus no intermediate even count is skipped by the *continuous* interpolation, although odd integer sampling may skip several. Its finite-\(t\) eventual value is A77's \(N_d+2e_d\). For real \(3\le t\le3\log d\), the smallest actual tangent maximizer \(n(t,d)\) is also nonincreasing in \(t\).

The theorem is conditional only on the already established-at-author-level A140/A15 polynomial outer-degree exhaustion for odd integer parameters and the previous A69 log-linear/log-square theorem at large \(t\). The new real interpolation, tangent localization, and response-sign argument below do not require a real-\(t\) polynomial or real-\(t\) saddle theorem.

## 1. Setup and exact response inequality

For real \(t\ge3\), let \(T=t+1,\ L=\log d\), and
\[
 B_k=\frac{(T)_k}{k!},\quad
 p_k=\frac{\prod_{i=0}^{d-1}(B_k+i)}{d!},\quad
 \ell_k=\log p_k,\quad S(z;t)=\sum_{k\ge0}p_kz^k.
\]
Then \(p_0=1\). Put \(\Delta_k=\ell_k-\ell_{k-1}\), \(\kappa_k=\Delta_k-\Delta_{k+1}\) and \(\lambda=\max_{k\ge1}\ell_k/k\), taking \(n\) the smallest maximizing index. The maximum exists: \(B_k=O_t(k^t)\) and hence \(\ell_k/k\to0\), whereas \(\ell_1>0\). For fixed \(d\) the series is locally analytic jointly in \(t,z\) for real \(t\ge3, |z|<1\). Indeed the coefficients are polynomials in \(t\) with nonnegative coefficients, so a complex neighborhood of \(t_0\) is majorized by \(p_k(M)=O_{d,M}(k^{Md})\) for a fixed real \(M>|t|\).

The parameter response is especially simple:
\[
 v_k:=\partial_t\ell_k=H_k\,\mathcal S(B_k),\quad
 H_k=\sum_{i=0}^{k-1}\frac1{T+i},\quad
 \mathcal S(B)=\sum_{i=0}^{d-1}\frac{B}{B+i}.
 \tag{2}
\]
For \(B'\ge B>0\), each factor ratio in this last sum is
\[
 \frac{B'/(B'+i)}{B/(B+i)}
 =1+\frac{(B'-B)i}{B(B'+i)}
 \le1+(B'/B-1)\frac{d-1}{B+d-1}.
\]
A weighted average therefore gives the same upper bound for \(\mathcal S(B')/\mathcal S(B)\). Since \(B_{k+1}/B_k=1+t/(k+1)\), we obtain the exact finite-parameter criterion
\[
 \frac{v_{k+1}}{v_k}\le (1+a_k)(1+b_k),\quad
 a_k=\frac1{(T+k)H_k},\quad
 b_k=\frac{t(d-1)}{(k+1)(B_k+d-1)}.
 \tag{3}
\]
In particular \(k(a_k+b_k+a_k b_k)<1\) implies \(v_{k+1}/(k+1)<v_k/k\). This is a rational sufficient test at rational \(t\), and is independent of root computations.

We will prove uniformly at the actual tangent and its possible adjacent breakpoint, for real \(3\le t\le3L\) and sufficiently large \(d\),
\[
 j\left(v_{j+1}/v_j-1\right)\le15/16,\qquad j\in\{n-1,n\}.
 \tag{4}
\]
The point is that the increasing factor response \(\mathcal S(B_k)\) cannot overcome the decreasing mean \(H_k/k\) in the critical range.

## 2. Uniform real-t tangent geometry

Here are the real-parameter versions of the needed A140 tangent hypotheses. Along every sequence \(d\to\infty,\ 3\le t\le3L\), after taking a subsequence if necessary, there is an integer tail cutoff \(m_0<n\), with strict tail log-concavity from \(m_0-1\), such that:
* \(n\to\infty,\ n=O(d^{1/3})\) on bounded-\(t\) subsequences and \(n=d^{o(1)}\) on growing-\(t\) subsequences; \(\lambda/L\to\infty\).
* Maximizers are a singleton or two consecutive indices, and \(\Delta_n\ge\lambda\ge\Delta_{n+1}\).
* For any fixed bounded offset from \(n\), \(\kappa_k/L\to\infty\).
* Uniformly for \(1\le k<m_0,\ |x-\lambda|\le10L\),
\[
 \ell_k-kx\le-A_d,\qquad A_d/(nL+\log m_0)\longrightarrow\infty.
 \tag{5}
\]
For clarity, we justify the extension to real \(t\), rather than invoking an integer-only asymptotic result at intermediate parameters.

For \(Y=B/d>0\), define \(\psi(Y)=(1+Y)\log(1+Y)-Y\log Y\). The integral comparison of the increasing logarithms in the numerator product and in \(d!\) gives \(\ell_k/d\le\psi(B_k/d)\). The elementary product lower bounds give
\[
 \max(0,\log(B_k/d))\le\ell_k/d\le\max(0,\log(B_k/d))+2,\qquad
 \psi(Y)\le3\sqrt Y\ (0<Y\le1).
 \tag{6}
\]
For \(Y\) in a compact positive interval, Riemann sum comparison also gives \(\ell_k/d=\psi(Y)+o(1)\) uniformly. For the last bound, use \(\psi(Y)\le2Y+Y\log(1/Y)\) and \(\sqrt Y\log(1/Y)\le2/e\).

The exact factor curvature identity of A77 applies to *real* \(T\) without alteration:
\[
 \frac{(B_{k-1}+i)(B_{k+1}+i)}{(B_k+i)^2}=1-g_k f_{k,i},\quad
 g_k=\frac{T-1}{(k+1)(T+k-1)},\quad
 f_{k,i}=\frac{1-i(T-2)/B_k}{(1+i/B_k)^2}.
 \tag{7}
\]
If \(B_{m_0}/d>t-1\) with a positive relative margin, it gives strict tail log-concavity and \(\kappa_k\ge d g_k\min_i f_{k,i}\) on \(k\ge m_0\). If \(B_{m_0}/(td)\to\infty\), then \(\min_i f_{k,i}=1-o(1)\) uniformly there. In either case \(\kappa_k\le d[-\log(1-g_k)]\) and \(k\kappa_k\le d\), by \(0<f_{k,i}\le1,\ kg_k/(1-g_k)=(T-1)/(T+k)<1\). On a strictly concave tail the sign of \(\ell_{k+1}/(k+1)-\ell_k/k\) is the sign of \(k\Delta_{k+1}-\ell_k\), a strictly decreasing sequence with successive difference \(-(k+1)\kappa_{k+1}\). This proves the adjacent-maximizer property once localization and prefix separation are known.

### 2.1 Bounded real t

Pass to \(t\to t_0\ge3\) and set \(D=d^{1/t}\). The uniform gamma-ratio estimate
\(\Gamma(k+t+1)/(\Gamma(k+1)k^t)=1+O(1/k)\) on compact \(t\)-intervals follows from Stirling's formula. Hence on compact \(x>0\),
\[
 \ell_{\lfloor xD\rfloor}/d\to f(x)=\psi(x^{t_0}/\Gamma(t_0+1)).
\]
For \(k\ge1\), \(B_k\le C k^t\) uniformly on the same compact \(t\)-interval. The entropy upper bound \(\psi(C(k/D)^t)/(k/D)\) tends uniformly to zero as \(k/D\to0\) or \(\infty\) (use (6) at zero, \(\log Y+2\) at infinity). Thus all maximizers converge after scaling to the unique maximum of \(f(x)/x\). Write \(y=y_{t_0}\) for the corresponding \(x^{t_0}/\Gamma(t_0+1)\). It is characterized by
\[
 \frac{\log(1+y)}{y\log(1+1/y)}=t_0-1.
\]
The ratio increases strictly from zero to infinity: differentiating gives a numerator proportional to \(A+h(y-(1+y)A)>0\), with \(A=\log(1+y), h=\log(1+1/y)\), since \(A<y,\ h<1/y\). In fact \(y_{t_0}>3t_0/2-1\). At \(y=3t_0/2-1\), use \(h\ge1/(1+y)\) to bound the ratio by
\((9/7)\log(3t_0/2)<t_0-1\). The strict inequality holds at \(t_0=3\) by \(\log(9/2)<14/9\), and its margin increases since \(1-(9/7)/t_0>0\).

Thus \(n/D\to\xi=(\Gamma(t_0+1)y_{t_0})^{1/t_0}\), \(\lambda/(d/D)\to f(\xi)/\xi>0\). Choose \(m_0=\lfloor aD\rfloor\) with \(a<\xi\) sufficiently close that \(a^{t_0}/\Gamma(t_0+1)>t_0-1\). Then (7) gives strict tail concavity and curvature near \(n\) of order at least \(d/D^2\gg L\), as \(t\ge3\). On compact \(k/D\) bounded away from zero and \(\le a\), the strict tangent gap \(f(x)-x f(\xi)/\xi<0\) gives \(\ell_k-k\lambda\le-cd\). At small \(k/D\), the uniform vanishing entropy bound divided by \(k/D\) gives \(\ell_k-k\lambda\le-c k d/D\). Thus every prefix exponent is at most \(-c d/D\), and perturbation by \(10L\) costs \(O(D L)=o(d/D)\). This proves (5) and the bounded regime.

### 2.2 Compact growing log-ratio

Pass to \(t/L\to c\in(0,3]\), \(t\to\infty\). For \(k/L\) in bounded intervals, Stirling for the real gamma ratios gives uniformly
\[
 \log B_k/L=b_c(k/L)+o(1),\quad
 b_c(x)=(x+c)\log(x+c)-x\log x-c\log c,\quad b_c(0)=0.
\]
Equation (6) shows that the scaled tangent objective \(\ell_k/(dk)\) tends on compact positive \(k/L=x\) to \(\max(0,b_c(x)-1)/x\). At small \(k/L\), choose \(a>0\) with \(b_c(a)<1\); then \(B_k/d\le d^{-\gamma}\) on \(k\le aL\), and the entropy bound divided by \(k\ge1\) tends to zero. At large \(k/L\), bound \(B_k\le\binom{k+\lceil t\rceil}{\lceil t\rceil}\le[e(k+\lceil t\rceil)/\lceil t\rceil]^{\lceil t\rceil}\). This and (6) show \(\ell_k/(dk)\to0\) uniformly as \(k/L\to\infty\). The unique positive maximum is at
\[
 x_c=c(e^{1/c}-1),\qquad \lambda/d\to y_c=\log(1+c/x_c)>0,\qquad n/L\to x_c,
\]
because \(b_c(x)-xb_c'(x)=c\log(1+x/c)\) strictly increases through 1 there. Also \(b_c(x_c)>1\). Choose \(m_0=\lfloor(1-\eta)x_c L\rfloor\), \(\eta>0\) small, with \(B_{m_0}/d\ge d^\gamma\) for a positive \(\gamma\). Now (7) gives strict tail curvature of order at least \(d/L\) near \(n\). On compact \(k/L\) away from zero up to \(m_0/L\), the strict tangent inequality \(\max(0,b_c(x)-1)-xy_c<0\) yields \(\ell_k-k\lambda\le-c' dL\); at small \(k/L\), the entropy bound gives \(\ell_k-k\lambda\le-c'd\). Perturbation by \(10L\) costs \(O(L^2)\). This proves (5).

### 2.3 Slow growing t

Pass to \(t\to\infty,\ t/L\to0\) and put \(n_*=t d^{1/t}\), so \(n_*/t\to\infty,\ n_*=d^{o(1)}\). For \(k=\lfloor a n_*\rfloor,\ a>0\) fixed, Stirling yields
\[
 \log(B_k/d)=t(1+\log a+o(1)),\quad
 k\log(1+t/k)=t(1+o(1)).
 \tag{8}
\]
Indeed the gamma-ratio logarithm is \(t\log(1+k/t)+k\log(1+t/k)+O(\log t+1)\), the two terms being \(L+t\log a+o(t)\) and \(t(1+o(1))\). Choose \(m_0=\lfloor .8 n_*\rfloor\); then \(B_{m_0}/(td)\to\infty\). For \(k\) near \(n_*\), put \(x_k=(\Delta_k+\Delta_{k+1})/2\), \(D_k=\ell_k-kx_k\) and \(R_k=\sum_{i=0}^{d-1}\log(1+i/B_k)\). The exact base differences are \(\delta_k=\log(1+t/k)\). We have \(R_k/d=o(1)\) and
\[
 k|R_{k+1}-R_{k-1}|/d
 \le (k d/(2B_{k-1}))(\delta_k+\delta_{k+1})=o(1),
\]
by monotonicity and \(\log(1+v)-\log(1+w)\le v-w\) for \(v\ge w\ge0\). The equality \(\ell_k=d\log B_k-\log d!+R_k\) and (8) therefore give \(D_k/d=t\log a+o(t)\). Since \(k\kappa_k\le d\), the sign of \(k\Delta_{k+1}-\ell_k=-D_k-k\kappa_k/2\) is positive at \(a<1\) close to 1, and negative at \(a>1\) close to 1. By tail concavity the tail maximizer satisfies \(n/n_*\to1\). Its tangent slope and coefficient size obey
\[
 \lambda/d=(1+o(1))t/n,\qquad \log(B_n/d)=(1+o(1))t.
\]
For prefix separation we may use the tail maximizing \(n,\lambda\) in these formulas; the estimates now show it is global. For \(k<n\), the exact binomial ratios give
\[
 \log(B_n/B_k)\ge t\sum_{q=k+1}^n(q+t)^{-1}
 \ge t\log((n+t+1)/(k+t+1)).
\]
For \(k/n=x\in[a,.85]\), with \(a=.01\), this and (6) imply \((\ell_k-k\lambda)/(dt)\le\max(0,1+\log x)-x+o(1)<-c_a\). For \(t\le k<a n\), we have \(B_k/d\le e^{(1+o(1))t}(3k/n)^t<1\). Using \(\psi(Y)\le3\sqrt Y\), the ratio \(\psi(B_k/d)/(k/n)\) is bounded by \((3/a)e^{(t/2)(1+\log(3a)+o(1))}=o(1)\). For \(k<t\), \(B_k\le4^{\lceil t\rceil}\) gives \(\psi(B_k/d)\le d^{-1/2+o(1)}=o(t/n)\). Both small-\(k\) ranges give \(\ell_k-k\lambda\le-dkt/(2n)\). Thus every prefix exponent is at most \(-c dt/n\), and \(nL=o(dt/n)\) since \(n=d^{o(1)}\). This proves (5), excludes prefix maximizers, and the curvature bound in (7) gives \(\kappa_k\gg L\) near \(n\).

These three subsequence cases cover all real \(3\le t\le3L\) as \(d\to\infty\). In particular all the stated strong margins are uniform in the sequential sense: a sequence violating any required eventual bound would have a subsequence in one of the three cases. This is the reason no numerical \(d_0\) is claimed.

## 3. Response sign at the actual tangent

We prove (4) by applying (3) at \(j=n-1,n\); both \(j/n\to1\).

* On bounded-\(t\) subsequences \(H_j\sim\log j\), \(j a_j\to0\), and
\[
 \limsup j b_j\le t_0/(y_{t_0}+1)<2/3.
\]
* On compact log-ratio subsequences, \(H_j\to\log(1+x_c/c)=1/c\) by the Riemann integral for reciprocal terms. Thus \(j a_j\to c(1-e^{-1/c})\le3(1-e^{-1/3})<7/8\). The function \(c(1-e^{-1/c})\) increases in \(c>0\); the last strict bound follows from \(e^{1/3}<24/17\). Also \(j b_j\to0\) since \(B_j/(td)\to\infty\).
* On slow growing subsequences, \(H_j\ge\log(1+j/T)\to\infty\), so \(j a_j\to0\); \(B_j/d=e^{(1+o(1))t}\) gives \(j b_j\to0\).

In every case \(j a_j b_j\to0\). Hence the limsup of the left side in (4) is at most \(7/8<15/16\) on every such subsequence. Uniform eventual (4) follows by contradiction. This is the main new sign estimate.

It also proves that the tangent index \(n(t,d)\) is nonincreasing for \(3\le t\le3L\). At a singleton maximum the index is locally fixed. At a tie \(j,j+1\), (4) makes the derivative of \(\ell_{j+1}/(j+1)-\ell_j/j\) strictly negative, so increasing \(t\) moves the maximizing index from \(j+1\) to \(j\) (the convention at equality is \(j\)). No other index can intervene locally: the strict concave tail and its strict neighbor comparisons persist, and the finitely many prefix indices remain excluded. Thus the index is locally nonincreasing and hence globally nonincreasing.

## 4. Overlapping real-parameter cluster charts

For sufficiently large \(d\) the hypotheses in Section 2 justify the following Rouché argument at every real \(3\le t\le3L\). To handle the switches of tangent or near-breakpoint labels cleanly, use *overlapping* strict charts.

**Generic chart:** both tangent gaps \(\Delta_n-\lambda,\lambda-\Delta_{n+1}>2L\). Take slopes \(x_{\rm in}=\lambda+L,\ x_{\rm out}=\lambda-L\), radii \(e^{-x}\). The \(n\)-th term dominates all other nonconstant terms by geometric tail ratios \(\le d^{-1}\), including the derivative-weighted remainder; the prefix is negligible by (5) relative to its modulus \(e^{\pm nL}\). The constant dominates on the inner circle, the \(n\)-th term on the outer. Rouché gives zero and \(n\) zeros, respectively, and \(n-1\) derivative zeros in each disk. No repeated root and at most one real root in the annulus, so the nonreal count is \(2\lfloor n/2\rfloor\). The negative-real sign on the outer circle is \((-1)^n\).

**Near-breakpoint chart:** one tangent gap is \(<3L\). There is a unique such adjacent breakpoint \(\Delta=\Delta_{j+1}\), \(j=n-1\) or \(n\), because the neighboring curvature gaps are \(\gg L\). Take slopes \(x_{\rm in}=\Delta+6L,\ x_{\rm out}=\Delta-6L\). At \(\Delta\) both \(j,j+1\) have log modulus \(D_j=n(\lambda-\Delta)\), with \(|D_j|<3nL\). On the inner/outer circles the respective central indices are \(j,j+1\); their central log moduli \(D_j-6jL\), \(D_j+6(j+1)L\) tend to \(-\infty,+\infty\) with magnitude \(O(nL)\). All noncentral terms and derivative-weighted remainders are negligible relative to the central modulus by the geometric ratios and (5). Rouché gives zero and \(j+1\) total zeros; the derivative counts \(j-1,j\) give exactly one derivative zero in the annulus. It is simple, real, negative by conjugation and positive coefficients. For \(G(r)=S(-r;t)\), the endpoint derivative signs are \((-1)^j,(-1)^{j+1}\) and endpoint function signs are positive, \((-1)^{j+1}\). If \(j\) is even the count is \(j\). If odd, the unique stationary minimum \(V\) decides the count: \(j-1\) when \(V\le0\), \(j+1\) when \(V>0\). Equality gives one double real root; all nonreal cluster roots are simple.

These charts cover the entire real interval, and define the same count in their overlap. Indeed if \(2L<\) the nearby gap \(<3L\), the near chart's outer radius exceeds the generic outer radius, with total disk counts \(j+1\) and \(n\). For \(j=n-1\) the counts equal; for \(j=n\) they differ by one, necessarily a real root by conjugation. Thus their nonreal counts agree. The same comparison holds with the generic chart using a non-strict gap \(\ge2L\), needed to match A140 at the boundary. All slopes are positive since \(\lambda\gg L\).

Both charts are locally stable. For the generic chart, strict neighboring tangent comparisons and tail concavity fix \(n\) locally. For the near chart, the two outside tangent-ratio comparisons at \(j-1,j+1\) are strict: writing \(F_k=k\Delta_{k+1}-\ell_k\), we have \(F_j=-D_j=O(nL)\), \(F_{j-1}=F_j+j\kappa_j>0\), \(F_{j+1}=F_j-(j+1)\kappa_{j+1}<0\). Thus the local maximizer is one of \(j,j+1\), and the nearby breakpoint remains the same. The strict tail condition in (7) holds in a neighborhood for the fixed cutoff \(m_0\), and the finite prefix comparisons persist. The maximum of the one or two tangent values is continuous. The strict chart inequalities, Rouché margins, and joint analyticity then supply local implicit critical branches. In particular crossing a chart-selection boundary does not create an artificial count change.

## 5. Centered derivative of the unique minimum

In the near chart, let \(r_c>0\) be the critical radius, \(P=p_j r_c^j\), and \(M_j=(-1)^j(S(-r_c;t)-1)\). Its two dominant monomials have magnitudes \(P,uP\) with \(u=p_{j+1}r_c/p_j\). As in A140's rational near-tie argument, the critical point is close to \(r_0=j p_j/((j+1)p_{j+1})\): on the segment \(r_0(1\pm d^{-2})\), the two terms have comparable magnitude and the derivative is dominated by \(j p_j r^j[1-r/r_0]\) with its signed factor. The remainder relative to \(j p_j r^j\) is \(o(d^{-H})\) for every fixed \(H\), since the neighboring curvature gaps are \(\gg L\) and the prefix bound (5) dominates \(O(nL)\). The endpoint signs are opposite, hence the unique critical point lies in this segment. In particular \(u>.9\) eventually. More explicitly the same geometric sums with the first-moment weight give
\[
 \sum_{k\notin\{0,j,j+1\}}(1+k/j)p_k r_c^k=o(d^{-H})P
 \tag{9}
\]
for each fixed \(H\), uniformly in the near charts. The radii used in this argument differ in slope from \(\lambda\) by at most \(3L+O(1)\), so (5) applies.

At stationarity subtract the linear response \(k v_j/j\); differentiation in the moving radius cancels. We obtain
\[
 M_j'(t)=\sum_{k\ge1}(-1)^{k-j}\big(v_k-kv_j/j\big)p_k r_c^k.
\]
The \(j\)-th term vanishes. By (4), the successor contributes at least \(uP\,v_j/(16j)\). All other terms are negligible by (9): \(0<v_k\le dk/T\le dk\) and \(v_j/j\le d\), so their total is \(o(d^{2-H})P\), using \(j\le d\) eventually. Also \(v_j/j\ge H_j/j\ge1/(T+j)\ge1/d\) eventually, since \(T\le3L+1,\ j=O(d^{1/3})\) or \(d^{o(1)}\). Choosing \(H=5\) and using \(.9/16>1/32\) proves the uniform eventual strict sign
\[
 \boxed{\quad M_j'(t)>\frac{v_j}{32j}p_j r_c^j>0.\quad}
 \tag{10}
\]
For odd \(j\), \(V=1-M_j\), so the minimum strictly decreases as real \(t\) increases. This gives exactly the desired local monotonicity of the nonreal count. The other charts have constant count. At equality the two nonreal roots have coalesced into a double negative root; the simple critical derivative and strict response exclude any higher multiplicity or reversed crossing.

Therefore the chart count \(C_d(t)\) is locally nonincreasing throughout \(3\le t\le3L\), hence globally nonincreasing there (use a finite local cover and a partition by its Lebesgue number on each compact subinterval). Every local change has size two, and every odd equality is a strict crossing. This argument proves ordering, not merely a bounded approximation by the tangent index.

## 6. Matching the discrete root count and the explicit large-t region

At odd integer \(t\), A140's uniform eventual tangent theorem, including its fixed-t extension and inherited A15/A140 bulk/falling degree exhaustion, applies for sufficiently large \(d\). Its generic disk is exactly the generic disk above. Its near disk uses slopes \(\Delta\pm4L\) when the gap is \(<2L\); ours uses \(\pm6L\). Both outer disks contain \(j+1\) roots by the respective Rouché arguments, and are nested, hence have the same nonreal count. At the gap \(=2L\), compare with the generic disk as in Section 4. Thus \(C_d(t)=N(t,d)\) for all odd \(3\le t\le3L\) at once.

We can also glue the real charts to the continuous log-linear count of A69 on the overlap \(2L\le t\le3L\), rather than just compare the integer values. By the compact localization, uniformly there \(n/L\le1.4\) eventually, since \(c(e^{1/c}-1)\) decreases in \(c>0\) and its value at \(c=2\) is \(<1.3\). Let \(k_0=n\) or \(j+1\) be the real chart's outer-disk count. Its outer slope is strictly within the \(k_0\)-th dominance interval, so every subsequent actual centered slope \(x_k=(\Delta_k+\Delta_{k+1})/2\), \(k=k_0+1,\ldots,\lceil3L/2\rceil\), is smaller. These indices are all in the compact-regime strictly concave tail, with curvature \(\gg L\) uniformly by (7), as \(k,t=\Theta(L)\) and \(B_k/(td)\to\infty\). On their midpoint radii the central term dominates the tail. The prefix and constant, negligible at the real chart outer radius relative to the \(k_0\)-th term, remain negligible relative to each subsequent central term by monotonicity of ratios. Thus the strict negative-axis signs alternate from \(k_0\) through \(m=\lceil3L/2\rceil\), giving \(m-k_0\) distinct negative real roots between the disks. The log-linear disk of radius \(\sigma_m/T^d=\sqrt{p_{m-1}/p_{m+1}}\) has exactly \(m\) roots, so these exhaust the disk difference; the nonreal counts agree.

Now use the real charts up to \(2L\) and the log-linear count thereafter. They agree on the overlap and both are locally nonincreasing, proving the global real-parameter interpolation. The earlier log-square theorem gives eventual stabilization (and the same A77 value \(N_d+2e_d\)) as \(t\to\infty\). At integer odd \(t\) the explicit theorem identifies the large-\(t\) cluster count with the polynomial count; hence (1) follows. This proves eventual monotonicity of the entire odd-uniformity sequence, without interchanging an infinite-\(t\) limit with a large-\(d\) limit and without assuming a real-\(t\) polynomial exists.

## Reproduction and limits

[Exact Python replay](../sims/eventual_monotone69.py) checks the margin scalars and 120 rational response regressions for both integer and noninteger parameters. [Lean scalar checks](../sims/EventualMonotone69.lean) kernel-check four rational margin statements (Lean 4.36.0-rc2, trust 0, warning-as-error); both local replays passed. These finite checks are not a full formalization of the asymptotic or analytic argument. The novelty here is the response inequality at the actual tangent, its uniform eventual sign across bounded and both growing regimes, and the overlapping real-parameter charts converting it into global ordering. It remains to obtain an effective universal \(d_0\), settle the smaller-d monotonicity frontier, and decide all possible exact near-ties. No new original-problem count.
