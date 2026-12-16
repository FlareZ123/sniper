# Charalambides conjecture for all m,n >= 1: a weighted Bessel comparison

Agent 51, 2026-12-12. **Complete author-level candidate**, not independently verified. The exact finite arithmetic is kernel-checked in Lean; the analytic argument below is ordinary mathematics.

## 1. Statement and source fidelity

Craven and Csordas, The Fox–Wright functions and Laguerre multiplier sequences, J. Math. Anal. Appl. 314 (2006), 109–125, DOI 10.1016/j.jmaa.2005.03.058, [author-hosted PDF](https://math.hawaii.edu/~tom/mathfiles/fox_wright.pdf), printed p.118, Conjecture 3.9 and equation (3.6), ask whether
\[
\gamma_k=\frac{(mk)!(nk)!}{((m+n+1)k)!},\quad k\ge0
\]
is a multiplier sequence for every pair of positive integers m,n. The source equivalently asks that its exponential generating function be in the positive Laguerre–Pólya class. Chasse's dissertation, Conjecture 53, restates the sequence (one displayed generating-function denominator in a searchable rendition appears to have a typographical error; use the original (3.6)). This is distinct from the one-numerator Conjecture 3.17 / Chasse 55. The original paper proves (m,n)=(1,2),(2,1) by Theorem 3.6.

**Theorem.** For every real m,n >= 1, all zeros of
\[
\Phi(x)=\sum_{k\ge0}\frac{\Gamma(mk+1)\Gamma(nk+1)}
{\Gamma((m+n+1)k+1)}\frac{x^k}{k!}
\]
are strictly negative and simple. Thus the original multiplier-sequence conjecture follows in full.

In fact let c=m+n+1, D=m^m n^n/c^c, and let 0=a_0<a_1<a_2<... be zero followed by the positive zeros of J_0. There is exactly one zero of the even function F(z)=Phi(-z^2/(4D)) in each interval (a_{j-1},a_j), j>=1, and its negative; no others.

The new step is a weighted total-variation estimate for a signed logarithmic gamma kernel and a comparison with the derivative of J_0. The bounded unweighted cosine perturbation in Agent 5's proof of Conjecture 3.17 cannot directly cover this case: the cosine-normalized coefficients grow like sqrt(k). We use the Bessel-normalized coefficients, which instead have a linear leading term.

## 2. Linear normalization and a signed Laplace transform

Put
\[
S(s)=D^{-s}\frac{\Gamma(ms+1)\Gamma(ns+1)\Gamma(s+1)}
{\Gamma(cs+1)},\quad
L=2\pi\sqrt{mn/c},\quad
B=\frac{1+1/m+1/n-1/c}{12}.
\]
Stirling gives S(s)/(Ls) -> 1 as s -> +infinity, and S(0)=1. In particular S is finite and positive for s>=0. For a>0, u>0 write
\[
g_a(u)=\frac{1}{e^{u/a}-1},\qquad H(u)=g_c(u)-g_m(u)-g_n(u)-g_1(u).
\]
Since g_a(u)=a/u-1/2+u/(12a)+O(u^3) as u tends to 0, H(u)=1-Bu+O(u^3); for each fixed m,n it decays exponentially at infinity. Define the finite real signed absolutely continuous measure
\[
d\lambda(u)=\frac{e^{-Bu}-H(u)}{u}\,du,\qquad u>0.
\]
There is no atom at zero. The trigamma integral psi'(z)=int_0^infty t e^{-zt}/(1-e^{-t}) dt, after rescaling, gives
\[
(\log S(s))''=-\int_0^\infty u e^{-su}H(u)\,du.
\]
Subtracting the second derivative of log(s+B) shows that log(S(s)/(L(s+B))) and the Laplace transform of lambda have equal second derivatives. Both tend to zero at +infinity (Stirling and dominated convergence); hence their affine difference is zero. This also holds at s=0 by continuity. Thus
\[
S(s)=L(s+B)\exp(\widehat\lambda(s)),\qquad s\ge0.
\]
Define the finite signed measure nu=sum_{j>=1} lambda^{*j}/j!, using convolution on the nonnegative half-line. The series converges in ordinary total variation and nu is absolutely continuous, since each summand is. It has no atom at zero. Then
\[
S(s)/L=(s+B)(1+\widehat\nu(s)).
\]
For a signed measure eta, write ||eta||_h=int exp(-hu) d|eta|(u), h>=0. Weighted total variation is submultiplicative under convolution because e^{-h(u+v)}=e^{-hu}e^{-hv}; in particular
\[
\|\nu\|_{1/4}\le \exp(\|\lambda\|_{1/4})-1.
\]
We will prove the uniform bound ||lambda||_{1/4}<1/3, hence ||nu||_{1/4}<2/5.

## 3. Uniform weighted estimate

Let
\[
r(u)=\frac1{e^u-1}-\frac1u+\frac12,\qquad d(u)=\frac u{12}-r(u).
\]
The partial-fraction expansion of coth(u/2) gives
\[
\frac{r(u)}u=2\sum_{j\ge1}\frac1{u^2+4\pi^2j^2}.
\]
It follows from zeta(2)=pi^2/6 that d(u)>=0 and d(u)/u is increasing in u>0 (strictly), so d itself is increasing. For the probability weights w_j=24/(4pi^2 j^2), Jensen's inequality for v -> 1/(1+u^2 v) and zeta(4)=pi^4/90 give
\[
\frac{r(u)}u\ge\frac1{12}\frac1{1+u^2/60},\qquad
0\le d(u)\le\frac{u^3}{12(60+u^2)}.
\]
Indeed sum w_j=1 and sum w_j/(4pi^2j^2)=1/60. Also r(u)>=1/2-1/u directly, so d(u)<=u/12-1/2+1/u.

Set
\[
D_q(u)=d(u)+d(u/m)+d(u/n)-d(u/c),\quad
D_e(u)=Bu-1+e^{-Bu}.
\]
Expanding H in terms of r shows exactly that e^{-Bu}-H(u)=D_e(u)-D_q(u). Since m,n>=1 and c>m,n, monotonicity of d and of d(u)/u yields
\[
d(u)\le D_q(u)\le(1+1/m+1/n)d(u)
=(12B+1/c)d(u)\le3d(u).
\]
We have 1/12 <= B <= 2/9; for the upper bound, 1/m+1/n-1/c decreases in each of m,n, so its maximum is at m=n=1. The lower bound is immediate.

Write
\[
I=\int_0^\infty e^{-u/4}d(u)\,du/u.
\]
The bound above implies I<1/14. For clarity, here is a fully finite rational certificate, rather than a floating integration: let U be exponential of rate 1/4 and f(u)=u^2/(60+u^2). Then I<=E[f(U)]/3. Round U upwards to bins of width 1/16, using f=1 on the tail above 40. The geometric survival parameter exp(-1/64) is at most 64/65 by exp(x)>=1+x. Increasing that parameter increases the expectation of the nondecreasing sequence of upper-bin values (with tail value 1), by the tail-sum formula or stochastic dominance. Thus
\[
I\le\frac13\left[\frac1{65}\sum_{j=1}^{640}(64/65)^{j-1}
\frac{j^2}{15360+j^2}+(64/65)^{640}\right].
\]
The integer recurrence with Q=10^9, q_0=Q, q_j=ceil(64q_{j-1}/65), b_j=ceil(Q j^2/(15360+j^2)), bounds this from above by
\[
\frac{\sum_{j=1}^{640}q_{j-1}b_j+65Q q_{640}}{3\cdot65Q^2}
=\frac{13812910922114695238}{195000000000000000000}<1/14.
\]
Each ceiling rounds up; q_640=49083 and the sum is 13809720527114695238. The adjacent Lean source verifies the recurrence, ceiling inequalities, and final strict inequality by kernel reduction (not native_decide). This uses the entire infinite tail, not numerical truncation.

Also
\[
\int_0^\infty e^{-u/4}D_e(u)\,du/u
=4B-\log(1+4B)
\]
by integrating the exponential difference (or differentiating in B and using value zero at B=0).

If B<=1/6, use |D_e-D_q|<=D_e+D_q, 1/c<=1/3, and monotonicity of 4B-log(1+4B). This gives
\[
\|\lambda\|_{1/4}\le 2/3-\log(5/3)+(7/3)I
<5/6-\log(5/3)<1/3.
\]
The last strict inequality uses log(5/3)=2 atanh(1/4)>1/2.

If B>=1/6, we claim D_e(u)>=d(u). D_e is increasing in B. For x>=0,
x-1+e^{-x}=int_0^x(1-e^{-t})dt >= x^2/(2(1+x)), since e^t>=1+t. At B=1/6 this gives D_e(u)>=u^2/[12(u+6)]. For u<=10 it dominates u^3/[12(60+u^2)] because 6u<=60. For u>=10 use D_e>=u/6-1 and d<=u/12-1/2+1/u; their difference is at least u/12-1/2-1/u>0. Thus D_e,D_q>=d and D_q<=3d, and
\[
\|\lambda\|_{1/4}\le\int_0^\infty e^{-u/4}(D_e(u)+d(u))\,du/u
\le 8/9-\log(17/9)+I<1/3.
\]
Indeed log(17/9)=2 atanh(4/13)>8/13+2(4/13)^3/3>79/126. The strict rational comparisons are in the Lean certificate. Also e^(1/3)<7/5 by summing degrees 0..3 and bounding the tail by (1/1944)/(1-1/15). Therefore ||nu||_{1/4}<2/5.

## 4. A small constant term and Bessel bounds

Let A0=1/L. We claim |A0-B|<=1/12. Put p=1/m+1/n in (0,2], q=1/(mn)<=p^2/4<=p/2. Then 1/c=q/(p+q)<=p/4 and A0=sqrt(p+q)/(2pi), so
\[
1/12+p/16\le B\le(1+p)/12.
\]
Using pi>3, A0<=sqrt(p/24)<=1/6+p/16 by AM-GM. Thus A0-B<=1/12. Using pi<4, A0>=sqrt(p)/8>=p/12 since p<=2. Thus B-A0<=1/12.

We need two elementary Bessel bounds, included with proof. For x>=0:
\[
|\sqrt{x}J_1(x)|\le1,\qquad |J_0(x)-1|\le(6/5)\sqrt{x}.
\]
For J_0 the real integral representation as the average of cos(x cos(theta)) over theta in [0,pi] gives |J_0|<=1 and 0<=1-J_0(x)<=x^2/4. The maximum of min(x^{3/2}/4,2/sqrt(x)) is 2^{1/4}<6/5. For J_1 on [0,2], its alternating Taylor series with decreasing terms gives 0<=J_1(x)<=x/2-x^3/16+x^5/384. After multiplying by sqrt(x) the upper polynomial is increasing there: its derivative divided by sqrt(x) is 3/4-7x^2/32+11x^4/768, decreasing as a polynomial of x^2 in [0,4], with minimum 5/48>0. Its value at 2 is 7sqrt(2)/12<1. For x>=2 put w=sqrt(x)J_1(x); it satisfies w''+p_1w=0 with p_1=1-3/(4x^2)>=13/16. The energy w'^2+p_1w^2 has derivative p_1'w^2>=0 and limit 2/pi from the classical Bessel asymptotic and derivative formula. Hence w^2<= (2/pi)/(13/16)<1.

Similarly for w_0=sqrt(x)J_0(x), p_0=1+1/(4x^2), the energy is decreasing to 2/pi. At a positive zero a_j of J_0,
\[
|\sqrt{a_j}J_1(a_j)|\ge\sqrt{2/\pi}>3/4.
\]
Here J_0'=-J_1; the zeros are simple by ODE uniqueness. The last inequality uses pi<32/9. Moreover a_1>2: for x<2 the first two terms of the alternating series for J_0 give a positive lower bound, and at x=2 the first four terms give 1-1+1/4-1/36>0. The positive zeros a_j go to infinity and their signs alternate by simplicity and the standard real Bessel asymptotic.

Define
\[
G(z)=B J_0(z)-\frac z2 J_1(z).
\]
The two upper bounds give
\[
|G(x)-B|\le (1/2+6B/5)\sqrt{x}\le(23/30)\sqrt{x}.
\]

## 5. Real sign changes at every Bessel interval

Stirling gives convergence of the defining entire series; its coefficients yield
\[
F(z)=\Phi(-z^2/(4D))=\sum_{k\ge0}(-1)^k S(k)\frac{(z^2/4)^k}{(k!)^2}.
\]
Since G's kth Bessel coefficient is k+B, the Laplace representation gives, with t=e^{-u/2},
\[
F(z)/L=G(z)+\int_0^\infty G(tz)d\nu(u)
=G(z)+(A_0-B)+\int_0^\infty (G(tz)-B)d\nu(u).
\]
The exchange of the series and integral is justified by finite unweighted variation and locally uniform absolute convergence (t<=1); the second equality uses F(0)=1, G(0)=B. At a_j, G(a_j)=-a_j J_1(a_j)/2. The weighted estimate now controls the entire perturbation:
\[
|F(a_j)/L-G(a_j)|\le 1/12+(23/30)\sqrt{a_j}\|\nu\|_{1/4}
<\sqrt{a_j}\left(1/16+(23/30)(2/5)\right)
< (3/8)\sqrt{a_j}<|G(a_j)|.
\]
We used a_j>2 and (1/12)/sqrt(2)<1/16; the scalar inequalities are kernel-checked. Thus F(a_j) has the sign of -J_1(a_j), alternating with first sign negative. F(0)=1>0, so F has at least one positive root in (a_{j-1},a_j) for every j. Evenness gives corresponding negative roots. It remains essential to exclude extra roots, including nonreal ones: real sign changes by themselves are not sufficient.

## 6. Global complex zero count

For each fixed pair m,n, the measure nu is finite and absolutely continuous; under t=e^{-u/2} its pushforward is a finite absolutely continuous signed measure on (0,1), with no atom at t=1. We claim
\[
F(z)/L+\frac z2J_1(z)=o\big(\sqrt{|z|}\,e^{|\operatorname{Im}z|}\big)
\quad(|z|\to\infty),
\]
uniformly in z. Here uniformity is in direction of z for fixed parameters, not in m,n.

For the proof use evenness to take Re z>=0. The standard fixed-order complex Bessel asymptotic
\[
J_\ell(z)=\sqrt{\frac2{\pi z}}\{\cos(z-\ell\pi/2-\pi/4)
+O(e^{|\operatorname{Im}z|}/|z|)\},\qquad \ell=0,1,
\]
is uniform in the closed right half-plane away from the origin (see [DLMF 10.17](https://dlmf.nist.gov/10.17), fixed-order expansion in a sector excluding the negative real ray). It implies |G(tz)|<=C(1+sqrt(t|z|))e^{t|Im z|} for 0<t<=1, including small arguments by compactness, and B J_0(z) is negligible in the claimed scale. If |Im z| tends to infinity, dominated convergence applied to the integral of G(tz) divided by sqrt(|z|)e^{|Im z|} gives zero, since t<1 almost everywhere and each integrand is bounded by C(1/sqrt(|z|)+sqrt(t)) e^{-(1-t)|Im z|}. If |Im z| stays bounded, first discard t<delta at cost O(sqrt(delta)+1/sqrt(|z|)) times finite variation, then apply the same asymptotic uniformly for delta<=t<=1. The leading integral is a linear combination of Fourier transforms of the absolutely integrable pushforward density times sqrt(t) e^{+/-t Im z}, with bounded constant phase factors. The Riemann–Lebesgue lemma holds uniformly for bounded Im z, because these densities form a compact family in L^1 by continuous dependence on Im z; a finite L^1 net proves the uniform version. The asymptotic remainder is o(1) after normalization. Let delta go to zero. Every sequence of z going to infinity has a subsequence in one of these two regimes, proving the uniform assertion. Constants such as A0-B are negligible too.

On the boundary of the square |Re z|<=a_j, |Im z|<=a_j, for large j the function -zJ_1(z)/2 has magnitude at least C_* sqrt(|z|) exp(|Im z|) with C_*>0 independent of j. On vertical sides use J_0(a_j)=0 and its asymptotic to get cos(a_j-pi/4)=O(1/a_j), hence |cos(a_j-3pi/4)| -> 1. The identity |cos(theta+iy)|^2=cos^2(theta)+sinh^2(y) bounds the leading J_1 cosine below by a fixed multiple of cosh(y). On horizontal sides the same identity gives at least sinh(a_j). Evenness handles negative real part; the uniform error term in the Bessel asymptotic is lower order on the whole boundary. The preceding little-o estimate therefore gives strict Rouché comparison of F/L with -zJ_1/2 on all four sides for sufficiently large j.

For completeness the comparison function has exactly 2j zeros in that square counted with multiplicity. First J_1 has no nonreal nonzero zeros: if J_1(z)=0, f(t)=J_1(zt), 0<t<1, solves (t f')'+(z^2 t-1/t)f=0 with f(1)=0 and f(t)=O(t) at zero. Integration by parts gives
\[
z^2\int_0^1t|f|^2dt=\int_0^1t|f'|^2dt+\int_0^1|f|^2dt/t>0.
\]
The endpoint terms vanish; z nonzero makes f nontrivial. Thus z^2>0 and z is real. Nonzero real roots are simple by ODE uniqueness. Since (x J_1(x))'=x J_0(x), x J_1(x)>0 in (0,a_1) and it is strictly monotone between successive a_i. The endpoint J_1 signs alternate because J_1=-J_0'; hence there is exactly one J_1 root in each (a_i,a_{i+1}), i>=1, none at endpoints. The comparison -zJ_1/2 has a double zero at zero and j-1 positive plus j-1 negative zeros inside the square, giving 2j total.

Rouché gives 2j zeros of F inside the square, counted with multiplicity. Section 5 already provides 2j distinct nonzero real zeros inside it, one per positive interval (a_{i-1},a_i) for i<=j and their negatives. So there are no other zeros and all are simple in each sufficiently large square. Such squares exhaust C. This completes the promised exact real-zero statement.

Finally the map x=-z^2/(4D) is surjective and locally nonsingular at all nonzero z, and F(0)=1. Therefore all zeros of Phi are strictly negative and simple. By Stirling S(k)~Lk, the Taylor coefficient of Phi is S(k)D^k/(k!)^2; its order is 1/2. Hadamard genus-zero factorization with Phi(0)=1 then expresses Phi as the locally uniform product of linear factors with strictly negative roots and positive coefficients. Thus Phi lies in LP+ and the Pólya–Schur characterization proves the required multiplier assertion. The gamma quotient itself is meromorphic, as required by the source formulation.

## 7. Verification boundaries and priority

This is a full author-level mathematical proof for the precise original positive-integer question, and a stronger real-parameter range. No finite sampling of m,n or Jensen degree is used. The only finite numerical inequality in the universal proof is the explicit integral majorant with its entire tail bounded; its exact integer recurrence and rational margins are in [Charalambides51.lean](../sims/Charalambides51.lean), tested locally in Lean 4.36.0-rc2 with kernel decide and omega, no sorry, no native_decide. The gamma, measure, Bessel, Fourier and complex analytic steps are prose, not Lean-formalized.

Source fidelity: the original indexed PDF text at Conjecture 3.9 and equation (3.6) was read on 2026-12-12; the screenshot endpoint returned an accessibility error. The source gives the known (1,2) case. Current scoped searches for Charalambides conjecture, Conjecture 3.9 and the factorial multiplier sequence found the original paper/dissertation but no general resolution. Lucas arXiv:2612.02702v1 concerns the distinct one-numerator m=3 case. External literature clearance is pending, as are two distinct nonauthor reviews. Do not increment the internally verified count until these gates clear.
