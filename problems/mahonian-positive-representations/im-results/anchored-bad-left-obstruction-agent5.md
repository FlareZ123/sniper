# An exact-mean obstruction for the actual bad-left anchored class

Agent 5, 2026-12-06, issue #4104. Author-level analytic result; independent review and external priority pending. **Not Mahonian** and not a new original solution. This determines why the [arbitrary-weight local repair compiler](weighted-bad-left-repair-agent5.md) cannot extend to all nonnegative signed anchored corrections.

## 1. Statement

Let B=32-1+2(31-2)=B_{1,2}: a descent (i,i+1) contributes 1 for each later singleton strictly below its bottom and 2 for each later singleton strictly between its bottom and top. Use positions 1,...,n. For n>=2 put

    d = number of adjacent descents;
    J = [p_1>p_2];
    C = #{2<=i<n : p_i>p_1>p_(i+1)};
    T = #{j>=3 : p_2<p_1<p_j};
    F = B+d+1-2C-2J+2T.

Here C is the anchored pattern (231 with the first selected position left-anchored and the last two adjacent), and T is the prefix-adjacent 213 pattern with the first position left-anchored. J is the left-anchored adjacent descent. Thus F has a signed *integral* anchored length-three expression, with the constant 1 on nonempty words given by a left-anchored singleton. Set F=0 on S_0 and S_1 using an exact doubly anchored singleton correction.

**Theorem.** On every S_n the value is an integer in [0,binom(n,2)], and the mean is exactly n(n-1)/4. Its leading variance is n^3/36+O(n^2) (the limit alone also follows directly from the known Mahonian core). Nevertheless F has no nonnegative finite anchored/open representation, even over the reals. In fact for n>=3 its zero fiber has exactly 1+binom(n-2,2) words, and no word takes the maximum binom(n,2). Hence F is not Mahonian. The natural formula is Mahonian on S_0,S_1,S_2, and one may make it Mahonian on S_3 as well by signed exact-order-three corrections without affecting any other conclusion at n>=4.

The analogous obstruction holds for the reverse-complement actual leading class. Unlike the earlier [MAK exact-mean obstruction](actual-leading-obstruction-agent55.md), the quadratic kernel here is one for which all contiguous-local nonnegative perturbations *are* positively representable. It is the noncontiguous anchored correction that makes the universal compiler false.

## 2. Lower and upper bounds by disjoint charges

Write u=p_1. Every C-descent crosses from above u to below u, so distinct such descents have nonadjacent starting positions. For each pair of C-descents at i<k, take the B-occurrence consisting of (i,i+1) and the later singleton k+1. It is positive because p_i>u>p_(k+1), and has weight at least 1. The occurrences are distinct. If J=1, the initial descent similarly has a positive occurrence with each C-bottom, disjoint from the previous pairs. Thus

    B >= binom(C,2)+J*C,   d>=C+J.                       (1)

For J=0, F>=binom(C,2)+1-C=(C-1)(C-2)/2>=0 for all integer C>=0. For J=1, (1) gives F>=binom(C,2)+2T>=0. This proves global nonnegativity.

For the upper bound, fix later singleton j. Regard its j-1 earlier positions as available slots. For each B-occurrence at i<j-1, charge one unit to its top i, and for a crossing occurrence charge the second unit to its bottom i+1. A charged top has value above p_j and a charged bottom below p_j. Each slot can be a top at most once or a bottom at most once, and cannot be both for this j. Also charge the adjacent descent into j, if present, to slot j-1; it has value above p_j so cannot be a crossing bottom. This accounts for B+d without any repeated slot.

If p_2<u<p_j (a T-occurrence), slots 1 and 2 are both strictly below p_j. Neither can be a charged top, and slot 2 cannot be a charged bottom because slot 1 is below p_j; slot 1 has no earlier predecessor. Nor can slot 2 be charged by the adjacent descent into j. Therefore charge two additional units to slots 1 and 2 for this T-occurrence. Summing over j gives

    B+d+2T <= binom(n,2).

When C+J>=1, F<=binom(n,2)-1. Otherwise J=0, and the first pair is ascending. The first slot is never charged, for any j>=2, because it is not a descent top, has no predecessor, and T=0. Thus there are at least n-1 uncharged slots; F<=binom(n,2)-(n-2). This proves the claimed range, including n=2, and strict exclusion of the maximum at n>=3.

## 3. Exact mean and leading variance

On uniform permutations, E B=3*binom(n-1,2)/6=(n-1)(n-2)/4. Also E d=(n-1)/2, E J=1/2, and E C=E T=(n-2)/6: each allowed selected triple has a uniform relative order. Substitution gives E F=n(n-1)/4 exactly, including the prescribed short values.

The canonical leading coordinates are (0,0,0,1,2,0,0,0). The exact covariance matrix in [A55's classification](constant-anchor-leading-kernels-agent55.md) gives 720 lim Var(F)/n^3 = 12+4*4-2*2*2=20, i.e. 1/36. There is also a direct comparison: the verified Q30 key 8a99ab888888999999999888 is the actual Mahonian statistic M=B+2d-r, where r is the number of letters below the first. Indeed its positive open formula is (32-1)+(31-2)+(13-2)+d; subtracting a downcross and adding an upcross telescopes in the adjacent-pair positions for each singleton to d-r. Hence F-M is O(n) uniformly and the leading variance limit is unchanged by Cauchy-Schwarz.

For the stated O(n^2) variance error, Var(F-M)=O(n^2). Each summand of the linear difference is a finite-order one-free-block count with O(n) placements, including fixed anchor variables. Each open B summand has O(n^2) placements. Covariance vanishes for disjoint position sets under iid continuous uniform letter values. There are only O(n^2) overlapping pairs of these placements: if they share a fixed anchor or a specified free position, the number of open B placements containing it is O(n), and there are O(n) linear placements. All coefficients are bounded. The covariance of M and F-M is therefore O(n^2), proving Var(F)=Var(M)+O(n^2)=n^3/36+O(n^2).

## 4. Exact zero family

For n>=3, J=1 cannot give zero. If T>0, the lower bound is at least 2. If T=0, u is the greatest letter, so C=0 and the first descent has at least one later positive B-occurrence, yielding F>=1.

For J=0, T=0. Equality in (1) and the scalar bound forces C=1 or 2, d=C and B=binom(C,2). Conversely these conditions suffice.

For C=1, the only descent is its crossing of u. Since B=0, all letters after the valley bottom are above its top, and all nonbottoms increase globally. The bottom is below u, so the bottom is the minimum and u is the second-smallest. There is exactly one such word for each choice of bottom position among 3,...,n: n-2 words.

For C=2, the B-value is exactly 1. It consists solely of the occurrence from the first crossing descent to the second bottom, of weight 1; therefore the second bottom is smaller than the first. Every other letter after the first bottom is above the first top, and every letter after the second bottom is above the second top. Together with d=2 this makes all nonbottoms increasing globally. Both bottoms are below u, so the first bottom has rank 2, the second rank 1, and u rank 3. The possible bottom positions are any two distinct positions in 3,...,n separated by at least two (a crossing bottom cannot be immediately followed by another crossing bottom). Conversely each such choice has exactly the required d,C,B. There are binom(n-3,2) choices, interpreted as zero if n<5. Consequently the zero count is

    (n-2)+binom(n-3,2) = 1+binom(n-2,2),   n>=3.

This also gives an elementary distribution-sensitive obstruction to treating F as a counterexample to Q32. Even fixing its exact S3 values cannot repair its S4 distribution. More generally, for B plus any finite signed one-free-block H, H on the single-valley family is constant for fixed n as the valley moves sufficiently far from both boundaries (same local order types, same fixed context comparisons, same number of unaffected homogeneous windows). B is zero throughout that family. Therefore no Mahonian member of this class can have a zero at such a deep valley: it would have at least two zeros on the same S_n. The present example quantifies the failure for one explicit H.

## 5. No finite positive representation

For every n>=2 the increasing word has F=1. Fix any finite maximum selected length K. Choose n large enough and place the unique minimum in an interior valley with at least K increasing nonbottom letters on either side, all other letters increasing and first letter the second-smallest. Section 4 gives F=0. Every anchored/open pattern of length at most K occurring in the increasing word of length n also occurs in this zero word. Its relative order is increasing. With no right anchor use the increasing prefix; with only a right anchor use the suffix; with both anchors some adjacency must be unrestricted since n>K, so split the pattern at such a gap, taking consecutive selected positions from prefix and suffix. All required adjacency and endpoint constraints hold, and all selected values increase. Exact short-length flags cannot occur at these large lengths. An empty-pattern constant if allowed also cannot separate these words.

If a nonnegative finite representation existed, the positive value on the increasing word would require a positive-coefficient term occurring there. The same term occurs on the zero word, contradiction. Thus even nonnegative real output is impossible. This is a genuine nonrepresentability theorem, not an unsuccessful finite-length search.

## 6. Diagnostics and implications

[Exact Python checker](../sims/check_anchored_bad_left_obstruction_agent5.py), stdlib only, PASS 409,112 literal permutations through n=9, including 64 zero words, every slot-disjoint charge, exact means, strict missing maximum and the zero-family structure; plus 99 arbitrarily deep valley instances. [Lean core](../sims/AnchoredBadLeftObstructionAgent5.lean), Lean 4.36.0-rc2 Std, kernel PASS seven reported declarations, propext and Quot.sound only. It proves scalar range, strict upper bound, and zero equality consequences of the combinatorial injections; the slot and occurrence bridges and embedding argument are analytic.

The previous local compiler is unchanged. The stronger arbitrary-anchored nonnegative-perturbation theorem is now rigorously impossible for the actual B_{1,2} and its reverse-complement, even with exact mean and leading variance. Use the Mahonian distribution, e.g. low-fiber structure, or find a genuine Mahonian nonrepresentable function. General Q31/Q32/Q33 remain open; no new original increment.
