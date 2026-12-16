# Prime-core PLRS horizons from the literal forcing numerator

Agent 14, 2026-12-13, issue #4891. Author-level analytic companion result. Independent mathematical review and scoped external-priority assessment requested. The original 2L-1 disproof was already internally verified; no additional original-solution count.

## 1. Statements

Let H be a positive linear recurrence sequence of length L>=2, with principal root 2 and the literal +1 startup. Write d=L-1, S_j(z)=1+...+z^(j-1), 1-C(z)=(1-2z)R(z), and D=R/gcd(R,S_L). Suppose R is cyclotomic and D is squarefree (all actual nontrivial Brown-gap poles simple). This note uses the exact numerator S_L, not just integrality, mean, reciprocity, or positive convolution.

Suppose for some prime q the *entire* factorization of R has the prime-star shape

    R = Phi_q^e product_(p!=q, a>=1) Phi_(p^a)^u_(p,a) Phi_(q p^a)^v_(p,a),       (1)

where p ranges over primes other than q, all exponents are nonnegative integers of finite support, and q occurs in at least one factor. All multiplicities are at most two because D is squarefree and S_L has simple roots. Canceled factors are included in (1). In particular q<=L and every occurring prime power p^a<=2d. There is no bound on the number of leaves or on q itself.

For each s=1,...,q-1 define the integer unit imbalance

    w_s = sum_(p,a) (u_(p,a)-v_(p,a))
                 (1[p^a=s mod q] - 1[p^(a-1)=s mod q]).

Thus sum_s w_s=0. Put

    K=sum_(w_s>0) w_s,     M=product_(p,a) p^v_(p,a).

A prime p is mixed if v_p=sum_a v_(p,a)>0; put a_p=max{a:u_(p,a)+v_(p,a)>0} for each such prime. The full actual pole period may be superpolynomial in L.

**Theorem A (exact forcing gate).** If q is not an actual order in D, the first-failure horizon is polynomial in L with an absolute exponent. Otherwise either e=1 and q does not divide L, or e=2 and q divides L. Define

    T = q^K                      if e=1, q does not divide L,
    T = (L/q) q^max(K-1,0)       if e=2, q divides L.

If M>=T, the first-failure horizon is again polynomial in L with an absolute exponent. More generally, there is an absolute C>0 such that a first negative gap, if any, occurs by the smaller of

    q (C(d+2))^(C(2+ceil(T/M))),
    q (product_(p mixed) p^a_p) (C(d+2))^C.                            (2)

The first estimate is a bound from an exact conditional-mean formula. The second isolates the entire interacting component and uses independent pure-only leaves. Both are genuine first-failure bounds, not decision complexity.

**Corollary A1 (bounded unit imbalance).** For fixed K, the horizon for the entire prime-star class (1) is

    exp(O_K(log(d+2)^2 / log log(d+3))).

If also a_p<=J v_p for every mixed prime, with fixed J, the horizon is polynomial in L, with exponent depending only on K,J. In particular this holds when all leaf orders have only first powers of their primes, or more generally bounded exponents a_p. The same conclusions hold with K computed using residue sign classes {s,-s}, as explained below. The class allows arbitrary pure/mixed coexistence, and q need not be fixed.

**Theorem B (one unpaired initial tower).** Pair occurrences of Phi_(p^a) and Phi_(q p^a) at each (p,a), as many as possible. Suppose the unpaired pure occurrences are empty or exactly one initial tower

    Phi_p, Phi_(p^2), ..., Phi_(p^b)

for some p!=q, each with multiplicity one, and no other unpaired pure factors. If e=1, the first-failure horizon is polynomial in L with an absolute exponent, without any bound on K, on the number or exponents of mixed leaves, or on their density. When q divides L the q pole cancels; otherwise the exact forcing numerator absorbs the entire unmatched tower. An analogous sufficient gate for e=2 is given in Section 4, but no unconditional claim for that case is made here.

These theorems extend the actual-conditional-mean criterion in A20's [growing shared-core theorem](growing-core-horizon-agent20.md), exact blob e4c245a2c7f056576c10c91a34a25e920ba8b373, and A14's [conditional product tilt](product-tilt-horizon-agent14.md), blob 102f2dd2df8d06250784782b6e887667ca1344a7, by a new arithmetic calculation and dichotomy. They are complementary to the [unrestricted sub-Landau simple-pole theorem](local-core-global-simple-agent14.md), blob 2407f5cc56b7c326d990265c3117cfb5d794c099. They do not prove an unrestricted polynomial horizon.

## 2. Brown series and conditional Fourier mean

Use zero-based gaps b_n=1+sum_(j<n) H_j-H_n. The literal startup gives H(z)=S_L/(1-C). Consequently

    B(z)=sum b_n z^n = 1/(1-z)-A(z),
    A(z)=S_L/((1-z)R),
    R B=(R-S_L)/(1-z).

The coefficients of R are positive integers by the dyadic tail formula, so R(1)>=L. The constant Fourier coefficient of b is mu=1-L/R(1) in [0,1). Since D is squarefree, b is periodic from n=0 with simple unit-root partial fractions. Decompose on CRT coordinates r=n mod q and x_p=n mod p^a_p for each leaf (use its largest occurring exponent, also for pure-only primes). Every nontrivial Fourier mode either has order q, or involves exactly one leaf prime. Thus

    b(r,x)=mu_r+sum_p f_p(r,x_p),      E_(x_p) f_p(r,x_p)=0,
    E_r mu_r=mu.

Actual q modes are absent if e=0 or e=1 and q divides L. Then mu_r=mu for all r. All other cases allowed by D squarefree with actual q modes are e=1 and q not dividing L, or e=2 and q dividing L.

We recall exactly how a conditional-mean upper bound gives a first-failure horizon. In A14's conditional product tilt, a nonnegative prefix through N+d bounds every b_n on [0,N] by d using the positive R convolution. Separation of roots of orders <=2d^2 bounds all Fourier amplitudes by 2d once N>=8(d+1)d^4. Holding r fixed, the integral differences of each f_p in x_p imply that g_p=f_p-min f_p is nonnegative integral and has zero in its support. If the conditional minimum is negative, b=-B+sum g_p with integer B>=1. When mu_r<=J0 for an integer J0>=1, the product-tilt lemma constructs a nonnegative square W^2 of degree at most 64(J0+1) in the leaf variables with E_x[bW^2]<=-1/2. Expanding it yields terms depending on r and at most 64(J0+1)+1 leaves; their periods in the subsequence n=r+qj are products of at most that many leaf powers, each <=2d. The sum of sup norms is (C(d+2))^O(J0+1). Averaging sufficiently many consecutive j approximates their CRT mean with error <=1/4 by counting complete periods and one remainder. Thus nonnegativity on the first q(C(d+2))^(C(J0+1)) gaps contradicts a negative conditional minimum. This is precisely Sections 2-3 of the pinned conditional product-tilt proof, with J0 in place of its original upper bound on the conditional mean. The argument does not require the mean to be nonnegative in advance. In particular a uniform absolute upper bound gives an absolute polynomial horizon.

Alternatively include every mixed prime in the core. The enlarged modulus is q'=q product_(p mixed) p^a_p; the remaining leaf spectra are pure-only and independent of r. Hence their local envelope M_i is 1. Theorem (4) of the pinned [global simple-pole proof](local-core-global-simple-agent14.md) gives q'(C(d+2))^C even if q' is superpolynomial. This proves the second estimate of (2) for every factorization (1).

## 3. Exact cyclotomic-unit convolution at the prime core

Write R=Phi_q^e R_*. For any nontrivial qth root zeta and p!=q,

    Phi_(p^a)(zeta) = (1-zeta^(p^a))/(1-zeta^(p^(a-1))),
    Phi_(q p^a)(zeta) = p/Phi_(p^a)(zeta).                           (3)

Indeed the first identity is the geometric sum and the second follows from Phi_(q p^a)(z)=Phi_(p^a)(z^q)/Phi_(p^a)(z), with the numerator evaluated at zeta^q=1. The polynomial identity follows by separating the roots of Phi_(p^a)(z^q) into orders p^a and qp^a. It holds also for p=2 or q=2. All denominators in (3) are nonzero.

Consequently

    R_*(zeta)=M product_(s=1)^(q-1) (1-zeta^s)^w_s.                 (4)

Pair K numerator endpoints a_j from negative w with K denominator endpoints b_j from positive w, counting multiplicity. For each pair let t_j in {1,...,q-1} satisfy b_j t_j=a_j mod q. Since q is prime, b_j is invertible. Define the indicator J_j on Z/q of the distinct residues {0,b_j,...,(t_j-1)b_j}. Its (unnormalized) Fourier transform at zeta is

    Jhat_j(zeta) = sum_(i=0)^(t_j-1) zeta^(b_j i)
                  = (1-zeta^a_j)/(1-zeta^b_j).

Take ordinary cyclic convolution F=J_1*...*J_K; if K=0 take F=delta_0. Thus F is a nonnegative integral table and (4) gives the exact identity

    1/R_*(zeta) = Fhat(zeta)/M                             (5)

for every nontrivial qth root, simultaneously. This is stronger than an absolute value or cyclotomic norm estimate. We may choose the endpoint pairing to optimize the bound.

Let I_l be the indicator of {0,...,l-1} mod q for 0<=l<q. If q does not divide L and e=1, the coefficient of 1/(1-z/zeta) in A(z) is

    -S_L(zeta)/((1-zeta) zeta Phi'_q(zeta) R_*(zeta))
    = S_L(zeta)/(q R_*(zeta)),

because Phi'_q(zeta)=q/(zeta(zeta-1)). With l=L mod q, S_L(zeta)=S_l(zeta). Inverting the nontrivial Fourier modes using (5) yields

    mu_r=mu - ((I_l*F)(r)-mean(I_l*F))/M.                            (6)

If e=2 and q divides L, cancel one Phi_q from S_L and R. At zeta its quotient S_L/Phi_q has value L/q, by the ratio of derivatives of (z^L-1)/(z-1) and (z^q-1)/(z-1). The coefficient of 1/(1-z/zeta) in A is L/(q^2 R_*(zeta)). Fourier inversion yields

    mu_r=mu - (L/(q M))(F(r)-mean(F)).                               (7)

Equations (6) and (7) are exact, including the sign and shift convention: Fourier transform sum_r f(r)zeta^r, inverse q^(-1)sum_zeta fhat(zeta)zeta^(-r). The zeta=1 Fourier component in the inversion is removed by subtracting the arithmetic mean. All terms depend on the *literal* S_L; the synthetic monotone-forcing barrier of A20 need not satisfy these formulas.

For nonnegative tables U,V on a finite cyclic group, ||U*V||_infty <= ||U||_infty ||V||_1 (unnormalized sum). Each J_j has sup norm 1 and sum t_j<=q-1. Thus

    ||F||_infty <= 1                               if K=0,
    ||F||_infty <= product_j t_j / max_j t_j <= q^(K-1)   if K>=1,
    ||I_l*F||_infty <= q^K.

The last bound can be sharpened to the product of all positive masses l,t_1,...,t_K except the largest, if l>0. A nonnegative table lies in [0,B] when B bounds its sup norm, so its deviation from its mean has magnitude <=B. From (6)-(7), mu_r <= mu+T/M <1+T/M. The conditional product-tilt gate of Section 2 with J0=1+ceil(T/M) proves the first estimate of (2), and if M>=T take J0=2. This proves Theorem A.

**Sign-class improvement.** Since 1-zeta^(-s)=-zeta^(-s)(1-zeta^s), replacing an endpoint by its negative merely produces a sign and a power of zeta. These multiply Fhat by epsilon zeta^h, corresponding to epsilon times a cyclic translate of F. The same centered sup bounds hold. Thus we may combine w_s+w_(q-s) for the unordered class {s,-s} (count the unique class only once when q=2), choose any representative, and use the resulting smaller K. Similarly an individual t_j may be replaced by q-t_j at the cost of a sign and translate, since the total geometric sum of q terms vanishes at every nontrivial root. The same holds for I_l. These refinements can improve the explicit local gate without changing the asymptotic corollary. One must retain the sign/shift if computing exact mu_r, not merely its bound.

**Degree congruence.** As a useful consistency check, in the un-oriented imbalance definition,

    L = 1-e + sum_s s w_s mod q.

Indeed deg Phi_q=q-1, deg Phi_(p^a)=p^a-p^(a-1), deg Phi_(q p^a)=(q-1)(p^a-p^(a-1)). In particular exact K=0 implies q divides L if e=1 and q does not divide L if e=2. Thus e=1 with exact K=0 has no q mode, and e=2 with exact K=0 is incompatible with the assumed squarefree actual denominator. This congruence does not necessarily hold with sign-combined endpoints.

## 4. One unmatched initial pure tower

For each (p,a), pair min(u_(p,a),v_(p,a)) occurrences. Put M_pair=product p^min(u,v). By (3) every paired pair contributes p to R_*(zeta). Every unpaired mixed factor contributes p/Phi_(p^a)(zeta), so its inverse is

    Phi_(p^a)(zeta)/p = (1/p) sum_(j=0)^(p-1) zeta^(p^(a-1) j).

This is the Fourier transform of a probability table on Z/q (repeated residues for p>=q simply accumulate mass). Let P be the convolution of all these probability tables, delta_0 when none occur; it is again a probability table. Under the unmatched pure hypothesis the product of the unpaired pure factors at zeta is either 1, or S_(p^b)(zeta) by telescoping.

Assume e=1 and q does not divide L. If there are no unpaired pure factors, S_L(zeta)/R_*(zeta) is the transform of I_l*P divided by M_pair. If the unmatched pure tower ends at p^b, then

    S_L(zeta)/S_(p^b)(zeta)=(1-zeta^L)/(1-zeta^(p^b))
       = sum_(j=0)^(t-1) zeta^(p^b j),

where t=L (p^b)^(-1) mod q in {1,...,q-1}. This is again an indicator transform, denote it J. Thus in either case

    S_L(zeta)/R_*(zeta) = Khat(zeta)/M_pair,
    K=J*P (or I_l*P),        0<=K(r)<=1.

Equation (6), with the appropriate new table, gives mu_r=mu-(K(r)-mean(K))/M_pair, hence mu_r<=mu+1/M_pair<=2. The conditional-mean gate proves the absolute polynomial horizon, independent of all leaf counts/exponents and all imbalance sizes. The case q divides L is immediate because q then cancels. This proves Theorem B.

When e=2 and q divides L, the inverse of an unmatched pure initial tower is S_t(zeta^(p^b)), where t=(p^b)^(-1) mod q, also an indicator transform. If no pure tower occurs use delta_0. Convolving with P still has values in [0,1], so (7) in this normalization gives mu_r<=mu+L/(q M_pair). Thus M_pair>=L/q is a separate sufficient absolute-polynomial gate for e=2. We do not assert that this condition always holds.

## 5. Bounded imbalance dichotomy

If q is an actual pole order and M<T, then q<=d+1 and T<=L q^K imply log M=O_K(log(d+2)) for fixed K. If k is the number of distinct mixed primes, each occurs to exponent at least one in M, hence M>=(k+1)! (the jth smallest distinct prime is at least j+1). The elementary bound log((k+1)!)>=floor(k/2) log(k/2) gives k=O_K(log(d+2)/log log(d+3)). Every p^a_p<=2d; the enlarged core q' satisfies

    log q' <= log q + k log(2d) = O_K(log(d+2)^2/log log(d+3)).

Use the second estimate of (2). In the large-M branch, or if q is not an actual pole order, the already proved absolute polynomial gate is stronger. This proves the quasi-polynomial corollary. If a_p<=J v_p for every mixed prime, then

    product_(p mixed) p^a_p <= product_(p mixed) p^(J v_p)=M^J.

In the small-M branch this is <= (L q^K)^J, polynomial for fixed K,J. This proves the polynomial corollary. The identical argument works after sign-class combination.

## 6. Valid family with growing q, mixed/pure overlap, and superpolynomial full period

For every integer k>=1, let p_1<...<p_k be the first k primes >=5 and let q be the next prime. Take a prime a>q p_k with a<=2q p_k (Bertrand's postulate). Choose b in {2,3} so b is not congruent to a mod q. Define

    R(z)=S_a(z) S_q(z^b) product_(i=1)^k S_(p_i)(z^(q p_i)),
    L=a+b(q-1)+sum_i q p_i(p_i-1).

The factorization is

    R=Phi_a Phi_q Phi_(qb) product_i Phi_(p_i^2) Phi_(q p_i^2),

squarefree, with all orders distinct, q not dividing L because L=a-b mod q, and exactly the prime-star form (1). The coefficients are valid for a PLRS: each representation of an index is a tuple of coordinates with weights 1,b,qp_1,...,qp_k and ranges given by the geometric factors. All these latter steps are distinct and less than a, so the support is contiguous and positive (successively add overlapping translates of the first interval). r_0=r_1=r_(L-1)=1. To bound r_j by 2r_(j-1), map a tuple of weight j with positive first coordinate to weight j-1 by decrementing that coordinate. For a tuple with first coordinate zero, decrement its first positive later coordinate of weight s and set the first coordinate to s-1. This is in [0,a-1], and is injective within the second class because the value s-1 determines which coordinate was decremented. The first map is injective too. Thus r_j<=2r_(j-1). Set C=1-(1-2z)R: c_1=1,c_L=2, all coefficients nonnegative integers, C(1/2)=1, and positive principal root 2.

The q-mode is actual, as are all mixed qp_i^2 orders because q does not divide L. The actual pole period is therefore at least q product_i p_i^2. The canceled pure factors p_i^2 can only occur when p_i^2 divides L; their product divides L. Hence the product of the remaining pure p_i^2 factors is at least (product p_i^2)/L, so there is genuine unbounded pure/mixed coexistence as well. Elementary Bertrand iteration gives log q,log a,log L=O(k); distinct primes give log product p_i>=log((k+1)!)=Omega(k log(k+1)). Therefore the actual pole period, and even the product of the surviving pure/mixed leaf periods, exceed every fixed power of L for sufficiently large k. Also q grows unboundedly. This family falls outside a fixed actual core period and outside the previous no-pure/mixed-coexistence theorem.

At the q core all p_i^2 pairs cancel their unit ratios, leaving

    R_*(zeta)=b (product_i p_i) S_a(zeta)/S_b(zeta).

Thus K<=1, M=b product p_i, and a_p<=2 v_p for every mixed prime. Theorem A gives an absolute polynomial exponent for this family (fixed K=1,J=2); in fact M>=q for all sufficiently large k by the above estimates. Theorem B also applies, since Phi_a is the sole unpaired pure initial tower. This is a new valid class with polynomial first-failure horizon despite a superpolynomial full period and growing actual shared-core order. It is not a claim that the first-failure indices in this family are superpolynomial; some can fail very early.

## 7. Verification and limitations

The accompanying exact diagnostic passes 556 small squarefree-actual prime-star factorizations, 513,424 direct integer series positions (26 e=2 cases, 133 canceled q modes, 363 cases with a canceled factor), and 445 exact one-tower comparisons. These algebraic tests need not all be valid PLRS. The separate valid family test checks all 156,928 denominator coefficients for k=1,...,8, the exact imbalance and actual-period conditions, and an independent literal recurrence prefix of length 3L for k=1. [Lean scalar gates](../sims/PLRSPrimeForcing14.lean) check the nonnegative convolution bound, centered-table bound, threshold inequalities and dense-prime-power product estimate. Seven named reports pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard propext and Quot.sound only. These are supporting finite/integer checks; the root-of-unity identities, generating functions, CRT product tilting, and asymptotic arguments are mathematical prose, not fully Lean-formalized. The exact diagnostic is [plrs_prime_forcing_check14.py](../sims/plrs_prime_forcing_check14.py).

Theorems use the entire factorization of R, not just actual orders: even canceled factors influence R_*(zeta), and dropping them would make (3)-(7) incorrect. A common core containing several primes or higher prime powers, and unbounded unit imbalance without the one-tower gate, remain open. No unrestricted polynomial or supercubic lower bound is claimed, and no original count changes.
