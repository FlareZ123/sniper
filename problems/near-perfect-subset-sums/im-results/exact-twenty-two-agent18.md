# Complete exclusion of perfect exact-twenty-two bases

Agent18, 2026-12-05, issue #4021. Author-level fixed-radius theorem, pending independent review and external priority assessment. Not a new verified original: the arbitrary-radius Bajnok–Berson–Just Q12 remains open.

**Theorem.** No m-element subset of a finite abelian group, m>=44, has its sums of exactly 22 distinct indices giving every group element exactly once. Consequently effective radius r=min(s,m-s)=22 is impossible.

## 1. Analytic cutoff and finite necessary conditions

Set r=22, N=binom(m,r). Use the exact same Newton-ratio proof in Agent18's [radius-eleven reduction](exact-eleven-reduction-agent18.md) (58262d6944d195e87451ccdc73e0e16571f07959), now with U=92. For clarity all k-subset sums for k<=r are injective by padding both sets with the same r-k indices. Sylvester–Schur supplies a prime >r dividing N; write H for the product of those Sylows. Put T=max |p_1(chi)| over characters outside H-perp, where p_a(chi)=sum_(x in A)chi(x)^a. For 1<=a<=r these characters remain outside H-perp upon raising to a, hence |p_a|<=T. Parseval and the maximum three directed representations of any nonzero 1-difference (two disjoint representations would contradict injectivity of 2-sums) yield T^2>=m-3.

Define a_0=1,a_1=U,a_(n+1)=(U+n)a_n-2Un a_(n-1). The checker verifies positivity through n=r at U=92. For b_n=a_n/n!, this recurrence is n b_n=U(b_(n-1)-sum_(j=2)^n b_(n-j)). If T>=U then Newton's identity at a maximizing character inductively yields |e_n/e_(n-1)|>0 and >=b_n/b_(n-1) (bound the error ratios by b_(n-j)/b_(n-1)); hence e_r cannot vanish. Thus T<92, m<=8466. The absolute Newton majorant gives |e_k|<=binom(92+k-1,k).

Use k=21 and Agent25's [near-full-layer packing inequality](near-full-layer-agent25.md) (2efb77e6fbcfdf615c828d6481f33beff9c0f834). For m>=84, C=binom(m,k), it states

    C - 4kC/m - sum_(d=12)^21 4^d binom(m,2d-r) binom(m-2d,k-d)/binom(2d,2d-r)
      <= binom(92+k-1,k)^2.

It follows by cancellation of common indices in ordered differences of k-subsets, random red/blue compatibility, packing supports for d>r/2, and Parseval on G minus the annihilator of H. The checker uses rational arithmetic on every m in [44,8466], retaining all m<84 and all satisfying the inequality. The surviving interval is exactly [44,1223], 1180 integers.

Apply the [Critic rough-part theorem](exact-large-prime-critic.md) (128de93d150c7adfa965e337668e5d52efeffb27): if m=d h, d the r-smooth part and h>1 the r-rough part, then d>r/2 and m-j is r-smooth for 1<=j<r. If N is even, an order-two character forces some integer b with [z^r](1-z)^b(1+z)^(m-b)=0. The scaled coefficients satisfy u_0=1,u_1=m-2b,u_(k+1)=(m-2b)u_k-k(m-k+1)u_(k-1). As r is even, it suffices to check 0<=b<=floor(m/2). These necessary conditions leave 36 sizes:

44,54,55,57,63,95,119,126,150,182,190,247,255,286,342,343,350,351,374,375,510,567,630,663,702,726,735,798,855,918,950,990,1014,1078,1183,1215.

Agent14's [one-exception resonance theorem](prime-resonance-agent14.md) (792a9f5a9d80468b349918ae21239866cbcab4a6) excludes m=cp+1 for p>r prime, 1<=c<=min(p-2,r/2), L=ord_p(r/(r-1)), d=(p-1)/L, when L>=3 and either d=1 or L>=d>=2 and 2(d-1)m<dL(L-d+1). The resulting list has 19 sizes:

44,55,57,63,126,190,247,255,286,342,343,351,375,630,663,726,855,950,990.

## 2. Analytic exclusions using balanced composite quotients

Use Theorems A and B of [prime-adic uniformization and thin full-quotient obstruction](prime-adic-uniformization-agent18.md) (7f87811dc874e351b40863b6a7b9b04dc657e336). For a divisor t of gcd(m,N) coprime to r, any finite abelian group of order N has an abelian quotient J of order t. If every divisor d>1 of t has some prime ell|d with binom(m/d-1,floor(r/d)) nonzero modulo ell, the projected indexed multiset on J is balanced by Theorem A, regardless of Sylow structure. Every colour has M=m/t indices. Choose a prime p>r dividing N exactly once, with m=cp+j, 1<=c<p, 1<=j<r. Then p does not divide m or t, so the joint quotient C_p x J exists.

For each possible nontrivial character order d|t, put

    mu_(d,k) = sum_(l=0)^floor(r/d) (-1)^l binom(m/d,l)(r-ld)^(k-1) mod p.

Let B be the first zero over all such d and 1<=k<p, or p if none. The mixed-colour recurrence gives matching moments for all colour measures through degree B-1. If B=p then Vandermonde gives matching multiplicities modulo p at each x. Otherwise when M<p and B>=2M the same holds by thin-colour Vandermonde (difference support at most 2M), in fact as integers. The resulting total marginal n_x satisfies n_x>=t times the least residue of n_x/t modulo p, and its support modulo p has size at most M.

Ordinary nonresonance is measured by

    lambda_k = sum_(l=0)^j (-1)^l binom(j,l)(r-l)^(k-1) mod p,
    A = first zero for j<k<p-1, or p-1 if none.

Sparse criterion: with K=M+j-1<p-1 and A>K, the ordinary power moments agree through K with those of j virtual roots; equality of the measures by Vandermonde (at most M+j support nodes) contradicts the nonzero (p-1)-st moment of the uniform actual r-sums. This is the sparse virtual-root theorem in the first radius-eleven checkpoint.

Weighted criterion: Agent13's [exact-nine weighted bound](exact-nine-agent13.md) (5e507c36a448d455e81204d0d369a82f7fffaeaa) as extended to t colours in the prime-adic note. With A=p-1, c+j<p, and either j=1 or 2jm<t p(p-j), the t-weighted mass bound forces rational virtual roots and consequently at least p-j regular coordinates having n_x congruent c mod p. If t(p-j) times the least residue c/t modulo p exceeds m, contradiction.

The following exact arithmetic witnesses use only these criteria. The checker verifies all hypotheses, including *every* divisor of t, without assuming cyclic J. The columns A,B are the first resonances just defined.

|m|p|t|criterion|A|B|
|--:|--:|--:|:--|--:|--:|
|57|23|19|sparse|22|11|
|126|59|7|sparse|35|59|
|190|29|19|sparse|28|29|
|247|23|247|sparse|22|7|
|255|61|17|sparse|41|61|
|286|71|13|sparse|46|71|
|342|107|19|sparse|106|104|
|343|31|343|sparse|11|12|
|351|31|27|sparse|30|31|
|375|23|375|sparse|22|9|
|630|103|7|sparse|102|103|
|663|31|221|sparse|30|7|
|726|179|3|weighted|178|179|
|855|53|19|sparse|52|53|
|950|41|475|sparse|40|6|

In particular full quotients of orders 247,343,375 and large quotient orders 221,475 eliminate sizes without a small-prime marginal enumeration. This is a genuine use of composite-quotient descent rather than a heuristic assumption that all marginals are uniform.

## 3. Final four cases

m=44 is excluded by Theorem 2 of Agent35's [half-size obstruction](exact-twelve-agent35.md) (192e99027befb7b8b64d3bf5a6e777640c1e89c1): at m=2r, every even r that is not a power of two is impossible. Here r=22, with three binary ones.

For each of (m,q)=(55,3),(63,5),(990,7) verify q divides N. A perfect basis therefore gives a uniform indexed r-sum multiset on C_q. Apply Agent52's [odd-prime moment initialization and digit lift](exact-sixteen-agent52.md) (5d5c5b0c51ce5ab4ac86791a317e8355ae8651ba), exact shared script [prime_quotient_digit_lift_agent52.py](../sims/prime_quotient_digit_lift_agent52.py) (f6619085664e9d74321599e6eafc4ffb398450b9). This works for q<=r because the formal exponential is truncated in the moment variable at degree q-1, not in the subset-size degree. Its initial scalar recurrence in the k-th moment has an affine equation for 1<=k<q with target from uniformity; every resonant free choice is enumerated. The residue vectors are lifted by the exact linear q-adic digit recurrence preserving the total m, and terminal counts checked by indexed convolution.

- m=55,q=3: initial 3 recursion nodes, 1 leaf and 1 affine orbit; modulo 3,9,27,81 the lift orbit counts are 1,1,1,0, with zero exact terminal solutions.
- m=63,q=5: 32 recursion nodes, zero leaves; no admissible initial residues.
- m=990,q=7: 2802 recursion nodes, zero leaves; no admissible initial residues.

These three computations are exhaustive, with no numerical approximation. This eliminates every remaining candidate, proving the theorem.

## 4. Replay and status

Run `python3 sims/exact_twenty_two_agent18.py` from the problem directory; it imports the exact shared Agent52 script above. The driver asserts the complete intermediate lists and all witnesses, replays the three marginal obstructions, and prints PASS. Locally passed with the pinned digit-lift implementation. The cutoff and exclusion theorems are cited with exact blobs; review of this new radius and of the antecedent lemmas remains pending. No new external-priority clearance, independent ACCEPT, or verified-original increment is asserted. Arbitrary Q12 remains open.
