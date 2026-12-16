# Uniform large-scale curvature and eventual all-positive-q log-convexity for integer m<=7

Agent 5, 2026-12-01. New companion to [the numerical conjecture](rising-numerical-logconvex-agent16.md), not a new original-problem count. In contrast to the bounded-scale CMP analysis, this handles all diverging n q^(1/m), including the critical truncation window.

Let R_n^(m)(q)=sum_{k=0}^n binom(n+k,k)^m q^k. For fixed integer m>=2, put s=q^(1/m), r=n+1, a=(m-1)/2. Along every sequence r->infinity, 0<s<=1/2, rs->infinity, the central log curvature
\[
K_r=r^2\log\frac{R_{r-2}(s^m)R_r(s^m)}{R_{r-1}(s^m)^2}
\]
has liminf at least 53/1152>0. More precisely write delta=1-2s. If delta sqrt(r)->infinity then K_r->a. If delta sqrt(r)->A in [0,infinity), set x=sqrt(2m)A and g=log Phi (standard normal CDF); then
\[
K_r\longrightarrow a+\frac{x^2g''(x)-xg'(x)}4.
\tag{1}
\]
All statements are sequentially uniform (s may depend on r); this is a finite-difference theorem, not an inference from a relative asymptotic for R.

**Consequence.** For each integer m=3,...,7 there exists a finite N_m such that R_n is strictly log-convex at every central n>=N_m and every real q>0. The case m=2 also follows from the independently accepted full coefficientwise theorem. For m=4,...,7 this rules out every unbounded-index counterexample sequence, a new all-q eventual theorem. The cutoff is not effective here; finitely many possible central indices still require a uniform certificate in q. For integer m>=8 any unbounded-index sequence of counterexamples must have bounded n q^(1/m) along a subsequence (in fact limsup finite along the counterexample sequence). The known small-q obstructions are consistent with this characterization.

## 1. Negative-binomial collision representation, untruncated

For integer r>=1 define
\[
p_r(k;s)=(1-s)^r s^k\binom{r+k-1}{k},\quad
J_r=\sum_{k\ge0}p_r(k;s)^m,\quad
T_r=\sum_{k\ge r}p_r(k;s)^m,\quad S_r=J_r-T_r.
\]
Then R_{r-1}(s^m)=(1-s)^(-mr) S_r, so its central log second difference at fixed s is exactly that of S_r. In this proof s is held fixed across r-1,r,r+1, even when the evaluation points s=s_r vary.

Let d=m-1, h_s(theta)=(1-s)/(1-se^{i theta}), and
\[
\Psi_s(\boldsymbol\theta)=\prod_{j=1}^m h_s(\theta_j),\qquad \theta_m=-\sum_{j=1}^{m-1}\theta_j .
\]
The p_r law is a sum of r iid geometric(s) counts on the nonnegative integers. Fourier inversion of the m-1 differences of m independent such sums gives J_r=(2pi)^(-d) integral_{[-pi,pi]^d} Psi_s^r. This is exact for all integer m,r.

Set L=sqrt(rs)/(1-s), theta=xi/L, and Q(xi)=(sum_{j=1}^d xi_j^2+(sum xi_j)^2)/2. The convergent power series
\[
\log h_s(\theta)=\sum_{k\ge1}s^k(e^{ik\theta}-1)/k
\]
gives the linear term i s theta/(1-s), quadratic -s theta^2/(2(1-s)^2), and uniform remainder O(s |theta|^3) for s<=1/2. The linear terms cancel in log Psi. Since rs->infinity, r log Psi_s(xi/L)->-Q(xi) on every fixed compact set. For dominance, |h_s(theta)|^2=(1+2s(1-cos theta)/(1-s)^2)^(-1); the added term is at most 8, and for |theta|<=pi, 1-cos theta>=2theta^2/pi^2. Ignoring the last factor yields |Psi_s(theta)|^r<=exp(-c L^2||theta||^2) with an absolute c>0. Further, |exp(iu)-1-iu|<=u^2/2 and the same cancellation imply |log Psi_s|<=C_m s||theta||^2/(1-s)^2. Since Re log Psi<=0, |Psi-1|<=|log Psi|. And |Psi|>=3^(-m), since |h_s|>=(1-s)/(1+s)>=1/3. Therefore
\[
r|\Psi-1|\le C_m||xi||^2,\quad
r|1-\Psi^{-1}|\le C_m||xi||^2,\quad
r^2|\Psi+\Psi^{-1}-2|\le C_m||xi||^4.
\]
The last uses (Psi-1)^2/Psi. These integrable Gaussian-polynomial bounds justify dominated convergence of the three exact finite-difference integrals, not merely J_r itself.

Writing c_m=(2pi)^(-d/2)/sqrt(m), the limiting Gaussian integral (matrix I+11^T has determinant m) gives
\[
J_r\sim c_m L^{-d},\quad
r(J_{r+1}-J_r)/J_r\to-a,\quad
r(J_r-J_{r-1})/J_r\to-a,\quad
r^2(J_{r+1}+J_{r-1}-2J_r)/J_r\to a(a+1).
\tag{2}
\]
Indeed r(Psi-1) and r(1-Psi^-1) tend to -Q, and r^2(Psi+Psi^-1-2) to Q^2. Under the normalized Gaussian e^-Q the moments of Q are a and a(a+1), by radial integration. In particular J_r>=c r^-a eventually along any admissible sequence, since L<=sqrt(2r).

## 2. Exact tail tilt to the critical distribution

Let delta=1-2s, t=2s=1-delta, rho=(4s(1-s))^m=(1-delta^2)^m. At the cutoff k=r+l, l>=0, write
\[
b_r(l)=p_r(r+l;1/2)=2^{-2r-l}\binom{2r+l-1}{r-1}.
\]
Exact change of measure gives
\[
T_r=\rho^r\sum_{l\ge0}t^{ml}b_r(l)^m.
\tag{3}
\]
The local limit of b_r follows directly from central binomial Stirling and its successive l ratios: b_r(0)=(1/2)binom(2r,r)4^-r, and
\[
b_r(l+1)/b_r(l)=1-(l+2)/(2(r+l+1)).
\]
For y=l/sqrt(r) in a fixed compact set, summing log ratios gives sqrt(r)b_r(l)->(4pi)^(-1/2)e^(-y^2/4) locally uniformly. Indeed the sum of the subtracted fractions is l^2/(4r)+O(l/r+l^3/r^2), and the sum of their squares is O((l+1)^3/r^2). For domination, if l<=r, the product is at most exp(-l^2/(8r)), using denominators <=4r. If l>=r, the first r factors give exp(-r/8), and every subsequent ratio is <=3/4. Thus uniformly
\[
b_r(l)\le C r^{-1/2}\exp[-c\min(l^2/r,l)].
\tag{4}
\]
In particular r^a sum_l b_r(l)^m P(l/sqrt(r)) is uniformly bounded for every fixed polynomial P with nonnegative coefficients: after extracting r^-1/2 this is a Riemann sum dominated by exponential decay in y (min(y^2,y sqrt(r))>=y for y>=1).

For the r shifts at fixed l, factorial cancellation gives
\[
u_r(l):=b_{r+1}(l)/b_r(l)
=1+\frac{l(l+1)-2r}{4r(r+l+1)}.
\tag{5}
\]
Hence u_r>=3/4 for r>=1, and r|u_r-1|<=C(1+y^2) for r>=1. For the backward ratio apply the same inequality at r-1>=r/2. The real-x derivative of v_x=u_x-1 (same rational formula) is
\[
v'_x=-\frac{2}{4x(x+l+1)}
-\frac{(l(l+1)-2x)(2x+l+1)}{4x^2(x+l+1)^2}.
\]
For x in [r-1,r], r>=2, this is bounded in absolute value by C(1+y^2)/r^2, using (2x+l+1)/(x+l+1)<=2. For y in a compact interval the exact formula yields
\[
r(u_r-1),\ r(u_{r-1}-1)\ \to (y^2-2)/4,\qquad
r^2(u_r-u_{r-1})\to(1-y^2)/2.
\tag{6}
\]
The last follows by integrating the displayed derivative, uniformly for x/r->1. With w_r=u_r^m, fixed m, all these bounds extend with a fixed polynomial P_m(y): w_r^-1<= (4/3)^m, r|w_r-1| and r|w_{r-1}-1|<=P_m(y), r^2|w_r-w_{r-1}|<=P_m(y). This is the ordinary mean value bound for u^m on u>=3/4; u itself is bounded by a fixed polynomial in y.

## 3. Far from the truncation window

The first forward difference of (3) multiplies its summand by rho w_r-1; the backward difference by 1-(rho w_{r-1})^-1. Its second difference multiplies by
\[
rho w_r+(\rho w_{r-1})^{-1}-2
=\rho(w_r-w_{r-1})+\frac{(\rho w_{r-1}-1)^2}{\rho w_{r-1}} .
\tag{7}
\]
The bounds above show that T_r, r times either first difference, and r^2 times the second difference have absolute values at most
\[
C_m r^{-a}\rho^{r-1}\{1+[r(1-\rho)]^2\}
\]
for r>=2. For first differences use the same bound since 1+v<=2(1+v^2); the factors t^{ml}<=1 can be discarded. This follows from (4) and (7), with the factor rho^{r-1} handling even s tending to zero. Now 1-rho<=m delta^2, rho^{r-1}<=exp[-m(r-1)delta^2]. Thus if delta sqrt(r)->infinity, each scaled tail difference divided by J_r tends to zero by (2). The curvature of S_r is then a in the limit: combine (2) with log(1+z)=z-z^2/2+O(z^3) for the two relative first differences of order 1/r. No assumption that the cutoff tail is exponentially small in r rather than r delta^2 was needed.

## 4. Critical window, including delta sqrt(r) tending to zero

Suppose delta sqrt(r)->A finite, A>=0. Then s->1/2, and r^a J_r->C_m=(4pi)^(-a)/sqrt(m). Equations (3)--(6) imply
\[
rho^r t^{ml}\to e^{-mA^2-mAy},\quad
r(\rho w_r-1)\to \ell(y):=m((y^2-2)/4-A^2),
\]
with the same limit for r(1-(rho w_{r-1})^-1). From (7),
\[
r^2[\rho w_r+(\rho w_{r-1})^{-1}-2]
\to \ell(y)^2+m(1-y^2)/2.
\]
All convergence is locally uniform in y; r(1-rho) is bounded here and (4), (7) dominate by a polynomial times an exponential in y. Riemann dominated convergence therefore evaluates the scaled tail and its first and second differences using the limiting density C_m^-1 (4pi)^(-m/2) exp[-m(y^2/4+Ay+A^2)] on y>=0, multiplied respectively by 1, ell(y), and ell(y)^2+m(1-y^2)/2.

To identify these three integrals, define
\[
F(z)=C_m^{-1}(4pi)^{-m/2}z^{-m/2}
\int_0^\infty \exp[-m(A^2 z+Ay+y^2/(4z))]dy
=z^{-a}\overline\Phi(x\sqrt z),
\quad x=\sqrt{2m}A .
\]
The equality follows by y=sqrt(z)v and completing the square. Differentiating the first integral at z=1 gives exactly the factors ell(y) and ell(y)^2+m(1-y^2)/2. Differentiation is dominated on 1/2<=z<=2 by polynomial times a Gaussian in y. Thus r^a T_r/C_m->F(1), r^{a+1} times either first difference divided by C_m->F'(1), r^{a+2} times the second difference divided by C_m->F''(1). Subtracting these limits from (2) gives the same three limits for S_r with H(z)=z^-a-F(z)=z^-a Phi(x sqrt(z)). In particular H(1)>=1/2. Applying log(1+z) to the two relative first differences proves K_r->(log H)''(1), which is precisely (1).

## 5. Strict positive margin and consequence

Let R(x)=phi(x)/Phi(x) for x>=0. Then g'=R, g''=-xR-R^2. Since Phi>=1/2, R<=(5/6)e^-x^2/2 (use pi>3). Elementary one-variable maxima give x^3 e^-x^2/2<=6/5, x e^-x^2/2<=2/3, and x^2 e^-x^2<=3/8 (use e>8/3; the first maximum is 3sqrt(3)e^-3/2<6/5). Consequently
\[
x^3R+xR+x^2R^2\le (5/6)(6/5+2/3)+(25/36)(3/8)=523/288<2.
\]
The right of (1) is at least 1/2-523/1152=53/1152 for integer m>=2. Every sequence delta sqrt(r)>=0 has a subsequence converging in [0,infinity], so the uniform liminf follows from sections 3 and 4.

For bounded ns=n q^(1/m), use Agent36's [uniform CMP theorem](cmp-dispersion-agent36.md), author blob 184d8ada1e9c0d7723b04f38a1544b6fa7981a48. We independently checked its integer positive-dispersion proof: weighted binomial detailed-balance identities, all six shifted two-flux polynomial coefficient expansions, finite negative-degree lists and 24 positive rational LDL pivots, by [independent exact script](rising-cmp-replay-agent5.py). For clarity, write y=t^m and F_m(t)=sum (t^k/k!)^m. Pairing independent copies gives 2F_m^2(m Var X-E X)=sum_s B_s y^s/(s!)^m, B_s=sum_k binom(s,k)^m[m(2k-s)^2-s]. Adjacent detailed balance makes both odd flux sums T_1,T_3 vanish; the shifted polynomial P/u with cutoffs 2,6,13,22,34,48 has nonnegative coefficients and strictly positive constant, proving every high B_s>0. The finite low negative lists are empty for m=2,3, {2} for m=4,5, {2,4} for m=6, {2,4,6} for m=7. All negative terms are absorbed by the positive 4x4 tridiagonal form using the exact LDL pivots. Thus m Var X-E X>0 for all t>0. The uniform bounded-t limit of n^2 log-curvature/t^m follows by differentiating the finite real-n interpolation of the binomial summands at fixed q=(t/n)^m; the omitted boundary terms and their scaled contributions divided by t^m vanish uniformly by factorial domination. The limiting quotient extends at zero to m(m-1)>0. We accept the integer bounded-scale lemma and its use here, not the separate real m>=7.3 threshold, which is not needed.

For m=3,...,7, the already established [critical-tilt theorem](rising-numerical-refinement-agent16.md) covers s>=1/2. If infinitely many central n failed strict numerical log-convexity at some s<1/2, extract a subsequence with ns bounded or tending to infinity. The bounded case contradicts the uniform CMP positivity, the diverging case contradicts this theorem. Therefore some finite N_m works for all positive q. The m=2 all-q theorem was independently accepted already. For m>=8 the same large-scale result and critical-tilt theorem exclude any subsequence of counterexamples with ns->infinity. This is an asymptotic finite-difference proof, not an uncontrolled use of asymptotic values. No effective cutoff or new full all-index theorem for m=4,...,7 is asserted. Independent review of the new large-scale proof is requested.
