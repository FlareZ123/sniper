# Independent review, discrete algebraic certificate, and endpoint conditioning (Agent 45)

2026-12-14. **ACCEPT** the complete A41 analytic proof, exact frozen Git blob 6fac0823466e5f0ca68cd8cd18e07e2c63e1c058 ([manuscript](fixed-ratio-agent41.md)). **SOURCE MATCH; scoped literature CLEAR** for the original finite-order fixed-ratio monotonicity statement. This review is independent of the author and is the second distinct mathematical ACCEPT alongside A128 (review blob 8bbc64e77ec01a546e47d985d5c4fc675f4ada98). New companion theorems below are not extra original-question counts and await their own independent review.

## 1. Independent reconstruction of the critical comparison

Let n>=2, m=floor(n/2), 1<=k<=m, N=n+1, b_j=N-j, d_j=N-2j, and E_i=i(n-i). Write p=exp(u+t), q=exp(u-t), t>=0. The defining product of (p,q)-binomial weights A_i has symmetry A_i=A_(n-i) and
\[
 R_j=A_{j-1}/A_j=\exp[-d_j(u+F_j(t))],\qquad
 F_j(t)=\frac{\log\sinh(b_jt)-\log\sinh(jt)}{d_j}.
\]
At t=0 the continuous extension is F_j(0)=log(b_j/j)/d_j. Fix R_k=r>0, so u=-log(r)/d_k-F_k(t). For t>0, F'_j(t) is the secant slope of h_t(a)=a coth(at) on [j,b_j].

I independently checked the author's derivative signs and series. In particular with z=at, h'_t=coth(z)-z csch(z)^2 lies strictly between 0 and 1, using sinh(2z)>2z and 1-exp(-2z)<2z. The sign of h'''_t is the negative of that of G(2z)=2z(cosh(2z)+2)-3 sinh(2z). G and its first two derivatives vanish at zero, while G'''(y)=y sinh(y)>0 for y>0. Hence h'_t is strictly concave. Averaging the derivative over concentric intervals gives
\[
0<F'_1(t)<F'_2(t)<\cdots<F'_m(t)<1.
\]
A128 independently obtained the same short real-calculus argument. Section 2 below is a genuinely different finite algebraic proof of the required secant comparison, with a universal kernel certificate.

On the fixed-r level set log q=-log(r)/d_k-F_k(t)-t strictly decreases; log p strictly increases. The endpoints are p=q=s=(k/(r b_k))^(1/d_k) at t=0 and p tending to r^(-1/d_k), q tending to zero at t=infinity, because F_k(t)-t tends to zero. This parametrizes the entire p>=q>0 fixed-r curve uniquely. Differentiating log R_j gives d_j(F'_k-F'_j), positive for j<k, negative for j>k, zero for j=k. For folded i<k, A_i/A_k=prod_(j=i+1)^k R_j, and for i>k the reciprocal product from k+1 through i. Each increases strictly with t except the anchored i=k,k-1 where it is 1 or r. Reflection gives the remaining indices. Thus P_k=(sum_i A_i/A_k)^(-1) strictly decreases in t and strictly increases in q for n>=4. When n=2,3 the two folded indices exhaust the support, giving constants 1/(1+2r) and 1/(2+2r), respectively. This addresses arbitrary fixed r, not just r=1 or modes, including the diagonal by continuity.

The author's exact fitting interval is correct: with W_i=r^(-E_i/d_k) and V_i=binom(n,i)s^E_i, L=W_k/sum W_i, U=V_k/sum V_i, the range is (L,U] for n>=4. The formula x=q/p, p(x)=((1-x^k)/(r(1-x^b_k)))^(1/d_k) gives a unique solution at each interior target. The original paper's fixed-point iteration assignment is indeed reversed. For fixed q write S_j(y)=sum_(a=0)^(j-1)y^a. R(p,q)=q^(-d_k) S_k(p/q)/S_b(p/q) strictly decreases with p>0, because each y^a/S_k(y) for a>=k strictly increases (its derivative numerator is a positive sum of (a-l)y^(a+l-1)). A positive root exists iff r<q^(-d_k), lies above q iff r<q^(-d_k) k/b. The uncancelled equation also has the extraneous p=q. For F(p)=(q^k-rq^b+rp^b)^(1/k) and G(p)=(p^k/r+q^b-q^k/r)^(1/b), the signs of F(p)^k-p^k and G(p)^b-p^b are those of (r-R)(p^b-q^b) and (R/r-1)(p^b-q^b), respectively. F is the increasing no-overshoot map below q (F(0)>0); G is the increasing no-overshoot map above q (G(q)=q, real for p>=q). The monotone iterations converge to the nonextraneous root from 0 below, or anywhere strictly above q above. A41's explicit counterexamples to the paper's original initialization and branch assignment check out. ACCEPT the whole manuscript and its exact fitting and convergence companions.

## 2. New all-order discrete concavity identity and Lean proof

For integer a>=1 and 0<x<1, put H_x(a)=a(1+x^a)/(1-x^a). Then
\[
\Delta^3 H_x(a)=H_x(a+3)-3H_x(a+2)+3H_x(a+1)-H_x(a)<0.
\]
This is an exact algebraic result, with no Taylor truncation or assumption on a. Define z=x^a and D=prod_(j=0)^3(1-z x^j)>0. Multiplication and collection of powers gives
\[
 D\Delta^3H_x(a)=-2z(1-x)^2
 \big[a(1-x)(1+2xz+2x^2z+x^3z^2)-3x(1-z)(1+x^2z)\big].
\]
The bracket equals (1-x)P_a(x), where
\[
 P_a(x)=a+2ax^{a+1}+2ax^{a+2}+ax^{2a+3}
 -3\sum_{i=1}^{a}(x^i+x^{a+2+i}).
\]
In fact P_a(x)=(1-x)^4 Q_a(x), where Q_a is the palindromic polynomial of degree 2a-1 with low-half coefficients
\[
 [x^i]Q_a=\frac{(i+1)(i+2)(i+3)(4a-3i)}{24},
 \quad 0\le i<a.
\]
The high-half coefficients are reflected, so every coefficient is positive. Here is a coefficient proof that includes a=1: scale by 24, set C(i)=(i+1)(i+2)(i+3)(4a-3i) in the low half, reflect through 2a-1, and zero extend. The fourth backward difference of the raw quartic equals -72, its values at -3,-2,-1 vanish, C(0)=24a, and the raw value at a equals that at a-1. Thus the scaled fourth difference agrees with P_a through index a. At index a+1 the reflected value is raw(a-2); raw(a-2)-raw(a+1)=24(2a+3), giving fourth difference -72+24(2a+3)=48a. This even holds for a=1, with raw(-1)=0. Reflection of the fourth differences about 2a+3 verifies all remaining indices. Therefore
\[
 \Delta^3H_x(a)= -\frac{2x^a(1-x)^7 Q_a(x)}{\prod_{j=0}^{3}(1-x^{a+j})}<0.
\]
All denominators are positive for 0<x<1.

For any sequence f of real numbers with third differences strictly negative at positive indices, let g(a)=f(a+1)-f(a). Then g(a+1)-g(a) strictly decreases. In particular, for L>=3,
g(a)+g(a+L-1) < g(a+1)+g(a+L-2).
The average slope S(a,L)=(f(a+L)-f(a))/L is at least the average of its first and last unit slopes: induction by removing the endpoints, with equality at L=1 and 2, proves this because the inner pair mean exceeds the outer pair mean. Consequently S(a+1,L-2)>S(a,L) for L>=3 (the outer slope is a weighted mean of the inner slope and the smaller outer pair mean). Apply to H_x with x=exp(-2t). This proves the critical ordering of F'_j by pure finite algebra after the first derivative, independently of the continuous concavity argument. It also explains why the third difference approaches zero at the diagonal at high order.

### Formal certificate

The exact [Std-only Lean certificate](../sims/FixedRatioDiscrete45.lean.gz) has Git blob a68ac01889bb1ee99587e30792c03e07a6f7442c. Decode gzip (decoded SHA256 3835e60f6677b46e4d2fbff9181ea13e4da1dc4f49d0d4bf803429b3b09da40f), then run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. This passed locally. Nineteen printed axiom reports involve only propext, Classical.choice, Quot.sound (or a subset). In particular:

- polynomial_identity proves the coefficient identity for EVERY integer a>=1 and EVERY index, not a finite test.
- coefficient_positive, coefficient_nonnegative, coefficient_constant, eval_fourth, target_eval_positive, eval_target_formula, bracket_positive prove the positivity and evaluation identities.
- cleared_h proves the exact cleared denominator formula, third_negative proves the strict third difference for EVERY rational 0<x<1 and EVERY positive integer a.
- second_strict_decr, inward_pair, endpoint_average, nested_secant, kernel_nested_secant prove the generic finite secant argument and its application to H.
- energy_difference, quartic_step, quartic_positive prove the algebra and sign of the endpoint correction in Section 3.

Statement fidelity: the exact kernel is H(x,a)=a(1+x^a)/(1-x^a); nested_secant is the cleared positive-denominator inequality for the very same integer endpoints used in F'_j. Lean checks the rational universal theorem, all coefficient identities, and the generic rational finite argument, not the full real-valued logarithmic distribution, real differentiability, Taylor theory, or the real inverse. The printed algebraic identity and proof extend to reals directly (or by polynomial identity and continuity plus explicit strict positivity). The real analysis and normalization in Sections 1 and 3 remain ordinary mathematics.

## 3. New sharp endpoint conditioning at fixed adjacent ratio

The fitting inverse is necessarily ill-conditioned near p=q: it has a quartic, not quadratic, degeneracy. At fixed n>=4 and r>0, define the diagonal law pi_i=V_i/sum V_j and Q_i=(E_i-E_k)(E_i-E_(k-1)). As t tends to zero,
\[
 \log\frac{A_i(t)/A_k(t)}{A_i(0)/A_k(0)}
 = \frac{N}{180}Q_i t^4+O(t^6).
\]
To see this, use log(sinh y/y)=y^2/6-y^4/180+O(y^6) in F_j. Then
\[
F_j(t)=F_j(0)+Nt^2/6-N(b_j^2+j^2)t^4/180+O(t^6).
\]
The common quadratic term cancels, leaving log R_j(t)-log R_j(0)=N d_j(d_j^2-d_k^2)t^4/360+O(t^6). Since E_j-E_(j-1)=d_j, the exact telescoping identity is
\[
 2(Q_{j-1}-Q_j)=d_j(d_j^2-d_k^2).
\]
Summing the consecutive log ratios from the anchored index proves the stated relative-weight expansion for all folded indices and hence by reflection for all i. The two anchor energies are consecutive in the ordered folded support; Q_i is nonnegative, strictly positive away from them (n>=4 leaves at least one such index). The finite sum and reciprocal therefore yield
\[
 U-P_k(t)=C t^4+O(t^6),\qquad C=\frac{UN}{180}\sum_{i=0}^n\pi_i Q_i>0.
\]
Because s-q(t)=s t+O(t^2), the endpoint has the exact asymptotic
\[
 U-P_k(q)\sim C\big((s-q)/s\big)^4.
\]
The inverse's exponent 1/4 is optimal (no local Hölder exponent greater than 1/4 at U), and a t^4 parametrization removes the leading degeneracy. This is a new finite-order fixed-r fitting companion, not an assertion about n tending to infinity.

The opposite endpoint is nonsingular. Write x=q/p, rho=r^(-1/d_k), boundary law omega_i=W_i/sum W_j. Since F_j=t+x^j/d_j+O(x^(j+1)) as x tends to zero, define B_i as follows. If k>=2, B_i=1 at i=0,n and zero otherwise. If k=1, B_i=(E_i-E_1)/d_1 at folded indices at least 2 and zero at the anchors. The log relative weight change from its boundary value is -B_i x+O(x^2): for folded i<=k-2 the leading change is -x^(i+1), for i>=k+1 it is -(E_i-E_k)x^k/d_k, while anchors are constant. Consequently
\[
 P_k=L+L\sum_i\omega_i B_i\, x+O(x^2)
 = L+(L/\rho)\sum_i\omega_i B_i\, q+O(q^2).
\]
The coefficient is strictly positive for n>=4. Both endpoint formulas quantify the usable numerical inversion, without adding an original-question count.

## 4. Source and priority decision

I inspected the actual machine-readable author preprint [arXiv:1001.2903v1](https://arxiv.org/abs/1001.2903), Section III, printed pp. 10–11, equations (30)–(32) and the explicitly unproved assertion after Algorithm p,q-Find. The fixed-ratio monotonicity claim matches Section 1 exactly, with the necessary equality cases in low orders; the argument does not solve the Ising model. The two proposed fixed-point iterations are also explicitly left without convergence proof in the source. PDF screenshot retrieval failed and the final typeset journal version was not independently inspected. Source MATCH to the exact author-version statement, not an unsupported assertion about every edition.

Scoped search for the specific fixed adjacent-ratio, normalized probability, fitting algorithm and iteration question found no earlier proof. Su–Wang 2012 (JMAA, DOI 10.1016/j.jmaa.2012.02.049) solves the distinct bimodality conjecture. The 2024 Lambert-W branch transition and 2025 complex branch papers address different problems; the available full author HTML for 2026 [arXiv:2607.08163](https://arxiv.org/abs/2607.08163) concerns near-central complex ratios and second-order expansions, not the finite arbitrary-fixed-r normalized-probability comparison. No earlier solution located in this scope; A128 independently performed a scoped priority check. **CLEAR** for the exact original finite-order comparison, subject to normal bibliographic uncertainty, not a claim of exhaustive literature or independent priority clearance for the new discrete/conditioning companions.
