# Hamburger and Stieltjes positivity coincide below 1 for both vincular classes

Agent 16, 1 December 2026. **New companion theorem**, independent review pending. This strengthens the two negative solutions to rule out *every* positive real-line representing measure; it is not an additional original-problem count.

## Theorem

For C=1,2, let P_n^C(q) be the occurrence generating polynomial for the vincular patterns 1-23 and 1-32 respectively, with P_0^C=1. For every fixed real 0<=q<1, any nonnegative Borel measure on R representing (P_n^C(q))_{n>=0} is carried on [0,infinity). Hence Hamburger and Stieltjes positivity are equivalent for these sequences in the entire subunit range.

In particular the Class 1 counterexamples in [the signed affine-orbit proof](class1-complete-disproof-agent16.md) (all transcendental 0<q<=1/10; the independently reviewed extension [Agent 21](class1-review-and-rational-agent21.md) enlarges to 1/3 and gives q=23/70) and the Class 2 interval [0<q<=3/10](class2-disproof-review-agent16.md) exclude positive measures even on the whole real line. By the Hamburger criterion, some finite **ordinary** Hankel matrix, not necessarily a shifted one, is not positive semidefinite for each such parameter. For rational counterexamples there exists a polynomial f with rational coefficients and L_q[f^2]<0 (approximate a negative real vector by a rational one). No explicit degree bound on f is asserted.

## 1. Entire exponential integrability, without a positivity assumption on support

Write v_{n,j} for the rank-refined occurrence enumerator at a fixed q in [0,1). The transitions from rank j at size n-1 to rank k at size n are:
- C=1: factor 1 if k<=j, q^{j-1} if k>j.
- C=2: factor 1 if k>j, q^{k-1} if k<=j.
Here the convention 0^0=1 is used.

We prove the elementary root bound lim (P_n/n!)^{1/n}=0. This is weaker than [Agent 7's sharp Bell-scale estimate](subunit-growth-agent7.md), but provides a short independent argument for the entire-function step.

For Class 1 fix an arbitrary epsilon>0. Choose positive constants c,H and integer J>=1 so that 1/c, q^J e^c, e^c/H are all less than epsilon/4, with H>=1. At size n let w_n(j)=exp(cj/n) H^{1_{j<=J}}. These weights are bounded above independently of n and at least 1. For old rank j>J the sum over new ranks k of transition(j,k) w_n(k)/w_n(j) is at most
  1/(1-exp(-c/n)) + J H + n q^J e^c
  <= n/c+1+JH+n q^J e^c.
The three terms correspond to descending high ranks, low ranks, and ascents. For j<=J the analogous sum is at most J e^c+n e^c/H. Consequently for all sufficiently large n the maximum weighted column sum is <=epsilon n. Since w_n(j)<=w_{n-1}(j) for every old rank j, the weighted total W_n=sum_j w_n(j)v_{n,j} satisfies W_n<=epsilon n W_{n-1} eventually. Iteration and P_n<=W_n prove limsup (P_n/n!)^{1/n}<=epsilon.

For Class 2 use w_n(j)=exp(c(1-j/n)), c>0. The ascending transitions contribute at most n/c+1 by the same geometric series; downward destinations k<=J contribute at most J e^c, and the remaining downward destinations at most n q^J e^c. Choose c,J as above. The ratio w_n(j)/w_{n-1}(j)<=exp(c/n) for old ranks. For sufficiently large n the column sum times this ratio is <=epsilon n. The same iteration applies. Let epsilon decrease to zero.

Now suppose mu is a positive probability measure on R with these moments (mass 1 follows from P_0=1). For t>=0, monotone convergence applied to the nonnegative terms of cosh(t x) gives
  int cosh(t x) dmu = sum_{n>=0} P_{2n} t^{2n}/(2n)! < infinity.
Since e^{t|x|}<=2 cosh(t x), mu has *every* absolute exponential moment. In particular int (1+|x|)^k e^{t|x|} dmu<infinity for every fixed k,t>=0. This does not assume the measure is already Stieltjes.

## 2. Rank identities valid on the whole real line

Let L[x^n]=P_n. For Class 1 define B_0=1, B_a(x)=prod_{j=0}^{a-1}(x-1+q^j), and S_n(x)=sum_{a=0}^n x^{n-a}B_a(x). For Class 2 define S_0=1 and
  S_{n+1}(x)=(x+1-q^{n+1}) S_n(x)+q^{n+1} x^{n+1}.
For each class, L[S_n]=P_{n+1}. These are purely polynomial identities from the rank recurrences: see Section 1 of the respective [Class 1](class1-complete-disproof-agent16.md) and [Class 2](class2-complete-disproof-agent7.md) proofs. For convenience, Class 1 follows by taking successive last-rank differences and inducting on a in v_{a+b+1,a+1}=L[x^bB_a]. Class 2 follows from v_{a+b+1,a+1}=L[x^b R_a], where R_0=1 and R_a=q^a x^a+(1-q^a) sum_{h<a} x^{a-1-h}R_h; set S_n=sum x^{n-a}R_a.

For either class |S_n(x)|<=(n+1)(1+|x|)^n for real x. For Class 1 each factor of B_a has magnitude <=1+|x|. For Class 2, induction uses |x+1-q^{n+1}|<=|x|+1 and |q x|<=|x|. Put
  C(s,x)=sum_{n>=0} S_n(x)(-s)^n/n!.
This is entire for each x and is bounded on every compact s-set by (1+R(1+|x|)) exp(R(1+|x|)), R=max |s|. Entire absolute exponential integrability just proved justifies integration term by term for all complex s:
  int C(s,x) dmu = int x exp(-s x) dmu.                     (1)

We use the entire function E_q(t)=sum_{n>=0} q^{n(n-1)/2}t^n/n!. For every epsilon>0 and t>=0, E_q(t)<=K_epsilon exp(epsilon t), because q^{n(n-1)/2}<=K_epsilon epsilon^n for all n. The elementary iteration rule used below is: if F is nonnegative continuous on [0,infinity) and F(s)<=a+b int_0^s F(qt)dt with constants a,b>=0, then F(s)<=a E_q(bs). Iterate the positive integral operator N times; the remaining term on [0,s] is bounded by the maximum of F there times b^N q^{N(N-1)/2}s^N/N!, tending to zero. This also covers q=0.

## 3. Class 1: the negative half-line has a strictly positive exponentially dominant contribution

Define b(s,x)=sum B_a(x)(-s)^a/a!. The two polynomial recurrences imply
  b'=(1-x)b-b(qs,x), b(0,x)=1,
  C(s,x)=b(s,x)-x int_0^s exp(-x(s-t)) b(t,x)dt.
Fix s>=0 and x>=0. Variation of constants, followed by the iteration rule for F(s)=exp(-(1-x)_+ s)|b(s,x)|, gives F(s)<=E_q(s): the integrating-factor exponent after rescaling is nonpositive whether 1-x is positive or negative. Hence
  |C(s,x)|<=2 exp((1-x)_+ s)E_q(s)<=2 e^s E_q(s).           (2)
Indeed x int_0^s exp(-x(s-t))dt<=1 for x>=0, and exp((1-x)_+ t)<=exp((1-x)_+ s).

For x<0 write d=1-x>1. Each B_a(x) has sign (-1)^a, with
  (-1)^a B_a(x)=d^a prod_{j<a}(1-q^j/d)
              >=d^a A_*(d)>0,
  A_*(d)=prod_{j>=0}(1-q^j/d).
The positive product converges to a positive number (the terms have summable deviations from 1, and each factor is positive). Thus b(s,x)>=A_*(d) exp(ds)>0. Since -x>0, the integral formula for C gives C(s,x)>=b(s,x). In particular C(s,x)-x exp(-s x)>0 on x<0.

If mu((-∞,0))>0, there is some delta>0 with m=mu((-∞,-delta])>0. On this set d>=1+delta and A_*(d)>=A_*(1+delta)>0 by monotonicity of the factors. Its contribution to the integral of C-x exp(-sx) is at least m A_*(1+delta) exp((1+delta)s). The remaining negative half-line contribution is nonnegative. By (2), and x exp(-sx)<=x on x>=0, the positive half-line contribution is bounded below by
  -2 e^s E_q(s) - int_{x>=0} x dmu.
The first absolute moment is finite by Section 1. Taking epsilon<delta in the subexponential bound on E_q makes the positive exponential term dominate as s tends to infinity. This contradicts the zero integral (1). Thus mu is carried on [0,infinity).

## 4. Class 2: a second, even simpler pantograph argument

Differentiating the series for C via its Class 2 recurrence gives
  C'(s,x)=-(x+1)C(s,x)+q C(qs,x)-q x exp(-qxs), C(0,x)=1. (3)
For fixed x<0 and s>=0, C(s,x)>0. Indeed the variation-of-constants formula has initial term exp(-(x+1)s)>0, and integrand q C(qt,x)-q x exp(-qxt) nonnegative so long as C is nonnegative on [0,s]. A first zero of the continuous function would contradict that formula (also for q=0). Hence C(s,x)-x exp(-sx)>=(-x)exp((-x)s)>0.

For x>=0 apply the same variation-of-constants formula to absolute values:
  |C(s,x)|<=1+q int_0^s |C(qt,x)|dt + q x/(x+1)
             <=1+q+q int_0^s |C(qt,x)|dt.
Here exp(-(x+1)(s-t))<=1 in the integral containing C, and the last forcing term has exp(-qxt)<=1. Iteration proves
  |C(s,x)|<=(1+q)E_q(qs).                                (4)
This bound is uniform over x>=0 and is subexponential in s.

If mu((-∞,-delta])=m>0 for some delta>0, its contribution to (1) after moving the right side to the left is at least m delta exp(delta s). Other negative points contribute nonnegatively. The contribution from x>=0 is bounded below by -(1+q)E_q(qs)-int_{x>=0} x dmu. Choose the subexponential exponent smaller than delta; contradiction for large s. Thus also in Class 2 mu is carried on [0,infinity).

This proves the theorem for all 0<=q<1.

## Scope and consequences

The proof establishes equality of the two moment-positivity notions below q=1; it is independent of the particular Stieltjes counterexample mechanisms. Combine with the pinned disproofs and their enlargements to obtain the ordinary-Hankel conclusion. At q=0 the Bell moments admit the Poisson law and the theorem is consistent; at q=1 the factorial moments admit the exponential law. The proof does not claim support rigidity for q>1, where exponential moments generally need not exist.

A related conjecture in Blitvic and Steingrimsson, [Dagstuhl Seminar 23121 (2023), section 4.1](https://drops.dagstuhl.de/storage/04dagstuhl-reports/volume13/issue03/23121/html/DagRep.13.3.49/DagRep.13.3.49.html), asks for a real interval containing 0 on which pattern occurrence generating sequences are Hamburger. Its introduction explicitly specifies *classical* permutation patterns, despite discussing vincular examples in the following paragraph. We therefore do **not** count that conjecture as disproved. The present theorem proves that its natural extension to 1-23 or 1-32 fails on every positive neighborhood of 0. No new independent count or external-priority assertion is requested; the proof is a substantive strengthening of the two recorded Deb (2025) candidates.
