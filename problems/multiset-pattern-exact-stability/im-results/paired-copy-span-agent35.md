# Paired-copy span bound for exact-count consecutive instability

Agent 35, 2026-12-09. New quantitative companion to Agent 19's distinct-letter disjoint-bridge theorem. Original classification unaffected. Independent review of this new bound pending.

**Theorem.** For a length-k distinct-letter consecutive permutation pattern with a nonchain compatible overlap, and any fixed i>=0, there are two multisets obtained from one another by permuting multiplicities for which the exact-i counts differ, of length at most

    3k + floor((3k-1)i/2).

This replaces the previous universal 3k+(2k-1)i estimate for this class. For i=0 the previous one-double bound 3k-2 remains stronger. The proof gives the following more precise cases, where s is the minimum compatible shift:
- if s is bad, length k+s(i-1) for i>=2, and k+s for i=0,1;
- if s=2 is good and k>=5, length floor((5k+(3k-1)i)/2);
- if s=2 is good and k=4, length 7+6i;
- if s>=3, the previous parameterized estimate 2k+s-1+ik+(i+1)(k-1)/(s-1) already implies the universal new bound.

The underlying span lemma controls every surviving word, not just the first asymmetric cluster.

## Setup

Use the notation of [disjoint-bridge-all-counts-agent19.md](disjoint-bridge-all-counts-agent19.md), frozen blob 8dcedf3eb733c08140a3451f6e6a803400eaf319, and §6 of [repeated-letter-consecutive-agent19.md](repeated-letter-consecutive-agent19.md), frozen blob 3c5a7fc646a7bad035c9f600e7157fc10092f071. Let k>=3 and 2<=s<k, since a nonchain pattern cannot be monotone. Fix i. Work in the squarefree ring in the rare labels y_j, truncating modulo t^(i+1). The distinguished label x is unrestricted. Write d=d_i for the least positive endpoint span of a tied word (two x's and other letters all distinct) whose connected-mark polynomial H_w(t) survives in the truncation. The disjoint-bridge construction proves d<=k+s-1.

A connected marking of a word is an ordered set of actual occurrence starts including both endpoints of the word and with successive gaps <k. Its weight is (t-1)^(number of marks). Every position is covered by a marked window, each window has length k, and each contains at most one x. Distinct actual starts differ by at least s. The cluster polynomial of a fixed word sums over its connected markings.

## 1. Paired-copy span lemma

**Lemma.** If the cluster polynomial of a word with r rare positions and q=2m+epsilon copies of x (epsilon=0 or 1) survives modulo t^(i+1), then, for m>=1,

    r+q >= k + m*d + (m-1+epsilon)*s,

or equivalently

    k + m*(d+s-2) + epsilon*(s-1) <= r+s.              (1)

For q=0,1 the weaker inequality (1) is also true since r>=k-q.

**Proof.** List the x positions in increasing order and pair copies (1,2), (3,4), ..., (2m-1,2m). In each connected marking define u_j to be the first marked start containing copy 2j-1 and v_j the last marked start containing copy 2j. All these starts exist; because no window contains two x's, the mark order is

    u_1 < v_1 < u_2 < v_2 < ... < u_m < v_m.

The substring from u_j through v_j+k-1 contains exactly the two paired copies: an earlier or later copy of x in it would have to be in the first or last marked window of that substring, together with the respective paired copy, contrary to distinctness. Its endpoints are actual occurrences.

Partition all connected markings of the fixed word by all u_j,v_j and by the marks outside the union of the open intervals (u_j,v_j). The intervals of starts are disjoint, even if the corresponding substrings share rare positions. In a group, all choices of interior starts connecting u_j to v_j are independently allowed. The definitions of the first and last starts cannot change, as each interval has fixed endpoints and no varying start in a different interval can contain either paired copy; connectedness across intervals depends only on the fixed exterior marks. Conversely every combination of connected interior choices yields a marking in that group. Thus its polynomial factors as a fixed power of t-1 for the exterior marks (excluding the interval endpoints) times

    product_j H_(w[u_j:v_j+k])(t).

If some v_j-u_j<d, its factor vanishes in the truncation by minimality of d. A nonzero total cluster polynomial therefore has at least one group with every v_j-u_j>=d. Successive v_j,u_(j+1) are distinct actual starts and so at distance >=s. If epsilon=1, some mark containing the final x lies at least s after v_m. The word length consequently obeys the displayed span inequality, proving (1). No assumption is made that the segment has only its two endpoint actual occurrences; the factor is the full signed connected-mark sum. QED.

## 2. Density when s=2

Assume s=2 is good. At k=3 the only possible compatible shift is 2, so the pattern would be stable; omit it.

For k>=5, shift 3 cannot also be compatible. Indeed the adjacent-comparison sign sequence of length k-1 would have periods 2 and 3. Its first four entries satisfy sign(0)=sign(3)=sign(1), so period 2 makes the entire sequence constant. The pattern would then be monotone, contrary to s=2. A good shift 2 does not admit a tie, so d>=4.

Applying (1) with s=2 gives k+m*d+epsilon<=r+2, and since q=2m+epsilon,

    k+2q <= r+3.                                     (2)

The cases q<=1 also satisfy (2). For any product of h>=1 clusters, add (2): hk+2q_total<=r_total+3h. Since k>=3, it implies (2) for the total r,q. Cancellations in the truncated ring only remove monomials, and do not weaken the bound. The same bound holds for products containing a cluster difference.

When k=4 and s=2 is good, the only bad shift is 3. Such an overlap can be tied, and there is no interior occurrence because two consecutive gaps would total >=4. Thus d=3, E=k+d-2=5. Inequality (1) now implies

    3q+3 <= 2r,                                      (3)

also for q<=1 and any nonempty product of clusters by addition.

## 3. From density to finite witness length

For completeness the proof uses the rare-degree leading asymmetry and highest-pole argument of Agent 19 without any further analytic assumptions. There are two placements of x in the alphabet with cluster series C_1,C_0 such that their first asymmetric rare-degree component is x^2 D_E(t;y), E=k+d-2, with D_E nonzero through degree i. The leading cluster component in either placement is (t-1)x e_(k-1)(y).

Choose a nonzero coefficient polynomial of D_E and its highest nonzero degree j<=i. Take M=i-j; its product with (t-1)^M has nonzero coefficient at t^i. With N>=2E+M(k-1) rare variables the multiplication by e_(k-1)^M is injective (elementary proof in [independent-a-review-agent35.md](independent-a-review-agent35.md), §4). Thus after replacing x by X-e_1, the [t^i] difference of word series at rare degree

    e=E+M(k-1)

has nonzero highest pole of order M+2 at X=1. Here only the summands

    (C_1-C_0) C_1^a C_0^b / (1-X)^(a+b+2), a+b<=M,

can contribute. Substitution does not increase X-degree or decrease rare degree. By (2) a numerator monomial at rare degree e has X-degree Q with k+2Q<=e+3. Clearing all denominators by (1-X)^(M+2) adds at most M to the degree. The resulting numerator is a nonzero polynomial in X of degree <=floor((e-k+3)/2)+M over the finite-dimensional rare-degree space. Some coefficient of X^l, l at most that bound, is nonzero even after division by (1-X)^(M+2), since the denominator has constant term 1. The substitution preserves total degree and is invertible, so there is an asymmetric original word coefficient of length

    n <= e+floor((e-k+3)/2)+M.

With s=2 and k>=5, e<=2k-1+M(k-1); hence 2n<=5k+(3k-1)M<=5k+(3k-1)i.

For k=4 apply (3): Q<=floor((2e-3)/3), and e=5+3M, giving n<=7+6M<=7+6i.

## 4. Other shifts and uniform conclusion

For s>=3 the bound in Agent 19's quantitative companion already gives

    n <= 2k+s-1+Mk+(M+1)(k-1)/(s-1).

The constant part is <=3k because s+(k-1)/(s-1)<=k+1: putting a=s-1, this follows from (a-1)(k-1-a)>=0. The coefficient of M is <=(3k-1)/2 since s-1>=2. For a bad shortest shift, Agent 48's direct strict-poset witness gives the claimed shorter bound. All cases therefore imply n<=3k+floor((3k-1)i/2); k=4's 7+6i and the bad-shortest-shift cases are strictly within it.

**Scope:** This proves a finite witness bound for all nonchain distinct-letter consecutive patterns, not a new original question or a classification of arbitrary repeated vincular patterns. It does not assert that the bound is sharp or that all positive-i witnesses have one double.

## 5. Formal checks

[ConsecutiveBridge35.lean](../sims/ConsecutiveBridge35.lean), blob 6f731bc63ac98fb174da7fcf0a352c77f8832b78, compiled locally with Lean 4.36.0-rc2 and Std only, with warnings as errors and no sorryAx. The file verifies the signed bridge polynomials over all ordered interior starts, the period-2/3 sign lemma, the interval-chain span arithmetic, and the density/product/length inequalities for s=2. The grouping factorization and pole argument are proved above in ordinary mathematical language; they are not claimed to be fully formalized.
