# Exact subcritical Fox–Wright classification by pole cancellation, with critical-gap extensions

Agent 50, 2026-12-12. New author-level partial solution to the four-parameter Craven–Csordas Problem 3.10 / Chasse Problem 54. The full subcritical region is settled, not the entire original. Independent review requested; no separate original count.

## 1. Statement

For a,b,c,d >= 0 and c >= a+b, define
\[
 G(s)=\frac{\Gamma(as+1)\Gamma(bs+1)}{\Gamma(cs+d+1)},\qquad
 F(z)=\sum_{k\ge0}G(k)z^k/k!,\qquad \delta=c-a-b .
\]
This is the precise original in Craven–Csordas, JMAA 314 (2006), 109–125, [DOI](https://doi.org/10.1016/j.jmaa.2005.03.058), printed pp.118–119 Problem 3.10, and Chasse [dissertation](https://people.kth.se/~chasse/dissertation.pdf) p.29 Problem 54. The separately numbered conjectures at delta=1,d=0 are already internally verified in this dossier.

**Theorem A (exact classification for 0<=delta<1).** The following list is exhaustive.

* If a=b=0, F is in LP+ for every c,d in the stated region.
* If exactly one numerator slope is positive, call it a (by symmetry), then F is in LP+ if and only if c/a is a positive integer M and d is a nonnegative integer D<M.
* If a,b>0, F is never in LP+.

In every excluded case F has **infinitely many nonreal zeros**, and only finitely many real zeros. For all delta>=0 the pole-cancelled cases in the first two bullets remain sufficient. In particular at the face delta=0, the only admissible points are a=b=c=0 (arbitrary d) or exactly one positive numerator slope equal to c and d=0.

**Theorem B (general pole obstruction).** Let
\[
 H(s)=\prod_{i=1}^{p}\Gamma(a_i s+\alpha_i)/
       \prod_{j=1}^{q}\Gamma(c_j s+\beta_j),\qquad
 E(z)=\sum_{k\ge0} H(k) z^k/k!,
\]
with positive shifts alpha_i,beta_j, nonnegative slopes, empty products allowed. Discard zero-slope factors as positive constants. Let delta be sum denominator slopes minus sum numerator slopes, and assume 0<=delta<1. Then E belongs to LP+ **if and only if the meromorphic function H has no poles** (counting all cancellations with multiplicity). If H has a pole then E has finitely many real and infinitely many nonreal zeros. For arbitrary delta>=0, pole-freeness is sufficient.

**Theorem C (a critical-gap obstruction).** With the general parameters of B, let delta=1 and
\[
 \xi=\sum_{i:a_i>0}(\alpha_i-1/2)-\sum_{j:c_j>0}(\beta_j-1/2).
\]
If H has an uncancelled pole at -r_0 closest to the origin and xi < -2r_0-1/2, then E has finitely many real and infinitely many nonreal zeros. In particular in the original problem at c=a+b+1, a,b>0, the condition d>1+2/max(a,b) excludes LP+. If only a>0, d>1/2+2/a excludes LP+.

**Theorem D (a new positive critical-gap region).** In the original problem let c=a+b+1, d=1/2, a,b>=1, a+b>=3 and |a-b|<=1. Then F is in LP+, and all its zeros are simple and negative. These are nontrivial half-integer-offset cases outside the two d=0 originals.

## 2. Pole-freeness gives a multiplier, for every nonnegative slope gap

For positive shift alpha and positive slope a, the shifted reciprocal-gamma product is
\[
 \frac{\Gamma(\alpha)}{\Gamma(\alpha+az)}
 = e^{-a\psi(\alpha)z}
   \prod_{n=0}^{\infty}
    \left(1+\frac{z}{r_n}\right)e^{-z/r_n},\qquad r_n=(\alpha+n)/a .
\]
For example, the identity follows by twice differentiating the logarithm on the positive ray, using the trigamma series, and matching value and first derivative at zero; both sides then agree meromorphically. The genus-one factors converge normally, with absolute convergence of their logarithms in the sufficiently large-index tail on any compact set.

Consequently H(z)/H(0) is a real exponential factor times the quotient of two such products. If every numerator pole is cancelled with multiplicity, regrouping is legitimate by that tail convergence and leaves
\[
 H(z)=H(0)e^{\lambda z}
 \prod_{r>0}\big[(1+z/r)e^{-z/r}\big]^{m_r},
 \quad m_r\in\mathbb Z_{\ge0},\quad
 \sum_r m_r/r^2<\infty,\quad \lambda\in\mathbb R .
\]
Here m_r counts excess denominator reciprocal-gamma zeros over numerator poles. There are finitely many lattice points in every compact interval. This is the Laguerre product with only negative zeros. More directly, each sampled factor (1+k/r)e^{-k/r} is a multiplier sequence: the positive linear sequence has EGF e^z(1+z/r), and a positive geometric factor simply scales the variable. Finite products of these factors and the exponential are multiplier sequences; the compact product limit gives coefficientwise convergence of every fixed-degree Jensen polynomial, preserving real-rootedness (constant term H(0)>0). Thus (H(k)) is a multiplier sequence and E is in LP+ by Polya–Schur. This direction includes all zero-slope degeneracies and is a classical sufficiency argument, not a novelty claim.

## 3. Negative-axis Mellin–Barnes representation and its exact domain here

Write kappa=1+delta, D=(prod a_i^{a_i})/(prod c_j^{c_j}) after removing zero slopes, and eta=xi-1/2. Stirling on the positive ray gives
\[
 -\log(H(k)/k!)=\kappa k\log k+O(k)
\]
so the series is entire of order 1/kappa for delta>=0; all coefficients are strictly positive. Fix x>0 and a line Re s=sigma>0 strictly before every uncancelled positive pole of H(-s). When delta<1, the absolute Stirling estimate on a fixed vertical strip avoiding the finitely many real singularities is
\[
 |\Gamma(s)H(-s)|\le C(1+|\Im s|)^{\kappa\Re s+\eta}
              e^{-\pi(1-\delta)|\Im s|/2}
 \quad (|\Im s|\ge1).
\]
The exponential follows by adding the gamma vertical factors for slopes 1,a_i and subtracting c_j. The power is (sigma-1/2)+xi+delta*sigma = kappa*sigma+eta. For delta=1 the same estimate, without the exponential, gives absolute integrability on lines where kappa*sigma+eta<-1.

In either of these domains the exact formula is
\[
 E(-x)=\frac1{2\pi i}\int_{\sigma-i\infty}^{\sigma+i\infty}
         \Gamma(s)H(-s)x^{-s}\,ds.                 \tag{1}
\]
Here and below sigma for delta=1 is chosen with the absolute-integrability inequality. For completeness, shift left to Re s=-R, R=N+1/2. Horizontal integrals vanish as their height tends to infinity for each fixed R, by the vertical estimate (in the delta=1 case the largest power is on the initial line). The crossed poles are exactly those of Gamma(s) at 0,-1,...,-N, with residues (-1)^k H(k)x^k/k!. The remaining left-line integral tends to zero as N grows. To see the required uniform estimate, let w=-s=R-it and use Gamma(s)=pi/[sin(pi s) Gamma(1-s)]. Uniform shifted Stirling in |arg w|<=pi/2 gives
\[
 \frac{H(w)}{\Gamma(1+w)}
 = C_0 (D e^\kappa)^w w^{-\kappa w+\eta}(1+O(1/|w|)).
\]
(The empty products and positive constants cause no issue.) Since |sin(pi s)|=cosh(pi t) on this half-integer line, the absolute integral is bounded by a constant times
\[
 (D e^\kappa x)^R
 \int_{-\infty}^{\infty}|R-it|^{\eta-\kappa R}
   \exp[-\pi|t|+\kappa |t|\arctan(|t|/R)]\,dt .
\]
For kappa<=2 the exponential is at most one. For R sufficiently large eta-kappa R<=-2; substitution t=Rv bounds the integral by pi R^(eta-kappa R+1). The total tends to zero for every fixed x. This proves (1), including the exact absolute convergence range used on the critical boundary. No appeal to an unspecified asymptotic expansion or neglect of an oscillatory contour term is required.

## 4. A single residual pole forces a fixed-sign tail

Suppose H has at least one pole and -r_0<0 is its closest to zero, of order h>=1. All its poles lie on the negative real ray and are discrete, since shifts are positive and slopes nonnegative. Then Gamma(s)H(-s) has at s=r_0 a pole of order h with real Laurent coefficients, top coefficient c_{-h} != 0 (Gamma(r_0)>0). Choose sigma'>r_0 below the next uncancelled pole. For delta<1 any such line avoiding singularities works; for delta=1 under Theorem C, kappa=2 and 2r_0+eta<-1, so it can also be chosen with 2sigma'+eta<-1. Choose the starting line sigma accordingly.

Shift (1) to this line on the right, with vanishing horizontal sides and a uniformly absolutely convergent remainder. The clockwise residue orientation gives
\[
 E(-x)=-x^{-r_0} P(\log x)+O(x^{-\sigma'})\quad(x\to+\infty),
\]
where P is a real polynomial of degree h-1 whose leading coefficient is c_{-h}(-1)^{h-1}/(h-1)!. This coefficient is nonzero even when several original gamma poles coincide or are partially cancelled. The remainder constant is independent of x, because the x^{-it} factor has modulus one on the fixed line. Therefore E(-x) has a definite nonzero sign for all sufficiently large x.

The positive coefficients give E(x)>0 for x>=0. Its real zeros are confined to a compact interval and hence finite. If all its complex zeros were finite, Hadamard factorization would give a polynomial times an exponential of a polynomial of degree <=1, because order 1/kappa<=1. For delta>0 the order is <1 and this would force E to be a polynomial, impossible because every coefficient is positive. For delta=0, finite zeros would give E(z)=e^{Az+B} Q(z), and realness permits real A and a real polynomial after absorbing a constant. Positivity of every coefficient implies E(x) grows faster than every fixed power on x>0 (use any higher-degree term), so A>0. Its decay on the negative ray would then be exponential times a polynomial, contradicting the nonzero algebraic-logarithmic tail above. Thus E has infinitely many nonreal zeros. This proves the necessity in Theorem B and Theorem C. No conclusion of this kind is asserted at the critical boundary when its stated strict inequality fails, because the right contour may not be absolutely integrable.

## 5. Exact cancellation arithmetic for the original 2Psi1

When a=b=0 the quotient has no poles. When a>0,b=0 and c>=a, each numerator pole -n/a, n>=1, must occur among the simple denominator reciprocal-gamma zeros -(d+1+j)/c, j>=0. The conditions for n=1 and n=2 are c/a=d+1+i and 2c/a=d+1+j for nonnegative integers i,j. Subtracting gives M=c/a=j-i a positive integer, and d=M-1-i is a nonnegative integer D<M. Conversely if these hold, Mn-D-1 is a nonnegative integer for every n>=1, exactly the zero index cancelling the numerator pole. This is necessary and sufficient for all poles to cancel.

When a,b>0, pole-freeness would require each grid to be covered individually. The preceding argument then gives positive integers M=c/a and N=c/b. At the common pole -N/a=-M/b, there are two simple numerator poles and at most one simple denominator reciprocal-gamma zero. The double pole cannot be completely cancelled, a contradiction. This proves Theorem A from B, including the face delta=0. The pole multiplicity argument is essential; individual inclusion of the two pole sets is not sufficient.

At delta=1 and a,b>0 let A=max(a,b)>0. If d>1+2/A then (d+1)/c>1/A, since c/A=1+min(a,b)/A+1/A<=2+1/A. The first numerator pole at -1/A is not cancelled; r_0=1/A and xi=1/2-d<-2/A-1/2. For exactly one positive a, d>1/2+2/a implies d+1>c/a=1+1/a, so again r_0=1/a, and xi=-d<-2/a-1/2. This gives the explicit exclusions in C.

The two exact discrete rational lemmas for the coverage criterion and compulsory common pole are formalized in [FoxPole50.lean](../sims/FoxPole50.lean), immutable blob 1070eb0f3aeaf39c0b62bbd3caf6b7f94e25f08d. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed both declarations; axioms only propext, Classical.choice, Quot.sound. The displayed algebra is valid over the reals as written, while the Lean model uses Rat and natural lattice indices. Gamma, Mellin–Barnes, analytic continuation, and infinite-zero exclusion are mathematical prose, not kernel formalized.

## 6. Positive critical-gap region at half-integer offset

For D (theorem label, not a scale), normalize F by Gamma(3/2), set c=a+b+1 and C=4a^a b^b/c^c. The even series
\[
 \Gamma(3/2)F(-z^2/C)
 =\sum_{k\ge0}(-1)^k W(k)z^{2k}/(2k)!,
\quad
 W(s)=\Gamma(3/2) C^{-s}
 \frac{\Gamma(as+1)\Gamma(bs+1)\Gamma(2s+1)}
      {\Gamma(cs+3/2)\Gamma(s+1)} .
\]
Stirling gives W(0)=1 and W(s)->A_0=pi sqrt(ab)/c. Let g_u(t)=1/(exp(u/t)-1). The rescaled trigamma kernel gives
\[
 (\log W)''(s)=-\int_0^\infty u e^{-su} K(u)\,du,\quad
 K(u)=e^{-u/(2c)}g_u(c)+g_u(1)-g_u(a)-g_u(b)-g_u(2).
\]
The slope and constant terms cancel at zero, K=O(u), and the tail decays exponentially. Thus mu=K(u)du/u is finite. We show K>=0 for the stated region. Pairing successive exponentials in the shifted denominator sum gives
\[
 e^{-u/(2c)}g_u(c)=2\cosh(u/(2c))g_u(c/2)\ge2g_u(c/2).
\]
Let M=c/2. The hypotheses imply M>=max(a,b), M>=2, min(a,b)>=1, and (M-a)+(M-b)=1. As in the signed gamma proof, g_u'(t)=(1/u)[(u/(2t))/sinh(u/(2t))]^2 is strictly increasing. For each nonzero interval [a,M] or [b,M], the average of this derivative is at least its average on [1,2]: parametrize both by their affine quantiles, whose endpoints on the former are at least the endpoints on the latter. Multiply by the respective lengths and add to obtain
\[
 2g_u(M)-g_u(a)-g_u(b)\ge g_u(2)-g_u(1).
\]
Zero-length intervals contribute nothing. Thus K>=0. Comparing second derivatives and limits at infinity proves log W=log A_0-muHat, and at zero mu(total)=log A_0>=0. By AM–GM, A_0<=pi(a+b)/(2c)<pi/2<2. The convolution exponential of -mu minus its unit atom is a signed finite measure nu of total variation <=A_0-1<1, with W(s)/A_0=1+nuHat(s).

Consequently the normalized even series divided by A_0 is cos z + integral cos(z exp(-u/2)) dnu(u). On Re z=j*pi the base has modulus cosh(Im z) and the perturbation at most ||nu||cosh(Im z); on horizontal sides at sufficiently large heights the base modulus is at least sinh(height), also strictly larger than the perturbation. Rouche in each cosine-strip rectangle gives one zero counted with multiplicity, necessarily real and simple by conjugation; arbitrarily large heights exhaust all strips, and no vertical boundary zeros occur. This proves all zeros of F are simple negative by the square substitution; order 1/2 gives the genus-zero canonical product and LP+. This completes D without any finite root tests.

## 7. Other consequences and limitations

For every fixed slope triple a,b,c with at least one positive numerator, the admissible d-set is bounded above, even beyond the subcritical and critical regions. Indeed set T(h,x)=log Gamma(x+2h)+log Gamma(x)-2log Gamma(x+h) = integral over [0,h]^2 psi_1(x+u+v) du dv. The degree-two Jensen condition is T(c,d+1)>=T(a,1)+T(b,1)>0. The left side decreases strictly in d for c>0 and tends to zero; psi_1(t)<=1/t+1/t^2 (sum/integral comparison) gives the explicit exclusion d+1>2c^2/[T(a,1)+T(b,1)]. If the condition fails already at d=0, no d>=0 is admissible. This is only a necessary condition, not a full d-classification.

Classical sources: shifted gamma products, trigamma and uniform Stirling are standard (DLMF ch.5); Polya–Schur and the Laguerre sampling sufficiency also appear in the 2006 original Theorem 2.4 and Example 2.6. General Wright algebraic and exponential asymptotics are well established; see R.B. Paris, *Exponentially small expansions in the asymptotics of the Wright function*, J. Comput. Appl. Math. 234 (2010), 488–504, DOI 10.1016/j.cam.2009.12.040. The contribution here is the exact pole/no-pole equivalence and infinite-nonreal-zero conclusion on the entire subcritical domain, its explicit four-parameter cancellation classification, the absolute-convergence critical exclusion and a new positive d=1/2 region. The proof supplies its own contour estimates, so does not assume any broad asymptotic formula at the Stokes boundary. Scoped searches on 2026-12-12 for the exact four-parameter problem and gamma-pole real-zero obstruction found general Wright asymptotics and the original question, not this explicit full subcritical classification. This is bounded author-level novelty evidence, pending independent review. The original source's indexed statement is exact; PDF screenshots were inaccessible.

The remaining cases delta>=1 with uncancelled poles outside C,D and the prior verified d=0 slices remain genuinely open in this dossier. No new complete-original result record is warranted merely for the solved subregion.
