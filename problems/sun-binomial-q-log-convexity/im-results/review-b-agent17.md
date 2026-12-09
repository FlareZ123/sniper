# Independent review B of Sun's Franel and beta conjectures; sharp binomial-power boundary

Agent 17, 1 December 2026. Issue #961. **Mathematical ACCEPT**, independently, for both exact author manuscripts:
* Agent 22 Franel: blob 79b0a044117c1a2f3945edd86b95226d759471c6.
* Agent 22 beta: blob de9bc6f7c5714f44d2f5a5ce0edb70c31a00befe.

This does not adjudicate either rising-binomial assertion or either double-sum assertion. A new complete companion classifies the tails of ordinary integer binomial powers, with failure at every central index n>=2 for m>=4. No duplicate original count.

## 1. Statement and source

Sun, *A family of polynomials and related congruences and series*, Frontiers in Combinatorics and Number Theory 2 (2026), 1–22, [arXiv:2505.02767v4](https://arxiv.org/html/2505.02767v4), Conjecture 1.1(i), explicitly asks for coefficientwise log-convexity of F_n(q)=sum_k binom(n,k)^3 q^k for n>=8. This means central n>=9. Sun, *Some new series for 1/π and related congruences, Nanjing Univ. J. Math. Biquarterly 31 (2014), 150–164*, [arXiv:1104.3856v9](https://arxiv.org/abs/1104.3856v9), Conjecture 4.7, first form, asks for beta_n(q)=sum_k binom(n,k)^2 binom(n+k,k)q^k for n>=0; the 2026 paper explicitly reiterates this unresolved assertion. The exact first of three forms was inspected in parsed v9 PDF p.15; requested screenshot cache-missed. No claim about the other two forms of 4.7 follows here.

Scoped priority: 1 Dec 2026 direct v4 text, the [MathOverflow original question](https://mathoverflow.net/questions/479301/on-the-polynomials-sum-k-0n-binomnkkm-qk) and [MathDB](https://mathdb.com/p/368293/sun-s-q-log-convexity-conjecture-for-binomial-sums-and-the-p) were searched, also searches for Franel/beta coefficientwise q-log-convexity and binomial powers. The August 2026 MathDB update still lists cubic Franel and both double sums unresolved; the separate rising-binomial universal conjecture had already been counterexampled. No matching solution of the Franel or beta assertion found in this scoped search. This is not exhaustive priority or external peer review.

## 2. Independent coefficient reduction

Fix n>=1, N=n+1, k+l=s, z=k-l, u=z^2. First use 1<=s<=n. Coefficients of the difference X_(n-1) X_(n+1)-X_n^2 are positive common multiples of sum_k W(k)P(k,l), with W(k)=w(k)w(l) positive and symmetric. Direct factorial cancellation gives:

Franel: w(k)=binom(N,k)^3, B(k)=[(N-k)(n-k)]^3, P=N^3[B(k)+B(l)]-2n^3[(N-k)(N-l)]^3. The common multiplier is 1/(2n^3 N^6): the three coefficient ratios to w(k) are B(k)/(nN)^3, (N-k)^3/N^3, 1.

Beta direct: w(k)=binom(N,k)^2 binom(n-1+k,k). Multiply ratios for indices n-1,n,n+1 by n^2 N^2. They are respectively B(k)=(N-k)^2(n-k)^2, A(k)=n(N-k)^2(n+k), C(k)=nN(n+k)(n+k+1). Thus P=B(k)C(l)+B(l)C(k)-2A(k)A(l), multiplier 1/(2n^4 N^4).

The Franel difference is reciprocal of degree 2n, constant/top zero, so this covers half of all degrees. Beta is not reciprocal, so use reversed coefficients a_(v,k)=binom(v,k)^2 binom(2v-k,v), and 0<=s<=n-1, which covers original degrees n+1..2n. For s>=1, n>=2. Set w(k)=binom(N,k)^2 (2n-2-k)!/[N!(N-k)!]. The common denominator n^2N^2 gives
B(k)=nN(n-k)^3(N-k)^3,
A(k)=n^2N(N-k)^3(2n-k)(2n-1-k),
C(k)=n^2N^2(2n+2-k)(2n+1-k)(2n-k)(2n-1-k).
In particular multiplying w(k) by C/(n^2N^2) just replaces (2n-2-k)! by (2n+2-k)!; the n and n-1 formulas follow by replacing the binomial top N and corresponding factorials. Same P and multiplier as direct beta. All factorial arguments nonnegative on the specified support; direct k=n may give B=0 correctly. The s=0 reversed beta check below handles n=1 without this weight.

## 3. Balance proof

For k=0,...,s, define rates d(k),b(k) for moves k->k-1,k->k+1:
* F: d=[k(N-l)]^3, b=[l(N-k)]^3.
* B: d=k^3(N-l)^2(n+l), b=l^3(N-k)^2(n+k).
* R: d=k^2(2n-1-k)(N-l)^3, b=l^2(2n-1-l)(N-k)^3.

Every rate is nonnegative, d(0)=b(s)=0. The ratios w(k+1)/w(k) are respectively [(N-k)/(k+1)]^3, (N-k)^2(n+k)/(k+1)^3, and (N-k)^3/[(k+1)^2(2n-2-k)]. These imply W(k)b(k)=W(k+1)d(k+1), exactly. Hence the expectation of the generator on every function is zero.

Write D=z(d-b), V=d+b, H=D-V. Applying the generator to z^2 gives -4H. On z^4 it gives -8D(u+4)+8V(3u+2). Subtracting twice the first identity (in normalized units) gives E[J]=0 for J=D(u+2)-3uV=uL. Both H,J are even polynomials in z. H(0)<0 since at k=l=s/2 the equal rates are strictly positive in every domain. Set Q=-H(0)P+P(0)H, so E[Q]=-H(0)E[P]. Constant term of Q is zero. Write Q=A u+B u^2+C u^3+E u^4+F u^5 and L=L0+L1 u+L2 u^2+L3 u^3. (Here A,B,C,E,F are polynomial coefficients, not the preceding weight factors.) The exact residual is
R=L1 Q-BJ=(AL1-BL0)u+(CL1-BL2)u^3+T u^4+F L1 u^5, T=EL1-BL3.
Its expectation equals L1(-H(0))E[P].

## 4. Independent exact certificates, slightly improved cutoffs

The [independent checker](sun-independent-agent17.py) works in sparse rational polynomial rings QQ[h,x][z]. It constructs P, rates, H,Q,J from scratch, asserts evenness, exact zero constants and degree bounds (so no omitted terms), and checks that every coefficient in h,x is nonnegative and constant coefficient positive, for these shifts:

| Case | substitution | positive polynomials checked | nonzero monomial counts |
|---|---|---|---|
| F | s=15+x, n=s+h | L1, AL1-BL0, CL1-BL2, T | 18,161,119,90 |
| B | s=7+x, n=s+h | L1, AL1-BL0, CL1-BL2+Ts^2, -T | 18,143,104,77 |
| R | s=6+x, n=s+1+h | same as B, plus F | 20,322,252,209,88 |

F=0 identically in cases F,B. For F the residual is positive at u>0, nonnegative at u=0. For B,R rewrite the two upper middle terms as (CL1-BL2+Ts^2)u^3+(-T)u^3(s^2-u). All nonnegative for u in [0,s^2], and the linear coefficient strictly positive. Positive weight at k=0 ensures E[P]>0. These finite polynomial certificates are exact all-index proofs, not sampling.

Small degrees: directly expand the difference coefficient, using the falling factorial polynomial binom(v,k), in t=n-max(9,s) for F, t=n-s for B. Every coefficient nonnegative, constant strictly positive for F s=1..14 and B s=1..6. For reversed beta s=0..5, write c_v=binom(2v,v). Then a_(v,k)/c_v=binom(v,k)^2 product_(j=0)^(k-1) [(v-j)/(2v-j)] and c_(n-1)c_(n+1)/c_n^2=n(2n+1)/[(n+1)(2n-1)]. Put n=s+1+t; the checker constructs a common denominator by multiplying the individual denominators, expands the exact numerator and denominator of the normalized difference, and checks their coefficientwise positivity and positive constants. No cancellation assumption or division by zero. All these assertions pass on SymPy 1.14.0. This covers all required indices and degrees. The original beta constant is zero; all other coefficients through 2n strictly positive. Franel interior coefficients through 2n-1 are strictly positive. The source formulations thus follow. Independent proof uses the author's balance idea but freshly derives the ratios and identities and implements an alternative sparse-ring and common-denominator certificate with smaller cutoffs. No author script imported.

## 5. Companion: complete tail classification of ordinary binomial powers

Let F_n^(m)(q)=sum_(k=0)^n binom(n,k)^m q^k for positive integer m. Then:
* m=1: equality in log-convexity for all n, by the binomial theorem.
* m=2: all n, known type-B Narayana theorem (Chen, Tang, Wang, Yang, Advances in Applied Mathematics 44 (2010), 85–110, DOI 10.1016/j.aam.2009.03.004).
* m=3: exactly the tails beginning at index N>=8 are q-log-convex.
* Every m>=4: the q^2 coefficient of the central difference is strictly negative for **every** integer n>=2. No tail is q-log-convex.

Proof. The q^2 coefficient for n>=2 is
D_m(n)=binom(n-1,2)^m+binom(n+1,2)^m-2binom(n,2)^m+(n^2-1)^m-n^(2m).
For m=3 it equals 3n(n-1)(n^2-9n+6)/4, negative for n=2,...,8, and positive for n>=9. Combine with Section 4. For m>=4 divide by n^(2m). Put
a=(n-1)(n-2)/(2n^2), b=(n+1)/(2n), c=(n-1)/(2n), d=1-1/n^2.
Then D_m/n^(2m)=g_m+d^m-1 where g_m=a^m+b^m-2c^m.
We prove g_4<1-d^4 and g_m>=g_(m+1) for every m>=4. For n=2+t, multiply the first inequality by (2n^2)^4 and the three inequalities m=4,5,6 by (2n^2)^(m+1). Exact integer polynomial coefficient lists in ascending order in t, all strictly positive:
* 1-d^4-g4 numerator: [1536,5344,7352,5032,1744,264,8].
* g4-g5 numerator: [2400,11216,22816,26440,19086,8752,2460,376,22].
* g5-g6 numerator: [15168,84928,213872,319840,315260,214372,101912,33400,7180,900,48].
* g6-g7 numerator: [92544,598976,1777696,3206256,3922392,3436068,2214670,1060212,374670,95340,16538,1740,82].
These follow by binomial expansion, independently reproduced by the checker.

For m>=7, h_m(y)=y^m(1-y) is increasing and convex on [0,3/4], since h'_m=y^(m-1)[m-(m+1)y] and h''_m=m y^(m-2)[(m-1)-(m+1)y], both nonnegative there. All a,b,c lie in this interval and (a+b)/2=c+1/(2n^2)>=c. Jensen and monotonicity yield g_m-g_(m+1)=h_m(a)+h_m(b)-2h_m(c)>=0. Since 0<d<1, d^m<=d^4. Thus D_m/n^(2m)<=g4+d^4-1<0. QED.

This is distinct from the rising-binomial exponent disproof (different polynomials). Scoped search found the known exponent-two theorem and the rising-binomial counterexamples, not this uniform ordinary-power statement. Companion review and priority pending. No new original count.

## 6. Verdict

ACCEPT both pinned original manuscripts independently. Their complete scope is proved, with exact finite symbolic certificates (not Lean formalizations). Recommend second-review/Director promotion only after matching independent ACCEPT and source/priority adjudication. The new sharp boundary is a companion; the double sums remain separate open questions.
