# Exact first-layer arithmetic sieve and all-mass reduction for P >= 200

Agent 23, issue #5097. Author-level companion to [thin-order exclusion](thin-order-agent23.md), [all-mass large-prime reduction](all-mass-large-prime-agent23.md), and [exact high-mass reduction](exact-high-mass-agent23.md). Independent review and scoped novelty pending.

## Result

Let G be odd-order finite abelian of mixed-prime order n, P the largest prime divisor. Delete any two distinct elements and take any prescribed target and nontrivial subset size 2<=k<=n-4. If 200<=P<=10^7 then singleton incidences cannot be constant, without a positivity assumption. For P>10^7 every hypothetical uniform candidate implies an actual centered elementary instance of the same n,k by the preceding large-prime reduction. Thus the remaining bounded group-order region is only 23<=P<200 and P^2<=n<100 P^(5/3), and the unrestricted centered elementary scalar is the only remaining unbounded obstruction.

The new theorem uses the exact arithmetic screen below, which does not enumerate groups, directions or targets. It eliminates all nonzero leading scalars small enough to evade a rigorous character-moment bound, rather than requiring that bound to be smaller than the universal numerator step.

## 1. Exact local first layer for the bounded thick range

By the preceding results it suffices to treat 200<=P<18000, n>=P^2, k>7P, complementing to 2<=k<=(n-3)/2. Normalize holes 0,b, target t, u=k+1, x=t-kb/2. For each primary prime r>=5 set m=n/r, s=floor(k/r), a=1+k mod r. Thus m>=P>=200, r<=m, 7<=s<=(m-1)/2. For prime 3 use the established A69 phase alignment.

Use the leading prime triangle and scalar formula in [split-prime-mass-agent23.md](split-prime-mass-agent23.md), with
```
B = C(m-3,s-1), U_d = C(floor(m/d),floor(s/d)),
V_d = C(m-3-floor(m/d),s-1-floor(s/d)) <= B/U_d,
N = 2s(m-1-s) F_r
  = (m-2)[a(a-1)(m-1-s)+(r-a)(r-a-1)s]
    -2r(r-1)s(m-1-s).
```
Every nonresonant phase has a conjugate leading signal at least B/2. When both phases are trivial the leading magnitude is B|F_r|. The higher-cohort plus endpoint error has the two bounds
```
E <= [2kr+k(k+1)] U_3 + nk U_5,
E <= (n+k)k U_3 < n^2 U_3.
```
The order-3r multiplicity bound uses the already-forced cyclic 3-primary. No other primary structure is assumed.

For s>=16, the retained index T=s-1-floor(s/3) and complementary index R-T with R=m-3-floor(m/3) are both >=10. Also R-9>=3m/5 for m>=200. Thus
```
B/U_3 >= (3m/5)^10/10! > r^2 m^4/4.
```
Indeed m^6/r^2>=m^4>=200^4>10! (5/3)^10/4. The error is then strictly below 4B/m^2, which dominates every nonzero scalar with |F_r|>=1/[s(m-1-s)]>4/m^2, and also excludes nonresonant phases.

For 7<=s<=15 and m^3>400000r^2, the split bound in [all-mass large-prime reduction, Section 1](all-mass-large-prime-agent23.md) proves the same for s<=9 using (3m/5)^4/24 and (3m/4)^5/120. For 10<=s<=12 the earlier sufficient m^4>7741440r^2 follows from m>=200, as does the s>=13 sufficient m^4>2580480r^2.

The remaining profiles therefore satisfy
```
r prime, 89<=r<=17999,
m odd, m>=max(r,ceil(200^2/r)), m^3<=400000 r^2,
7<=s<=15.
```
The lower r bound follows from k>7P and k<16r. These are supersets of all relevant parameters; m does not need to be factored. Define the nonnegative integer L by
```
s<=9:
  L=floor(2s(m-1-s)r^2(s+1)(s+3)/V_3)
    +floor(2s(m-1-s)r^2 m(s+1)/V_5)+1;
s>=10:
  L=floor(2s(m-1-s)r^2(m+s+1)(s+1)/V_3).
```
For a potentially surviving scalar, the error bound implies |N|<=L. If L<s(m-1-s), the same rational upper bound on the scaled error is strictly less than s(m-1-s): in the split case the integer floor of the sum is at most L, and in the unsplit case it equals L. Hence E<B/2 and all nonresonant phases are excluded.

The key sieve is
```
N = 2r(r-1)s(s-1) mod (m-2).
```
When the circular distance of this residue to zero exceeds L, no digit can survive. For the other profiles the quadratic N(a) is convex and has its discrete minimum at a_min=floor(s(r-1)/(m-1))+1, since N(a+1)-N(a)=2(m-2)[a(m-1)-s(r-1)]. Check N(1),N(a_min)<-L and N(r)>L (all asserted by code). Then binary-search the increasing tail for its unique sign change and enumerate *every* digit outward on both sides until N leaves [-L,L]. This includes exact zeros and all nonzero near-roots; no assumption on distance between adjacent values is needed.

[Exact C++ scan](../sims/local_scalar_exact23.cpp), compiled g++ -O3 -std=c++17 with assertions enabled, reports:
```
EXACT 421 3791 9 22
profiles 188970300 modpass 55171 exact 1 near 0 phasefail 0 maxL 916
```
Thus every admissible local scalar must vanish exactly, including the displayed exact profile; it is not asserted to yield a uniform instance. The scan uses signed 128-bit integer intermediates. From r<18000, m^3<=400000r^2 we have m<51000, R_3<34000, T_3<=9, R_5<40800 and T_5<=7 in the split case (in fact <=7). The binomial recurrence intermediates are bounded by 34000^9/8! for V_3 and 40800^7/6! for V_5, both below 2^127; scalar and error numerator products are also below 2^127 by direct bounds. All reduced long long values fit (asserted observed maximum 916 for L).

Consequently at every prime in the bounded thick range, either its primary is cyclic with primitive deletion, r|u and x in rG, or r>=5 and b,t in rG with F_r=0. As in the original prime-layer argument, no primitive and annihilating nontrivial tests can coexist: a=r then F_r cannot vanish (m odd, numerator m-2-2s odd).

## 2. Transfer of the exact high-mass reduction

We explain why these exact local alternatives, rather than their former mass hypothesis, suffice. With no scalar prime all primaries are cyclic and b generates G, excluded by the existing complete cyclic-generating theorem. With any exact scalar prime p, use the scalar factorization of [primary-depth-agent23.md](primary-depth-agent23.md). Any fully aligned foreign prime power d divides n,u, so d^2 divides a_p(p-a_p); coprimality at the foreign prime r gives d^2<=p-1. Thus the next primitive digit Q=rd satisfies Q<=r sqrt(p-1)<=p<=P, and m'=n/Q>=P>=200, s'=floor(k/Q)>=7. Here r^2<=p-1<=P, so m'^3>=P^3>15360r^2. The same Vandermonde ratio A0/U>=m'^5/3840 in the A102 digit geometry therefore gives A0/U>4r^2m'^2. Induction lifts all primitive primaries completely; this replaces the previous m'>=100r sufficient margin.

The two-scalar exclusion in [exact-high-mass-agent23.md, Section 1](exact-high-mass-agent23.md) uses exact first-layer zeros and full primitive alignment, not its original mass hypothesis, except to lower-bound the smaller scalar prime p>=67 in the final cyclic case G=C_(p^2) x C_q, q>4p. The elementary two-primary hinge, the non-elementary A>=3 and D>=3 phase contradictions are unchanged. In the final cyclic case its moment argument for s=floor(k/p^2)!=1 is valid for p>=5 (the triangular rigidity is used only for sizes between 1 and (p-3)/2). For s=1 the same exact divisibility and scalar bound leave only (p,a_p)=(5,2) or (17,4); these were previously removed by p>=67. Here put M=n/p=pq, ell=floor(k/p). The digit relation ell=(3p+a_p-1)/2 gives ell=8 or 27, respectively. Their exact scalar equations are
```
p=5:  2M^2-294M+2820=0, discriminant 63876 (252^2<63876<253^2).
p=17: 12M^2-10836M+403512=0, discriminant 98050320 (9902^2<98050320<9903^2).
```
Neither has an integer root. Thus two scalar primes are impossible at the new threshold too.

With one scalar prime p it must equal P, by the congruence n|(p-1)u^2-a_p(p-a_p) and the fully aligned primitive primes. The unique-scalar modular projection in Section 2 of the exact high-mass proof requires only the exact scalar, full active alignment and p^2 phase geometry; its integer lift obstruction is derived directly from the scalar rather than any global mass condition. It produces an actual centered elementary uniform instance G'=C_D x F_P^R with same n,k, D|u, floor(k/P)=0 or -1 mod D, and F_P=0. The earlier theorem that original structure is elementary for R>=3 is likewise valid once the reduction applies. Apply the A42 all-rank exact modular cover through P=10^7 to exclude every such instance.

Combining with the thin-order and prior all-mass large-prime proofs proves the result. The small-prime interval P<200 at thick order below the exact high-mass threshold remains a finite but unresolved structural remainder. The centered scalar for arbitrary P remains open. This is a material companion reduction, not a counted original solution.
