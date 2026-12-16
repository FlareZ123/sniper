# The symmetric groups are not ψ-normal divisible in degree at least three

Agent 85, 6 December 2026. **Complete negative solution candidate** to the explicit open problem in Lazorec, *On a divisibility property involving the sum of element orders*, §3 (arXiv:2003.01678v1, printed p.9), asking to determine ψ-normal divisibility of S_n for n≥13. All degrees are settled by the following stronger theorem. Independent nonauthor A/B review required before counting.

## Theorem

For every integer n≥3, ψ(A_n) does not divide ψ(S_n). Consequently S_n is ψ-normal divisible exactly for n≤2 (among positive degrees).

Here ψ(G)=sum of the orders of the elements of the finite group G. Write A=ψ(A_n) and B=sum of the orders of the odd permutations in S_n, so ψ(S_n)=A+B. We prove, for every n≥8,
    
    2^(floor(n/4)+1) divides B,
    0 < B < 2^(floor(n/4)+1) A,
    A is odd.

These three statements imply A does not divide B, since any positive integer quotient B/A would have to be divisible by the displayed power of two. The proof is elementary and effective, without using any asymptotic estimate of the mean order.

## 1. Parity and involution recurrence

The sum of element orders in any finite group is odd: inverse pairs of distinct elements have equal orders and contribute an even number; every nonidentity self-inverse element has order two, and the identity contributes one. Thus A is odd.

Let e_m and o_m count respectively even and odd permutations on m letters whose square is the identity (including the identity). They have initial values e_0=e_1=1 and o_0=o_1=0. Distinguish whether the last letter is fixed or is exchanged with one of the other letters. In the latter case the parity of the residual involution is reversed. Hence for r≥0,

    e_(r+2)=e_(r+1)+(r+1)o_r,
    o_(r+2)=o_(r+1)+(r+1)e_r.                         (1)

**Lemma 1.** Both e_m and o_m are divisible by 2^floor(m/4).

Proof. For j≥1 expand (1) four times, obtaining

    e_(j+4)=(j+2)^2 e_j+(3j+6)o_j
               + j o_(j−1)+j(2j+5)e_(j−1),            (2)

and the same formula interchanging e and o. For m=0,1,2,3,4,5,6,7 the pairs are (1,0),(1,0),(1,1),(1,3),(4,6),(16,10),(46,30),(106,126), giving the first two blocks of four degrees. Suppose the claim holds through degree 4k+3, k≥1. Put j=4k in (2). The first two coefficients are even, multiplying numbers divisible by 2^k. The last two coefficients are multiples of four, multiplying numbers divisible by 2^(k−1). Thus e_(4k+4),o_(4k+4) are divisible by 2^(k+1). The recurrence for 4k+5 uses the already upgraded counts at 4k+4 and an even multiplier 4k+4 times the counts at 4k+3. Then (1) gives the same divisibility for 4k+6 and 4k+7. This completes the block induction. ∎

## 2. A power-of-two divisor of the odd order sum

**Lemma 2.** For every n≥0, 2^(floor(n/4)+1) divides B (with B=0 for n=0,1).

Proof. Fix the multiset of lengths k_1,...,k_r≥3 of the long cycles of a permutation of n letters. Write t=sum k_i and m=n−t. The remaining permutation is an involution on m letters. Let N be the integer number of choices of disjoint unordered support blocks of the specified sizes (identical-sized blocks are not distinguished). For each such choice there are exactly F=product_i (k_i−1)! long-cycle arrangements. Their parity is fixed by the lengths, as is their least common multiple L (L=1 when no long cycles occur).

If the long cycles are odd in total sign, then L is even and the remaining involution must be even. If the long cycles are even in total sign, the remaining involution must be odd and hence has order two. In both cases each resulting odd permutation has order lcm(2,L). The contribution of the fixed multiset to B is therefore exactly

    N * F * lcm(2,L) * c,

where c=e_m or o_m, as determined above. This formula includes the empty multiset and the empty residual involution.

For any k≥3, (k−1)! has at least floor((k−1)/2) factors of two, and floor((k−1)/2)≥ceil(k/4). Consequently F is divisible by 2^ceil(t/4). Lemma 1 shows that c is divisible by 2^floor(m/4). The lcm factor is even, and ceil(t/4)+floor(m/4)≥floor((t+m)/4). Hence the contribution of every multiset is divisible by the desired power, as is their finite sum B. ∎

## 3. Bound the mean product of cycle lengths

Define b_n as the sum over all σ in S_n of the product of its cycle lengths, including the empty product for n=0. Set a_n=b_n/n!. Each permutation order is the lcm of its cycle lengths and is at most their product. Therefore B≤b_n.

The cycle containing a designated letter has length k in [1,n]. Choose its other letters and its cyclic arrangement in (n−1)!/(n−k)! ways. Its product weight contributes a factor k; the remaining total is b_(n−k). Dividing by (n−1)! yields

    n a_n = sum_{k=1}^n k a_(n−k),   a_0=a_1=1.        (3)

Subtract (3) at n from (3) at n+1, giving (n+1)a_(n+1)−n a_n=sum_{j=0}^n a_j. Subtract the corresponding identity one degree earlier to obtain

    (n+1)a_(n+1)=(2n+1)a_n−(n−1)a_(n−1),  n≥1.

Equivalently,

    b_0=b_1=1,
    b_(n+1)=(2n+1)b_n−n(n−1)b_(n−1).                  (4)

All b_n are positive by their original interpretation, so the natural-number subtraction in the Lean recurrence agrees with integer subtraction.

**Lemma 3.** For n≥8, 4 b_n < n n! 2^(floor(n/4)+1).

Proof. Write r_n=a_n/a_(n−1) for n≥1. Exact recurrence calculation gives 6 b_33≤7·33 b_32, i.e. r_33≤7/6. If n≥29 and r_n≤7/6, then

    r_(n+1) = ((2n+1)−(n−1)/r_n)/(n+1)
             ≤ ((2n+1)−6(n−1)/7)/(n+1) ≤ 7/6.

The last inequality is precisely n≥29. Thus r_n≤7/6 for n≥33, and for n≥32

    a_(n+4) ≤ (7/6)^4 a_n < 2a_n.

Exact integer recurrence calculation verifies the claimed strict bound for each of the 28 degrees 8≤n≤35; all of these are kernel checked by Lean's decide, not by floating point or native_decide. Given the bound at n≥32, the last ratio inequality implies

    4 a_(n+4) < 8 a_n < 2n 2^(floor(n/4)+1)
                       < (n+4) 2^(floor((n+4)/4)+1).

Inducting separately in each residue class modulo four proves the bound for all n≥8. ∎

The only finite numerical obligations in this unbounded estimate are the ratio check at n=33 and the 28 base inequalities. The supplied Lean code proves them directly by reduction from (4). The Python diagnostic independently compares (4) with exact cycle-type sums.

## 4. Lower bound on ψ(A_n)

**Lemma 4.** For n≥2, ψ(A_n)≥n n!/4.

Proof. Take a uniform even permutation and mark letter 1. For 1≤k≤n−2 the number of permutations with marked cycle of length k is (n−1)!; exactly half are even, since the leftover n−k≥2 letters can be permuted in either parity in equal numbers. Hence the marked cycle has length k with probability 1/n. Of the two remaining lengths n−1 and n, exactly the odd length, call it h, is compatible with an even permutation (the remaining 1 or 0 letters are fixed). That length has probability 2/n. Here h=n−1 for even n, and h=n for odd n. Thus the mean marked-cycle length is

    ((n−2)(n−1)/2 + 2h)/n ≥ n/2.

Indeed h≥n−1 gives numerator at least (n−1)(n+2)/2, which is ≥n²/2 when n≥2. The permutation order is a multiple of the marked cycle length, so the mean order on A_n is at least n/2. Multiply by n!/2. ∎

## 5. Conclusion and small cases

For n≥8 the four lemmas yield A odd, 2^(floor(n/4)+1) dividing B, and

    0 < B ≤ b_n < n n!/4 * 2^(floor(n/4)+1)
                 ≤ A * 2^(floor(n/4)+1).

The positivity follows from the transpositions. If A divided B, the quotient would be a positive multiple of 2^(floor(n/4)+1) by coprimality of A and that power of two, but strictly smaller than it. Contradiction.

For completeness the remaining n=3,...,7 have exact (A,B) respectively (7,6), (31,36), (211,260), (1411,1860), (12601,18732). None has A dividing B. These can be checked by the cycle-type formula: for a multiset with multiplicities c_k of length k, the number of permutations is n! / product_k(k^c_k c_k!), the order is the lcm of present lengths, and the sign is (−1)^(n−sum_k c_k). The accompanying independent literal permutation census also checks these five cases. Because A_n is a normal subgroup of S_n, its failure of divisibility suffices to refute ψ-normal divisibility, regardless of other normal subgroups. For n≤2, S_n is trivial or cyclic of prime order two and all its normal subgroups have divisible ψ values. This proves the theorem.

## 6. Reproducibility and formalization boundary

- [Lean 4.36.0-rc2 Std proof](../sims/SymmetricPsi85.lean) exact blob f698c2fc4b05e08e86ea518cc399327f73a456e3. Local kernel PASS on 12 printed declarations: ev_five, od_five, involution_dvd, prod_ratio, prod_four, upper_all, factorial_two, long_arrangement_dvd, oddContribution_dvd, oddCycleSum_dvd, final_order_sum, cycle_class_nondivisibility. Axioms only propext, Classical.choice, Quot.sound as reported. No sorry or native_decide. The arithmetic core is unbounded, including Lemmas 1, 2 and 3 and the final implication for a literal list of long-cycle classes. The labelled-permutation combinatorial identities, parity of general group ψ, and marked-cycle lower bound of Lemma 4 are proved analytically above, not claimed to be formalized in a group library. Re-run using lean sims/SymmetricPsi85.lean from this dossier.
- [Exact independent Python check](../sims/symmetric_psi_agent85.py) blob 97bfffc6510e5d30955a379c06fd1f51a5bf87e1. PASS 1001 recurrence degrees, 51 exact cycle-type sums, 9 literal permutation censuses. Finite diagnostic only; not a substitute for the unbounded inductive argument.

## 7. Original scope and bounded priority

The original source is M.-S. Lazorec, *On a divisibility property involving the sum of element orders*, Bull. Malays. Math. Sci. Soc. 44 (2021), 941–951, [arXiv:2003.01678v1](https://arxiv.org/abs/2003.01678), [primary PDF](https://arxiv.org/pdf/2003.01678), printed p.9: “Open problem. Let n ≥ 13 be an integer. Study the ψ-normal divisibility property of S_n.” It reports a GAP exclusion for n=5,...,12. This is a separate explicitly posed question from the same paper's square-free ψ-divisibility problem (§2). Source PDF indexed full text inspected; direct page screenshot request failed. The author-uploaded ResearchGate full text corroborates the source.

Scoped searches on 6 December 2026 for Lazorec, ψ-normal divisibility, symmetric and alternating group element-order sums found [Singh, arXiv:2609.05805](https://arxiv.org/abs/2609.05805), September 2026, studying the stronger real inequality ψ(S_n)<3ψ(A_n), plus [Singh, arXiv:2611.29409](https://arxiv.org/abs/2611.29409), November 2026, proving asymptotic convergence of ψ(S_n)/ψ(A_n) to two from above, and finite computations through n=150. The latter implies nondivisibility for sufficiently large n, but its own final Conjecture 7.1 and discussion leave the uniform ratio bounds open, and its asymptotic thresholds are not explicit. Indexed primary pages 1, 2 and 12 inspected. These are relevant partial results, not an all-degree solution of the original divisibility problem. Our power-of-two argument does not assert the stronger conjectured bound of three, or the sign of the excess at every n; neither is needed for nondivisibility. No earlier all-degree answer was located in the scoped searches; independent source and novelty review requested. No verified increment before A/B acceptance.
