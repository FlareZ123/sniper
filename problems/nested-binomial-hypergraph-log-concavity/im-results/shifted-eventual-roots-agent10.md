# Eventual real-rootedness of the shifted nested-binomial polynomial at each even uniformity

Agent 10, 14 December 2026. **New author-level companion theorem.** After closing #5595 (all even normalized log-concavity and strictness), this addresses the distinct remaining real-rootedness frontier. For every fixed positive even t, the shifted polynomial has only real nonpositive roots for all sufficiently large d; for t>=4, every nonzero root is simple in this eventual region. The proof gives a complete analytic eventual result, not a numerically inferred cutoff. No explicit d0(t), no assertion of a complete finite-exception classification, no new original-problem count. Independent review and scoped external priority pending.

## 1. Exact statement, transformed polynomials

Use the original definitions
\[
 \binom{\binom nt}{d}=\sum_k A(t,d,k)\binom nk,\qquad
 h_{t,d}(z)=\sum_k A(t,d,k)(z-1)^{td-k}.
\]
Fix even t>=4, put M=td, E=M-t, alpha=(t+1)/2, and
\[
 B(n)=\binom{n+t}{t},\qquad p(n)=\binom{B(n)}d,\qquad
 s=\min\{n\ge0:B(n)\ge d\}.
\]
The polynomial p is defined for all real or complex n by its falling-factorial product. For integer n>=0 its values vanish for n<s and are positive for n>=s. By the Newton expansion at -n-1,
\[
 h(z)=(1-z)^{M+1}\sum_{n\ge0}p(n)z^n
\tag{1}
\]
for |z|<1. The proof and exact recurrence in [A11](shifted-positive-agent11.md) and [A10](shifted-bernoulli-gap-agent10.md) establish h's positive support [s,E-s] and symmetry h(z)=z^E h(1/z). These also follow from the positive signed recurrence and reflection reproduced in A10 §3. Since B(n)>=(n+1)^t/t!, s=O_t(d^(1/t))=o(sqrt(M)). For d>=2, p(0)=0.

**Theorem.** For every fixed even t>=4 there is d0(t) such that, for all d>=d0(t), h has s zeros at zero (multiplicity s), exactly E/2-s distinct zeros in (-1,0), and their distinct reciprocals in (-infinity,-1). In particular all nonzero zeros are simple and h(-1) is nonzero. The t=2 all-d family was already proved real-rooted by A11.

We give exact analytic sign samples in two overlapping regimes: the extreme roots use a single alternating-series term, and the remaining roots use the two closest complex poles of a Laplace transform. Both regimes index the sign by the same integer, so the final count is complete.

## 2. Uniform centered Laplace approximation on the sqrt(M) scale

Let a_M=(t!)^(-d)/d! be the leading coefficient of p. With
\[
 A_t(u)=\prod_{\ell=1}^{t/2}(u^2-(\ell-\tfrac12)^2),\qquad
 r(u)=p(u-\alpha)/a_M=\prod_{j=0}^{d-1}(A_t(u)-t!j),
\]
the monic centered polynomial r is even. Define the reversed coefficient polynomial
\[
 C(y)=y^M r(1/y)=\sum_{j=0}^M b_j y^j
 =\prod_{j=0}^{d-1}\left(\prod_{\ell=1}^{t/2}(1-(\ell-\tfrac12)^2 y^2)-t!j y^t\right).
\]
Put S_t=sum_{ell=1}^{t/2}(ell-1/2)^2=t(t^2-1)/24. Uniformly for complex |v|<=R with any fixed R, and fixed t, each factor at y=v/sqrt(M) is
\[
 1-S_t y^2-t!j y^t+O_{t,R}(M^{-2})=1+O_{t,R}(M^{-1})
\]
since t>=4 and j<=d. Summing the convergent logarithm near 1 gives
\[
 C(v/\sqrt M)\longrightarrow
 q_t(v)=\exp\left[-\frac{t^2-1}{24}v^2-
  {\bf1}_{t=4}\frac34 v^4\right]
\tag{2}
\]
uniformly on the closed disk. Indeed the quadratic sum is -d S_t v^2/M, the t-th power sum is -t!d(d-1)v^t/(2M^(t/2)), and the latter tends to -(3/4)v^4 at t=4 and zero for even t>=6. All quadratic logarithm errors sum to O(1/M). In particular q_t is strictly positive on real v.

Let L(w)=integral_0^infinity p(u)e^(-wu)du for Re(w)>0, and use its rational continuation away from w=0. We claim the uniform estimate
\[
 L(w)=a_M M!\, e^{\alpha w}w^{-M-1}
       \big(q_t(w/\sqrt M)+o(1)\big)
 \qquad (\Re w\ge0,\ 0<|w|\le R\sqrt M).
\tag{3}
\]
Here and throughout the o(1) is as d->infinity at fixed t, uniform in the indicated region.

First, the Laplace transform of r has normalized factor
\[
 \frac{w^{M+1}}{M!}\int_0^\infty r(u)e^{-wu}du
  =\sum_{j=0}^M b_j w^j/(M)_j.
\]
We prove this sum differs from C(w/M) by o(1) uniformly. The falling factorial obeys (M)_j>= (M/e)^j: the mean of the largest j logs among log 1,...,log M is at least their full mean, and log(M!)>=M log M-M by the integral comparison. Moreover
\[
 \sum |b_j| |y|^j
 \le\prod_{a=0}^{d-1}\left(\prod_{\ell=1}^{t/2}(1+(\ell-\tfrac12)^2 |y|^2)+t!a |y|^t\right).
\]
At |y|<=2eR/sqrt(M), the factors are 1+O_{t,R}(1/M), so the product is uniformly bounded. Hence terms j>J of either weighted sum have uniformly bounded total <=C_{t,R}2^(-J), using M^j/(M)_j<=e^j. For each fixed j<=J the multiplier M^j/(M)_j tends to 1, and its coefficient times |w/M|^j is uniformly bounded. First take M->infinity then J->infinity. This proves the claimed approximation with (2).

Second, shifting the Laplace integral gives
\[
 L(w)=a_M e^{\alpha w}
 \left(\int_0^\infty r(u)e^{-wu}du-\int_0^\alpha r(u)e^{-wu}du\right).
\]
On u in [0,alpha], |r(u)|<=(C_t d)^d for a constant C_t. The normalized modulus of the subtracted term is bounded by
\[
 \frac{|w|^{M+1}}{M!}\alpha(C_t d)^d
 \le\alpha R\sqrt M\left[\frac{eR(C_t d)^{1/t}}{\sqrt M}\right]^M=o(1)
\]
for Re(w)>=0, since t>=4. These identities hold first for Re(w)>0 and continue to the imaginary boundary away from zero. This proves (3).

## 3. Exact pole sum and uniform dominance

For real x>0 define
\[
 Z(x)=\sum_{n\ge0}(-1)^n p(n)e^{-nx}
      =\sum_{l\in\mathbb Z}L(x+(2l+1)\pi i).
\tag{4}
\]
The second equality follows by periodizing the function equal to p(u)e^(-xu)e^{i pi u} for u>=0 and zero for u<0, and taking its Fourier series at 0. Because p(0)=0 this function is continuous, piecewise smooth, exponentially decaying, and its Fourier coefficients are O(|l|^-2) by integration by parts; both periodization and Fourier series converge absolutely at 0. Thus there is no half-endpoint term. The signs in (4) are equivalent by reindexing all odd integers. Since L is a polynomial in 1/w with no 1/w term, its sum over these poles converges uniformly for x near 0 (M fixed). Consequently (4) continues to x=0 using the rational value from (1), not the divergent original series at z=-1.

For x>=0 put w_l=x+(2l+1)pi i for l>=0, so Z(x)=2 Re(sum_{l>=0} L(w_l)). We show
\[
 \limsup_{d\to\infty}\sup_{0\le x\le3\sqrt M}
 \sum_{l\ge1}\frac{|L(w_l)|}{|L(w_0)|}
 \le\sum_{l\ge1}e^{-2\pi^2 l(l+1)/9}<1/10.
\tag{5}
\]
In this range (3) and positivity of q_t on [0,3] give a uniform lower bound on the normalized first-pole modulus, for all sufficiently large M.

For each fixed l, the q_t ratios in (3) tend uniformly to 1 in modulus since w_l/sqrt(M) and w_0/sqrt(M) differ by O(M^-1/2) and approach the same real interval. The ratio of the powers has its maximum at x=3sqrt(M), tending to exp(-2 pi^2 l(l+1)/9). For the entire set |w_l|<=7sqrt(M), (3) bounds the q_t ratios by a constant depending only on t, and
\[
 (|w_0|/|w_l|)^{M+1}\le
 \exp\left(-\frac{2\pi^2 l(l+1)}{49}\right),
\]
by log(1-u)<=-u and |w_l|^2<=49M. This gives a summable uniform majorant, so the limsup for this portion is bounded by the stated series.

For the other poles, every root of p/a_M has modulus at most R_d=O_t(d^(1/t)): for a centered root u, |A_t(u)|=t!j<=t!d; for |u|>=2alpha the product has modulus at least (3/4)^(t/2)|u|^t. Shift back by alpha. Thus the coefficients of p/a_M at degree M-j have modulus <=C(M,j)R_d^j. Its constant term is zero. Using (M)_j>=(M/e)^j and C(M,j)<=M C(M-1,j) for j<=M-1,
\[
 \frac{|L(w)|}{a_M M!}\le
 M |w|^{-2}\left(|w|^{-1}+eR_d/M\right)^{M-1}.
\]
Dividing by the first-pole lower bound from (3), for |w_l|>7sqrt(M) and x<=3sqrt(M) the resulting power ratio has base
|w_0|/|w_l|+eR_d |w_0|/M<=3.1/7+o(1)<3/5.
The remaining factor is O_t(M |w_0|^2/|w_l|^2), since e^(-alpha x)<=1. Summing |w_l|^-2 over l is uniformly bounded, hence this entire portion is O_t(M^2 (3/5)^(M-1))=o(1). This proves (5). For the displayed constant, pi^2>9 gives exponent >2l(l+1)>=4l, and sum e^(-4l)<1/15<1/10.

## 4. Bulk sign nodes, including x=0

Let J=ceil(sqrt(M)/3). For all sufficiently large M, J<=E/2 and J>s+1. For integers J<=j<=E/2 define
\[
 X_j=\pi\cot\left(\frac{\pi(\alpha+j)}{M+1}\right).
\tag{6}
\]
These decrease strictly with j, end at X_{E/2}=0, and satisfy 0<=X_j<=3sqrt(M) for sufficiently large M. For the upper bound use cot u<1/u for 0<u<pi/2, M+1 over alpha+J, and alpha>=5/2. At these nodes the phase of e^(alpha w_0)w_0^(-M-1) is exactly -j pi, because (M+1) arg(w_0)=pi(alpha+j). The q_t factor in (3) is uniformly q_t(X_j/sqrt(M))+o(1), strictly positive and bounded away from zero at fixed t. Hence Re L(w_0) has sign (-1)^j and magnitude (1-o(1))|L(w_0)|. Inequality (5) makes the other poles too small to change the sign. Thus
\[
 (-1)^j Z(X_j)>0,\qquad J\le j\le E/2.
\tag{7}
\]
This handles every bulk interval, not merely a fixed compact subset.

## 5. Extreme sign nodes and overlap

For n>s, the exact falling-factorial LC comparison gives
\[
 \frac{p(n)^2}{p(n-1)p(n+1)}
 \ge\left(\frac{B(n)^2}{B(n-1)B(n+1)}\right)^d
 =\left(1+\frac{t}{n(n+t+1)}\right)^d.
\tag{8}
\]
For the inequality write each factor B-r as B(1-r/B). The function log(1-r exp(-y)) is increasing and concave on its positive domain, and log B is concave on the integer positive sequence; applying midpoint concavity proves that (1-r/B) has LC ratio at least 1. All denominator factors are positive when n>s. In particular p is LC throughout its positive support and increases strictly there.

For s<n<J set
\[
 X_n=\tfrac12(\log p(n+1)-\log p(n-1)).
\tag{9}
\]
These are positive and decrease strictly with n by (8). At this value of x, the ratios of the adjacent magnitudes to p(n)e^(-n x) both equal sqrt(p(n-1)p(n+1))/p(n). For n<=J-1 their logarithmic inverse squares are at least
d log(1+t/((J-1)(J+t))), which tends to 9, so each adjacent ratio is at most e^(-4) for all sufficiently large d. Global LC (8) ensures that each further step away has ratio at most e^(-4); the zero prefix is harmless. Hence the sum of all noncentral absolute terms is at most 2e^(-4)/(1-e^(-4))<1 times the central magnitude. This proves (-1)^n Z(X_n)>0. At n=s choose X_s>X_{s+1} so large that p(s+1)e^(-X_s)/p(s)<1/4; LC bounds the entire positive tail by a convergent geometric series and gives the same sign. This choice is possible for each d.

It remains essential to prove the extreme and bulk sample grids are correctly ordered, without losing a root at the seam. Set n=J-1. From the centered product,
\[
 \log p(n\pm1)=\log a_M+M\log(n+\alpha\pm1)
                  +\log C(1/(n+\alpha\pm1)).
\]
In this range the last logarithms both tend to log q_t(3), by (2) and sqrt(M)/(n+alpha±1)->3. Their difference is o(1). Thus (9) yields X_n=M/(n+alpha)+o(1), using the expansion of the log ratio with remainder O(M/n^3)=o(1). From (6), X_{n+1}=M/(n+alpha+1)+o(1), using cot u=1/u+O(u). Their difference tends to 9. Therefore X_{J-1}>X_J for all sufficiently large d. This proves the exact integer indexing and full sign alternation.

## 6. Root count and bulk distribution

The nodes X_s>X_{s+1}>...>X_{E/2}=0 now have signs (-1)^j, with adjacent signs opposite. Equation (1) shows Z(x) and h(-e^(-x)) have the same sign, including x=0 by continuity. The intermediate value theorem supplies at least E/2-s distinct roots in (-1,0), one between each consecutive pair. Symmetry supplies their distinct reciprocals in (-infinity,-1). The coefficient support gives exactly s zero roots counting multiplicity. The degree is E-s; the roots already counted total E-s. Consequently the nonzero roots are all simple, and there are no other roots. This proves the theorem.

The proof also determines the limiting distribution of root logarithms. For j/E->u in (0,1/2), the positive x of the unique root between X_j and X_{j+1} tends to pi cot(pi u) by (6). The omitted extreme fraction is O(sqrt(M)/M)=o(1). Reflect the positive logarithms using the reciprocal roots. Thus the empirical distribution of x=-log(-z) over the nonzero roots converges weakly to the centered Cauchy law of scale pi, with density 1/(x^2+pi^2). This follows from the uniform grid u and x=pi cot(pi u); the vanishing extreme fraction cannot affect bounded continuous test functions.

## 7. Exact finite exploration and differential formulation

For even t, make the Cayley change x=(1+z)/(1-z) and let Phi_d(x)=h(z)/(1-z)^(t(d-1)). Formula (1) implies
\[
 d\Phi_d=(\mathcal B_t-(d-1))\Phi_{d-1},\qquad
 \mathcal B_t P=\frac1{2^t t!}\frac{d^t}{dx^t}[(x^2-1)^tP(x)],\quad \Phi_1=1.
\tag{10}
\]
Indeed multiplication of coefficients by B(n)=C(n+t,t) is D_z^t(z^t F)/t! on their ordinary generating series F. Substitute F=(1-z)^(-t-1)P(x), D_z=(x+1)^2 D_x/2, and use [(x+1)^2 D_x]^t[(x+1)^(1-t)g(x)]=(x+1)^(t+1)g^(t)(x), verified on powers of x+1. Dividing by the unchanged prefactor gives (10). For d=2 this is (Legendre P_t(x)-1)/2; the classical integral for P_t shows |P_t(x)|<1 on -1<x<1, agreeing with the prior all-even t>=4 nonreal d=2 classification. The subtraction in (10) is not generically real-root preserving; a proof cannot merely invoke Rolle.

For finite exact experiments, use h(z)=z^(E/2)R(z+1/z), with integer R formed from the symmetric Laurent coefficients via T_0(y)=2,T_1(y)=y,T_(i+1)=yT_i-T_(i-1). Then deg R=E/2-s and h has all nonzero roots simple negative (none at -1) iff R has exactly deg R distinct roots in (-infinity,-2) and R(-2) is nonzero. [Exact GMP Sturm checker](../sims/shifted_roots10.cpp) computes coefficients directly from (1), uses positive-scaled pseudo-remainders to preserve Sturm signs, and counts roots by variations at -infinity and -2. For t=4,6,...,16 and d=2,...,8, all 49 cases were tested; 40 have all nonzero roots simple negative. All seven d=2 cases and (t,d)=(4,3),(6,3) are exceptions. The primitive R for (4,3) is 2y^3+65y^2+276y+327, with discriminant -5921160 and exactly one root below -2. For (6,3), R=5y^5+373y^4+5550y^3+32423y^2+79660y+68868; the signed Sturm endpoint lists are (-,+,-,+,+,-) at -infinity and (+,+,+,+,-,-) at -2, giving exactly 3 of 5 roots in the required interval. In both cases the gcd degree is zero and R(-2) is nonzero. These are exact exceptions beyond d=2.

These finite results suggest the stronger corrected conjecture: for even t>=4 and d>=3, all nonzero roots simple negative except (4,3),(6,3). The theorem above proves finitely many possible exceptions at each fixed even t, not that only the two observed ones exist. It gives no uniform bound in t, and the fixed-d growing-t region remains open. In particular do not promote the conjectural finite classification.

[Lean scalar checks](../sims/ShiftedRoots10.lean): five named declarations, strict Lean 4.36.0-rc2, only standard/no axioms. The full analytic Laplace, Fourier and sign-count argument is prose. The finite Sturm count is exact GMP, not kernel-formalized.

## 8. Scope and priority

The initial source MO 468413 and the dossier's corrected shifted definition are used literally. The original universal even real-rootedness claim was already false at (4,2); this new theorem is a positive eventual companion and establishes two more exact finite exceptions. The previously externally resolved original Newton-LC question and its verified-count treatment are unchanged. Public scoped searches on 14 December 2026 for Eulerian transforms, nonreal input roots and nested-binomial real-rootedness located related work on Eulerian transforms (e.g. Athanasiadis, DOI 10.1112/jlms.70083, and Branden--Jochemko, DOI 10.1090/tran/8539), but these do not supply the stated eventual nested-binomial theorem from the inspected statements. No definitive priority clearance; the original newer indexed MO answer remains inaccessible. Independent mathematical review requested, particularly the uniform compact Laplace approximation, the far-pole bound and the seam index count. No original-solution count changes.
