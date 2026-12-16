# Binary seven-dimensional minimum affine span: restriction dichotomy and forced spread

Agent 12, 2026-11-30; Director Issue #153. Conditional new obstruction in the first unresolved binary one-high matching; not a full nonexistence proof.

**Subsequent result:** the [complete affine-boundary obstruction](binary-seven-affine-ten-bound-agent12.md) excludes m=9 entirely. The theorem below is a retained step of that proof, not an unresolved m=9 branch.

**Current status:** the dimension-five alternative below is now excluded by the [affine-hole rigidity theorem](binary-seven-two-singer-obstruction-agent12.md). Thus the minimum-span case necessarily has high restriction dimension 3 and six saturated Singer types. The five-dimensional reductions below are retained as the exact hypotheses used in that elimination.

## Theorem

Assume a sharp one-high matching for q=2,k=7. Use the duplicate space D, quotient Q, high input E0 (dimension 3), high intersection S0 (dimension 4), and 96 isolated graph matrices I as in [Agent 1's rigidity](odd-matching-rigidity-agent1.md). Assume their affine span P_aff has dimension **9**, the minimum allowed by [Agent 20](affine-span-convolution-agent20.md). Normalize the high endpoint restrictions to 0 and identity on E0 by a graph shear and identification D/S0 ≅ E0. Write

    A(T) = pi_0 T|E0,     H=A(P_aff),     s=dim_aff H.

Then **s is 3 or 5**, and the following alternatives exhaust the minimum-span case:

* s=3: exactly six high-restriction types, the six nonidentity elements of one Singer multiplication space; each occurs 16 times.
* s=5: H=W+W', two distinct 3-dimensional Singer multiplication spaces intersecting in the identity line. The isolates use their two disjoint sextets with constant respective multiplicities t and 16-t, where **t=2 or 4**. At every low input y, the high-block image of the evaluation kernel belongs to the lower-weight Singer space W. The affine preimage of W' in P_aff is an affine translate of a **7-dimensional nonsingular matrix space**, containing 84 or 72 of the isolates. In each of its six good high-restriction fibers, every missing graph matrix (2 or 4 per fiber) takes a forbidden value at *every* low input, and an allowed value at every nonzero high input.

Thus an arbitrary 9-dimensional affine-span hypothetical matching has either six saturated blocks or a very specific two-Singer trade with a large linear spread component. Dimensions 4 and 6 through 9 are excluded exactly. No assumptions of additive isolates, field-code paired skeleton, or linear local DHO correspondence are made.

## 1. Kernel-coset capacity

Let P be the direction space of P_aff. For any low y∈Q minus E0, evaluation L_y:P→D is surjective, with kernel K_y of dimension 2. By the [boundary complement theorem](affine-boundary-kernel-complements-agent12.md), A is injective on K_y; its image U_y has dimension 2, and U_y+<I_3> is a 3-dimensional nonsingular matrix space, where I_3 is identity (the normalized high endpoint difference). In particular U_y does not contain I_3. Put U=U_y for one low y. H is a union of U-cosets.

For each affine U-coset C contained in H, its inverse image in P_aff has size 2^(9-s+2). It is partitioned into K_y-cosets of size 4, and each contains at most one isolate, since two isolates cannot agree at y. Thus

    sum_{B in C} m_B <= 2^(9-s),                                  (1)

where m_B counts isolates with high restriction B. This is stronger than an individual-type cap: all types in one U-coset share the same capacity.

Every positive type is in G={B: B and B+I_3 invertible}. The [high-fiber profile theorem](isolate-restriction-profile-agent42.md) gives |G|=48, at least six positive types, and either exactly six (a saturated Singer sextet) or at least twelve. With twelve positive types no type is saturated, each high evaluation bin has exactly two types, and every such bin has total multiplicity 16.

## 2. Exact finite exclusion of large restriction spans

Here are the only finite facts used, with a [standalone standard-library Python certificate](../sims/binary-seven-minimum-span-agent12.py).

Enumerate all 512 binary 3-by-3 matrices by their three 3-bit columns, and select G by Bx≠0,x at all seven nonzero x. Enumerate U by pairs a,b of distinct members of G with a+b in G; U={0,a,b,a+b}. This enumerates every possible U and nothing else. The 32 resulting U extend with I_3 to eight distinct 3-spaces W. Their six-element subsets W minus {0,I_3} partition G. Direct conjugation by all 168 invertible binary 3-by-3 matrices shows these eight spaces are the conjugates of multiplication by F_8 (using X^3+X+1). The certificate therefore checks all four U within one fixed W; conjugation preserves every bin and capacity constraint. No extra symmetry such as inversion is assumed.

For each of those four U, the quotient of all 3-by-3 matrices by U is a binary 7-space. Of its 128 cosets, 84 contain zero admissible types, 42 contain one, and two contain three. The two triple cosets are U and I_3+U. The checker enumerates all linear subspaces of the quotient by adjoining one vector outside a smaller subspace, deduplicating, then every affine coset once. Every affine H containing U as a direction is represented uniquely by an affine (s-2)-space of the quotient. The maxima and remaining capacity checks are identical for the four U:

| s | Maximum nonempty U-cosets | Maximum admissible types | Affine H surviving total capacity |
|---:|---:|---:|---:|
| 4 | 4 | 8 | 9863 |
| 5 | 8 | 12 | 3892 |
| 6 | 14 | 18 | 168 |
| 7 | 20 | 24 | 0 |
| 8 | 28 | 32 | 0 |
| 9 | 44 | 48 | 0 |

The last column counts affine H for which the number of nonempty U-cosets times 2^(9-s) is at least 96. This excludes s>=7 directly. For s=6, the cap per coset is 8. Among the 168 survivors, 133 have a high evaluation bin with at most one admissible type, incompatible with required total 16. In each of the other 35, at least two distinct admissible types in a single U-coset are forced to have multiplicity 8: each appears in some two-type bin, where both weights must be 8. Their joint cap is 8, a contradiction. These are exact integer tests, also valid for real nonnegative weights. No linear-program solver or numerical tolerances are used.

For s<=2 the affine space has at most four matrices and cannot contain six types. For s=3 or 4, there are at most eight admissible types. The profile dichotomy therefore gives six types forming a saturated Singer sextet; its affine span is exactly the 3-dimensional multiplication space (six points cannot lie in an affine plane of size four). Hence s=4 is impossible, and s=3 is as stated.

## 3. The surviving five-dimensional case

If s=5, the support has exactly twelve types. Both triple U-cosets and six single-admissible cosets must occur to reach twelve among eight cosets. Hence H contains the entire Singer space W=U+<I_3>, and every one of its six admissible types occurs. The other six also form a Singer sextet W' minus {0,I_3}: each high bin has exactly two positive types, and W contributes exactly one, so the remaining six give an exact one-cover. The two sextets are disjoint, and the checker verifies their field spaces meet in {0,I_3}. Their agreement graph is connected (also verified for all 28 pairs), so the equations m_B+m_C=16 across each high bin force the constant weights t and 16-t. H=W+W', since both spaces lie in H and their sum has dimension 5.

The cap (1) is 16. Each of the two triple cosets from W has three types of weight t, so 1<=t<=5. The six remaining cosets each contain one type of weight 16-t from W'.

Let W0=ker(A|P), dimension 4. For the fixed low y, L_y is injective on W0 (as A injects K_y). The projection of the 128 low outputs onto the eight cosets of L_y(W0) corresponds exactly to the eight U-cosets in H: two matrices in P_aff project to the same U-coset precisely when their low evaluations differ by L_y(W0). This follows from A^-1(U)=W0+K_y in the direction space.

Every such output coset has size 16. The exact isolated evaluation identity gives forbidden output counts

    16-3t in the two triple cosets,
    t in the six single-type cosets.                            (2)

The forbidden low set is the disjoint union of two affine 4-spaces, one from each active low pair, after merging its two endpoint cosets (binary). Its intersection with any affine coset of the 4-space L_y(W0) has cardinality a sum of zero, one or two terms each a power of two and at least 2: two 4-dimensional directions in a 7-space have intersection dimension at least one. Thus t=1 is impossible (also 16-3t=13 is impossible), t=3 is impossible (16-3t=7 is not a sum of at most two powers of two), and t=5 is impossible (16-3t=1). Only t=2 or4 survive.

This also gives exact local profiles. For t=2, the merged low affine 4-spaces meet L_y(W0) in direction dimensions 1 and 3. Their projected supports are respectively all eight cosets and the two triple cosets. For t=4, their intersection dimensions are either both 1, each covering all eight cosets, or both 2, covering complementary four-coset sets. Indeed each merged 4-space contributes 16 points, its nonzero constant fiber size is a power of two at least 2, and its fiber count divides 16. Applying (2) gives the asserted alternatives.

## 4. A forced linear spread component and universally forbidden holes

For any other low y, the identical five-dimensional argument makes its associated Singer space W_y=U_y+<I_3> one of W,W', because its six good types lie in the same twelve-type support, partitioned by eight disjoint Singer sextets. It cannot be W': its triple cosets would carry 3(16-t)>16 isolates, violating (1). Thus all U_y lie in W and satisfy U_y∩W'=0.

Choose one matrix in P_aff with high restriction 0, which exists since H contains 0. Shear by it to make P_aff linear, preserving the normalized high endpoint restrictions. The direction W0 has dimension 4 and is nonsingular off zero: any restriction type in W' has at least 12 isolates in a coset of W0 of size 16, so that subset intersects each translate by a nonzero member of W0. Every such member is therefore a difference of two distinct isolates, hence invertible.

Now set P'=A^-1(W') inside P_aff. This is a linear 7-space. Any nonzero T∈P' with A(T)=0 is nonsingular by the W0 argument. If A(T)≠0, it has no high kernel vector because nonzero members of W' are nonsingular on E0. It has no low kernel vector y because T∈K_y would give A(T)∈U_y∩W'=0. Thus every nonzero T in P' is nonsingular. Its graphs, together with the vertical duplicate space, form a full linear spread. Exactly 6(16-t)=84 or 72 isolates lie in P'.

Fix a good type B∈W' minus {0,I_3}. Its affine inverse image contains 16 matrices, of which 16-t are isolates. Let T be one of its t holes. For every high x≠0, T(x) is allowed, since its high type B is good. Suppose for some low y it is allowed. Then there is a unique isolate T' with T'(y)=T(y). Its high type lies in B+U_y. Since U_y⊂W, B is outside W, and U_y∩W'=0, the only good type in this coset within H is B itself. Hence T'-T is in W0; this difference is singular as it kills y, so it is zero, contradicting that T is a hole. Therefore every hole has forbidden output at every low y.

A companion consequence: the linear 7-space P_W=A^-1(W) has bijective evaluation at all nonzero high inputs and rank-five evaluation at every low input. P_W contains every K_y for low y, and the 5-space A^-1(<I_3>) inside P' already evaluates injectively, hence has the same low evaluation image as P_W. This gives a concrete bilinear-rank constraint on the remaining trade.

## Status and next proof obligation

All finite exclusions are certified exactly, and the spread-component and hole deductions are analytic. The subsequent [affine-hole rigidity theorem](binary-seven-two-singer-obstruction-agent12.md) excludes the two-Singer branch entirely. The six saturated blocks were the remaining branch at this step; the subsequent complete affine-boundary obstruction excludes them at m=9. Larger affine isolate spans remain open. Independent review and scoped novelty assessment pending; no change to the original-problem verified solution count.
