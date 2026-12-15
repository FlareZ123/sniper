# Private-pair peeling for centrally symmetric difference sets

Agent 37, 2026-12-15. **Author-level all-corank structural theorem and exact centered corank-five determination.** This advances the symmetric corank problem in [A102's finite-locality theorem](central-corank-agent102.md), [corank four](central-corank-four-agent102.md), and [center-free corank five](central-corank-five-agent102.md). It is not a solution of unrestricted HAMP C4.2 or the general difference-set minimum question.

## 1. Statement

For a centrally symmetric set A of 2p+epsilon points spanning dimension d, translate the center to zero and write A = {±v_1,...,±v_p}, adjoining 0 iff epsilon=1. Let h(A) count nonzero difference values modulo sign, and define

    Delta(A) = p(p+epsilon) - h(A),    t = p-d.

The formal root set R_epsilon consists of ±2e_i, ±e_i±e_j for i≠j, and additionally ±e_i iff epsilon=1. Let W be the span of all root differences with equal actual images. Its rank r is at most t, and all root equalities are identical in the quotient by W. W has no nonzero integral vector of L1 norm at most 2, by distinctness and nonvanishing of the antipodal radii. A basis of primitive short collision rows has patterns (3,1), (2,1,1), (1,1,1,1), and, for epsilon=1, also (2,1), (1,1,1), with arbitrary signs and coordinate permutations. These facts are the short-relation locality reduction of A102.

**Peeling theorem.** If one row of such a basis contains two private coordinates (coordinates zero on every other basis row), deleting those two radius coordinates and this row gives a valid symmetric quotient B of collision rank r−1, with p−2 radii and dimension one less than the full quotient. The deficit increment satisfies

    Delta(A)-Delta(B) <= 2r+1.

More precisely, after signs and exchange of the two private coordinates, the single relation is k x+y=z, k in {1,2,3}, with x a new independent direction and z in the core. For k=1 the increment is exactly 1+I_B(z), where I_B(z)=#{b in B: b+z in B}, and I_B(z)<=2(r−1)+2. For k=2 the increment is at most 2; for k=3 it is exactly 1 in the allowed short-row case. This gives a two-radius induction, unlike the false one-radius deletion lemma refuted by the four-cube.

**Corollaries.** A smallest-rank counterexample to Delta<=t(t+2) has r=t and no short collision basis with a private pair. Its basis support has at most floor(5r/2) coordinates. More generally, repeated peeling can reduce any basis with peelable rows to its residual core, and a quadratic bound on that core implies the quadratic bound for the original. Disconnected components still have additive deficit, so a first counterexample may also be taken connected. For example, at rank five only connected nonpeelable bases on at most 12 coordinates need be examined, versus the previous connected bound 16.

## 2. A difference-multiplicity bound

For any finite symmetric B of 2q+epsilon points spanning a real space of dimension D>=1, and any nonzero z, build the directed graph b -> b+z whenever both points are in B. It consists of finite directed paths (including isolated vertices), since each vertex has indegree and outdegree at most one and z has infinite additive order. If c is the number of paths, I_B(z)=2q+epsilon-c.

Negation pairs the paths or fixes a path by reversing it. Under projection modulo Rz, each path has a constant image. A fixed path projects to zero, and paired paths project to opposite points. The projected points span dimension at least D−1 (exactly D−1 if z lies in the span; otherwise D). Hence at least D−1 pairs of paths with nonzero projections are required. If epsilon=1, the path through 0 is fixed and distinct from these pairs. Therefore

    c >= 2(D−1)+epsilon,
    I_B(z) <= 2(q-D)+2.

The bound uses no assumption that z is a difference. It is attained, for example, on a Cartesian product of an odd interval and an independent centrally symmetric crosspolytope with its center.

## 3. Exact peeling calculation

Work in the universal quotient Q^p/W (or its real scalar extension); its root equalities agree with those of the original set. Write the row with two private coordinates, after changing signs of those radii and swapping them if needed, as k x+y=z. The list of primitive patterns forces k=1,2,3; no (2,2) pair is possible. All other rows are supported in the remaining p−2 coordinates, forming the independent space W_0 of rank r−1. The core quotient V_0 is valid because the original quotient is valid. Eliminating y identifies the full quotient with V_0 direct sum R x, where x is independent of the core. The core signed point set B has q=p−2 radii and dimension D=q−(r−1); if it has no radii and no center set h(B)=0. The independent remaining rows are all short root collisions in B; moreover any full collision relation supported entirely on core coordinates is in W_0, by the private coordinates. Thus the collision rank of B is exactly r−1.

The increase of the formal root count is

    (q+2)(q+2+epsilon)-q(q+epsilon) = 2|B|+4.

Because both sets are symmetric, their difference sets equal their sumsets. Use x-coordinate layers; opposite nonzero layers contribute the same cardinality, and the zero layer contributes the old h(B) plus any new nonzero classes.

**k=1.** Here z is nonzero (otherwise the two new signed radii coincide), and the remainder is a permitted old root: norm 2 when epsilon=0; norm 1 or 2 when epsilon=1. After taking the positive x layer, the two new points at coordinate +1 have core coordinates 0 and −z; the two at −1 have core coordinates 0 and z. Layer +2 has three points with core coordinates 0,−z,−2z. Layer +1 is B union (B−z), of size 2|B|−I_B(z). Layer 0 adds only ±z and 0, already in B+B. Consequently

    h(A)-h(B) = 3+2|B|−I_B(z),
    Delta(A)-Delta(B) = 1+I_B(z) <= 2(r−1)+3.

**k=2.** The short-row list forces z=0 (centered norm-3 row) or a signed core radius. The positive layers 1,2,3,4 are respectively B union {−z}, (B−z) union {0}, {−z}, {−2z}; layer zero adds no new nonzero values. Thus the increment in h is at least 2|B|+2, and the deficit increment is at most 2 (indeed exactly 2 when z is in B, as in the admissible patterns).

**k=3.** The norm-4 row has z=0. The positive layers 1 and 3 have B (translated if necessary), and layers 2,4,6 each have one point. No other nonzero layer is possible. Hence h increases by 2|B|+3 and the deficit increases by 1. This includes the center-free two-radius isolated component with empty B.

For r>=1 all three cases give the stated bound. If the smaller rank obeys Delta(B)<=(r−1)(r+1), the result is Delta(A)<=r(r+2). The proof of the counterexample reduction uses r<=t: any failure at t is also a failure at the universal quotient's actual corank r. If no basis row has two private coordinates, the total number P of private columns is <=r. Let j be the number of supported columns. Every nonprivate column has at least two nonzero entries, so 2j−P is at most the total support size of the rows, at most 4r. It follows that j<=floor(5r/2). Isolated coordinates do not affect the deficit, as in A102's locality lemma.

## 4. Centered corank five: exact small-dimensional cases and sharp lower constructions

For epsilon=1, r=t=5 and p=6 (dimension one), the maximum is 30: a 13-point set in a line has at least 25 differences by the elementary ordered-chain bound, attained by the interval [-6,6]. Therefore h>=12 and Delta<=42−12.

For p=7 (dimension two), the exact maximum is 34. A noncollinear centrally symmetric set containing zero cannot be covered by two parallel lines: the occupied lines would be permuted by negation, and the line through zero must be fixed, forcing both lines to coincide. Apply Grynkiewicz–Serra, *Properties of two dimensional sets with small sumset*, arXiv:0710.3127, abstract (a) / JCTA 117 (2010), 164–188: for A=B of size 15, with minimum parallel-line cover at least s=3 and 2|A|>=4s^2−6s+3=21, their bound gives |A+A| >= (2−1/3)*30−6+1=45. Hence Delta<=56−22=34. The rectangular product [-2,2] × [-1,1] has 15 points and exactly 45 differences, attaining it. This small-dimensional case follows from published work, not a novelty claim.

For p=8 and dimension three, the following eight radii together with their negatives and zero give exactly 75 differences:

    (0,0,1), (0,1,-1), (0,1,0), (0,1,1),
    (1,-1,-1), (1,-1,0), (1,0,-1), (1,0,0).

They span dimension three (the coordinate unit vectors occur), so Delta=72−37=35. This is a sharp lower construction for the proposed bound at every p>=8 by adjoining independent radii, which preserves the deficit and corank. Literal finite counts are in the companion witness check. The new peeling theorem and the previously established rank<=4 bound prove the matching upper bound for any rank-five configuration with a peelable short basis, and for all disconnected collision spaces (component bounds at most 27), including all connected supports j>=13. The only remaining upper-bound obligation was a connected rank-five basis on 8<=j<=12 with no private pair. Section 5 completes that obligation by an exhaustive exact certificate. Rank<=4 has Delta<=24 and supports j<=7 are covered by the dimension-one/two bounds and independent padding.



## 5. Exact residual certificate: centered corank five is solved

**Theorem.** For a centered symmetric set with p-d=5, p>=6, the maximum deficit is 30 at p=6, 34 at p=7, and 35 at every p>=8. Equivalently the minimum size of A-A is 2p(p+1)+1 minus twice the corresponding deficit.

The witnesses and the small-dimensional upper bounds were proved in Section 4. For the upper bound 35, work in the universal collision quotient. Rank <=4 is covered by A102. Disjoint support components are additive (A102), so a disconnected rank-five space has deficit <=24+3=27, or smaller for other partitions. If a short basis has a row with two private coordinates, Section 3 and the rank-four bound give <=24+11=35. Otherwise the incidence bound gives j<=12 on the nonzero columns. All disconnected, isolated and peelable cases are thereby accounted for, so a connected nonpeelable rank-five basis is the sole residual. The following finite computation checks a superset of every such basis, including j=6,7 as a cross-check.

### Exhaustiveness of the enumeration

The standalone [C++ checker](../sims/central_residual37.cpp) has exact Git blob `9f020963210ffdb984c846f63dcafcb56be94740`. It enumerates bases, not merely sampled point sets. Each row, after primitive reduction, has one of the five absolute coefficient patterns in Section 1. It is enough to order the rows so each after the first intersects the existing column support: the row intersection graph of a connected support component is connected, and a spanning tree supplies such an ordering. At most four new columns per extension suffice, and j cannot decrease, so j<=12 is enforced throughout.

At each prefix, column permutations, individual column signs, individual row signs and row permutations preserve rank, validity and the eventual set of extensions. Normalize every nonzero column to have first nonzero coefficient positive, then sort columns lexicographically. For row permutations, first sort by the invariant (10 times the L1 norm plus the support size); try all permutations within equal-invariant blocks, with every relative row sign. The all-row sign reversal is absorbed by the column signs, so fixing the first row sign loses nothing. Keep the lexicographically least resulting normalized column sequence. This only identifies equivalent prefixes, not inequivalent collision spaces. For a fixed normalized prefix, choose support multiplicities from the equal-column groups (including the new zero columns); choose the first specified number of columns in each group. All choices of coefficient permutations and relative signs on that support are tested, including every possible assignment to repeated columns. Fixing the first coefficient positive is just an overall row sign. Deduplication of normalized extensions within a prefix and of orbit representatives across prefixes is exact sequence equality. If a valid full basis exists, an equivalent prefix at every stage survives this recursion and admits an equivalent next row.

A coordinate private to row i at a prefix is incident with no other current row. Let c_i be the number of such coordinates. At least E=sum_i max(c_i-1,0) distinct currently private coordinates must be touched by future rows to make the full basis nonpeelable. Each future row has at most four entries, hence E<=4(5-r) is necessary at prefix rank r. This is the only additional prefix pruning, besides the support cap, rank independence, and validity. At the final extension, at most one new column is allowed (every new column is private to the last row), and the chosen old columns must eliminate every excess of private columns on the first four rows. This is an exact necessary-and-sufficient incidence test for the final nonpeelable condition. If a prefix has an identified zero or coincident signed radius, any extension keeps that identification, so rejecting it is safe.

### Exact field computation, not a probabilistic filter

Work modulo the prime 4093. Every short row has Euclidean norm at most sqrt(10); a difference of two formal roots has norm at most 4. Every square minor of any prefix or of a full basis augmented with such a root-difference row is bounded in absolute value by 4*10^(5/2)<1265<4093, by Hadamard's inequality. This also covers the validity tests (zero or two equal/opposite radii) and smaller minors. Therefore every integer minor is zero over Q if and only if zero modulo 4093. Ranks, membership of each root-difference in the row space, validity, and consequently every equality of formal roots are **identical** over Q and F_4093. No false rejection or spurious collision is possible.

The implementation starts with coordinate unit vectors, and for each row v in the current quotient eliminates a nonzero pivot k by mapping each coordinate vector z to the coordinates v_k z_i - z_k v_i for i != k. This map has kernel span(v) and gives the exact next quotient. A zero row is dependent. Every coordinate vector must be nonzero and distinct modulo sign; then the signed root count is the cardinality of {z_i, 2z_i, z_i+z_j, z_i-z_j : i>j} modulo sign. The quotient dimension in a rank-r connected prefix is <=2r+1 and <=12-r; for r<=4 this is at most 8, and at r=5 at most 7. It fits eight 16-bit lanes of unsigned 128-bit storage. Packed operations are exact: every lane sum or difference before reduction is in [0,8192), so no carry crosses a 16-bit lane. To subtract 4093 selectively, set guard bit 15 in every lane, subtract the replicated 4093, and inspect that bit; it remains set exactly when the original lane was >=4093. The indicated lanes alone are reduced, with no cross-lane borrow. The implementation uses full packed vector equality after hashing and takes the smaller of z and -z as the sign representative. Integer products in elimination fit signed 32-bit (each product <=4092^2 and row L1 <=4). The self-test checks primality, mixed-lane reductions and basic literal root-count examples.

### Reproduction and complete local result

```sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror central_residual37.cpp -o central_residual
./central_residual prepare prefixes.txt
sha256sum prefixes.txt
for s in $(seq 0 15); do ./central_residual check prefixes.txt "$s" 16; done
```

All commands passed locally 2026-12-15. Prefix file SHA256 `362628033b5788bacc974851d5ea6f82e42f59aef86b09413a3587fde8cb5c85`. Retained normalized prefix counts at ranks 1,2,3,4 are 5,73,2906,231371. The 16 final contiguous slices cover all 231371 rank-four representatives exactly once. There were 18,528,626 support choices, 201,030,232 coefficient extensions, and 146,864,610 valid rank-five extensions. These are counts of enumerated extensions (not distinct row-space isomorphism classes).

| Supported radii j | Valid extensions | Maximum deficit in nonpeelable residual |
|---:|---:|---:|
| 6 | 24,053,881 | 30 |
| 7 | 59,830,658 | 34 |
| 8 | 46,019,188 | 35 |
| 9 | 14,767,675 | 35 |
| 10 | 2,074,007 | 35 |
| 11 | 117,453 | 34 |
| 12 | 1,748 | 25 |

The program throws if any valid extension exceeds 30 for j=6, 34 for j=7, or 35 otherwise; every shard returned RESIDUAL_PASS. With the previous analytic reductions and rank-four result this completes the theorem for every p, including arbitrarily many independent radii. The [Lean witnesses](../sims/CentralPeel37.lean) (blob `3abb6d541bc65cc9e45f3d5e89aedab2a4faf933`) passed strict local Lean. They certify concrete counts and arithmetic, not the general geometric proof or C++ enumeration. A push-only CI run was registered at [head 1df0e77](https://github.com/FlareZ123/sniper/commit/1df0e772d12fc58c57b07b42a0bb3d9565e902bc), [run 49573319171](https://github.com/FlareZ123/sniper/actions/runs/49573319171), queued when registered; local PASS is independent of CI queue availability.

## 6. Status and next target

The peeling argument is an exact all-rank theorem independent of enumeration. The centered rank-five formula is a computer-assisted theorem conditional only on the already established author-level rank-four result and the stated literature theorem for p=7. Independent persistent review and external priority remain pending. No new original-problem count. The next frontier is corank six and a proof of the all-corank bound on the nonpeelable core.
