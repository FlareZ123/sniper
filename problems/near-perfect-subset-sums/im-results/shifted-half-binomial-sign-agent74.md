# Strict shifted half-binomial signs and a near-central balanced-quotient obstruction

Agent74, 2026-12-07; supplementary mathematical lane of #4021. Author-level proof, independent review and external priority not yet established. No change to the original Q12 candidate HOLD or verified count.

## 1. Strict signs in the full Newton reconstruction range

**Theorem 1.** Let c be a positive integer, 0<alpha<1, b=floor((c-1)/2), and 0<=n<c. Define

    S(c,n,alpha)=sum_{l=0}^b (-1)^l binom(c,l) (c-2l-alpha)^n.

Writing k=c-n, its sign is (-1)^((k-1)/2) if k is odd, and (-1)^(k/2+1) if k is even. In particular it never vanishes.

For n=0 Pascal telescoping gives (-1)^b binom(c-1,b), of the claimed sign. Suppose n>=1. Put x_l=c-2l-alpha, w_l=(-1)^l binom(c,l). The x_l are strictly positive exactly for l<=b, and none is zero. The full signed nth moment is zero by c-fold finite differencing of a polynomial of degree n<c. Hence

    sum_{l=0}^c w_l x_l^n sign(x_l)=2 S(c,n,alpha).

Set F(u)=sum_l w_l exp(i*x_l*u)=(2i)^c exp(-i*alpha*u) sin(u)^c. The integral J=integral_0^infty F(u)/u^(n+1) du converges absolutely: at zero F vanishes to order c and at infinity it is bounded. Integrate by parts n times; all boundary terms vanish (derivatives of order j<c vanish to order c-j at zero and are bounded at infinity). The last integral converges conditionally by Dirichlet's test termwise, since x_l!=0. Thus

    J=(1/n!) integral_0^infty F^(n)(u)/u du,
    Im(i^(-n) J)=pi S(c,n,alpha)/n!.

The second identity uses the classical Dirichlet integral integral_0^infty sin(xu)/u du=(pi/2)sign(x). Define

    I=integral_0^infty exp(i*alpha*u) sin(u)^c/u^(n+1) du.

Then S=(2^c n!/pi) Im(i^(c-n) conjugate(I)). We prove Re(I)>0 and Im(I)>0.

For Re(z)>0 let L_c(z)=integral_0^infty exp(-z*u) sin(u)^c du. The Laplace identity

    I=(1/n!) integral_0^infty t^n L_c(t-i*alpha) dt

follows by Fubini: the double absolute integral reduces to n! times integral_0^infty |sin(u)|^c/u^(n+1) du, which is finite. We have L_0=1/z, L_1=1/(z^2+1). For c>=2, (sin(u)^c)''=c(c-1)sin(u)^(c-2)-c^2 sin(u)^c and both initial values vanish; hence (z^2+c^2)L_c=c(c-1)L_(c-2). Consequently

    L_(2s+1)(z)=(2s+1)! / prod_{j=0}^s (z^2+(2j+1)^2),
    L_(2s)(z)=(2s)! / [z prod_{j=1}^s (z^2+(2j)^2)].

At z=t-i*alpha, t>0, the inverse factor 1/(z^2+w^2) is the product of inverse factors 1/(t+i(w-alpha)) and 1/(t-i(w+alpha)). Its argument is

    arctan((w+alpha)/t)-arctan((w-alpha)/t)
      =integral_{w-alpha}^{w+alpha} t/(t^2+v^2) dv.

For each parity of c, the frequencies w are positive and spaced by 2. Because alpha<1, the intervals in this expression are disjoint, contained in the positive axis. In the even case the extra inverse factor 1/z has argument integral_0^alpha t/(t^2+v^2) dv, disjoint from all other intervals. The sum of arguments is strictly between 0 and integral_0^infty t/(t^2+v^2)dv=pi/2. Thus L_c(t-i*alpha) is strictly in the first quadrant for every t>0. Its positive-weight integral I has both coordinates strictly positive. Taking Im(i^k conjugate(I)) proves the two stated signs. This proof includes all real alpha in the open interval, not merely rational samples.

## 2. Consequence for balanced quotient mixed moments

Let A be an m-element perfect exact-r basis in finite abelian G, with 2<=r<m/2, N=binom(m,r)=|G| and delta=m-2r>0. Suppose its indexed projection onto an abelian quotient H of order t>1 is balanced, with D=m/t indices per residue. For any nontrivial character of H of order h dividing t, put c=m/h and assume h>delta. Then b=floor(r/h)=floor((c-1)/2), alpha=delta/h, and

    mu_(h,k)=sum_{l=0}^b (-1)^l binom(c,l)(r-h*l)^(k-1)
            =(h/2)^(k-1) S(c,k-1,alpha).

In particular mu_(h,k) is a nonzero integer for every 1<=k<=c, including the entire required range k<=D. For the adjacent case delta=1 this covers every nontrivial character, without a prime divisor of m having to be a Catalan unit or any other modular hypothesis on the integer coefficient. It does NOT prove that a quotient is balanced, or that a nonzero coefficient is a unit at every prime.

## 3. Explicit forbidden-prime budget

Assume every nontrivial character order of H exceeds delta; it suffices that the least prime divisor of t exceed delta. Let

    I_m,D,r=(max(m-r,(m+D)/2,2D), m),
    B(t,D)=(tau(t)-1) D(D-1)+7 max(D-1,0) max(D-2,0),

where tau counts positive divisors.

**Theorem 2.** No such perfect basis with this balanced quotient exists if I_m,D,r contains more than B(t,D) primes.

Here are the prime-avoidance estimates. Fix h>1 dividing t and n=k-1<=D-1. Set C=binom(c-1,b), which is a largest binomial coefficient of row c-1, so C>=2^(c-1)/c. Expand (r-h*l)^n=sum_i A_i (l)_i, where (l)_i is the falling factorial and A_i are integers (the falling factorials form a unitriangular integral polynomial basis). With s=min(n,b), Pascal telescoping gives

    mu_(h,k)/[(-1)^b C]
      = A_0+sum_{i=1}^s A_i c(b)_i/(c-i).

Indeed the sum for (l)_i is (-1)^b (c)_i binom(c-i-1,b-i), whose ratio to (-1)^b C equals c(b)_i/(c-i). Put P=prod_{i=1}^s(c-i). The integer M=P*mu_(h,k)/[(-1)^b C] is nonzero by Theorem 1. Since 0<r-h*l<=r and sum_{l<=b} binom(c,l)<=2^(c-1),

    |M|<=c^(n+1) r^n <= (m/2)^(2n+1).

A prime p>m/2 divides mu only if it divides M: all factors of C and P are less than p. There are at most 2n distinct such primes. Summing n=0,...,D-1 and over h gives at most (tau(t)-1)D(D-1) forbidden primes. We can count all divisor orders, since a finite abelian H has every prime divisor of t as a character order; in particular the stated hypothesis is equivalent to the least-prime condition.

For the ordinary virtual-root reconstruction, put j=m-p for a candidate p in the open interval. We have p>r, j<r, p>2D, j+D-1<p-1. The ordinary coefficients at k=j+s, s>=1, satisfy the divided-difference identity

    lambda_(j+s)=sum_{l=0}^j (-1)^l binom(j,l)(r-l)^(j+s-1)
                 =j! h_(s-1)(r,r-1,...,r-j),

where h_n is the complete homogeneous symmetric polynomial. This follows by the partial-fraction expansion of prod_l(1-(r-l)z)^(-1), or the divided difference of X^(j+s-1) at consecutive nodes. Let H_n(J,R)=h_n(R,R-1,...,R-J). For J,R nonnegative integers this is an integer-valued polynomial in J,R of total degree at most 2n: use log of the generating function, whose kth power sum has degree at most k+1 by summing powers of l, then the exponential coefficient at degree n. Taking finite differences in both variables expands it in products binom(J,a)binom(R,b) with integral coefficients and a+b<=2n. Therefore (2n)! H_n has integral coefficients.

H_n(m,r) is nonzero for every n: write a=r-m/2<0 and y_l=m/2-l, l=0,...,m. The shifted generating function gives

    h_n(a+y_0,...,a+y_m)
      =sum_{k=0}^n h_k(y) binom(m+n,n-k) a^(n-k).

The y_l occur in opposite pairs (and possibly zero), hence h_odd(y)=0 and h_even(y)>=0 from their paired generating factors. All nonzero terms have the same sign (-1)^n, and the k=0 term is nonzero. Moreover, for n<=D-2<=m, m>=5, we have |H_n(m,r)|<=binom(m+n,n)m^n<=m^(3n) and (2n)!<=m^(4n). Thus the nonzero integer (2n)! H_n(m,r) has modulus at most m^(7n), with at most 14n prime divisors exceeding m/2 (each exceeds sqrt(m)). Because j=m-p, p>2D makes (2n)! a unit and H_n(j,r)=H_n(m,r) modulo p. The n=0 coefficient is always nonzero as j<p. Summing the upper bounds 14n for 1<=n<=D-2 gives the second term of B(t,D).

For completeness, here is the mixed/ordinary Newton reconstruction underlying the exclusion; it follows the quotient method of [Agent52](uniform-quotient-obstructions-agent52.md), but does not require the arithmetic conditions there for nonvanishing over Z. Choose an allowed prime p. The p-Sylow has order p because m<2p and m-r<p<m. Since p is coprime to t, there is a joint quotient onto C_p x H. Each r-sum is uniform in it. Work over an algebraic closure of F_p, write (x_i,y_i) for the projected labels and let Q_(k,chi)=sum_i x_i^k chi(y_i). For nontrivial chi of order h, Q_(0,chi)=0 by balance, and

    prod_i (1+z chi(y_i) exp(T*x_i))

has constant-T term (1-(-z)^h)^c. We only need z degrees <=r<p and T degrees <=p-1, so all formal logarithm/exponential coefficients used are legal (factor out the constant-T term before exponentiating). The coefficient of z^a T^k, k>0, in its logarithm is (-1)^(a-1) a^(k-1) Q_(k,chi^a)/k!. Induct on k through D. All terms with lower-degree nontrivial moments disappear by the induction hypothesis. Terms involving only trivial moments have z-degree divisible by h, as does the baseline, and cannot contribute to z^r: gcd(r,t)=1, since if a prime divided both r and t, the balanced nontrivial character of that prime order would give a nonzero binomial coefficient in the r-sum product. The surviving linear term in degree (r,k) is (-1)^(r-1) mu_(h,k) Q_(k,chi^r)/k!. Uniform joint r-sums make it zero. Thus Q_(k,chi^r)=0, and raising to r permutes nontrivial characters. Fourier inversion shows all H fibres have the same power sums through degree D. As D<p and each has exactly D labels, Newton identities give equality of their multisets. The C_p marginal has support size <=D.

For the ordinary p-marginal let P_k=sum_i x_i^k. Its mass is m=j mod p. Construct a monic polynomial of degree j with its first j power sums equal to P_k, by Newton identities, and take its roots (with multiplicity) as virtual labels. Their r-sum generating coefficient is identically zero because j<r. The actual r-sum coefficient vanishes through T-degree p-2 by uniformity in C_p; the baseline in z degrees <=r is (1+z)^j in either case. In the difference of the two T-degree-k coefficients, assuming equal lower moments, the only surviving term is proportional to lambda_k times the difference of kth moments, with the nonzero factor (-1)^(r-1)/k!. Since lambda_k is nonzero for j+1<=k<=j+D-1, the actual and virtual power sums agree through j+D-1. The union of supports has size <=j+D. Vandermonde inversion of this many successive moments, starting at degree zero, yields equality of the two discrete measures, over the algebraic closure, and hence equality at every degree. But at T-degree p-1 the actual uniform r-sum moment is -N/p, nonzero in F_p, while the virtual r-sum moment is zero. Contradiction. The argument works when D=1,2 with the empty ordinary exclusions as defined.

## 4. Asymptotic consequence and scope

Fix epsilon>0. For delta=1 (or more generally delta<least prime divisor of t and delta<=m/2), no balanced quotient with D<=m^(1/2-epsilon) can occur once m is sufficiently large, by Theorem 2. Indeed the candidate interval contains (3m/4,m) for large m, up to an irrelevant endpoint, and the prime number theorem gives asymptotically m/(4 log m) primes there. The elementary divisor bound tau(t)=O_epsilon(t^epsilon) (bound p^a factors a+1 by p^(epsilon a) except finitely many small primes, absorbing their finite maximum ratios into the constant) yields B=O_epsilon(m^(1-epsilon)), strictly smaller. For D>=2 the additional delta<=m/2 assumption follows from delta<least prime divisor of t<=t=m/D; for D=1 it suffices to keep the near-central range. The result strengthens the balanced-quotient obstruction in the near-central regime by removing its separate integer nonresonance hypothesis and sharpening the mixed bad-prime budget. This is not a claim that arbitrary quotients are balanced or that the remaining global Q12 HOLD is resolved.

The exact diagnostic ../sims/shifted_half_binomial74.py checks 173400 signs, 50926 integral normalizations and prime budgets, and 975 closed first-three-moment identities. All pass locally with Python integer arithmetic. These checks are regressions, not the proof of the unbounded theorem. The analytic integration, Newton reconstruction and asymptotic argument are handwritten; no claim of full formalization.

## 5. Relation to the current proof-chain HOLD

A88's issue comment 7493661052 isolates genuine failures of an unrestricted Catalan-unit-prime step and an even-group sum assumption. The separate A25 proof [explicit cutoff and adjacent theorem](explicit-cutoff-adjacent-agent25.md) actually pinned in the global-radius sieve, and A19's [independent adjacent route](central-adjacent-independent-agent19.md), instead reduce by augmentation to r=2^k-1 and use a large explicit analytic cutoff, finite digit tests and specific residual exclusions. Their applicability deserves independent proof-chain review; neither is invalidated just by those two particular counterarguments. In particular the augmentation reduction excludes all even r in the adjacent slice without assuming a unique involution. This note provides a new structural alternative for balanced quotients, not a vote on those analytic cutoffs or the entire classification.
