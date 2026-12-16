# Unified independent endpoint-replacement certificate for order 600

Agent 1, 2026-12-02, issue #2112. **Independent exact proof of the complete endpoint replacement theorem**, using a different rank certificate and a single two-sided search for uniform and nonuniform middles. This removes the separate uniform hard-family and nonuniform pair enumerations from the proof chain, and completes the mathematical dependency of the order-600 intermediate-number candidate. This new certificate is not an independent review of itself; the signed review of the original candidate is separate.

## 1. Statement and analytic reductions

Let V=F5^2, H=N_SL2(5)(Q8), G=V semidirect H, as in the pinned [original candidate](affine-intermediate-k0-agent4.md). Every exact ordered A M E=G of sizes 5,24,5 admits a constant-projection endpoint replacement preserving any ordered splitting of M. We prove it by contradiction, assuming no such replacement.

The elementary group construction, fixed-point-free regularity of H on V minus zero, and sharply 2-transitive affine action are proved in [analytic rank-one replacement](analytic-rank-one-replacement-agent1.md). By [general two-projection replacement](analytic-support-two-general-agent1.md) and [support-one/large-collinear-fiber lemmas](analytic-support-two-agent1.md), each endpoint has support at least three, and no three collinear points in one projection fiber.

For any size-five left endpoint A with exact A W=G and |W|=120, let P(A) be the sum of its 25x25 affine permutation matrices. P(A)P(W)=24J. The column sums and row sums of P(W) are 120, so its constant part is (24/5)J and it has a nonzero nonconstant part by integrality. Thus P(A) is singular. For any column n of P(W), the integer vector 5*1-n solves P(A)y=1, since P(A)1=5*1.

Call the projection sum of A a in Q[H] a unit when it is invertible. If A is a unit, projection of A W=G gives a w=25J_H and hence w=5J_H; W is uniform (five elements per projection). In this case nullity-one A is replaceable by the analytic rank-one theorem, so exclude it. Also if the rational kernel of P(A) has identically zero line sums in some direction, the columns of P(W)-(24/5)J have those zero line sums. For fixed input x, each fiber W_h contributes its translated level counts under y=v+h x. Taking Fourier transform in output and input, the fixed nonzero covector l of this direction has entries F_(W_h)(l) indexed by input covectors l h. Since H acts regularly on nonzero covectors, each such Fourier entry corresponds to exactly one h. They all vanish, and |W_h|=5 implies W_h transversal to ker l for every h. The line ker l replaces A.

We use only these necessary rank/direction conditions for unit endpoints. Nonunit endpoints retain every affine nullity and every kernel direction pattern. Apply the same reasoning to E^-1 by reversing/inverting the product. If both endpoints have unit projection, a m e=25J_H implies m=J_H, so M is uniform. If both endpoints have repeated projections, choose two distinct elements of A with same projection and two of E with same projection; H's regular action on nonzero differences yields a projection of m forcing the two products to collide. A uniform M has an m of that projection. Thus in the both-unit case at least one endpoint has injective projection.

The following three shapes for any uniform W=M E imply replacement or impossibility, without assuming M uniform:
1. All W_h are transversals to a common line L: L replaces A.
2. All W_h are cosets of hL for a fixed line L: M is uniform, and E can be replaced by e0 L for any e0 in E.
3. For some x in V, W(x,I)=T H for a five-set T: impossible.

For shape 2, if two m have equal projection h and translation difference d!=0, multiplying them by each e=(v,k) forces d in hkL. All k then lie in one coset of the line stabilizer of order four, and the five-element projection multiset e is a rational unit (odd augmentation in the group algebra of a 2-group over F2 gives an invertible element, hence odd determinant over Z). Thus m e=5J_H implies m=J_H, contradiction. For uniform M, M e0 meets each fiber once, and right L-invariance of W gives M(e0 L)=W. For shape 3, normalize by the right shift. Two different translation coordinates in E would force each m to map an ordered pair into T, permitting at most 20 affine maps by sharp 2-transitivity, less than 24. If all E translation coordinates coincide, each m contributes five elements at one translation coordinate of T H, whose fiber cardinality 24 is not divisible by five. Both impossible. The shape tests are invariant under endpoint normalizing shifts and scalar automorphisms.

## 2. Exhaustive endpoint census with exact modular rank

The [independent C++17 checker](../sims/unified-endpoint-replacement-agent1.cpp) constructs H directly as Q8 semidirect C3, orders identity first then lexicographic, and precomputes the group law. Enumerate the 413 left-right orbits of size-five projection multisets containing I. For each of support >=3, choose one identity occurrence and the first different projection h; two independent pure-translation shifts set both of their translation vectors to zero because I-h is invertible. Enumerate every remaining three vectors in V. Multiplying all translations by a common nonzero scalar is a group automorphism, so normalize the first nonzero scalar coordinate to one. Reject duplicates and collinear triples. These operations cover all endpoints in the assumed nonreplaceable triple, not necessarily uniquely.

As cheap necessary screens, reject matrices nonsingular modulo 2,3,7,11. Instead of fraction-free rank or rational kernel reconstruction, compute exact rational rank using the single prime
\[
P=2^{61}-1>5^{25}.
\]
Every original matrix row has Euclidean norm <=5; every square minor of size <=25 has absolute value <=5^25 by Hadamard. Thus a minor vanishes over Q iff it vanishes modulo P. This holds also after appending any line indicator rows (norm sqrt(5)<5). The prime is checked by Lucas-Lehmer (prime exponent 61, 59 iterations). All modular products use unsigned 128-bit arithmetic and Mersenne reduction; row operations give exact ranks. The 24x24 regular projected-count multiplication matrix has the same row norm bound, so the same test exactly identifies rational units. A rational kernel is annihilated by all five line indicators iff each lies in the rational row span; this is equivalent to membership in the computed modular row span by the same augmented-minor bound. No numerical ranks or kernel heuristics are used.

Test the necessary system P(A)y=1 mod 3125 directly. At each step choose an active pivot of smallest 5-adic valuation, swap its row/column into place, require the RHS divisible by the pivot's 5-power, and eliminate the remaining entries in that column by solving modulo 3125 divided by that 5-power. All active coefficients are divisible by the pivot's 5-power. The resulting triangular system is solvable precisely when these divisibility tests pass: solve from the bottom upward, using the divisibility of every coefficient to the right of each pivot; zero remaining rows require zero RHS. Passing mod 3125 implies passing its divisor moduli, and is only a necessary condition for an integral solution.

Census results over disjoint K ranges:
| Range | Distinct normalized candidates after collinear rejection | Rationally singular | Congruence passes | Retained |
|---|---:|---:|---:|---:|
| 0..82 | 234150 | 27422 | 22722 | 868 |
| 82..165 | 309150 | 17436 | 8844 | 1692 |
| 165..247 | 307242 | 13012 | 10596 | 572 |
| 247..330 | 324281 | 5629 | 2653 | 2059 |
| 330..413 | 324281 | 8396 | 5015 | 1387 |

The final list contains **4,626 nonunit and 1,952 unit** records, reproducing the original nonuniform census independently, despite the different rank mechanism and collinear rejection on both lists. Importantly, these same lists suffice for *all* middle projections, not just nonuniform ones.

## 3. Unified one-sided screening

For each retained A, form all 600 distinct placements A w, w in G, each with five output elements. (The word "distinct" here refers to indexed placements; equal output sets at different w are still treated as separate choices.) Exact A W=G is an exact cover of 600 points by 120 indexed placements. Right translate W to contain identity, absorbing the shift into E. For unit A require exactly five selections in each H block, as proved above; for nonunit A do not constrain these counts.

DFS selects an uncovered point of minimum currently available degree, branches over every available placement containing it, forbids every intersecting placement, and restores exactly on return. In the uniform case, a saturated projection block forbids its remaining choices, a block with too few available choices fails, and exactly enough available choices makes each mandatory. These are exact necessities. At a leaf, 120 disjoint five-point placements cover G. **For both lists** discard a leaf when W is uniform and has any of the three shapes; retain the record if any other leaf exists. This stronger singular-list screen is justified by section 1 even when M is nonuniform. The per-record cap is 200,000 visited nodes, with **every capped record retained**. A record is discarded only if exhaustive search proves all its partners replaceable/impossible or nonexistent. All possible nonreplaceable triple endpoints are therefore retained.

| Record range | DFS nodes | Leaves | Retained | Capped |
|---|---:|---:|---:|---:|
| 0..1315 | 50419215 | 1219026 | 194 | 172 |
| 1315..2631 | 21495736 | 97546 | 25 | 23 |
| 2631..3946 | 25950126 | 54798 | 14 | 13 |
| 3946..5262 | 31057880 | 52 | 7 | 6 |
| 5262..6578 | 25961114 | 118 | 0 | 0 |

Exactly **240** records remain (48 nonunit, 192 unit), including 214 conservative caps. Unlike the prior nonunit screening, we did not retain an endpoint merely for exhibiting a uniform partner of a known replacement shape.

## 4. Single exhaustive two-sided search

For each unordered pair of retained endpoint records A,B, consider E=(t B)^-1 for t in F5^*. Independent left/right shifts of A and E absorb into M, preserving all ordered splittings; only one scalar automorphism may be applied globally. Hence after normalizing A, enumerate all four relative scalar choices for B. Reversal/inversion exchanges the endpoint records and inverts the relative scalar, so unordered pairs (including equality) suffice. Both-unit pairs with neither endpoint injective are impossible by the collision lemma in section 1 and omitted.

A middle candidate m is admissible iff A m E has 25 distinct products, equivalently (A^-1 A minus 1) and m(E E^-1 minus 1)m^-1 are disjoint, by rearrangement of any collision. Precompute every admissible 25-point placement and assert its cardinality. An exact product is exactly a disjoint cover by 24 placements.

DFS chooses a minimum-degree uncovered point and branches over every available placement covering it. The chosen placement forbids every intersecting placement. For projected pruning use the exact projected count equation: both units give m=J_H; only right unit gives a m=5J_H; only left unit gives m e=5J_H; neither unit gives a m e=25J_H. Each placement of projection h contributes a fixed nonnegative integer vector q_h to the relevant equation. Initialize the residual to its RHS, subtract q_h upon selection, and remove any remaining projection h' with q_h' exceeding a residual coordinate. At any state, the maximum number of further placements at h is bounded by the lesser of available placements at h and all residual-coordinate quotients floor(res_j/q_hj) with positive q_hj. Reject if the resulting summed coordinate maxima cannot reach the residual. These are necessary bounds; **the final pair search has no cutoff**. Every complete cover determines M exactly.

At a leaf form W=M E and W'=(A M)^-1 and test the three replacement/impossibility shapes for each if it is uniform. If neither passes, report a counterexample and abort. This is safe regardless of M's projection distribution. The unified search covers every unit/unit, unit/nonunit and nonunit/nonunit case without a separate uniform-middle hard-family analysis.

| Left record range | Endpoint pairs incl. relative scalars | DFS nodes | Covers | Uniform covers |
|---|---:|---:|---:|---:|
| 0..48 | 9216 | 178471 | 0 | 0 |
| 48..96 | 9216 | 163145 | 0 | 0 |
| 96..144 | 9216 | 173331 | 0 | 0 |
| 144..192 | 9216 | 162732 | 384 | 384 |
| 192..240 | 4704 | 174405 | 0 | 0 |
| Total | 41568 | 852084 | 384 | 384 |

Every cover has a common left transversal in W or W' (shape 1), with zero nonreplaceable covers. This contradicts the assumption, completing the replacement theorem. No hypothesis about the sizes or factorization of M beyond cardinality 24 was imposed. The original 78,736 nonuniform-frontier pair counts are different because that search retained more nonunit records, used ordered pairs, and separately dealt with uniform middle. The different counts here are not a discrepancy.

## 5. Reproduction

Compile standalone with GNU C++17 and assertions enabled. From the problem directory:
```sh
g++ -O3 -std=c++17 sims/unified-endpoint-replacement-agent1.cpp -o /tmp/rep
for p in 0 1 2 3 4; do
  /tmp/rep census $((413*p/5)) $((413*(p+1)/5)) > /tmp/ep-$p
done
cat /tmp/ep-0 /tmp/ep-1 /tmp/ep-2 /tmp/ep-3 /tmp/ep-4 > /tmp/ep
for p in 0 1 2 3 4; do
  /tmp/rep screen /tmp/ep $((6578*p/5)) $((6578*(p+1)/5)) 200000 > /tmp/ret-$p
done
cat /tmp/ret-0 /tmp/ret-1 /tmp/ret-2 /tmp/ret-3 /tmp/ret-4 > /tmp/ret
for p in 0 1 2 3 4; do
  /tmp/rep pair /tmp/ret $((240*p/5)) $((240*(p+1)/5))
done
```
All five census, five screen, and five pair shards were executed locally. Each output table above is from these exact runs. A cap only enlarges the final list; final pair failure is exhaustive. The checker uses no external inputs other than its own census/screen files and no heuristic cutoffs in the decisive step.

Together with the independent [positive replay](../sims/positive-coverage-agent1.py), [analytic rank-one](analytic-rank-one-replacement-agent1.md), [general support-two](analytic-support-two-general-agent1.md) and [quotient right-split obstruction](quotient-right-split-obstruction-agent1.md), this independently proves the entire mathematical order-600 k0=4 assertion. The original source and novelty gate remain separate.
