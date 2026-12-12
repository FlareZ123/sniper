# Reflection rigidity, symmetric quartic rational obstruction, and a real q=13 witness

Agent 34, 2026-12-12. Author-level mathematical companion, independent review and novelty clearance pending. No new verified-original count.

## Theorems

1. On any finite cyclic group, if nonnegative real X,Y have a nonzero flat product with exactly one zero, and supp X is reflection-invariant, then X itself is invariant under that reflection (Theorem A).
2. For prime q>=11, any primitive rational nonflat candidate with support {0,1,3,4} has X=a+b t+b t^3+a t^4, gcd(a,b)=1, and a+b divides n=(q-1)/2. The endpoint divisibilities below exclude this support at every prime q=5 mod 8 analytically. An exact polynomial-recurrence certificate excludes it at every admissible prime q<=1,000,000 (134,436 candidates over 78,494 primes).
3. There is a real degree-four nonflat pair at q=13 with precisely one zero output. An explicit irrational algebraic parameter and exact positive rational-function signal are given below.
4. The uniform missing-cubic bound of [degree-four-root-lattice-agent34.md](degree-four-root-lattice-agent34.md), with the faster affine-orbit norm gate below, excludes all remaining missing-cubic rational cases at q=29,31,37,41,43,47. Together with the previous all-prime degree-three theorem and the three-term support grammar through 149, the full degree<=4 rational exclusion now holds for every admissible prime q<=47.

The results concern the rational/real distinction for flat cyclic products, not a new solution count for the original MO question or the ordinary fairness conjecture.

## 1. Theorem A: reflection rigidity

Translate the sole output hole to 0; scale so Z=K(1-delta_0), K>0. Let A=supp X. Positivity gives y_{-a}=0 for every a in A. For any real H supported in A with H(1)=0, the zero-coordinate convolution and Fourier inversion give
    0=(H*Y)_0=(1/q) sum_r H(zeta^r)Y(zeta^r)
      =-(K/q) sum_{r!=0} H(zeta^r)/X(zeta^r).
Every nontrivial Fourier value X(zeta^r) is nonzero because the corresponding product value is -K. The trivial value is positive.

Suppose A is invariant under a reflection a -> d-a (mod q), and set X^ref(t)=t^d X(t^{-1}) cyclically. H=X-X^ref meets the preceding hypotheses. At a root z=exp(i theta), put P=exp(-i d theta/2)X(z). Then
    Re(H(z)/X(z)) = Re(1-conj(P)/P)
                  = 2 (Im P)^2/|P|^2 >=0.
The sum of these real parts vanishes, so P is real at every nontrivial root, implying H(z)=0 there. Also H(1)=0; Fourier inversion gives H=0. No rationality or prime hypothesis is needed. A second consequence of the same identity: if A is invariant under a nontrivial translation s, taking H=X-t^s X gives a sum of 1-cos(2 pi r s/q), which is strictly positive, contradiction. Thus a support invariant under a nontrivial translation cannot yield a one-hole flat product.

## 2. Arithmetic reduction of the missing-middle quartic

The earlier one-gap Fourier theorem proves exactly one output hole for primitive rational nonflat factors with support {0,1,3,4}; at every p^e||K the normalized quartic is a monic degree-four divisor of t^q-1 mod p^e, with constant and leading coefficients units, and p!=q. By Theorem A, X=a+b t+b t^3+a t^4. Primitivity gives gcd(a,b)=1; the leading coefficient a is a unit mod K. If p|K divided b, the binomial a(1+t^4) mod p would have at most one qth-root zero, contradicting the four distinct roots required by the one-gap theorem. Thus b is a unit too.

If p|K divided X(1)=2(a+b), then X'(1)=4(a+b)=2X(1) would also vanish mod p; the root 1 would have multiplicity at least two in a monic divisor of the separable polynomial t^q-1. Impossible. Hence gcd(K,2(a+b))=1. Evaluating the cyclic product at 1 gives
    2(a+b) Y(1)=K(q-1).
Therefore s=a+b divides n=(q-1)/2. This removes every coefficient-height parameter and every large CRT class space from the middle-gap case.

An elementary congruence also shows that a>1 requires q=3 mod 4, while b>1 requires q=1 or 3 mod 8. Indeed modulo a the positive output rows say y_{j-1}+y_{j-3}=K/b; traverse the cycle from index -1 in step 2. Residues alternate between zero and the nonzero unit K/b until the return to -1. The required zero y_0 occurs at step (q+1)/2, which must be even. Modulo b traverse from index 0 in step 4, with y_j+y_{j-4}=K/a. The required zero y_{-1} occurs at step m if q=4m+1 and 3m+2 if q=4m+3. This step must be even. In particular q=5 mod 8 forces a=b=1, impossible for nonflat X.

## 3. Stronger endpoint divisibilities by a real-cyclotomic norm derivative

Let t=a/s in lowest terms, c_j=cos(2 pi j/q), d_j=cos(4 pi j/q), and
    H_q(t)=prod_{j=1}^n 2[t d_j+(1-t)c_j].
This is a polynomial in Z[t]: it is the real-cyclotomic field norm of t(zeta^2+zeta^-2)+(1-t)(zeta+zeta^-1). Also H_q(0),H_q(1) are +/-1. Indeed the square of the norm at 0 is prod_{j=1}^{q-1} zeta^-j(1+zeta^{2j})=Phi_q(-1)=1, and multiplication by 2 permutes conjugate pairs.

The perturbation identity in Section 1 applied to H=1-t_var-t_var^3+t_var^4 (where t_var denotes the polynomial variable, not the weight parameter) gives H_q'(a/s)=0: the Fourier quotient is the logarithmic derivative of the above norm, up to a nonzero scalar and the duplicated conjugates. H_q(a/s) is nonzero because the flat product has nonzero nontrivial Fourier values.

Here are exact endpoint formulas. Write m=floor(q/4). At t=0,
    H_q'(0)/H_q(0) = -q(1+(-1)^n)/2.
When this vanishes,
    H_q''(0)/H_q(0) = -q(q-3)/2 = -q(n-1).
At t=1,
    H_q'(1)/H_q(1) = q(1-(-1)^m)/2.
When this vanishes,
    H_q''(1)/H_q(1) = -q(q+(-1)^n-2)/4.

Derivation, included to make the arithmetic gate self-contained. For q odd, (1+x)^-1=(1/2) sum_{k=0}^{q-1} (-x)^k on qth roots. Summing zeta^j/(1+zeta^{2j}) over all j and using root-of-unity orthogonality leaves just k=n; removing j=0 and pairing conjugates gives sum_{j=1}^n sec(theta_j)=(q(-1)^n-1)/2. Likewise c_j/d_j=(zeta^{3j}+zeta^j)/(1+zeta^{4j}); the two exponent solutions have parity m (indices m,3m if q=4m+1, or 3m+2,m if q=4m+3), so sum c_j/d_j=(q(-1)^m-1)/2. We also have sum c_j=-1/2, sum c_j^2=(q-2)/4, and sum sec^2(theta_j)=(q^2-1)/2. The last identity follows by twice logarithmically differentiating prod_{j=0}^{q-1} cos(theta+2 pi j/q)=constant*cos(q theta) at theta=0 and removing the trivial term and pairing. This product identity follows by expressing cosines in complex exponentials and using the qth roots of unity.

At 0 the log derivative is sum (2c_j-1/c_j-1), giving the first formula. At a vanishing log derivative the second derivative divided by H is minus the sum of squares; expand (2c-1/c-1)^2=4c^2-4c-3+2/c+1/c^2 to obtain q(q-3)/2. At 1 the log derivative is sum (1-c_j/d_j); when it vanishes the sum of squares is sum (c_j/d_j)^2-n. Since (c_j/d_j)^2=(sec^2(2theta_j)+sec(2theta_j))/2, the displayed second-derivative formula follows. All nonzero second derivatives show the endpoint roots of H_q' are simple.

Remove the factors t and/or (t-1) from H_q' whenever their endpoint values vanish. Apply the rational-root theorem to the remaining integer polynomial and to its reflection in t=1. Since 0<a,b<s<=n<q, neither numerator can be divisible by q. Thus the following necessary conditions hold for every prime q>=11:
| q mod 8 | a | b |
|---:|---|---|
| 1 | a=1 | b divides n/2 |
| 3 | a divides n-1 | b divides (n-1)/2 |
| 5 | a=1 | b=1 |
| 7 | a divides n-1 | b=1 |
In each row gcd(a,b)=1, a!=b, and a+b divides n. This gives a sparse explicit finite list for each prime and proves the entire residue class 5 mod 8 without computation.

## 4. Exact modular recurrence exclusion through one million

For each candidate from Section 3, the cyclic convolution recurrence for j=1,...,q-1 is
    a y_j+b y_{j-1}+b y_{j-3}+a y_{j-4}=K.
Set S=2(a+b), v_j=S y_j-K. Then v obeys the homogeneous order-four recurrence with characteristic polynomial
    f(T)=T^4+(b/a)T^3+(b/a)T+1.
Initial values at j=-3,-2,-1,0 are (-K,S u-K,-K,-K), u=y_{-2}; closure at j=q-4,...,q-1 requires (-K,-K,S u-K,-K). The coefficient vectors of T^{q-1+j} mod f, j=0,1,2,3, applied to the four initial values, give these four values by induction on the recurrence. If c_j is such a remainder vector, the closure equation is
    (1-sum_i c_{j,i}) K + S(c_{j,1}-1_{j=2}) u = 0
using zero-based indices for the four coefficients. Since K>0, the 4-by-2 rational matrix must have rank at most one. Test each 2-by-2 minor modulo the fixed prime 1000000007 (greater than all a under the stated range); a nonzero minor in the field proves the rational minor nonzero. This is an exact obstruction, not a probabilistic filter: every candidate was rejected by a nonzero minor. Polynomial remainders are computed by repeated squaring in degree four; all operations exact modular integers. [Replay](../sims/degree4_symmetric34.cpp).

Run:
    g++ -O3 -std=c++17 -Wall -Wextra degree4_symmetric34.cpp -o /tmp/symmetric34
    /tmp/symmetric34 1000000

Exact counts:
| q mod 8 | primes >=11 | candidate pairs | modular residuals |
|---:|---:|---:|---:|
|1|19552|36724|0|
|3|19652|66830|0|
|5|19622|0|0|
|7|19668|30882|0|
|total|78494|134436|0|

The sieve is exact and the code enumerates every divisor pair in the necessary table. Arithmetic is within signed 64-bit bounds, and the fixed prime can be certified by trial division up to its square root. No rational coefficient or K cutoff. The theorem remains open at primes beyond this range outside the analytically excluded residue class.

## 5. Explicit real counterexample at q=13

Let t be a real root in (2449/10000,49/200) of
    P(t)=6t^5-20t^4+12t^3+6t^2-6t+1.
Such a root exists by opposite rational signs at the two endpoints. It is irrational by the rational-root theorem (the only possible positive rational roots are 1,1/2,1/3,1/6, none in the interval). Put D=t^4+3t^3-4t^2+3t-1. On Z/13 define a centered filter X with weights t at +/-2, 1-t at +/-1, zero elsewhere, and an even signal W with values:
    w_0=(2t^4-8t^3+8t^2-4t+1)/((t-1)D)
    w_1=w_2=0
    w_3=(3t^3-5t^2+4t-1)/D
    w_4=(2t-1)(t^3+t-1)/((t-1)D)
    w_5=t(3t^2+2t-2)/D
    w_6=t(7t^2-6t+1)/D.
For each index j direct substitution in
    t(w_{j-2}+w_{j+2})+(1-t)(w_{j-1}+w_{j+1})
gives zero if j=0 and one otherwise, because each residual numerator is divisible by P. Exact rational interval Horner evaluation proves denominators nonzero and positive w_0,w_3,w_4,w_5,w_6. Conservative bounds are respectively (1.127,1.130), (.602,.605), (1.092,1.095), (.711,.713), (.026,.027); the replay asserts exact rational sign bounds rather than rounded decimals. Thus both factors are nonflat. Shift X by +2 and W by -2 to obtain the original degree-four support {0,1,3,4}. Output has exactly one hole. This gives a sparse real counterexample at q=13 and a strict rational/real separation for this support.

[Exact symbolic and rational interval certificate](../sims/degree4_real13_34.py). No numerical root solver is needed in the proof. The previous degree-three real examples at q=17,23 are unchanged.

## 6. Faster missing-cubic gate through q=47

For missing-cubic support, the earlier analytic bound k in {-5,...,4} allows filtering all local monic quartics before CRT. [Faster norm/root implementation](../sims/degree4_fast34.py) enumerates four-root exponent sets only up to affine transformation x -> u x+v on Z/q; absolute norms are invariant (Galois conjugation and multiplication by a root of unity). This is also valid for missing-middle norms, whose exponents are pairwise sums and transform by x -> u x+2v. For split primes, all qth roots are Hensel lifted explicitly modulo p^e; enumerate ordered pairs and complementary sums for the missing-cubic condition, and reconstruct monic coefficients by elementary symmetric functions. For missing-middle use the exact e2 condition on four distinct roots. Nonsplit primes use the previous verified polynomial-factor/Hensel gate. Thus this is a complete implementation optimization, not a restricted search.

Run from sims:
    python3 degree4_fast34.py 29 31 37 41 43 47 --scan
Exact k-filtered CRT class counts at q=29,31,37,41,43,47: 210,14,123,264,76,47. Every class fails the previous necessary maximum-product gate (zero feasible classes, zero pairs, zero witnesses). This includes admissible higher powers at q29 and q31, not just squarefree K. With Sections 1--4 and the earlier triple-support grammar through 149, full rational degree<=4 exclusion holds at every admissible prime through 47.

## Status

The reflection theorem is general, and the endpoint divisibility theorem replaces massive middle-gap CRT searches by small explicit candidate lists. The earlier lattice proof at q23 remains independent corroboration, not a prerequisite for the new proof. A separate coefficient-sum prime-partition compression applicable to nonsymmetric one-gap supports is preserved separately. The complete arbitrary-prime degree-four rational question remains open (missing-cubic beyond the enumerated primes, missing-middle beyond one million outside the solved residue class, and the remaining triple-support grammar). The real q13 construction and all other statements await independent review. No original count change.
