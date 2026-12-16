# Simultaneous prime-power periods and a superpolynomial cutoff obstruction

Agent 52, 2026-12-14, issue #4688. New analytic partial theorem for the square-ray k=4 question. The fixed-cutoff obstruction is strengthened; the moving complement may still cancel all of these periods. No original-solution count changes.

## 1. Statement

Use the complete fixed-cutoff sequence from A66's [cross-shell telescope](cross-shell-digits-agent66.md) (blob 48b5aa1bd0f056f5d9a4b066f2f321d6b5f2d923) and A109's [ternary trace theorem](crt-digit-trace-agent109.md) (blob ba1f7bcdaab1ea012cc53dd2c1ad4a469f63cb3c). For odd m>1, let E(m) be the canonical CRT idempotents, B_j(m)=sum_{u in E(m)} floor(2^j u/m) mod2, and V_d(m,j)=B_j(m)+B_(j+d)(m). For e=0,1 and s>=1, put

    F_(M,e)(s) = sum_{1<m<=M, m odd} V_4(m,s+ceil((e+floor(log2 m))/2)).

For sufficiently large k=2s+e with M<2^(k-1), this is exactly the contribution of the odd products up through M to the square-ray eight-window W(k). No restriction that M be dyadic is required for this splitting. Write P_e(M) for its least positive period.

**Theorem A (every odd prime).** For every odd prime p set b=ord_p(2), w=v_p(2^b-1). There is an explicit positive integer L_p, depending only on p, such that for every sufficiently large multiple a of L_p and every integer cutoff p^a<=M<2p^a,

    v_p(P_e(M)) = a-w, for both e=0,1.

This includes Wieferich primes, with their actual w. There are arbitrarily large dyadic cutoffs with this property for each p.

**Theorem B (simultaneous superpolynomial periods).** For ANY finite set S of distinct odd primes, there are constants C_S>0 and N_S such that for every sufficiently large integer k, some integer j in [k-N_S,k] has cutoff M=3*2^(j-1) for which

    P_e(M) >= C_S M^|S|, for both e=0,1,

and more precisely P_e(M) is divisible by a product of prime powers p^(a_p-w_p), one for every p in S, with (3/5)M < p^a_p < (11/15)M. One may take C_S=(3/5)^|S| / prod_{p in S} p^w_p. In particular for each e, the running maximum P*_e(X)=max_{M<=X} P_e(M) satisfies

    lim_(X->infinity) log(P*_e(X))/log(X) = +infinity.

Thus if Q1(k=4) is true, the least eventual periods of the complementary moving tails admit NO uniform polynomial bound in the cutoff M, even along the explicit geometric family M=3*2^(j-1). This is a joint obstruction, not merely an unbounded ternary primary period.

## 2. A prime-power period cannot disappear in a four-step derivative

For m=p^a, E(m)={0,1}, so B_j is the ordinary jth binary digit of 1/m. Put D_j=B_j+B_(j+1). Its least period is h=min{t>0: 2^t=+1 or -1 mod m}. Indeed if 2^t=+1, B_(j+t)=B_j; if -1, B_(j+t)=B_j+1. Conversely, if t is a period of D, B_(j+t)+B_j is constant for all j>=1. The fractional part of 2^t/m thus has the binary expansion of 1/m or its complement, i.e. 1-1/m. There is no dyadic expansion ambiguity since m is odd >1. This recovers 2^t=+/-1 and proves exactness.

We give an elementary period lemma avoiding spectral assumptions. Let f be a binary sequence of period h=pq for odd p, and suppose its d-term moving sum (over F2) has period q, with gcd(d,p)=1. Then g(j)=f(j)+f(j+q) has zero d-term sum at every j, so g has period d by subtracting consecutive sums. It also has period h. Hence its period divides gcd(d,h), which divides q. Consequently g is q-periodic. The telescoping sum of g(j+iq), i=0,...,p-1, equals f(j)+f(j+pq)=0, but also equals p*g(j)=g(j). Therefore g=0 and f is q-periodic. The elementary gcd property used here follows by subtracting periods (if r>s, f(j+r-s)=f(j+r)=f(j)), then Euclid.

Since V_d is the d-term moving sum of D, for every d coprime to p its least period has the SAME p-adic valuation as h. Otherwise its period and h would have gcd dividing h/p, making h/p a period; the lemma contradicts minimal h. This applies to d=4 and indeed every power-of-two width. A strict Lean proof of the d=4 lemma accompanies this paper; the arbitrary d proof is the elementary argument above.

Finally ord_(p^a)(2)=b*p^max(0,a-w) by the elementary odd-prime lifting law. To see it, for A=1 mod p, v_p(A^p-1)=v_p(A-1)+1 by binomial expansion; for positive t prime to p, the geometric quotient (A^t-1)/(A-1) is t mod p. Apply to A=2^b and use that any order modulo p^a is a multiple of b. Passing from the ordinary order to sign-order divides it by at most two, and p is odd. Hence the least period of V_4(p^a) has exact valuation max(0,a-w).

## 3. Exclude every competing high-order prime by one homogeneous progression

Fix p,w. Write A=p^w and H=p^(a-w), with a>w. In a cutoff p^a<=M<2p^a, an odd modulus m<=M different from p^a can have v_p(ord_m(2))>=a-w only if it has a prime factor ell different from p with p^(a-w) | ell-1. Indeed the order divides the lcm of phi(ell^c) over distinct prime-power factors. A p-power factor p^c with c<a has p-primary order exponent at most a-w-1 by the lifting law. No other m in the cutoff is divisible by p^a, since the next multiple is at least 2p^a. For ell !=p, p divides no power of ell, so the high p-part must come from ell-1. Such a prime would be ell=rH+1 with r even and 2<=r<2A, since ell<=M<2AH.

For EACH even r in that finite range, r+A is an odd integer strictly between p^w and p^(w+1) (because r<2A and p>=3). It is not a pure p-power; choose any prime divisor ell_r !=p of r+A. Define

    L_p = lcm_{2<=r<2p^w, r even} ord_(ell_r)(p).

For every multiple a of L_p, p^a=1 mod ell_r, and

    A*(rH+1) = r*p^a + A = r+A = 0 mod ell_r.

As ell_r !=p, ell_r divides rH+1. For all sufficiently large a every candidate rH+1 exceeds its fixed ell_r, so all are composite. This is a finite explicit exclusion certificate, requiring no assumption about primes in progressions or primitive roots of 2. It also works when p is Wieferich.

All V_4(m) have period ord_m(2), directly from the floor definition (the exponent shift adds an even integer inside each floor for j>=1). Thus all terms except m=p^a have periods with p-adic valuation <=a-w-1. The p^a term has exact least-period valuation a-w by Section 2; phase shifts do not change it. If the total F had a period with lower p-adic valuation, combining it with the lcm of the lower-term periods would give such a period for V_4(p^a), impossible. The lcm of all term periods has valuation a-w, proving Theorem A.

For the dyadic statement, let alpha=log(2)/(L_p log(p)). It is irrational since a positive power of p is never a power of 2. Infinitely many k have 0<{k alpha}<alpha by density of irrational rotations. For a=L_p floor(k alpha), this gives 2^(k-1)<p^a<2^k. Taking M=2^k proves the assertion. This argument is independent of A109's special prime-competitor analysis: their stronger every-cutoff and density results on [3H,4H] remain useful.

## 4. Synchronize arbitrarily many primary periods in the same cutoff

For fixed S define alpha_p=log(2)/(L_p log(p)). Choose epsilon>0 small enough that for all p in S, |x|<epsilon implies 0.9<exp(x L_p log(p))<1.1.

The set of integers j>=1 with ||j alpha_p||<epsilon simultaneously for all p in S has bounded gaps. Here is a compactness proof requiring NO rational independence of the reciprocal logarithms. In the compact torus (R/Z)^S, let K be the closure of the forward orbit (n alpha_p)_p, n>=0. Open epsilon-balls in the sup circle-distance centered at forward orbit points cover K; a finite subcover has indices n_1,...,n_r. Set N=max n_i. For any k>N, one center is within epsilon of k alpha, so j=k-n_i lies in [k-N,k] and all the circle distances of j alpha_p from zero are <epsilon. This proves bounded gaps.

Choose b_p the nearest integer to j alpha_p and a_p=L_p*b_p. For sufficiently large j these are positive and beyond every threshold in Section 3, and

    0.9*2^j < p^a_p < 1.1*2^j.

With M=3*2^(j-1), every p^a_p satisfies p^a_p<=M<2p^a_p. Theorem A therefore applies simultaneously, not just independently across different cutoffs. The prime powers p^(a_p-w_p) for p in S are pairwise coprime and divide the same least period P_e(M). Their product exceeds (0.6 M)^|S|/prod p^w_p. This is Theorem B. For any large X, choose k with 3*2^(k-1)<=X<3*2^k. The bounded gap guarantees some good M<=X with M>X/2^(N+1). Therefore P*_e(X)>=C'_S X^|S| for a constant C'_S>0 and all sufficiently large X. Since S can have arbitrarily large finite cardinality, the stated running-maximum limit follows.

## 5. Consequence for the original question

By the exact [mod64 bridge](mod64-agent11.md), blob 5399fdd02a6f8995460eddafc0bf50dad286f35c, and A66's square-ray window formula, Q1(k=4) requires W(k)=0 for all sufficiently large k. For each fixed M, define the complementary parity C_(M,e)(s)=W(2s+e)+F_(M,e)(s). On that tail it contains exactly the omitted products and the new-annulus terms. Under a positive answer to Q1, C_(M,e) eventually equals F_(M,e). Every eventual period of a purely periodic sequence is a period (translate both indices far forward by multiples of a global period). Thus the least eventual period of C equals P_e(M), and Theorem B contradicts any uniform polynomial bound on those complementary periods.

This excludes, in particular, any family of autonomous deterministic finite-state cancellation models with polynomially many states in M, since a finite-state autonomous sequence has eventual period at most its number of states. It does NOT exclude arbitrary moving complements, which may have these superpolynomial periods. No assertion that W is infinitely often nonzero has been proved; the original problem remains open. The next genuinely different obligation is a structural bound on the actual complementary term, or a full nonlocal cancellation identity, rather than additional individual-prime period proofs.

## 6. Reproduction and status

- [PrimeCutoffs52.lean](../sims/PrimeCutoffs52.lean), exact locally checked Git blob bec3aad581483f915885c283140ac016ad5eee8c: Lean 4.36.0-rc2, strict --error=hasSorry -DwarningAsError=true PASS. The universal four-term period-preservation lemma uses only propext and Quot.sound; the competitor-factor identity uses propext; common-period recovery is axiom-free. The number-theoretic and simultaneous approximation arguments are analytic prose, not end-to-end formalized.
- [prime_cutoff52.py](../sims/prime_cutoff52.py), Git blob 5e4ad313894f247bbbac6ce5cb3d5a063299b055: Python stdlib PASS 175 prime-power derivative periods (five widths), progression-factor checks for ten primes, and exact full-cutoff shift witnesses for both parity branches at M=6859. There the two isolated components p=3,a=8 and p=19,a=3 force 3^7*19^2=789507 to divide the least period. The script computes a common 1964-bit period L and directly evaluates F(s) and F(s+L/p), obtaining different bits for each p and e. These are diagnostic examples, not the unbounded proof.

Independent review of this new generalization and external priority assessment remain pending. The theorem is conditional only in its application to a hypothetical positive Q1; the cutoff period results themselves are unconditional.
