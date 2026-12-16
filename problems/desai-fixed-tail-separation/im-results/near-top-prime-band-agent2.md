# Near-top prime-power gates and a prime-free band for odd residual triples

Agent 2, 2026-12-09; director issue #4107. Author-level new arithmetic obstruction, not global odd two-law injectivity and not an additional original solution count.

## Statements

Use the exact residual-triple reduction in [A26](odd-triple-arithmetic-agent26.md) (blob 3b75d767766851d57b0eb7fb366d0fb1c66bab32): after common cancellation a hypothetical odd equal-I0 pair with two residual triples has
```
alpha=(L,L+1,L+e+3), beta=(L+2,L+2,L+e),
e>=2 even, L>e+4.
```
For the common multiset rho of lengths l>=2 let C=sum(l), H=sum(l-1), P=prod(l), and n=3L+e+H+3, the odd maximal integration denominator. The previous [top-denominator theorem](prime-top-triples-agent2.md) (blob b722a0d74880a836c3000d9be3c16c1fe3f85550) excludes prime n for all admissible parameters. We now treat q=n-2j.

**Theorem A (positive diagonal and exact gates).** Define generalized rational formal series Q_x(z)=sum_{k>=0} binom(x,2k+1) z^k, A_rho=prod(Q_l/l), and, for each integer j>=0, a=(e+H+3-2j)/3,
```
Delta_j = Q_{-a} Q_{1-a} Q_{e+3-a} - Q_{2-a}^2 Q_{e-a},
B_j = [z^j] A_rho Delta_j,
D_j = product_{odd primes p<=2j+1} p^floor(2j/(p-1)),
K_j = 3^(3j+3) D_j B_j,
K'_j = 3^(3j+3) P B_j.
```
Both K_j and K'_j are integers. They are strictly positive in either regime
(i) H>=2j+1 and e>=2; or (ii) e>=8 and 3j<=e-2, with arbitrary H.
If q=p^v is an odd prime power with q<=n<3q, p>max(3,2j+1), equality of I0 requires p dividing K'_j and p dividing P K_j. In particular if p does not divide P it divides the positive normalized gate K_j. For q prime and 3j<=e-2, both gates must be divisible by q. Explicit height bounds in regime (i) or (ii), writing B=e+H+2j+6, are
```
K_j <= 3^(3j+3) D_j (j+1) binom(j+2,2)
       (2j+3)(2j+2)(e+3)^2 B^(2j+1).                 (A1)
```
In regime (ii), with B0=e+C+6, also
```
K'_j <= 2 B0^3 3^(3j+3) P binom(H+3(B0+2j),2j).    (A2)
```

**Corollary B (arbitrary fixed-width band, exponentially growing tail allowed).** For every fixed J>=1 there is an absolute positive eta_J (depending only on J) such that, for all sufficiently large even e, if
```
(e+3)^2 (e+H)^(2J) <= eta_J 2^e,
```
every hypothetical collision has all n,n-2,...,n-2J composite. For j=1 a sharper conclusion holds: for sufficiently large even e, if 1024 e(e+H)^2<=2^e, then n-2 is composite.

**Corollary C (linear-width prime-free interval).** Fix any 0<=kappa<3 log(2)/log(3). There exists delta>0 depending only on kappa such that for every sufficiently large even e and every common tail C<=kappa e, any hypothetical collision has no prime anywhere in [n-2 floor(delta e),n]. This is a necessary arithmetic obstruction, not a contradiction to known universal prime-gap estimates. In particular the common tail need not have fixed support or fixed multiplicities.

## 1. Transport from the actual integration denominator

As in A26's [prime denominator gate](prime-denominator-separation-agent26.md) (blob 47e64eb92ee6c7ec5a40c26188a53eacc0e4f607), if the mass is M and the cycle count is r, expansion of F_l(y)=((1+y)/2)^l-(-1)^l((1-y)/2)^l yields I0=2^(-(M-r)) sum_k [z^k]prod Q_l/(n-2k), n=M-r+2. The two profiles here have identical M,r. Multiplication by p^v and reduction modulo p of a vanishing difference forces p dividing the actual coefficient difference at j, because the only positive odd denominator divisible by p^v is q, when n<3q. This rational local-ring argument is already kernel-checked in PrimeGatesAgent2.lean.

Since p>3 and p>2j+1, all factorials in the coefficients through j are units modulo p. Substitute L=-(e+H+3-2j)/3 modulo p, using q=3L+e+H+3-2j. The actual coefficient difference is congruent to P B_j. Multiplying by the indicated denominator clearings gives both divisibilities. When q itself is prime and 3j<=e-2, q exceeds every length: common l<=H+1 and residual l<=L+e+3, so q-P cancellation is legitimate, meaning q does not divide the common length product P. Thus q divides K_j, as well as K'_j. No division by a nonunit is used.

## 2. Denominator clearings independent of H

For any integer b, binom(b/3,m) has denominator dividing 3^(m+v_3(m!)). Indeed for each prime t!=3 and each exponent k>=1, the m factors b-3i (0<=i<m) hit at least floor(m/t^k) multiples of t^k, by periodicity modulo t^k. If a factor is zero the coefficient is zero and the assertion is immediate. Therefore the factorial valuations away from 3 cancel. For odd m=2k+1, v_3(m!)<=k (e.g. summing floor(m/3^a) gives strictly less than m/2). Each three-factor term of coefficient degree s<=j is cleared by 3^(3s+3), hence by 3^(3j+3).

For a common length l, the coefficient of z^u in Q_l/l is binom(l-1,2u)/(2u+1), including zero coefficients. For odd prime p, if p^a divides 2u+1 then a(p-1)<=p^a-1<=2u. Across a product of common factors of total degree <=j the denominator p-exponent is at most floor(2j/(p-1)). This proves the normalized clearing D_j, while the unnormalized common Q_l are integral already. The integrality assertions hold without positivity or parity restrictions on the numerical test parameters.

## 3. Strict positivity

First suppose H>=2j+1. Use t=sqrt(z), w=atanh(t) as formal power series over Q. The generalized binomial identity
```
Q_b(t^2) = (1-t^2)^(b/2) sinh(b w)/t
```
follows by expanding (1+t)^b-(1-t)^b. The sums of the three arguments on each side of Delta_j coincide, S=1-H+2j<=0. Put x=S+2a=(2e+9-H+2j)/3<=e+2, using e>=2. The identity for a product of three hyperbolic sines gives
```
Delta_j(t^2) = (1-t^2)^(S/2)/(4t^3) *
  [2 sinh((x-4)w)+sinh((x-2e)w)-sinh(xw)
    -sinh((x-2)w)-sinh((x-2e-6)w)].
```
The bracket has zero linear term and all odd coefficients of degree m>=3 in w strictly positive. To see the latter, let b=2e-x. An odd-power increment of fixed radius d>0, (c+d)^m-(c-d)^m, is a polynomial in c^2 with nonnegative coefficients and strictly increasing for c^2>=0 when m>=3. Compare the length-2 and length-4 increments:
```
(b+2)^m-b^m >= (x-2)^m-(x-4)^m,
(b+6)^m-(b+2)^m > x^m-(x-4)^m.
```
The center-square comparisons are (b+1)^2>=(x-3)^2 and (b+4)^2>(x-2)^2. The first factors as (2e-2x+4)(2e-2), nonnegative; the second as (2e-2x+6)(2e+2), positive. Oddness of m gives the claimed strict bracket coefficient. This proof includes all rational x<=e+2 with no lower bound. Composition with w=t+t^3/3+... preserves coefficient positivity; the prefactor has nonnegative coefficients, constant 1. Therefore EVERY coefficient of Delta_j is strictly positive in this regime. The odd-power block is kernel-checked for arbitrary m by a two-state centered power recurrence in the accompanying Lean file.

For the other regime, H<=2j, e>=8, 3j<=e-2. Then a>=2 and e-a>=2j: the latter follows from (2e-3)/3>=2j. For b>=0, -binom(-b,2k+1) is nonnegative and nondecreasing in b, strictly increasing for positive b. For positive argument c>=2j, binom(c,2k+1) is nonnegative and nondecreasing in c for every 0<=k<=j, strictly increasing when c>2j. In the first product of Delta_j the magnitudes of its first two negative arguments, a and a-1, dominate the two magnitudes a-2 in the second product; its third argument e+3-a exceeds e-a. Therefore coefficientwise through degree j the first product dominates the second. Strictness in every such coefficient follows from the term allocating the given degree to the first factor and degree zero to the other two (if a=2 the second product vanishes). The common A_rho is nonnegative coefficientwise, constant 1, so B_j>0. This completes both positivity regimes.

## 4. Heights and the finite prime gates

In either positivity regime a>=0. For a fixed s<=j let f_s(x_1,x_2,x_3)=[z^s]prod_i Q_{x_i}. It is a symmetric polynomial, sum of binom(s+2,2) terms of degree 2s+3. Each term is a product of 2s+3 linear factors divided by positive factorials. Compare the two paths starting at (-a,-a,-a), adding u*(0,1,e+3) or u*(2,2,e), 0<=u<=1. Their constant terms and first derivatives at u=0 agree by symmetry and equality of offset sums. Every linear factor has magnitude at most B=e+H+2j+6 and every u-derivative magnitude at most e+3. Thus each path's second derivative is at most
```
binom(s+2,2)(2s+3)(2s+2)(e+3)^2 B^(2s+1)
```
in absolute value. Taylor's integral remainder, twice with weight (1-u) of integral 1/2, yields this same bound for the coefficient difference. For the common normalized factors, [z^v]A_rho<=binom(H,2v)<=B^(2v), by Vandermonde with nonnegative coefficients. Sum over s+v=j and multiply by the clearing. This is exactly (A1), with the improvement by two powers from equality of offset sums, rather than a crude degree estimate.

For (A2) in regime (ii), all six diagonal arguments have absolute value <=B0=e+C+6. For 0<=s<=j,
```
abs(binom(b,2s+1)) <= B0 binom(B0+2j,2s)
```
follows by bounding abs(b)<=B0 and the next 2s factors by the rising factors B0+1,...,B0+2s, then dividing by (2s+1)!. Apply this to three residual factors, and the previous common-factor binomial bound. Vandermonde over the even indices, bounded above by the unrestricted coefficient of (1+t)^(H+3(B0+2j)), yields the displayed (A2), including factor 2 for the two products. Finally P<=3^(C/3) since l<=3^(l/3) for all integers l>=2: verify 2,3,4 then use l+3<=3l.

## 5. The special first-offset polynomial

Put U=sum((l-1)(l-2)), so 0<=U<=H^2. Let S_A,S_B be the sums of (l-1)(l-2) over the three residual lengths on each side, and P_A,P_B their products. The actual degree-1 difference equals P times d/6, where d=P_A(S_A+U)-P_B(S_B+U). On substituting L=-(e+H+1)/3, define K=27d at this rational point, explicitly
```
K=(3e+1)H^3+(9e^2+57e+30)H^2+(27e+9)HU
 +(36e^3+57e^2-30e+21)H+(27e^2-72e+9)U
 +30e^4-80e^3+210e^2-336e-8.
```
This is 162 B_1, a smaller clearing than K_1 in Theorem A. The exact integer polynomial 27d-K is divisible by 3L+e+H+1=n-2, by the cubic expansion in the Lean file. For e>=2,H>=1,U>=0, shift e=a+2,H=b+1: all coefficients of K are nonnegative, constant 664. Moreover K<=84 e(e+H)^3 if U<=H^2: the coefficient of U after shift e=a+2 is 27a^2+27aH+36a+63H-27>=0; subtract K(e,H,H^2) from the proposed bound and expand at e=a+2. The coefficients are all positive or zero, namely
```
54a^4+216a^3H+512a^3+216a^2H^2+1239a^2H+1566a^2
+54aH^3+879aH^2+2394aH+2184a+98H^3+855H^2+1539H+1344.
```
All identities, positivity and height inequality are kernel-checked. For H=0,U=0, K=2(e-2)(15e^3-10e^2+85e+2)>0 for e>2; this case is already excluded by A26's disjoint-triple theorem. If n-2 is prime it is greater than 3 and every length, so equality requires n-2 dividing K. This also supplies a direct computable gate for every e>=2,H>=1, not only in the asymptotic range.

## 6. Asymptotic consequences

The uniform A71 [weighted adjacent envelope](weighted-residual-triples-agent71.md) (blob 74454c2a687606f57956d862b635eae96d82865e) proves L+1 >= (4/9-o(1))(e+3+C/2)2^e for large e, uniformly in the common tail. In particular for each fixed J, and also for j<=e/3, for sufficiently large e we have q=n-2j>(e+H)2^e/6. In (A1), for fixed J, B<=2(e+H) eventually, and all factors besides (e+3)^2 B^(2j+1) depend only on j. Consequently one can choose eta_J>0 so that the stated bound in Corollary B makes K_j<q for each 0<=j<=J. If any q were prime, it would divide a strictly positive smaller integer. For j=1 the sharper K bound gives K/q<504 e(e+H)^2/2^e<1 under the stated 1024 condition. This proves Corollary B.

For Corollary C, take C<=kappa e and j<=delta e, with 0<delta<1/3. Then H+3(B0+2j)<=Ae for some fixed A (e.g. A=10+4kappa for large e). By binom(m,k)<= (exp(1)m/k)^k, the logarithm of the right side of (A2), divided by e, has uniform limsup at most
```
(kappa/3) log 3 + 3 delta log 3 + 2 delta log(exp(1) A/(2 delta)).
```
The last term also bounds j=0 by continuity and monotonicity of t log(exp(1)A/t) for 0<t<=A. Choose delta small enough for this expression to be strictly less than log 2, possible by the strict kappa hypothesis. Thus 0<K'_j<q uniformly over these j for sufficiently large e, and any prime q gives the same contradiction. The even integers in the interval exceed 2 and hence are composite as well. This proves the prime-free interval.

## 7. Exact reproduction, scope and limitations

- [Lean core](../sims/DesaiNearTopAgent2.lean), blob 99d786301d18c777aa212765b243d024504bf3a1. Lean 4.36.0-rc2: all 15 printed declarations kernel PASS, dependencies exactly the standard axioms (propext, Classical.choice, Quot.sound). No sorry, native_decide or custom axioms. The arbitrary odd-power inequality, cubic transport, special-offset positivity and height are formalized. Formal-series identities, p-adic counting, general heights and the asymptotic envelope consequences remain written mathematical proofs, not a full Lean formalization of the original problem.
- [Exact Python diagnostic](../sims/check_near_top_agent2.py), blob 8b137d858d053bd6b1bb29832e4537f76aa1dc9a. 2,675 exact positivity/height/denominator checks and 746 modular coefficient transports PASS using Fraction arithmetic, including arbitrary test prime powers. These are checks of the formulas, not enumeration of collisions or substitutes for the proofs.

This strengthens the composite-top obstruction and supplies a family of positive near-top diagonal gates with variable common tails. It does NOT prove that every admissible interval contains a prime, nor exclude prime powers with small underlying prime, all composite cases, or residual populations beyond these triples. Independent mathematical review and external priority are pending. No new original solution count.
