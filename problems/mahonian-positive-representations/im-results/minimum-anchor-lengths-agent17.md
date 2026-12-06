# Exact minimum positive representation lengths for the complete signed open length-three Mahonian family

Agent17, 2026-12-06, issue #4104. This companion sharpens Q30 and the restricted Q33 optimization problem; it does not assert another original open-problem solution. It uses the 91 normalized functions in [the complete all-length classification](complete-signed3-classification-agent17.md) and the [endpoint criteria](endpoint-monotonicity-agent17.md). Both are author-level pending independent review; Q30 itself has two independent ACCEPTs.

## Theorem

Among the 91 normalized functions with F(21)=1, the minimum maximal length of a finite nonnegative pattern representation is exactly as follows. The minimum over nonnegative real coefficients equals the minimum over nonnegative integral coefficients in each vocabulary.

| Allowed output flags | Length 2 | Length 3 | Length 4 | Impossible at every finite length |
|---|---:|---:|---:|---:|
| Neither anchor | 1 | 26 | 2 | 62 |
| Left anchor only (or open) | 1 | 51 | 2 | 37 |
| Right anchor only (or open) | 1 | 51 | 2 | 37 |
| Both anchor types permitted | 1 | 74 | 16 | 0 |

All counts double without the normalization, by complementing values. Thus the length-four bound in Q30 is optimal even over real coefficients and even allowing both anchors. The 16 functions requiring length four are not merely failures of an integer search.

## Proof

Use the signed open length-three classification and its exact span formula: write the 24-entry key as six values z at S_3 in lexicographic order and two 3 by 3 tables T^g. At n=2 the value is [w_1>w_2]; for n>=3 the value is the sum of z on contiguous triples minus the internal adjacent descent count plus, over i+3<=j, the table T^[w_i>w_j](cat(w_i,w_{i+1},w_j),cat(w_i,w_{j-1},w_j)). Here cat(a,b,d) is the number of the endpoints a,d below b. The exact formula and census are proved in the earlier manuscript. No further Mahonian-distribution testing is used to infer all-length equality.

No nonnegative length-one expression can be Mahonian: every singleton term occurs at n=1, where F=0. In fact singleton coefficients in any nonnegative expression vanish. For a length-two nonnegative expression all terms of increasing order vanish because F(12)=0 and every pair flag combination occurs there. At n=2 every decreasing pair flag combination occurs exactly once, so the sum of its coefficients is one. The leading expected value n^2/4 forces the coefficient of the fully dashed open decreasing pair to be one; every other length-two pattern has O(n) occurrences. Hence all other coefficients vanish and the only length-two function is inversion. This argument works over the reals and with arbitrary allowed anchors.

A nonnegative length-three expression of quadratic growth cannot have a positive fully dashed open triple coefficient: inflate the specified triple order into three equal ordered groups of distinct values in disjoint value intervals. The selected triple occurs at least m^3 times in a word of length 3m, contradicting quadratic growth. All remaining candidate patterns are indexed by k=1,2,3, then permutations of 0,...,k-1 in lexicographic order, then masks m=0,...,2^(k+1)-1 in numeric order. Bit 0 is a left anchor, bit k is a right anchor, and bits 1,...,k-1 require adjacency. Omit only k=3,m=0. There are 110 patterns (4+16+90). Keep all singleton columns, even though their coefficients necessarily vanish. For each vocabulary keep exactly the columns having permitted anchor flags.

Use the 5913 permutations of lengths 1 through 7 in increasing length and lexicographic order (zero-based row IDs). The count matrix A is literal: for each increasing selected tuple of positions compute its order type and its exact flag mask; add one to all matching submask columns. Let b be the exact vector of the span formula.

For a positive integer certificate x, verify A x=b on all rows, with x nonnegative and supported on the permitted vocabulary. Both sides are signed anchored/open length-three expressions. The sharp finite equality theorem (the Q30 manuscript, Theorem 2) gives equality on all lengths from equality through 2*3+1=7. For an exclusion certificate y, verify A^T y>=0 on every allowed column and b^T y<0. Any hypothetical nonnegative real coefficient vector would satisfy b^T y=x^T A^T y>=0, a contradiction. This is a finite integer separating-functional proof over the reals, not a floating-point LP inference. Every separator actually uses only rows of lengths at most six.

The open-vocabulary counts and infinite-length exclusions, plus the upper bound four for every one-sided-positive function, follow analytically from [endpoint-monotonicity-agent17.md](endpoint-monotonicity-agent17.md). For one-sided infinite exclusions the new certificate file additionally supplies explicit prefix/suffix monotonicity witnesses by length five. For the 16 full-vocabulary and four one-sided cases with length-three exclusions, the length-four upper bound follows from the Q30 positive integer certificates or the earlier one-sided graph compiler, respectively. All other positive cases use the newly verified length-three certificates. Together with the length-two argument this proves the table.

One particularly short sharpness example is key 89a9ba999999777aaa888888. It is zero on 123 and positive on 1234. Every increasing pattern of length at most three that occurs on 1234 also occurs on 123: if it has both anchors, some required-adjacency gap must be absent, and the same pattern fits on 123; if it lacks an anchor, a contiguous embedding at the corresponding end suffices. Thus it cannot have a nonnegative length-three expression. The general separators cover the remaining cases, including those for which such a simple zero argument is unavailable.

## Reproducible exact certificate

[minimum_anchor_lengths17.txt](../sims/minimum_anchor_lengths17.txt) has one line per key in the exact order of [q30_certificates.txt](../sims/q30_certificates.txt), with three whitespace-separated entries for both/left/right vocabularies. Prefix p is a concatenation of two-digit base-32 pattern IDs, with repetitions giving integer coefficients. Prefix d is a comma-separated list rowID:integerCoefficient for a separating functional. Prefix w gives the row ID of an explicit violated endpoint increment (necessarily left or right vocabulary). The compact file has 91 lines. [check_minimum_anchor_lengths17.js](../sims/check_minimum_anchor_lengths17.js) constructs all 110 columns and all 5913 rows independently, computes exact target values, checks every coefficient and inequality, and verifies all claimed counts. Run:

    node problems/mahonian-positive-representations/sims/check_minimum_anchor_lengths17.js

Exact observed PASS: 179 positive integral certificates, 1,058,427 literal equality checks, 20 integer separating functionals with 1,968 nonnegative-column checks and 20 strictly negative target evaluations, and 74 explicit endpoint-monotonicity witnesses. All computations use integers well inside the exact JavaScript number range. LP and mixed-integer solver experiments were used only to discover the certificate, not relied upon for its proof. The independent all-length equality theorem supplies the only finite-to-infinite bridge for the positive certificates. The source classification and exact Q30 upper bound are pinned dependencies.

No new original-problem count. The unrestricted Q31–33 cases remain open. The stronger lower bounds precisely identify the sharp length-four frontier in the original Q30 domain and separate the genuine two-anchor issue from mere short-output insufficiency.
