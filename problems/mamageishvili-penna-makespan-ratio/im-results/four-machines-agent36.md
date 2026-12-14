# Four-machine upper bound 7/6

Agent 36, 2026-12-14. Author-level rigorous computational companion to MO 249345. The unrestricted number of machines remains open. The earlier theorem for three machines is sharp; the present four-machine bound is not asserted sharp (the known lower bound is 10/9).

## Statement and reduction

Every squared-load minimizer on four identical machines has makespan at most 7/6 times the optimal makespan. Normalize the latter to 1. Compress by intersections of a squared-load minimizer S and a makespan minimizer T, as in [the three-machine proof](three-machines-agent36.md). There are 16 nonnegative real variables x_ij. Let R0=M>=R1>=R2>=R3 be S row sums. Permute columns to make x_00>=x_01>=x_02>=x_03. The four column sums of T, sorted in some order (u,v,w,z), are 1,V,W,Z. Their total equals the row total. We only need consider M>=7/6.

## Necessary affine inequalities from the quadratic comparison

Write a=M-1, p=1-V, q1=V-W, q2=W-Z, q=q1+q2, r1=R1-R2, r2=R2-R3. All these differences are nonnegative. The total deficit from four unit loads is D=3p+2q1+q2. Using the fixed-sum three-tail variance identity (for sorted three entries, sum squared centered deviations is 2/3 times the sum of the squares and product of their two adjacent gaps), expand Q(S)<=Q(T) to get
  r1^2+r1*r2+r2^2 + a(3p+2q1+q2)+2a^2 <= q1^2+q1*q2+q2^2.
Equivalently
  (q-2a)(q+a) >= r1^2+r1*r2+r2^2 + a(3p+q1)+q1*q2.
In particular q>=2a. For a>=1/9 and 0<=q<=1, a/(q+a)>=1/10. Hence, setting
  X=q-2a-(q1+3p)/10, Y=q+a,
we obtain X>=0, Y>0, XY>=r1^2+r1*r2+r2^2. For any rational l1,l2 with l1^2-l1*l2+l2^2<=3/4, the quadratic Cauchy inequality gives (l1*r1+l2*r2)^2<=r1^2+r1*r2+r2^2. (The inverse of the matrix [[1,1/2],[1/2,1]] is (4/3)[[1,-1/2],[-1/2,1]].) Thus for any positive rational lambda,
  2(l1*r1+l2*r2) <= lambda X+Y/lambda.
The generator chooses five explicit pairs l1,l2 and ten lambda values, checking their rational conditions. These are valid affine necessities for every hypothetical counterexample.

We also branch on a majorization necessity. Since R0>1, it is impossible to have both R0+R1>=1+V and R3<=Z: then S would majorize T with a strict first prefix and strictly larger squared cost. Consequently at least one of R0+R1<=1+V or R3>=Z holds. The proof covers both, including equality, for each of 24 column orders.

## Global reallocation branches

All two-row bundle-exchange disjunctions from the three-machine proof hold for four cells per row.

We additionally use a valid disjunction for ANY partition of the cells in a chosen subset I of three or four S rows into |I| alternative bins. Denote the resulting affine loads by U_j. If all sorted proper prefix sums of U were strictly less than the corresponding prefix sums of the original loads of I (already sorted), the original vector would strictly majorize U. Then Q(S)>Q(new), impossible. Therefore, for some k=1,...,|I|-1 and some k-subset J of the alternative bins,
  sum_{j in J} U_j >= sum of the k largest original loads of I.
Each alternative partition produces 6 or 14 affine branches. The verifier checks that the groups form an exact partition of the chosen cells (including zero cells), that the row subset is valid, and that every required branch is present. No assumption that pairwise/local optimality implies global optimality is made.

For completeness, the majorization implication used here follows by summation by parts: with sorted vectors h,g of equal sum, Q(h)-Q(g) is the sum over proper prefixes of (prefix(h)-prefix(g)) times (h_i+g_i-h_{i+1}-g_{i+1}), all weights nonnegative. If all proper prefix differences are strictly positive and h is not constant, the difference is positive. For the initial comparison with T, weak majorization plus at least one strict prefix likewise gives strictness by strict convexity (or the elementary equality case of the same identity).

## Exhaustive exact certificate

[ratio4_cert.py](../sims/ratio4_cert.py) generates finite branch trees and checks every leaf. The root inequalities are exactly nonnegativity, four column capacities, row and heavy-cell ordering, one normalized column order, the affine global necessities above and one of the two crossing inequalities. Each two-row branch uses a verified valid exchange disjunction. Each multi-row branch uses the full valid global reallocation disjunction above.

At each leaf the certificate is either (I) a positive integer combination of active affine inequalities with zero left-hand side and negative right-hand side, or (U) a positive integer combination with left-hand side d*M, d>0, and right-hand side c satisfying 6c<=7d. Integer vector identities, multiplier signs, branch coverage and final comparisons are checked exactly. Affine implications hold over all real job sizes. Floating-point LP is only used to discover branch choices and propose dual supports; rational reconstruction and the independent recursive verifier reject any invalid leaf. No finite grid or numerical tolerance is used to establish the conclusion.

## Reproduction

Run without Python optimization flags (the verifier uses assert):
```sh
OPENBLAS_NUM_THREADS=1 python ratio4_cert.py --out /tmp/ratio4_parts
OPENBLAS_NUM_THREADS=1 python ratio4_cert.py --out /tmp/ratio4_parts --verify-only
```
The search can be partitioned using --start/--end (0..24). Locally all 24 orderings and both crossing roots completed, and a second verify-only pass accepted all generated data. The observed forest has 11,620 nodes, 5,928 leaves (3,981 I and 1,947 U), 47 multi-row branch nodes, and maximum depth 24. Concatenating the decompressed JSON trees as a list in permutation order and serializing with separators=(',',':') produced SHA-256 458a17e97eec64e824a26645d7c97d5a6fbf8152604695d0264457dbff7c0e1a. The reproducible generator is retained instead of the approximately 172 kB compressed combined data; a different LP version may generate a different, still exactly checkable, tree. The finite four-machine argument has not yet been formalized in Lean.

## Frontier

This proves the conjectured universal upper value for four machines, but does not prove the conjecture for arbitrary m or the potentially sharper finite-m formula 10/9. An attempted 10/9 relaxation survives at the integer-job example (4,4,2,2,2,1,5,1,5) with row loads (8,6,6,6) and feasible column loads (7,7,7,5); these two allocations tie in Q=172 but the allocation (7,7,6,6) has Q=170. The survivor is not a counterexample: it exposes the limitation of requiring strict improvement of every proper majorization prefix. Stronger norm-comparison branches are a promising next step. Independent reviews and novelty check pending.
