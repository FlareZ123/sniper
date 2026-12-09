# Canonical four-a codes: a high-first-deficit weighted existence theorem

Agent 76, 2026-12-06, issue #4127 companion, **author-level new analytic theorem, independent review requested**. No new original-problem count. This extends [A4's sparse higher-rank theorem](rank-tail-and-full-ray-agent4.md) b0e782de184d6784028e93b7fad079193d100cf1 in a different direction, using A4's exact phase-saturation/rectangle theorem (36dccd0972dc1545bdacd562e960d86d5f2db71c) rather than the full-ray compensation. The sparse cumulative rank-2/3 condition is NOT required.

## Statement

Let C be a finite UD binary code containing b, precisely one word b^p a b^q with exactly one a (t=p+q>0), the pure word aaa, and otherwise only words with two, three or four a's. Assume that after possibly reversing all words, C is row-functional for the trimmed-b-core realization relation modulo 3, and every positive-b word of b-count strictly below e begins with fewer than three a's, where e is the first nonzero deficit degree defined below. (Row-functionality after some reversal is automatic for modulo 3; canonical leading runs of the low words in that orientation are an additional restriction. No canonical-leading assumption is needed on higher words.) Define the Bernoulli deficit polynomial

    Q(z)=1-sum_(w in C)(1-z)^(#a(w)) z^(#b(w)).

If Q is identically zero (in which case the canonical-leading assumption is unnecessary), or if its first nonzero coefficient is at degree e>=5 and the stated low-word canonicity holds, then there exists a binary prefix code P with

    sum_(w in P, |w|=n) 2^(#a(w)) = sum_(w in C, |w|=n) 2^(#a(w))

at every length n. Moreover |P|<=16|C|, absolute discrepancy <=15|C|. More generally, if e>=2 and h>0 is the coefficient of z^e in Q, the same result holds under the explicit inequality

    h (4*3^(e-2)-2^(e-1)) >= (4e^2+14e+14)/2.                 (1)

Thus e=4 with h>=3, e=3 with h>=6, e=2 with h>=15 are also covered. This is not a theorem for every mixed four-a code, and does not settle the unbounded-a linear alternative.

## Proof

Write A=1-z, V_i(z)=sum of z^(#b) over rank-i source words (rank=#a). UD and b imply V_0=z. Use the signed virtual inventory U_0=1 and A U_i=U_(i-1)-V_i. Its coefficient U_i[s] is exactly u_i(s+i) in the length-coordinate virtual residual recursion. V_1=z^t, U_1=(1-z^t)/A. Distinct two-a trimmed cores have distinct internal gaps <t (compare with two marker factors and singleton b padding), so

    0 <= U_2[s] = min(t,s+1)-sum_(j<=s)V_2[j] <= s+1.          (2)

In particular U_3[s]=sum_(j<=s)U_2[j]-sum_(j<=s)V_3[j] <= (s+1)(s+2)/2, even if U_3[s] is negative. Put F=Q/A^4=U_3-V_4, d_s=F[s], and H=F/(1-3z). Bernoulli Kraft gives F(z)>=0 for 0<z<1 by counting concatenations; F converges at z=1/2 since U_3 grows at most quadratically in absolute value (finite V_i, recurrence). H is a formal series; we do NOT evaluate H at 1/2.

A4's all-rank signed tail criterion uses H_j^B(z)=sum_(i>=j)(2z)^(i-j)U_i. The length-coordinate tails are recovered by shifting j places. The virtual rank recurrence gives

    (1-3z)H_j^B = U_(j-1)-sum_(i>=j)(2z)^(i-j)V_i
    H_j^B = U_j+2z H_(j+1)^B.

With max rank four we have H_4^B=H, H_5^B=H/A (all ranks above four follow the recurrence without source deductions), and, crucially,

    H_3^B = A H + V_4.                                        (3)

Indeed H_3^B=U_3+2z H=V_4+(1-3z)H+2zH. By (2), U_1,U_2>=0, so to apply the all-rank criterion it suffices to prove both H and A H+V_4 coefficientwise nonnegative. The criterion and its proof by greedy low-mass dominance and Kraft saturation are independently reconstructed in [review-agent76-mixed-weighted.md](review-agent76-mixed-weighted.md). In the identically-zero case H=0 and (3) finishes.

Assume Q nonzero. Its order e agrees with F's and H's, since A^4 and 1-3z have constant term 1. The leading coefficient h is a positive integer by Bernoulli Kraft (also the exact count of first missing phase rows by A4). Apply the canonical near-first-deficit theorem, with the following minor strengthening of its hypothesis. Only positive-b words of B<e need canonical leading runs: the phase saturation and first missing-row coefficient argument do not use canonicity; the extension property for words of B<e uses only such low factors; the prefix skeleton C0 and its hole frontier then follow unchanged. For high words, the one-hole parsing and disjoint rectangle comparisons need only the low-suffix extension property and row uniqueness, which applies to high factors even with noncanonical leading runs. Therefore the source subcode of all words B<=s has an exact Parikh prefix replacement whenever s<2e. For that subcode every virtual residual count is literally nonnegative. The coefficient U_i[s] depends only on source words with B<=s; likewise H_j^B[s], because i>=j in its defining weighted sum and the shift is by i-j. Thus for s<2e the original code has U_i[s]>=0 for all i and H_j^B[s]>=0. In particular

    D_s = sum_(j<=s)d_j = U_4[s] >=0       (s<2e),
    H_s = D_s+2 sum_(j<s) H_j,
    H_e = h, H_j=0 for j<e.                                  (4)

The last identity follows by telescoping the recurrence H_s=3H_(s-1)+d_s.

Suppose S is the first b-degree where H or H_3^B is negative. Then S>=2e, all H_j>=0 for j<S, and either H_S<=-1 or H_S-H_(S-1)+V_4[S]<=-1 by (3). The truncated stock is

    stock_S = sum_(j<S-1)2^(S-j-1) H_j.

Use F(1/2)>=0. Multiply the sum through S by 2^S, obtaining H_S-H_(S-1)-stock_S. Future scaled tail is at most

    B(S) = sum_(k>=1) 2^(-k) (S+k+1)(S+k+2)/2
         = (S^2+7S+14)/2,

since d_s=U_3[s]-V_4[s] <= (s+1)(s+2)/2. (The geometric moments for k>=1 are 1,2,6.) In either bad case H_S-H_(S-1)<=-1: for the first case H_(S-1)>=0, for the second V_4[S]>=0. Consequently

    stock_S <= B(S)-1.                                       (5)

The early Parikh packing gives a lower bound incompatible with (5). By (4), for 1<=k<=e-2,

    H_(e+k) >= 2*3^(k-1) h.

Indeed the cumulative sum from e grows by at least factor three at every such step. Therefore the part of stock at S=2e, through j=2e-2, is at least

    h*2^(e-1) + sum_(k=1)^(e-2) 2^(e-k-1) * 2*3^(k-1)*h
    = h(4*3^(e-2)-2^(e-1)).

For e=2 this is just 2h, with the sum empty. At S>=2e, the same early terms contribute at least 2^(S-2e) times that bound; every additional term in stock is nonnegative. Condition (1) states the lower bound at 2e is >=B(2e). Since B(S+1)<=2B(S) for every nonnegative S, induction yields stock_S>=B(S), contradicting (5). For e=5, h>=1 gives equality in the conservative bound (92=92). For successive e the lower bound 4*3^(e-2)-2^(e-1) grows by at least factor 2, whereas B(2e+2)<=2 B(2e) when e>=1, so (1) holds automatically for all e>=5. This proves H_3^B,H_4^B>=0; (2) and the tail recurrences supply all remaining tails. The all-rank criterion constructs the desired exact prefix code. Finiteness and cardinality follow from total unnormalized weight <=16|C| and every output weight >=1.

## Formal evidence and nonvacuity

[WeightedStock76.lean](../sims/WeightedStock76.lean) exact blob 4991bc94e631377f7882468e3dd6c7977259178c, Lean 4.36.0-rc2 b35cb10, standard Std only. Six named axiom reports PASS, only propext, Quot.sound. In particular rank4_stock_bound formalizes the abstract nonnegative history with the actual recurrence-based stock and cumulative sum, arbitrary e>=2 and S>=2e and explicit lower-bound condition. rank4_e5_bound derives the automatic e>=5 case, lower_closed verifies the closed form, and B2 is exactly twice the geometric tail polynomial. Its conclusion B2(S)<=4*stock(h,S-1) is equivalent to stock_S>=B(S); the extra factor two accounts for omitting H_(S-1) while retaining the original weights. UD-to-phase, analytic series, and greedy code construction are not represented as fully kernel-formalized.

The new hypothesis does not imply the old sparsity hypothesis. For instance take the complete prefix skeleton with b and all words beginning a which first reach either three a's or e b's (e>=5). It contains aaa and exactly one marker ab^e. Expand one rank-three leaf with positive b-count into its two children (neither is aaa), giving a rank-four leaf and preserving completeness. Choose the rank-two leaf a b^(e-1) a b and prepend one b to it. This preserves UD: the expansion of new factor indices into original factors has prescribed leading b padding, injective by cancellation from the end; the new code is no longer prefix-free because b prefixes the padded word. The deficit Q equals z^e (1-z)^3, hence order e. It remains canonical (all original positive-b leaves start with <3 a, padded word starts b), and row-functional: expand both hypothetical endpoint-b factor lists into original prefix-code lists. Their literal words are unchanged and endpoints still contain b. Pad the initial a-runs to equality by copies of aaa, so the resulting literal words are prefix-comparable, with the same b-core and only trailing a-runs possibly different. Prefix uniqueness forces the original factor lists to be prefix-comparable; a strict extra list would consist entirely of pure aaa, impossible since the longer list ends in a positive-b factor. Cancel initial pure factors and use the injective index expansion to get identical new realizations. Thus no row branch is introduced. Already the many rank-three leaves with b-count <=2 violate cumulative rank2/3 <=s+1 (choose the expanded leaf of b-count >=3). This example only establishes genuine nonsparse domain, not a lower bound on cardinality. The theorem covers arbitrary UD codes satisfying its assumptions, not merely padding constructions.

## Remaining frontier

Remove the remaining low-word canonical-leading condition (rank-four words with three leading a and B<e are possible), and handle e<=4 with small leading coefficient, without sparse cumulative assumptions. The two simultaneous bad-tail obstruction and truncated-stock estimate give a precise route; do not infer universal four-a or unrestricted O(n) from this result. Independent review requested.
