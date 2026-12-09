# Primitive-period packing and binomial numerator factorization for the odd projective cycle

Agent35, 2026-12-08. Author-level analytic extension of [projective Laplacian switches](projective-laplacian-agent35.md). It closes the exceptional full-projective-component single-cycle case at ALL admissible radii, and gives a new elementary cubic-root-scale conditional radius bound. No whole-original Q12 ACCEPT or verified count increment. The general nonexceptional Laplacian remains a separate problem.

## Theorems

Use the notation of the preceding projective Laplacian theorem: an exact r-subset sum basis of size m=cp+2, with marginal c complete C_p cycles and two coincident extras at zero, p>=11 prime, r=bp+s, 0<=b<c, 2<s<p, R=min(r,m-r), lambda=binom(c-1,b), K=ker(pi), |K|=binom(m,r)/p. Let n=(p-1)/2. Assume the projective steps s/(s-1),(s-2)/(s-1) generate a subgroup of odd order d, and after automorphism and swapping the steps they are (1,2). There are t=n/d components and d>=5. Put tau=(2^d+1)/3.

**A. Exact primitive-period packing.** For a prime q dividing |K|, put a_q=v_q(|K|), mu_q=min(a_q,v_q(tau)). Define e_q as the least positive period such that q^mu_q divides sigma_e = sum_(i=0)^(e-1)(-2)^i. Thus e_q|d; e_q=1 when mu_q=0, e_3=3^mu_3, and for q!=3 with mu_q>0, e_q=ord_(q^mu_q)(-2). For any nonempty set J of distinct prime divisors of d, call q bad if q|lambda or e_q does not divide d/l for EVERY l in J. In the latter clause the intended precise condition is: for each l in J, e_q does NOT divide d/l. Set B_J=product_(q bad) q^a_q and

    L0 = t * (d/product_(l in J) l) * product_(l in J) floor(l/2),
    L = min(L0, floor(R/(c*2^|J|))).

Necessarily 2^L <= B_J. An even sharper bound is obtained by replacing q^a_q on the non-lambda bad primes by |K[q^mu_q] intersect K_q|. The weaker exact integer B_J needs only factorization of the binomial order (not of tau). For J consisting of all prime divisors of d, the non-lambda bad primes are precisely those with e_q=d.

**B. Elementary uniform cubic-root-scale bound.** For every fixed epsilon>0 and all sufficiently large p, this exceptional marginal is impossible when

    H=R/c >= p^epsilon * max(c, m^(1/3)).

No coprimality assumption, no near-cyclicity theorem, no prime-distribution theorem, and no global Q12 linear cutoff is used. As a consequence, for every fixed 0<=gamma<1/8 and sufficiently large p, the exceptional marginal is impossible for all c<=p^gamma and ALL admissible s,b (no additional radius hypothesis).

**C. Full projective single-cycle exclusion.** If c=t=1, the exceptional marginal is impossible for EVERY p>=11 and EVERY admissible s. More explicitly, unless d is a power of 3, a single product-box switch of weight 2^omega(d) actual elements suffices; if d=3^k, k+1 disjoint cosets of the order-three subgroup, with three choices per coset, suffice at R>=2(k+1). The exceptional step relation itself implies the necessary padding. No Zsigmondy theorem or asymptotic bound enters this proof.

The new conclusions concern only the odd exceptional graph family. The previously proved generic integer switches, distinct-extra carry theorem, and proportional-radius asymptotics retain their stated scopes. In particular the all-radius asymptotic overlap with combining an earlier global linear cutoff and [A85's concentrated-extra theorem](concentrated-extra-switches-agent85.md) is not claimed as a new original result; B supplies a direct smaller-radius mechanism independent of those inputs, and C is a finite uniform theorem.

## 1. Periods of the multiplied fibre sums

On each odd projective component let P_i be the sum of the 2c actual elements at the opposite pair indexed by i in Z/d. This lies in K without a split. The full-group incidence theorem gives, after choosing cyclic orientation, T_(i+2)+T_(i+1)=2T_i for T_i=lambda P_i. The adjacent difference D_i=T_(i+1)-T_i satisfies D_(i+1)=-2D_i and hence D_i=(-2)^i D_0. Telescoping the cycle gives tau D_0=0, since sigma_d=(1-(-2)^d)/3=tau. For any positive e,

    T_(i+e)-T_i = sigma_e D_i.

In the q-primary component q^mu_q kills D_i. The least positive integer e with q^mu_q|sigma_e is a period of all T_i in that component, and divides d. For q!=3, 3 is invertible modulo q^mu_q, so this is the usual multiplicative order of -2. For q=3, v_3(sigma_e)=v_3(e): the elementary lifting identity v_3((-2)^e-1)=1+v_3(e) follows by factoring a^3-1=(a-1)(a^2+a+1), the latter factor having valuation one when a=1 mod 3, and by the geometric sum modulo 3 for exponents coprime to 3. Thus e_3=3^mu_3. The q=2 case has mu=0 because tau is odd.

Select the order-l subgroup of the cyclic component for each l in J. Their internal direct product has order product l. On each coordinate choose disjoint pairs (0,1),(2,3),..., and in each product coset take all corresponding boxes of 2^|J| nodes. Exactly L0 such boxes are disjoint. Split each box into the even/odd parity halves, each containing 2^(|J|-1) nodes. The two choices select c*2^|J| actual elements. Whenever e_q|d/l, the shift d/l fixes T in the q-primary component, so pairing signs in this coordinate cancels the multiplied difference in that primary component. For q not bad, q does not divide lambda, and this implies cancellation for P itself. For non-lambda bad primes, differences are killed by q^mu_q. Therefore among all 2^L equal-cardinality choices of L boxes, their sums lie in one translate of the product of the bad primary groups (or the indicated torsion subgroups). If two sums were equal, adding the same r-W outside elements, W=L*c*2^|J|<=R, would contradict perfect injectivity. This proves A.

For J all primes dividing d, any proper divisor e_q of d divides d/l for at least one of them, proving the last clause of A. Also L0>=n/3^omega(d), since floor(l/2)/l>=1/3. This is the sparse primitive-period filter; it removes all proper periods simultaneously.

## 2. New arithmetic bound on full-period primes

For any q not dividing d with e_q=d, q!=3: the 3-primary period is a 3-power dividing d. Also q!=2. The order of -2 mod q^mu is d, and the kernel of reduction of units mod q^mu to mod q is a q-group. Since q does not divide d, the order mod q is also d. As d is odd, 2d divides q-1. Thus q=1+2d*k, k>=1.

A prime q dividing binom(m,R) must divide some term m-j of its numerator, 0<=j<R (this remains true even if q divides the denominator). Write m-j=h*q with h>=1. Since p=2dt+1 and m=2ctd+c+2, reducing modulo 2d gives

    h+j = c+2+2d*ell,       h*(q-1)=2d*(ct-ell),
    h*k = ct-ell > 0.

The integer ell ranges over an interval of length at most m/(4d^2)+R/(2d), since h<=m/(2d+1) and 0<=j<R. For each ell there are at most tau_div(ct-ell) positive divisors h, each determining at most one q. Here tau_div denotes the divisor-counting function, not the critical order tau. Also 1<=ct-ell<=m, since h+j>=1 implies ell>=-(c+1)/(2d). Consequently the number of full-period primes outside d dividing |K| is at most

    (2 + m/(4d^2) + R/(2d)) * max_(1<=v<=m) tau_div(v).       (1)

This is the key additional bound: it replaces a residue-class count of order m/d by a divisor count of order m/d^2+R/d, without any conjecture on primes.

For c=1 and d>R, p<=2R^2 (proved below) implies t<R. Hence h<=t<R and j<R imply h+j<2d. The congruence h+j=3 mod 2d and h+j>=1 force h+j=3, so h=1,2,3. The candidate h=1 is q=p, absent from K because v_p(binomial(p+2,s))=1. The other candidates require respectively 2|t or 3|t, and are q=dt+1 or q=2dt/3+1. This gives an explicit at-most-two-prime bound in this regime.

## 3. Proof of the cubic-root-scale bound B

For every prime q the highest primary order q^v_q(binomial(m,r))<=m, since the base-q carry count is at most floor(log_q m). Thus each q in a bad set contributes at most log_2 m to the logarithm of its primary product. Also omega(lambda)<=log_2(lambda)<=c-1, and omega(tau)<=log_2(tau)<d.

Write H=R/c. Since H<=p/2+1, the hypothesis implies c<=p^(1-epsilon)+O(1) and m<=p^2 for all sufficiently large p (if epsilon>=1 and the range is empty there is nothing to prove). In particular all logarithms of m are O(log p). The standard elementary divisor bound max_(1<=v<=p^2) tau_div(v)=p^o(1) is uniform: for any small fixed alpha>0, large primes satisfy a+1<=2^a<=q^(alpha*a), and the finitely many small primes contribute at most a fixed power of log p. Letting alpha tend to zero gives the stated bound. Thus 2^omega(d) and 3^omega(d) are p^o(1) as well.

Fix eta=epsilon/4. If d<=H*p^(-eta), use the original direct torsion packing from the preceding proof. Take W=min(floor(H/2),t*floor(d/2)) and distribute W among the t components with counts k_i<=floor(d/2). Since d>=5, t*floor(d/2)>=(p-1)/5, and H<=p/2+1, W>=H/3 for large p. There are product binom(d,k_i)>=2^W distinct padded sums in a coset of K[lambda*tau]. The logarithm of the full primary product supported on primes dividing lambda*tau is at most (c-1+d)log_2 m=o(H), because c<=H*p^(-epsilon) and d<=H*p^(-eta). Contradiction.

Otherwise d>H*p^(-eta). Use A with all primes dividing d. By (1), the full-period primes outside d number at most

    (2 + O(m*p^(2eta)/H^2) + O(c*p^eta))*p^o(1).

The hypothesis implies m<=H^3*p^(-3epsilon) and c<=H*p^(-epsilon). Therefore the expression is at most

    (2 + O(H*p^(-3epsilon+2eta)) + O(H*p^(-epsilon+eta)))*p^o(1).

Add at most omega(d) full-period primes dividing d and at most c-1 primes dividing lambda. Each contributes at most log_2 m. Since H>=p^epsilon, we obtain log_2 B_J <= H*p^(-kappa) for some kappa>0, uniformly for large p. But L0>=n/3^omega(d) and the radius cap floor(H/2^omega(d)) show L>=H*p^(-o(1)) (H<=p/2+1). This contradicts A. The proof uses only integer divisor counts and the binomial primary-order bound.

The exceptional step relation means that one of v=u^2, v=-u^2, u=v^2, u=-v^2 holds in F_p, where u=s/(s-1), v=(s-2)/(s-1). Clearing denominators, p divides at least one of the four positive polynomials

    3s-2, 3s-4, 2s^2-3s+2, 2s^2-5s+4.

Replacing s by p+2-s exchanges u,v; hence the same statement applies to S=min(s,p+2-s)>=3. Each polynomial at S is positive and <=2S^2. Consequently p<=2S^2<=2R^2. If c<=p^gamma with gamma<1/8 then H>=p^(1/2-gamma)/sqrt(2), whereas max(c,m^(1/3))<=O(p^max(gamma,(1+gamma)/3)). The exponent 1/2-gamma is strictly greater than both gamma and (1+gamma)/3. Choose epsilon smaller than these gaps. B now excludes all admissible radii for this range of c.

## 4. Proof of the exact full-component theorem C

Take c=t=1, so m=2d+3, p=2d+1, lambda=1. The p-primary is absent from K by the one-carry calculation. We show that no q!=3 can have e_q=d.

If q does not divide d, then q=1 mod 2d by section 2. The first possible prime q=p is absent and every later possibility is >=4d+1>m. If q divides d and q!=3, write d=e*q^k where e is the order of -2 mod q and k>=1, using the q-group reduction kernel. As e is odd and divides q-1, q>=2e+1. Having full period mod q^mu forces mu>=k+1. But q^mu>=q^(k+1)>=(2e+1)q^k=2d+q^k>2d+3=m, since q>=5. Impossible by the binomial primary-order bound.

The remaining q=3 has period 3^mu, so full period can occur only if d=3^k. Unless d is a pure power of 3, A with all prime divisors and B_J=1 gives a single switch provided R>=2^omega(d). This padding is automatic from R^2>=p/2=d+1/2. For omega=1 the required weight is 2. For omega=2 use d>=15 and R>=4. For omega>=3 use d>=3*5*7*4^(omega-3)>=4^omega (all additional distinct odd primes exceed 4). This proves the non-3-power case.

If d=3^k, k>=2, the proper periods divide d/3. In each coset of the order-three subgroup, all three choices of one node have the same sum in every primary except possibly 3. Choose k+1 such cosets; there are d/3=3^(k-1)>=k+1 (induction from k=2). The possible 3-primary sums number at most d, because q^a<=m=2*3^k+3<3^(k+1) for k>=2. Thus 3^(k+1)>d gives a collision whenever R>=2(k+1). For k>=4, 3^k>=(2k+1)^2 by induction from k=4; R^2>=3^k+1/2 gives exactly this padding. For k=3, p=55 is not prime. For k=2, p=19; -7 is nonsquare mod19 so only 3s=2,4 are possible, giving s=7,14, R=7>=6. This completes the exact theorem without primitive-prime existence assumptions.

## 5. Evidence and limits

[Exact Python reproducer](../sims/primitive_period_agent35.py), standard library only: 5,096 literal small-period checks (geometric sums, q-adic valuation, minimal periods and shift cancellation); run --pmax 30000 --cmax 1 gives 8,074 exceptional scalar profiles including 4,762 t=1 profiles, 4,037 complement-normalized cases, 3,651,046 primary periods and 148 full-period primaries. All 4,037 cases pass the direct exact capacity comparison; 4,034 pass the binary box comparison, zero residual cases in their union. The t=1 c=1 exact theorem and its 3-power arity are also checked literally. A separate --pmax 3000 --cmax 4 gives 1,068 scalar profiles, 644 t=1, 5,340 parameter cases, 1,520,581 primary periods, 527 full-period primaries, 5,319 direct and 5,237 box passes, 20 residual cases (all c>=2); these are not asserted excluded by the diagnostic. The code tests congruences, valuation, primary bound and numerator arithmetic, not existence of a perfect basis.

[Lean 4.36.0-rc2 arithmetic](../sims/PrimitivePeriod35.lean): eight kernel-checked declarations with standard axioms only, including the exact numerator and divisor identities, c=1 short congruence, radius polynomial bound, positive-divisor bound, geometric identity, oversized full-period primary and three-coset count. The group-theoretic and asymptotic bridges are analytic, not claimed formalized.

Independent review and wider priority pending. The Q12 whole-original HOLD is unchanged. The exceptional c=t=1 case is now fully closed for every admissible radius; the remaining generic graph and unrestricted marginals are not solved by this result.
