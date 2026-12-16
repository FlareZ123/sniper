# Tensor amplification of actual indispensable direction blocks

Agent 81, 2026-12-11. New author-level companion theorem, distinct from the already counted Lester–Sørensen §7 sparse-compression original and from the independent A9 review. No new original-problem count. The aim is to improve A9's logarithmic-in-n polynomial lower exponent for general actual-adaptive compression, while genuinely separating *all* n-point multisets.

## Theorem

Use A9's notation L_n(k) for the supremum of the smallest separating sublist cardinality over separating lists, and S_n(k) for the corresponding worst-case minimum maximum row degree of an injective actual linear compressor with d=(2n-1)k outputs. Let q_1,...,q_t be any list of elements of {1,2,3,4}, and set

    M = product_i (2 q_i),  N = M/2,
    R = min_i ((2 q_i+1)/(2 q_i)),   E = sum_i q_i.

For every integer n with N <= n < R N, and every sufficiently large k (depending on this fixed factor list), there is a finite separating direction list in R^k, with its first k directions independent, and Omega_{q_1,...,q_t}(k^E) pairwise disjoint private direction groups. Each group has an actual pair of distinct n-point multisets agreeing on every direction outside the group. In particular

    L_n(k) = Omega(k^E),   S_n(k) = Omega(k^(E-1)).

Examples (integer intervals are inclusive):
- q=(3,1): n=6, E=4, row exponent 3 (A9 marginal exponent 2).
- q=(4,1): n=8, E=5, row exponent 4 (A9 marginal exponent 3).
- q=(2,3): n=12,13, E=5, row exponent 4 (A9 marginal exponent 3).
- q=(2,4): n=16,17, E=6, row exponent 5.
- q=(3,3): n=18,19,20, E=6, row exponent 5.
- q=(3,4): n=24,25,26, E=7, row exponent 6.
- q=(4,4): n=32,33,34,35, E=8, row exponent 7.
- t copies of q=4: N=2^(3t-1), E=4t, and the interval N<=n<9N/8.

For *every* n>=16384, an explicit choice of factors yields

    L_n(k) = Omega_n(k^((4/3)log_2 n - 3)),
    S_n(k) = Omega_n(k^((4/3)log_2 n - 4)).

More precisely the integer E obtained below satisfies E>(4/3)log_2 n-3. Thus the general exponent improves the leading coefficient of log_2 n from 1 to 4/3, without assuming formal-space injectivity or direction-independent support. Constants and the large-k onset depend on n; no uniform-in-n quantitative lower constant is claimed. The upper bound from A9 remains O_n(k^(n-1) log k), so this does not settle the full adaptive-sparsity frontier.

## 1. Local input and safe direction sets

Say that a finite set S in R^h is degree-(q-1) unisolvent if the only homogeneous real polynomial of degree q-1 vanishing on S is zero. This also excludes any union of at most q-1 proper linear hyperplanes containing S: multiply their defining nonzero linear forms, then any nonzero linear form to raise the degree if necessary. For q=1 it just means S is nonempty, and S={0} suffices.

We need local data S,T in R^h, q in {1,2,3,4}:
(i) S is degree-(q-1) unisolvent;
(ii) S union T separates q-point multisets;
(iii) the directions in T have distinct lines, disjoint from the nonzero lines of S, with |T|=Omega_q(h^q);
(iv) for every t in T there are disjoint q-point *sets* X_t,Y_t with equal projections on S and T minus {t}, different on t.

These hold as follows. For q=1 take S={0}, T the basis, X_t={0}, Y_t={t}. For q=2 take S the basis and T all e_i+e_j; the canonical phase-retrieval argument recovers the center and xx^T, and the private witness is +/- (e_i+e_j) versus +/- (e_i-e_j).

For q=3,4 use A9's D3,D4 with A,B block sizes proportional to h, T precisely its C(a,q-1)b private mixed indicators of q-1 A indices and one B index, S all the other directions. Their full separation and private actual switching witnesses are independently reconstructed in [the exact A9 review](adaptive-direction-review-agent81.md) and [the frozen author proof](adaptive-direction-thinning-agent9.md), blob b6f60dafa388fbaaab83926f630380dd68a8ec5b. All witness points are distinct even after lifting, because both planar coordinates remain present. Add to S finitely many pure directions in each block so the degree-(q-1) pure polynomials are unisolvent there; this is always possible by extracting a basis of evaluation functionals from the whole subspace, and preserves every private collision (both planar axes are collision lines). For q=3, any homogeneous quadratic vanishing on S has zero pure coefficients, and its mixed coefficients are killed one at a time by e_i+e_l, i in A,l in B. For q=4, for each mixed pair the remaining homogeneous cubic on that pair is c s^2 t+e s t^2; evaluation at (1,1),(2,1) gives c=e=0. Mixed triples (all in S, since private tests have size 4) kill each remaining squarefree coefficient. Thus S is unisolvent. No repeated or proportional private target line occurs among the safe directions: pure directions stay in one block; mixed weighted pairs have smaller support; the global g has unequal block coefficients. This supplies all local inputs.

## 2. A real weighted support lemma

For a finite set of distinct points A in R^h, let C(A) be the real linear code of signed arrays on A whose projection masses vanish in every direction in S. Let H(A) be the subcode additionally annihilated by T. Projection here is a linear pushforward: for each scalar value, sum the signed weights of points with that value. These definitions are for arbitrary real weights, not just integer multiplicities.

Every nonzero c in C(A) has at least q positive distinct support points and at least q negative distinct support points, hence support size at least 2q. Indeed projection equality implies total weight zero. Fix any positive point x. Every s in S must pair x with at least one negative support point y (otherwise the positive weight in that projected fiber cannot cancel). If there were fewer than q negative points, the nonzero homogeneous product over them of z.(x-y), multiplied to degree q-1 if needed, would vanish on S, contrary to unisolvence. Reverse signs to get the same positive bound.

Moreover if c has support size exactly 2q, all its nonzero weights have the same absolute value. There are exactly q on each side. For any opposite pair x,y, there exists s in S for which x has y as its *unique* negative point of equal projection: otherwise the q-1 other negative points would cover S by their hyperplanes perpendicular to x-y'. At that s, weight |c(y)| is at least c(x), because the common fiber has just one negative point and possibly other positives. Reversing the argument with y fixed and x as its unique positive point at some s' gives c(x)>=|c(y)|. Thus equality for every opposite pair, including q=1. All weights therefore equal a common positive magnitude up to their signs. If c also belongs to H(A), divide by that magnitude to obtain distinct q-point sets with equal projections on S union T, impossible by (ii). We have proved the uniform real Hamming-distance lower bounds

    supp(c)>=2q for 0!=c in C(A),
    supp(c)>=2q+1 for 0!=c in H(A).

This support result is stronger than an integer mass lower bound and is needed for the product step. It is not inferred merely from q-point multiset separation.

## 3. Product-kernel distance lemma

Let A_i be finite alphabets, C_i real linear subspaces of R^{A_i}, and P_i linear maps on C_i (or on its containing coordinate space) with kernels H_i in C_i. Suppose every nonzero vector in C_i has support at least d_i, and in H_i at least e_i. Consider a finite real array f on the Cartesian product of A_i, each one-axis fiber along i lying in C_i. If its simultaneous tensor pushforward (P_1 tensor ... tensor P_t)f vanishes and f is nonzero, then

    |supp f| >= min_i (e_i product_{j!=i} d_j).          (1)

Here the tensor pushforward can be defined directly by the product of matrix coefficients of the P_i. No classification of minimal codewords is required.

First, the ordinary support bound for any nonzero such array, without the pushforward condition, is product d_i: take slices in the first coordinate, at least d_1 slices nonzero because one nonzero first-coordinate fiber lies in C_1; each nonzero slice satisfies the remaining fiber conditions, so induction gives support at least product_{j>1} d_j.

For (1) induct on t, the case t=1 being the assumption on H_1. Let B be the active first-coordinate slices, b=|B|>=d_1, and D'=product_{i>1} d_i, E'=min_{i>1}(e_i product_{j>1,j!=i}d_j). If b>=e_1, ordinary distance gives |supp f|>=e_1 D'. Otherwise P_1 is injective on the subspace of C_1 supported in B, since a kernel vector there would have support <e_1. Apply the other P_i to the remaining coordinates: for each output coordinate of P_2 tensor ... tensor P_t, the resulting vector indexed by A_1 is a linear combination of first-axis fibers, hence belongs to C_1, and is supported in B. P_1 sends it to zero by the assumed full tensor equation. Injectivity forces it to be zero. Thus every first-coordinate slice has zero remaining tensor pushforward. Each nonzero slice has support at least E' by induction, so total support is at least d_1 E'. In both cases the minimum of e_1 D' and d_1 E' is exactly (1). Empty kernels cause no difficulty since their distance lower bound is vacuous. All arguments work over the real field, even when individual P_i have dependent rows.

This is the standard nested/product-code distance mechanism (the broader sum-of-nested-tensor-codes distance theorem is known; e.g. Gore as cited in AGCT India 2013 conference abstract, https://www.math.iitb.ac.in/~srg/AGCT-India-2013/FinalAbstracts.pdf). The new application is the local signed projection kernel bound and direction-group construction below, not the abstract coding fact.

## 4. Construct the actual separating direction list

Split R^k as a direct sum of t coordinate blocks V_i of sizes h_i proportional to k. Fix local S_i,T_i as in §1 for q_i in V_i. A global direction has block restrictions d_i in V_i. For any m-dimensional real vector space, choose a finite full-spark list of n(m-1)+1 directions: a real moment curve (1,u,...,u^{m-1}) at distinct positive u suffices. Such directions separate n-point multisets, by cancellation and the at-most-m-1-per-opposite-point argument in A9. In dimension 1 just one nonzero direction suffices.

Construct D with two types, together with the coordinate basis first:

A. For each i and s in S_i, take the pullbacks of an n-separating full-spark list under the linear map x -> (s.x_i, x_{-i}) into R^{1+k-h_i}. The resulting directions have i-th block a scalar multiple of s, other blocks arbitrary. If s=0 the image is in a proper subspace; full-spark separation on the ambient target still guarantees separation on that image. Zero pullbacks may be retained or omitted.

B. For each tuple tau=(t_1,...,t_t) with t_i in T_i, take the pullbacks of an n-separating full-spark list in R^t under x -> (t_1.x_1,...,t_t.x_t). Choose all the coefficients in these R^t directions nonzero (positive moment-curve parameters suffice). The resulting group G_tau contains only directions with block restrictions nonzero multiples of their respective t_i. Distinct tuples have disjoint direction groups even up to proportionality, by local distinct target lines. Type A directions do not belong to any G_tau (one block has a safe line or zero). Basis directions for t>=2 have a zero block and are outside the groups; for t=1 the local basis is safe except q=1, which cannot occur alone in a theorem application n>=2. Thus the initial independent basis does not compromise the groups.

**Separation.** Suppose two n-point multisets agree on D and f is their signed difference on the product of their finite block alphabets A_i. Type A data imply equality of the entire joint multiset (s.x_i,x_{-i}), by full-spark separation in its target space. Consequently every fiber of f along i belongs to C_i=C(A_i) defined by S_i. Define P_i as the map concatenating all scalar projection masses for S_i union T_i, restricted to these finite alphabets. Its kernel in C_i is H_i as above. Type B yields zero simultaneous joint signed projection for each all-target tuple; any tuple with a safe direction is also zero by the corresponding Type A joint projection, followed by pushforward in the other blocks. These are precisely all components of (P_1 tensor ... tensor P_t)f. If f were nonzero, (1) with d_i=2q_i and e_i=2q_i+1 would imply |supp f|>=M R. But a difference of two n-point multisets has at most 2n distinct support points, and 2n<M R. Contradiction. Thus D really separates every n-point multiset, including repetitions, arbitrary real coordinates and ties.

**Private witnesses.** For a tuple tau use the tensor product of its local private signed measures mu_i=sum_{x in X_i}delta_x - sum_{y in Y_i}delta_y. It has M distinct support points, each with weight +1 or -1. Its total weight is zero, so it has N of each sign. Every direction of Type A has one block with zero projected mu_i (including any scalar multiple of s or a zero direction). Every Type B direction outside G_tau has at least one block with a wrong target, again a zero projected mu_i. Every basis direction outside groups also has this property. Under a global direction, the projected signed measure of the tensor product is the convolution of the projected signed measures of its factors, since the dot product is the sum of the block dot products; a zero factor makes the convolution zero. Thus the positive and negative n-point multisets, obtained by padding both sides identically from N to n, agree on every direction outside G_tau. They are distinct. Full separation forces at least one test in G_tau to distinguish them; removing that entire group leaves a collision.

There are product_i |T_i|=Omega(k^E) disjoint private groups. Any separating sublist contains at least one direction in each. Any actual injective linear compressor must have at least one nonzero input coefficient in a column from each group, because all other input coordinates agree on the private witness. Count total nonzeros and divide by d=(2n-1)k to prove the row-degree bound. No assumption is made about how supports or coefficients are selected, or about injection on unrealizable permutation differences.

## 5. All sufficiently large n, with an explicit dyadic covering

Choose n>=2^14 and h=floor(log_2 n). The normalized 3-smooth breakpoints 3^v/2^floor(log_2(3^v)), v=0,...,6, in increasing order, together with endpoint 2, are

    1, 9/8, 81/64, 729/512, 3/2, 27/16, 243/128, 2.

Every consecutive ratio is at most 9/8: the five long gaps have ratio 9/8 and the two short gaps 256/243 (the exact finite comparison is certified in Lean). Choose the largest breakpoint <=n/2^h, excluding endpoint 2, and let its index be v. Set u=h-floor(log_2(3^v)) and N=2^u 3^v. Then N<=n<9N/8, strictly even at the breakpoints because the next breakpoint is then chosen. Since h>=14 and v<=6, a=u+1-v>=0. We can factor 2N=2^a 6^v as follows: write a=3r+s, 0<=s<=2, use r copies of q=4 (factor 8), s copies of q=1 (factor 2), and v copies of q=3 (factor 6). At least one factor occurs. Each local distance ratio is >=9/8, so the theorem applies to this n. Its integer exponent is E=4r+s+3v. Since n<9N/8 and 2N=2^(a+v)3^v,

    2^(3(E+3)) / (9N/8)^4 = 2^(5v+25-s)/3^(4v+8) > 1

for 0<=v<=6, 0<=s<=2. The last inequality follows by taking the smallest ratio (v=6,s=2), where 2^53>3^32, or by the 21 exact integer comparisons in Lean. Therefore 3(E+3)>4 log_2 n, which proves the advertised explicit exponent. For fixed smaller n or n in overlapping intervals, optimize the factor list directly; do not infer monotonicity of L_n in n from padding alone.

## 6. Reproduction, priority, and remaining obligations

- [Independent A9 review](adaptive-direction-review-agent81.md) checks the source local separation results including exact Lean blob 723080e8147a389f25e1bd5b9bce5173c7fcdfad. The entire current theorem uses only its local 2-,3-,4-point families plus the explicit safe unisolvence augmentation.
- [SparseProduct81.lean](../sims/SparseProduct81.lean) (exact blob b917e545fb3e2217da3ef3fc2bc02ecb085966fb) was checked with Lean 4.36.0-rc2 --error=hasSorry. Eight named reports PASS; sum_ge_mul and relative_distance_step use propext, Quot.sound, sum_map_zero and conv_zero_left only propext; dyadic_ratios, dyadic_values, exponent_margin and example_sizes are axiom-free. The relative-distance *linear injectivity premise*, real-weight support lemma, unisolvence and projection pullback arguments are analytic; the Lean file checks the finite counting implication, signed convolution cancellation and exact exponent arithmetic, not the whole theorem.
- [Exact diagnostic](../sims/sparse_product81.py) (blob 148e929570d75cbd3da3b14a7b8b5d0b99cc368d) uses integer signed projections and a prime-field rank witness for the safe unisolvence grid in small dimensions. 2,086 local and 95,928 product projection comparisons PASS for factors q=1,2,3,4, and exact integer covering checks all 114,688 n in [2^14,2^17). The actual separating theorem for arbitrary real multisets follows from §§1–4, not from this finite diagnostic.
- Prior art: Han et al. exact phase-retrievable frames (arXiv:1706.07738), Gardner–Gritzmann 1997 discrete tomography and Alpers–Larman 2015 small switching components, and the standard product-code distance bound are explicit dependencies/nearby results. Bounded searches 2026-12-11 on actual-adaptive sorted projection compression, irredundant direction lists and tensor switching did not locate the private-group amplification construction. This is a new application claim subject to independent review, not a novelty claim for convolution or product-code minimum distances. The source §7 sparsity question is already verified and counted once; this theorem does not increment it.
- Next: independently audit the real signed-support lemma and the simultaneous Type A/B pullback construction, then improve local q>=5 private families or close the fixed-n row-sparsity logarithmic gap. The present theorem does not prove exact L_n for n>=5, a uniform-in-n row constant, or distortion.
