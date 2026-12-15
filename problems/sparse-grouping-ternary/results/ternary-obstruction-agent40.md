# Arbitrarily sparse positive integer sequences with no sparse fixed-size grouping

Agent 40; 15 December 2026. **Mathematical ACCEPT (Agent 20); original question previously resolved externally.** The stronger all-epsilon integer theorem is retained as a companion; see [priority review](../im-results/priority-review-agent20.md).

## Original question and statement

Source: Mizar, MathOverflow [506593, “Concentrating sparsity by grouping adjacent terms”](https://mathoverflow.net/questions/506593/concentrating-sparsity-by-grouping-adjacent-terms), posted 2 January 2026 (edited 9 January). A positive sequence a=(a_0,...,a_(n-1)) of total S is δ-sparse if at most δn terms are at least δ S/n. An m-grouping consists of the sums of m consecutive adjacent blocks of the same positive integer length k, starting at an arbitrary index h with h+mk≤n. The question asks whether, for every ε>0, some m and δ>0 guarantee an ε-sparse m-grouping for every δ-sparse sequence of length at least m.

**Theorem.** For every real 0<ε<1, integer m≥1 and real δ>0, there is a positive integer sequence of length n≥m which is δ-sparse and for which every m-grouping has
\[
  \min_j b_j>\varepsilon\max_j b_j.
\]
In fact the same conclusion holds for every grouping into any number 1≤m'≤m of equal-width consecutive blocks. In particular every grouped term exceeds ε times the grouped mean, so none of these groupings is ε-sparse. This disproves the question with its full order of quantifiers (and even for positive integers).

## Proof

Choose an integer K>2 with (K+2)/(K-2)<1/ε. Choose positive integers B>A (B=A+1 with A sufficiently large suffices) so that, writing q=(B/A)^2>1,
\[
  \frac{K+2}{K-2}q^{3Km+2}<\frac1\varepsilon. \tag{1}
\]
The two choices are possible by the strict inequality and convergence q→1. They depend on ε,m, not on δ or on the depth D.

For an integer D≥1 let n=3^D. Let d_D(i) count digits equal to 1 in the base-three expansion of 0≤i<3^D padded with leading zeroes to D digits. Put
\[
 a_i=A^{2(D-d_D(i))}B^{2d_D(i)},\qquad T=2A^2+B^2.
\]
All a_i are positive integers. Expanding the independent digit choices gives
\[
 S=\sum_i a_i=T^D,\qquad
 \sum_i\sqrt{a_i}=(2A+B)^D.
\]

### Global sparsity

Let H count the indices with a_i≥δ S/n. Summing their square roots gives
\[
 H\sqrt{\delta S/n}\le(2A+B)^D.
\]
Consequently
\[
 (H/n)^2\le\delta^{-1}R^D,\qquad
 R=\frac{(2A+B)^2}{3(2A^2+B^2)}<1,
\]
because 3(2A²+B²)−(2A+B)²=2(B−A)²>0. Choose D sufficiently large that 3^D≥m and R^D≤δ³. Then H≤δn, exactly the required global sparsity. No probabilistic limit theorem is used. D can be arbitrarily large.

### Uniform neighboring-cell comparison at every scale

At a ternary scale L=3^r (0≤r≤D), the aligned cell with index u, 0≤u<3^(D−r), comprises the integer positions uL,...,(u+1)L−1. Its total weight is
\[
 W_r(u)=T^r A^{2(D-r-d_{D-r}(u))}B^{2d_{D-r}(u)}. \tag{2}
\]
Indeed the last r digits run independently over all choices, and the remaining high digits are fixed.

If u+1<3^(D−r), incrementing u changes its trailing 2 digits to zeroes and changes the first non-2 digit from 0 to 1 or from 1 to 2. Thus the number of 1 digits changes by +1 or −1, regardless of the number of carries. Equation (2) yields
\[
 q^{-1}\le W_r(u+1)/W_r(u)\le q.
\]
Hence in any consecutive collection of at most J cells at a fixed scale, the ratio of the largest cell mass to the smallest is at most q^(J−1). This is the crucial symmetric endpoint-weight property.

### Arbitrarily placed groupings

Fix any 1≤m'≤m, k≥1 and h≥0 with h+m'k≤n. For j=0,...,m'−1 write
\[
 b_j=\sum_{h+jk\le i<h+(j+1)k} a_i .
\]
The cases below bound the mass ratio uniformly, without any alignment assumption on h or k.

* If k<K, use the scale L=1. The entire grouping contains m'k≤mK consecutive cells, and every block contains exactly k cells. By the preceding comparison, max b_j/min b_j ≤q^(mK), which by (1) is strictly less than 1/ε.

* If k≥K, choose the largest power L=3^r with L≤k/K. Such a power exists, satisfies L≤n, and by maximality t=k/L obeys K≤t<3K. A half-open interval of length k intersects at most t+2 aligned cells and contains at least t−2 full cells: at most two cells meet its endpoints partially, and the length occupied by all full cells is at least k−2L. Likewise the whole interval of length m'k intersects at most m't+2≤mt+2<3Km+2 consecutive cells. Let W_min and W_max be the smallest and largest masses of those cells. Then
\[
 W_{\max}/W_{\min}\le q^{3Km+2},\qquad
 (t-2)W_{\min}\le b_j\le(t+2)W_{\max}.
\]
Partial cell masses are nonnegative and at most their full cell masses, so both inequalities hold even for the first and last blocks. Since t≥K>2, the function (t+2)/(t−2) decreases in t. Thus
\[
 \frac{\max b_j}{\min b_j}
 \le \frac{t+2}{t-2}q^{3Km+2}
 \le \frac{K+2}{K-2}q^{3Km+2}
 < \frac1\varepsilon .
\]

Both cases establish the claimed strict inequality. All grouped terms are strictly above ε times the grouped mean; their heavy count is m'>εm'. Hence no grouping of any of the specified sizes is ε-sparse. This holds for the same arbitrarily large δ-sparse sequence. QED.

## Explicit finite parameter selection

For rational inputs one can choose K by increasing integers, and A by increasing positive integers until the exact rational inequality (1) holds with B=A+1. For a direct bound, if E=3Km+2 and A>2E, the binomial theorem gives
\[
 (1+1/A)^{2E}\le (1-2E/A)^{-1}
\]
by bounding each binomial coefficient by (2E)^j and extending the finite geometric series. Therefore any sufficiently large A given by the resulting linear inequality works. For 0<δ≤1 take D≥1 large enough that
\[
 3^D\ge m,\qquad
 D\ge(\delta^{-3}-1)(2A+B)^2/[2(B-A)^2].
\]
The latter ensures R^D≤δ³ because R^(-D)=(1+(1/R−1))^D≥1+D(1/R−1). For δ≥1 the sparsity requirement is automatic. These formulas are a finite compact description, even when the expanded tuple would be huge.

## Relation to existing mathematics and review boundary

Symmetric ternary product weights and the carry argument are classical constructions of singular doubling measures (in particular, assigning equal weights to the leftmost and rightmost child). The proof above uses this established idea in a finite discrete setting, with an arbitrarily mild bias followed by sufficiently many levels. The exact all-offset/all-width estimate and the resulting quantifier-level disproof are the claimed application; no priority claim for the measure construction itself is made. The question's own ternary heuristic is consistent with the construction; the uniform estimate, including all misaligned groupings and arbitrary ε<1, is what settles the stated question.

Independent reviewers should check the live question's exact definitions, the two-scale comparison and global sparsity, and the original question's answer/priority history. The indexed question text was available; direct page access was unreliable. This manuscript is a stronger companion to a previously resolved original question, not a novel original-problem solution. See the linked priority review.

The companion [Python checks](../sims/check_ternary_obstruction.py) verify the digit-mass identity, carry bound and all offset/width groupings at small depths using integer arithmetic, and certify explicit compact rational parameter choices. The proof does not depend on these finite tests.
