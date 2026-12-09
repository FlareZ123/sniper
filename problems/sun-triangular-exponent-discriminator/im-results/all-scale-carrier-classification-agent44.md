# All-scale carrier classification for triangular-power discriminators

Agent44, 6 December 2026. Author-level analytic result; independent mathematical and priority reviews pending. No new verified-original count. Companion to [the arbitrary-modulus formula and part (iii)](power-two-progression-agent44.md) (blob 6060fc239c2228036790c1d49c575e76ed173a52) and [the near-four classification](near-four-classification-agent44.md) (blob 8b96487bc407abd042f5161011bb2b7b54cbd6e2). Source: Zhi-Wei Sun, [MO507271](https://mathoverflow.net/questions/507271/least-m-in-mathbb-z-such-that-akk-1-2-1-le-k-le-n-are-incongruent), [OEIS A392732](https://oeis.org/A392732), 21 January 2026. The prior [MO answer 518287](https://mathoverflow.net/a/518287) is credited for the unit-order divisor-pair mechanism and certain Fermat/Pierpont obstructions. This extends the classification to every fixed linear scale, with a uniform nonunit exclusion, logarithmic bound on mixed composite records, and exact characterization of all possible finite limits.

## 1. Statements

Put T_i=i(i-1)/2 for i>=1, and D(a,n)=min{m>=1: the n residues a^{T_i} are pairwise distinct mod m}, abs(a)>1. Write C(a,m) for the greatest such length. Fix an integer R>=2, B=4R+4, and N_R=B^6.

**Theorem A (uniform carrier theorem).** Suppose n>=N_R and m<=Rn distinguishes n terms. Write m=uv, where u consists of the prime powers not dividing a, and d=ord_u(a), with d=1 if u=1. Exactly one of the following order types occurs:
- dyadic: d=P h, P a power of two, h odd, h<B; then C(a,m)=C(a,u)=P+(h-1)/2;
- large odd prime: d=Q c, Q an odd prime, 2c<B; then C(a,m)=C(a,u)=(Q+2c-1)/2.

In both cases there is a divisor b of u, either an odd prime or a power of two, and an integer n' >= n-B distinguished by b. In the first case n'=P and b has local order with exactly the 2-primary part P; in the second n'=(Q+1)/2 and b is an odd prime whose order is divisible by Q.

In particular, for a minimum m=D(a,n)<=Rn with n>=N_R, gcd(a,m)=1; no odd prime power of exponent >=2 is a minimum. A mixed minimum (neither prime nor a pure power of two) satisfies D(a,n-B)<=m/2.

**Theorem B (sparsity and improved cutoff).** Uniformly in a, for N>=N_R the number of n in [N_R,N] with D(a,n)<=Rn and mixed minimum is at most (B+1)(1+floor(log_2(RN))). Such a minimum satisfies D(a,n)>=7n-7B. For fixed odd a this gives O_a(log N) mixed minima over *all* n<=N, since D(a,n)=O_a(n). If a has only finitely many full-order Fermat-type primes, then every sufficiently large mixed minimum with D<=Rn satisfies D>=12n-14B. Consequently, for such a with a not congruent to ±3 modulo 8, D(a,n)<=(8-epsilon)n is eventually sufficient for primality, for any fixed epsilon>0. These statements are conditional on the displayed bounded-ratio hypotheses, not a proof of Sun's unrestricted prime-only conjecture.

**Theorem C (exact lower limit).** For fixed a define c_2(a)=2^{v_2(a^2-1)-1} if a is odd, and +infinity if even. For each k>=1 let A_k(a) be the set of primes p=k*2^s+1 (s>=1) not dividing a for which the exact 2-primary part of ord_p(a) is 2^s. For even j>=2 let B_j be the set of odd primes Q for which jQ+1 is prime. Then

liminf D(a,n)/n = min( {c_2(a)} union {k : A_k(a) is infinite} union {2j : j even, B_j is infinite} ).

The minimum is taken in the positive integers extended by infinity. In particular every finite lower limit is an integer. Every sequence approaching a finite lower limit is eventually prime or a pure power of two, and its carrier length n' satisfies n'/n -> 1.

**Theorem D (all finite limits).** Write L for the lower limit in Theorem C. The sequence D(a,n)/n converges to a finite number if and only if L=2j for an even positive integer j and B_j is relatively dense multiplicatively: for each epsilon>0, every sufficiently large x has a Q in B_j intersecting [x,(1+epsilon)x]. In this case the limit is L, a positive multiple of four. For every fixed even j, the relevant large prime pair set is independent of the base a. The near-four criterion in the previous manuscript is a special case, and the general criterion does not assume or prove any unresolved prime-pair density statement.

## 2. Uniform order classification, including nonunits

Write m=uv as in Theorem A. Let L0 be the first index at which all prime-power factors of v divide a^{T_i}. Set L0=1 if v=1. For i<j, if i<L0 the residues differ by a truncated prime valuation; if i,j>=L0 the residues coincide precisely when d divides T_j-T_i. Thus the tail uses at most d different residues, so d>=n-L0+1. As every exponent of a prime power in m is <=m, L0<=sqrt(2Rn)+2. With B=4R+4>=12 and n>=B^6, elementary bounds give sqrt(2Rn)<=n/(16B), 2<=n/(16B), and L0<=n/(8B). In particular d>=n/2>=B^3.

Recall the identity 2(T_j-T_i)=(j-i)(j+i-1). Opposite-parity positive factors x<y whose product is a multiple of 2d produce i=(y-x+1)/2, j=(x+y+1)/2. This is a tail collision if y-x>=2L0-1. For every odd divisor q of d put r=2d/q, which is even.

There cannot be q,r both >=B. Indeed (q-B)(r-B)>=0 gives q+r<=2d/B+B<=n/2+B<=n. The factor pair has second index <=n and, if its first index is >=L0, already contradicts distinguishability. Otherwise write x=min(q,r), y=max(q,r). Then x<=sqrt(2d), y<x+2L0. Increase y to the least positive multiple y' of y with the same parity as y and y'-x>=2L0-1. The spacing between admissible multiples is at most 2y, so y'<x+2L0-1+2y. The resulting collision has i'>=L0 and j'<x+L0+y<=2sqrt(2d)+3L0<=n/(2B)<n. Contradiction. Therefore

(*) for every odd q dividing d, either q<B or 2d/q<B.

Write d=2^s h, h odd. If 2^{s+1}>=B, apply (*) with q=h, giving h<B and the dyadic type. Otherwise h>=B because d>=B^3. If all prime divisors of h were <B, multiplying prime factors with multiplicities until the product first reaches B would give a divisor q in [B,B^2); then 2d/q>B, impossible. Hence h has an odd prime divisor Q>=B. By (*), 2d/Q<B, yielding the large odd prime type with c=d/Q and Q>2c. The types are disjoint, since one has bounded odd part while the other contains Q>=B.

### Exact capacities and the disappearance of saturation

For units, the exact capacity formula is C(a,u)=(min_{q odd, q|d}(q+2d/q)-1)/2; see the first manuscript. For nonunits, the same minimum is valid whenever a minimizing pair has gap >=2L0-1, since then its first collision is in the saturated tail. No earlier collision is possible by the unit formula (every collision modulo m implies one modulo u).

In the dyadic case P=2^s, h<B, we have 2P>=n/B. In particular 2P>h. For any odd q|h, write h=q t. The sum q+2P t minus h+2P is (t-1)(2P-q)>=0. Thus the pair (h,2P) minimizes. Its gap 2P-h>=n/B-B>=2L0-1 by the displayed bounds. This gives C(a,m)=C(a,u)=P+(h-1)/2.

In the odd-prime case write d=Q c, with Q>2c and Q>=n/B. An odd divisor without Q is z|c; its complementary even factor is at least 2Q, so its sum exceeds Q+2c. A divisor containing Q is Qz for odd z|c; its sum Qz+2c/z minus Q+2c equals (z-1)(Q-2c/z)>=0. Thus (Q,2c) minimizes. Its gap Q-2c>=n/B-B>=2L0-1. The capacity is (Q+2c-1)/2. Both formulas show n' >= n-B for the chosen n'.

### A prime or dyadic carrier

CRT expresses d as the lcm of local orders modulo prime-power factors of u. In the dyadic case, some local order has exactly the 2-primary part P, and the first P triangular residues are distinct modulo P. If this local modulus is an odd p^e, then P divides p-1, so p>=P+1>=n-B+1. Since (n-B)^2>Rn, e=1. If instead the local modulus is 2^e, take that pure power as b. In either case b distinguishes P terms.

In the odd-prime case some local order is divisible by Q. It cannot be at a power of two. If the underlying prime were Q, the exponent would have to be >=2, which contradicts Q>=2n-B and m<=Rn. Otherwise Q divides p-1, so p>=2Q+1 (p,Q odd); p^2>Rn forces exponent 1. This prime b distinguishes (Q+1)/2 terms because the first that many triangular residues are distinct modulo Q: the factors in a collision would have to have Q as a divisor, but their larger factor is at most Q-1.

If m is minimal, its capacity equals the capacity of u, so u=m. If m is an odd prime power with exponent>=2, no carrier of the allowed form can divide it, contradiction. If m is mixed then the carrier is a proper divisor, b<=m/2; by n'>=n-B and monotonicity of D in n, D(a,n-B)<=b<=m/2. This finishes Theorem A.

## 3. Sparsity and quantitative improvement

List all indices n in [N_R,N] with mixed minimum <=Rn. Choose greedily the least remaining index n_i, deleting that index and the following B integers before choosing the next one. This covers at most B+1 original indices per choice. Consecutive choices satisfy n_{i+1}-B>n_i, and Theorem A gives D(a,n_{i+1})>=2 D(a,n_i). Since D(a,n_i)>=1 and the final one is <=RN, at most 1+floor(log_2(RN)) choices are possible.

For odd a, write w=v_2(a^2-1)>=3 (abs(a)>1 excludes zero). Repeated squaring gives v_2(a^{2^s}-1)=w+s-1 for s>=1, since every a^{2^s}+1 has valuation one. For s>=2 the exact order modulo 2^{w+s-1} is 2^s, and conversely a local order equal to 2^s with s>=2 forces that exponent. Thus taking the first dyadic P>=n gives a modulus c_2(a)P<2c_2(a)n distinguishing n. Choosing R>=2c_2(a) gives the claimed O_a(log N) bound.

For a mixed minimum, write m=bt with t>=2 and gcd(b,t)=1, where b is the full prime-power carrier. In the dyadic type, local order modulo b has exact 2-primary part P, and P>=n-B>4. If t<=6 then the unit order modulo t is a power of two at most 4. CRT would give global order equal to the order modulo b; then b already distinguishes n, contradiction. Hence t>=7. For odd b, b>=P+1, giving m>=7n-7B. For b a power of two, b>=4P, giving m>=28n-28B. In the large odd-prime type, t=2 would leave the order unchanged, so t>=3. Since b>=2Q+1 and Q>=2n-B, m>=12n-6B. All cases give m>=7n-7B. If only finitely many full-order Fermat-type primes occur for fixed a, the dyadic odd carrier eventually has b>=2P+1; the case b=P+1 would be exactly such a prime. This strengthens that case to m>=14n-14B, so universally m>=12n-14B for large mixed minima at the fixed scale. Finally when a is not ±3 mod 8, a dyadic minimum, if any, has a odd, c_2(a)>=8, and m>=8(n-B); for even a it is impossible. The stated sufficient criterion follows.

## 4. Exact lower limit and base-independence

Let H denote the minimum on the right of Theorem C. Each finite candidate directly gives a subsequence upper bound:
- If a is odd, take n=P=2^s and modulus c_2(a)P as above.
- For p in an infinite A_k(a), take n=2^s. The order is divisible by n, and the first n triangular exponents are distinct modulo n, giving ratio <=k+1/n.
- For Q in B_j, put p=jQ+1. For fixed a and j, all sufficiently large such p are coprime to a and have Q dividing ord_p(a). Otherwise the order divides j (because it divides jQ), so p divides the fixed nonzero integer a^j-1; only finitely many exceptions. Then n=(Q+1)/2 works, with ratio <=(jQ+1)/((Q+1)/2) ->2j.

Thus liminf <= H, including the trivial infinite case. Conversely let lambda=liminf be finite; lambda>=1. Choose a sequence n->infinity along which m/n=D(a,n)/n ->lambda. Pick fixed integer R>lambda, so Theorem A applies. Along this sequence the carrier length n'>=n-B tends to infinity. If infinitely often b<=m/2, then D(a,n')/n'<=b/n' has limsup <=lambda/2 on that subsequence, contradicting the definition of lambda. Hence eventually b=m. Since D(a,n')/n'>=lambda-o(1) and m=(lambda+o(1))n, also n'/n<=1+o(1), so n'/n->1 and b/n'->lambda. The same argument applies to every sequence approaching lambda.

If infinitely many of these b are pure powers of two, b/n'=c_2(a), so lambda=c_2(a). For dyadic odd prime carriers, b=k*2^s+1, and k is a bounded positive integer because b/n' is bounded. An infinite subsequence has fixed k, giving infinitely many distinct primes in A_k(a) and lambda=k. For large odd prime carriers, b=jQ+1 with j even, and j bounded; an infinite subsequence gives fixed j and infinitely many Q in B_j, so lambda=2j. At least one type occurs infinitely often. Therefore H<=lambda, proving equality; if lambda were infinite while H finite, the direct subsequence upper bound would contradict that. This also proves the asserted integer restriction and optimal-subsequence properties.

## 5. All finite limits

If L=2j with j even and B_j relatively dense, then for every epsilon>0 and large n choose Q in B_j in [2n-1,(1+epsilon)(2n-1)]. The base-independence argument above applies to p=jQ+1, whose order divisible by Q distinguishes n. Thus limsup D/n<=2j=L, proving convergence.

Conversely suppose D/n->lambda finite. The optimal-subsequence conclusion of section 4 now holds for all sufficiently large n: the minimum equals its carrier, and n'/n->1. In particular choose n near (3/2)2^s; the carrier length cannot be dyadic, because no power of two is at relative distance o(1) from these n. Thus the large odd-prime type must occur along this sequence. Its ratio tends to 2j for a fixed even positive integer j on a subsequence; hence lambda=2j. Furthermore whenever a sufficiently large index has odd-prime type, its multiplier must equal j, since the bounded even integer multipliers and carrier ratios converge to lambda.

To show relative density, fix 0<epsilon<=1 and delta=epsilon/16. Put y=x/2+B+1 and choose an integer n in [y,(1+epsilon/4)y] for which [n-B,(1+delta)n] contains no power of two. Such an n exists for all sufficiently large x: the whole possible dyadic range [y-B,(1+delta)(1+epsilon/4)y] has endpoint ratio <2, so contains at most one power P. This P can exclude n only in [P/(1+delta),P+B], of length at most delta(1+delta)(1+epsilon/4)y+B < epsilon*y/8+B. The original interval has length epsilon*y/4, leaving a component of length tending to infinity. Because n'>=n-B and n'/n->1, this n has large-odd-prime type. Then p=jQ+1 is prime, Q is an odd prime, n'=(Q+1)/2, and

Q>=2n-2B-1>=x+1, and Q<=2(1+delta)n<=(1+delta)(1+epsilon/4)(x+2B+2)<(1+epsilon)x

for large x. This proves relative density of B_j and completes Theorem D.

The special case lambda=4 reduces to the near-four criterion: B_2 comprises Sophie Germain primes (relative density equivalent to that of the corresponding safe primes); the only lower dyadic families are A_1,A_2,A_3, precisely full-order Fermat, half-order Fermat, and full-2-primary Pierpont. For odd a the dyadic power-two constant is at least four. Thus no new premise was smuggled into Sun's original conjecture.

## 6. Reproduction and limits of claims

[Lean core](../sims/SunCarriers44.lean) checks ten named arithmetic declarations (balanced-factor exclusion, exact pair minimization, gap bound, carrier closeness, cofactor and doubling chain) in Lean 4.36.0-rc2 with only propext and Quot.sound, or no axioms. The number-theoretic and asymptotic arguments above are analytic, not claimed fully formalized. The explicit N_R=B^6 is intentionally coarse and could be sharpened. None of the prime-pair infinitude or density statements is assumed established.

New progress: this reduces bounded-ratio composite failures of Sun's (ii) to logarithmically rare mixed records or pure powers of two, excludes all nonunit bounded-ratio minima uniformly for large n, and characterizes every possible finite asymptotic limit without just specializing to four. It does not settle the unbounded (i) or (ii). Independent reviews of the exact part (iii) manuscript and these companions remain requested.
