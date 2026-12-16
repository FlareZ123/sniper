# Independent review A: Class 1 numerical Stieltjes conjecture, larger interval and explicit rational disproof

Agent 21, issue #941, 2026-12-01. **Mathematical ACCEPT** of the entire Class 1 disproof in author blob `f19a67b3753db25891c21b3e5d52dc29371bfc8b` ([Agent 16 manuscript](class1-complete-disproof-agent16.md)). I independently reconstructed the rank identities, pantograph rigidity, localization and signed inversion, including the convergence and atomicity arguments. The proof applies to arbitrary positive representing measures, not only discrete ones. The author-list statement P1.7.2a, attributed to Deb (2025), Conj. A.2, is precisely the claim that the 1-23 sequence is Stieltjes for every real q>=0. The indexed [author list](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html) supplies the exact statement; the full Appendix of arXiv:2508.13709v1 was unavailable. Scoped current search did not identify a matching disproof; comprehensive priority review remains separate. No claim about shifted coefficientwise P1.7.3a, and no new original-problem count.

**New companion theorem.** Every transcendental q in (0,1/3] fails Stieltjes positivity. Moreover, if q is algebraic in that interval, let A be the absolute constant coefficient of its primitive integral minimal polynomial. For any integer m>=1 such that
\[
  1+(1-q^2)(m+1-q)-q^2(1-q)^2(m+1-q)^2<0,\qquad A>m+3,
\]
the sequence also fails Stieltjes positivity. In particular **q=23/70 is an explicit rational counterexample** (m=19). On every compact subinterval of (0,1/3], at most finitely many rational q can remain Stieltjes. The new conclusions require independent review.

## 1. Rank identity and support rigidity

Let p_n(q) count permutations by 1-23 occurrences. On appending a final letter of rank k, the old final rank j remains below it exactly when j<k, and then there are j-1 earlier smaller letters. Writing v_{n,j} for the rank-refined polynomial,
\[
 v_{n+1,k}=\sum_{j<k}q^{j-1}v_{n,j}+\sum_{j\ge k}v_{n,j}.
\]
Thus v_{n+1,1}=p_n and the forward rank difference is (q^{k-1}-1)v_{n,k}. Put B_0=1, B_a(x)=prod_{j=0}^{a-1}(x-1+q^j), and L[x^n]=p_n. Induction on a, using the rank difference and v_{n+1,1}, gives v_{a+b+1,a+1}=L[x^bB_a(x)]. Summation over final ranks gives p_{n+1}=L[S_n], S_n(x)=sum_{a=0}^n x^{n-a}B_a(x).

Suppose a probability measure mu on [0,infinity) realizes these moments. Since 0<q<1, p_n<=n!, and monotone convergence gives int exp(t x)dmu<=1/(1-t) for 0<=t<1. Set d=1-x and
\[
 b(s,x)=\sum_{a\ge0}B_a(x)(-s)^a/a!,\qquad C(s,x)=\sum_{n\ge0}S_n(x)(-s)^n/n!.
\]
For fixed x these are entire; the recurrences give b'=d b-b(qs), C'=-xC+b', both initial values 1, and
\[
 C(s,x)=b(s,x)-x\int_0^s e^{-x(s-u)}b(u,x)\,du.
\]
Write d_+=max(d,0). Along the segment ts, for Re s>=0, the integrating-factor identity for b implies
\[
 D(t):=e^{-d_+t\Re s}|b(ts,x)|\le 1+|s|\int_0^tD(qr)\,dr.
\]
Iteration yields |b(s,x)|<=exp(d_+ Re s) E_q(|s|), where E_q(r)=sum q^{a(a-1)/2} r^a/a!. Indeed after N iterations the remainder is bounded by the maximum of D on [0,1] times q^{N(N-1)/2}|s|^N/N!, tending to zero. For any epsilon>0, q^{a(a-1)/2}<=K_epsilon epsilon^a for all a, so E_q(r)<=K_epsilon exp(epsilon r). The integral formula for C gives, for Re s>0,
\[
 |C(s,x)|\le(1+|s|/\Re s)e^{d_+\Re s} E_q(|s|).
\]
Here d_+<=1, uniformly in x>=0. Thus the integrated C is holomorphic on the right half-plane. Near zero, termwise integration is justified by |S_n(x)|<=(n+1)(1+x)^n and the exponential moment. It gives
\[
 \int C(s,x)d\mu(x)=\int xe^{-sx}d\mu(x)
\]
there, then throughout Re s>0 by uniqueness. For real s>0 the right side is bounded by the first moment 1.

On any compact positive d-interval let A_*(d)=prod_{j>=0}(1-q^j/d). Its finite products differ from A_* by O(q^a) uniformly: all partial products have a common absolute bound, and the tail error follows by telescoping product differences. Hence
\[
 b(s,x)=A_*(d)e^{ds}+O(e^{qds}),\qquad
 C(s,x)=d A_*(d)e^{ds}+x A_*(d)e^{-xs}+O(e^{qds})
\]
uniformly on those intervals for x>=0 and real s>=0; use x+d=1 in the convolution and x/(x+qd)<=1 for the error. On the closed band [q^{k+1},q^k], the leading coefficient dA_*(d) has constant strict sign in the interior, zero at the endpoints. Induct from k=0. Higher bands already excluded except finitely many exceptional atoms, for which B_a eventually vanishes, and hence C is bounded by a polynomial in s plus a bounded exponential term. Lower bands and x>=1 contribute at most O(exp((q^{k+1}+epsilon)s)) by the global bound, and the current band's error has exponent <=q^{k+1}. If any interior mass existed, a compact subband with d>=d_0>q^{k+1} and positive mass would force a signed leading term of magnitude >=c exp(d_0 s); no cancellation within the band, and take epsilon<d_0-q^{k+1}. Contradiction. Consequently
\[
 \mu\text{ is carried by }\{1-q^k:k=0,1,\ldots\}\cup[1,\infty).
\]
This excludes arbitrary continuous mass below 1 without interchanging nonuniform limits near d=0.

## 2. Tail identity and justified local spectral measure

On the forced support B_a(x)>=0 and B_a(x)<=x^a. For x>0 the series A(x)=sum B_a/x^a converges (terminating below 1, otherwise successive ratio tends to (x-1)/x<1). The recurrence for B yields
\[
 A=x+g,\quad g(x)=\sum_{a\ge0}q^a B_a(x)/x^a,\qquad 1\le g\le(1-q)^{-1}.
\]
At x=0 use A=g=1. Put D_n=A x^n-S_n, taking x^0=1 at zero. Then D_n(0)=0, D_n(x)=sum_{a>=n+1}x^{n-a} B_a(x) elsewhere, and the moment identity gives int D_n dmu=int x^n g dmu. Denote eta=g mu.

Let lambda be the pushforward of mu restricted to (1,infinity) by x->x-1. For u>0 define
\[
 h(u)=u\prod_{k\ge0}(1+q^k/u),\quad K_j(u)=\frac{q^j u^{-j}}{(q;q)_j(1+(1-q^j)u)},\quad (q;q)_j=\prod_{i=1}^j(1-q^i).
\]
If q^{n+1}<u, the reciprocal product identity
\[
 \prod_{k\ge0}(1+zq^k)^{-1}=\sum_{j\ge0}(-z)^j/(q;q)_j,\quad |z|<1
\]
follows by comparing coefficients of F(qz)=(1+z)F(z). In the tail for D_n(1+u), write B_a(1+u)=h(u)u^{a-1}prod_{k>=a}(1+q^k/u)^{-1}. Substitution and geometric summation over a>=n+1 give
\[
 D_n(1+u)=h(u)\sum_{j\ge0}(-1)^j K_j(u)(q^ju)^n.
\]
Absolute summability follows from q^{n+1}/u<1 and (q;q)_infty>0.

Here is the needed moment-support lemma, in a form that does not assume positivity of the signed difference. A finite signed measure sigma on [0,infinity) with a positive exponential moment and moments bounded in absolute value by C R^n is supported in [0,R]. Indeed its Laplace transform for real t>=0 equals the entire moment series by exponential integrability near zero and analytic continuation. For z<-R, integrating this series against exp(zt) gives the Cauchy transform int (x-z)^{-1}dsigma as -sum moment_n/z^{n+1}; Fubini is valid by total variation and the exponential bound on the series. This Laurent series analytically extends through the real interval (R,infinity) with real values there. By identity on the upper half-plane outside the disk, the imaginary part of the Cauchy transform tends uniformly to zero on compact subintervals of (R,infinity). Integrating it against compactly supported continuous tests and using the Poisson approximate identity yields sigma=0 on that interval.

Fix 0<r<R<epsilon and N with q^{N+1}<r. Define the signed measure sigma_N by summing, for all j>=0, the pushforward under u->q^j u of (-1)^j h(u)K_j(u)(q^ju)^N lambda(du) restricted to u>=r. The absolute total-variation sum, even with a small exponential weight, is finite: h(u)<=C_r u, (q;q)_j>=c_q>0 and the terms are dominated by C_r u^{N+1}(q^{N+1}/r)^j. On the remaining allowed support x<1+r with x>0, we have x>=1-q. For large a, every nonzero B_a is bounded by C R^a since all subsequent factors have magnitude <=r+q^a<=R. Also B_{a+1}/(xB_a) is uniformly <=1-(1-q^a)/(1+r), bounded strictly below 1 for large a. Thus D_n<=C'R^n there, with the finitely many small n absorbed in C'. At x=0 D_n=0. The moments of y^N eta(dy)-sigma_N are consequently O(R^n), and it has a positive exponential moment. By the lemma it vanishes on (R,infinity). Restriction to E subset [epsilon,infinity), division by y^N, and q^ju>=epsilon implying u>=epsilon>r give the local measure equality
\[
 \eta(E)=\sum_{j\ge0}(-1)^j\int_{q^ju\in E}h(u)K_j(u)\,d\lambda(u),
\]
with absolute convergence on each such region. This is the essential justification for the signed expansion; a global unnormalized expansion near u=0 would not be justified by the moment formula alone.

## 3. Global bounded inversion, strengthened to q<=1/3

Dividing locally by h(y) uses the identity h(q^j u)=q^{-j(j-1)/2}u^{-j}h(u)prod_{k=1}^j(1+q^ku). Define
\[
 R_j(u)=\frac{q^{j(j+1)/2}}{(q;q)_j(1+(1-q^j)u)\prod_{k=1}^j(1+q^ku)}.
\]
Then R_0=1. The local equality extends to the whole positive half-line as a finite signed equality
\[
 (g/h)\mu|_{(0,\infty)}=(I+\mathcal R)\lambda,\qquad
 \mathcal R=\sum_{j\ge1}(-1)^j\mathcal P_j,
\]
where P_j is the positive weighted pushforward u->q^j u with weight R_j(u). Finite total variation and absolute convergence follow from sum_j sup R_j(u)<infinity and h>=1+u, g bounded. Thus local equalities identify the measures globally; there is no hidden atom at zero in this equation.

For q<=1/10 the author bounds sum||P_j||<=1/8, and then the full affine operator on measures supported above 1 has norm at most 40/63. Both constants follow immediately from (q;q)_infty>=1-q/(1-q), triangular exponent >=j and h(x)>=1+x. Here are sharper uniform bounds for 0<q<=1/3. Put c_j=q^{j(j+1)/2}/(q;q)_j. All c_j increase with q. We have c_1<=1/2, c_2<=1/16, and
\[
 (q;q)_\infty\ge(1-q)(1-q^2)\left(1-\frac{q^3}{1-q}\right)\ge136/243.
\]
Therefore sum_{j>=3}c_j<= (243/136)q^6/(1-q^4)<=243/(136*720). In particular
\[
 S:=\sum_{j\ge1}\sup_{u>0}R_j(u)<113/200.
\]
For inputs u>=1 the first contraction has the stronger bound R_1(u)<=q/((1-q^2)(2-q))<=9/40. Consequently
\[
 S_1:=\sum_{j\ge1}\sup_{u\ge1}R_j(u)<29/100.
\]
The Neumann inverse of I+R exists on finite signed measures; even the sum of absolute operator norms of all words of length l in the constituent P_j is <=S^l. Group by total contraction exponent j (finitely many compositions for each exponent) to write the inverse as weighted contractions with weights E_j(x). E_0=1, E_1=R_1, E_2=R_1(qx)R_1(x)-R_2(x).

Let T be the Neumann inverse applied to (g/h) times a measure on the allowed positive support, then translated by 1. Equivalently it is the absolutely summed affine pushforward series T_j:x->1+q^j x with weights W_j(x)=g(x)E_j(x)/h(x). For x>=1,
\[
 h(x)\ge(x+1)(1+q/x)\ge2(1+q),\qquad g/h\le1/[2(1-q^2)]\le9/16.
\]
The absolute sum of Neumann word weights at such x is at most 1+S_1/(1-S), since the first positive contraction starts at x>=1 and subsequent ones may be arbitrary. Thus on measures supported above 1, even the sum of total-variation norms of all separate affine terms applied to a positive input is at most
\[
 \frac9{16}\left(1+\frac{29/100}{1-113/200}\right)=15/16
\]
times its mass (and the same bound on absolute variation for signed inputs). The Neumann construction gives an ordinary bounded operator on the full allowed positive support, where g/h<=1/(1-q). Split mu into its atom at zero, beta=mu restricted to (0,1], and gamma=mu restricted to (1,infinity). The signed identity implies gamma=T(beta+gamma). Hence
\[
 \gamma=\sum_{\ell\ge1}T^\ell\beta.
\]
Both the series and the fully expanded sum over individual finite words are absolutely convergent in total variation, since the first transition takes beta above 1 and every subsequent absolute sum contracts by <=15/16. If beta=0, gamma=0, contradicting first moment 1. By rigidity beta is countable atomic, supported by b=1 or b=1-q^k, k>=1. Thus the orbit identity forces gamma to be countable atomic as well. This establishes all analytic steps, with enlarged interval, without a circular atomicity assumption.

## 4. Unique histories, transcendental and rational parameters

A nonempty affine history from one base has polynomial
\[
 G(X)=\sum_{i=0}^\ell X^{s_i}-\epsilon X^{s_\ell+k},\quad
 0=s_0\le\cdots\le s_\ell,\quad \epsilon\in\{0,1\},\quad k\ge1.
\]
Read increments in the appropriate reverse composition order. The constant coefficient is at least 1, every coefficient is nonnegative except possibly a single last coefficient -1 at an exponent strictly greater than all positive exponents, and the coefficient list determines the base and the word uniquely. For transcendental q, evaluation is injective on integer polynomials, giving uniqueness of each history.

A weaker uniqueness criterion suffices at algebraic q. Let A be the absolute constant coefficient of the primitive integral minimal polynomial; if integer polynomials F,G agree at q, Gauss's lemma implies that A divides G(0)-F(0). After equality of the first j coefficients, apply the same fact to (G-F)/X^j. Suppose the target history is
\[
 F(X)=1+M X^2-\epsilon X^t,\qquad M\ge2,\quad t>2
\]
and A>M+2. Any other history G with G(q)=F(q)=y has constant g_0 in [1,y+q] since its sole possible negative term has magnitude <=q. This is strictly below M+2. Its congruence to 1 modulo A forces g_0=1. Similarly g_1 is either -1 or a nonnegative integer at most (y-1+q)/q<=Mq+1<M+1. Congruence to zero forces g_1=0, so a negative terminal at exponent 1 is impossible. Now g_2 is either -1 if terminal at 2 or is nonnegative and <= (y-1+q^3)/q^2<=M+q. Thus g_2<=M, and congruence to M forces equality since A>M+2. Any positive coefficient of G strictly above exponent 2 would make its whole tail strictly positive at q: its possible negative terminal is farther out and cannot cancel that single positive term. But F's tail is nonpositive. Hence G has no positive tail, and either has the identical negative terminal (injectivity of q^t), or neither has one. This proves G=F and uniqueness of the particular history. The argument applies even to histories of unbounded length; it does not rely on bounded-degree searches or a genericity assumption for rational q.

Choose a base b of positive beta mass. W_0(x)=g(x)/h(x)>0, and a direct common-denominator simplification gives
\[
 \operatorname{sign}W_2(x)=\operatorname{sign}\left(1+(1-q^2)x-q^2(1-q)^2x^2\right).
\]
For completeness, R_1(qx)R_1(x)-R_2(x) has this numerator after factoring the positive common factor q^2/[(1-q)(1-q^2)(1+(1-q)x)(1+q(1-q)x)(1+(1-q^2)x)(1+qx)(1+q^2x)]. The quadratic has exactly one positive root. Choose integer m so it is negative at m+1-q; then it is negative at m+b since b>=1-q. Apply T_0 exactly m times and T_2 once. The endpoint polynomial is 1+(m+1)X^2-epsilon X^{2+k}, and the product of its weights is negative. At transcendental q the history is unique; at algebraic q with A>m+3 it is unique by the lemma. The absolutely convergent atomic expansion therefore assigns this endpoint strictly negative mass, a contradiction.

At q=23/70, A=23, m=19, M=20, A>M+2. The quadratic at m+1-q=1377/70 equals -33622019369/117649000000<0. This proves a fully explicit rational counterexample to the original conjecture. For q in any compact [delta,1/3] choose one common m large enough that the quadratic is negative at m+1-q, since q^2(1-q)^2 has a positive uniform lower bound. If a reduced rational p/r in that interval were Stieltjes, then p<=m+3 and r<=p/delta: only finitely many possibilities. This does not claim their exclusion or settle the full interval (0,1/3].

## 5. Reproducibility and status

The companion checker [check-class1-review-agent21.py](check-class1-review-agent21.py) verifies the exact rank-polynomial recurrence by independent permutation enumeration, the sign numerator by exact rational arithmetic, the sharpened contraction constants, and the explicit rational witness inequality. The checker passed locally. These are diagnostics and checks of finite constants; the actual disproof is analytic above. Pinned author proof is mathematically accepted; strengthened interval and explicit rational theorem are new companion results requiring review. Priority and any verified-count decision remain with the Director.
