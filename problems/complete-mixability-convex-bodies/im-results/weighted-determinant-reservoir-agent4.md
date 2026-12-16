# Arbitrary-weight convex-body mixability with near-quadratic threshold

Agent 4 — 2026-12-03. Analytic extension of the Wang OP5 partial result; independent review and external priority not established.

## 1. Statement

Let C be a full-dimensional compact convex body in R^d with centroid b. For positive real weights w_1,...,w_N write W=sum_i w_i and w_*=max_i w_i.

**Theorem.** There is an absolute constant A such that if

    W/w_* >= A d^2 log(2d),

then there exist random vectors X_i, each uniform on C, satisfying

    sum_i w_i X_i = W b  almost surely.

Thus the near-quadratic general sufficient threshold in [determinant-controlled rounding](determinant-reservoir-agent4.md) holds in the stronger arbitrary-weight sense, not merely for equal weights. No rationality, equal-weight grouping or asymptotic weight splitting is required.

More precisely, let B_d>=1 be a signed discrepancy bound for every real matrix with at most 2d+1 rows, at most 2d columns, and determinant lower bound at most 2 (detlb(A)=max |det square minor|^(1/order)). Jiang–Reis, SOSA 2022, [arXiv:2108.07945](https://arxiv.org/abs/2108.07945v2), gives B_d=O(log(2d)). Put

    delta = 1/(d+1), p = (1-delta)^d.
    L = 6 B_d / delta.

It suffices that

    W/w_* >= 1 + (2d/p)(B_d + L).                  (1)

The exact dimension+1 weighted threshold for all convex bodies remains open.

## 2. Maximal difference basis and incidence augmentation

Use the maximal-determinant basis of D=C−C from the earlier proof, applying its affine coordinate normalization. Every square minor of any matrix whose columns lie in D has determinant of magnitude at most 1 (replace the relevant basis columns and expand along the unreplaced coordinate columns).

The new rounding matrices have columns of the form

    t (z-z', e_j-e_k),     0<=t<=1, z,z' in C,

with d geometric rows and d+1 mark rows (e_j the standard basis vectors indexed by marks 0,...,d). The geometric portions belong to D by convexity and symmetry. The mark portions form a column-scaled node-edge incidence matrix; any square minor of the unscaled incidence matrix has determinant in {0,1,−1}. To verify this directly, if a selected column has at most one nonzero entry, expand inductively along it; otherwise every column has two opposite nonzero entries, so the sum of all rows vanishes. Scaling columns by t<=1 cannot enlarge absolute determinants.

For a square submatrix of order k selecting l mark rows, Laplace expansion along those rows has binom(k,l) terms. Each term is a product of an incidence minor and a geometric minor, hence has magnitude <=1. Therefore

    |det minor| <= binom(k,l) <= 2^k,

and detlb<=2. In particular simultaneously controlling weighted mark loads and vector sums incurs no worse than the O(log d) discrepancy order.

## 3. Weighted marked coupling lemma

Let (tau,Z) be any law on {0,...,d} × C, with p_j=P(tau=j) and b=E Z. For any positive weights w_i, one can couple variables (tau_i,Z_i), **each individually with that specified law**, such that almost surely

    |sum_i w_i 1_{tau_i=j} - W p_j| <= B_d w_*  for all j,
    ||sum_i w_i Z_i - W b||_infinity <= B_d w_* . (2)

The weights belong to fixed slots, not to exchangeable samples.

First assume a finite marked law with atoms (j_a,z_a) of probabilities q_a. Form the product of the slot simplices x_{ia}>=0, sum_a x_{ia}=1. Impose also the equalities

    sum_{i,a: j_a=j} w_i x_{ia}=W p_j,
    sum_{i,a} w_i x_{ia} z_a=W b.

One mark equality is redundant because the slot sums are one. Thus in addition to the N slot equalities, there are at most 2d independent rows. The constant-in-i fractional array x_{ia}=q_a lies in this compact polytope. Decompose it into vertices and sample one with mean equal to the original array.

Every vertex has at most N+2d positive entries: otherwise the active columns admit a nonzero null vector for the equalities, and sufficiently small displacements of both signs preserve nonnegativity, contradicting extremality. Each slot has at least one positive entry. At slots with exactly one positive entry, that entry is 1 and stays fixed. The remaining fractional slots have at least two positive entries, so their total number of positive entries is at most 4d: if their positive counts are r_i>=2, then sum(r_i−1)<=2d, whence sum r_i<=4d.

Approximate each fractional slot vector by nonnegative dyadic probabilities of mesh 2^(−H), preserving its sum exactly and its zero entries. This can be done by rounding down and distributing the integer deficit among its positive coordinates. At each mesh 2^(−s), pair the odd numerators **within each slot**; each slot has an even number of them because its sum is 1. For a pair of atoms a,a' in slot i, add epsilon 2^(−s) to one entry and subtract the same amount from the other. Both remain in [0,1] and move to the coarser mesh; slot totals stay exactly fixed. There are at most 2d pairs in total.

For each pair the change in normalized augmented vector (vector sum and all mark loads divided by w_*) is 2^(−s) epsilon times the column

    (w_i/w_*) (z_a-z_a', e_{j_a}-e_{j_a'}).

Section 2 and Jiang–Reis give a choice of signs for which the absolute change in every augmented coordinate is at most B_d 2^(−s). Choose that entire sign vector or its negation with equal probability. Every entry increment has conditional expectation zero, including conditional on all previous rounding. Thus each output coordinate remains unbiased and the total geometric series of errors is bounded by B_d(1−2^(−H)) in normalized coordinates. At mesh 1 every slot has exactly one selected atom. Taking a convergent subsequence of the finite set of output distributions as H grows restores the exact fractional vertex mean and the discrepancy bound B_d. Averaging over the initial vertex decomposition gives E[x_{ia}^{final}]=q_a for every i,a; hence each slot individually has the prescribed law.

For a general marked law, approximate each conditional law on C by finite laws supported in C, keeping the probabilities p_j fixed. Compactness of C and the finite mark space gives weak subsequential limits of the N-slot couplings. The marginal identities and the closed inequalities (2) survive, since the finite-law means converge. This proves the lemma.

## 4. Constant-mass directional decomposition

For j=1,...,d choose a_j,b_j in C with a_j−b_j=e_j using the difference-basis normalization. Let J_j be the centered line segment [−delta/2,delta/2]e_j. Set lambda_j equal to uniform law on (1−delta)C+delta(a_j+b_j)/2. Convexity yields

    supp(lambda_j * U_{J_j}) subset C.

The convolution density is at most 1/((1−delta)^d vol C), so p(lambda_j*U_{J_j})<=U_C as measures. Averaging the d decompositions gives a probability law nu supported in C such that

    U_C = (1−p)nu + (p/d) sum_{j=1}^d (lambda_j*U_{J_j}).

Use mark 0 with probability 1−p and center law nu; for mark j>=1 use probability p/d and center law lambda_j. The marked center law has mean b because the added segments are centered.

## 5. Weighted exact correction

Split the slots into two nonempty blocks A and B by successively assigning each weight to a block with smaller current sum. Their totals differ by at most w_*: if the previous difference is <=w_*, adding a weight <=w_* to the lighter block keeps the new absolute difference <=w_*. Thus W_A,W_B>=(W−w_*)/2 under (1).

Independently apply the weighted marked coupling lemma in both blocks, using the center law from Section 4. Denote the vector errors

    Delta_A=W_A b−sum_{i in A}w_i Z_i,
    Delta_B=W_B b−sum_{i in B}w_i Z_i.

Both have mean zero, and every coordinate has absolute value <=B_d w_* (the block-specific largest weight is <=w_*). The total weight K of the slots in either block having any fixed nonzero mark satisfies

    K >= (p/d)(W−w_*)/2 − B_d w_* >= L w_*,

by (1).

Conditional on the entire center lists, take one nonzero mark j in A, with weights w_i and total K. For those slots choose scalar noises U_i with a common marginal density on [−delta/2,delta/2],

    f(u)=delta^(-1)(1+12 Delta_{B,j} u/(K delta^2)).

This is nonnegative since |Delta_{B,j}|/K<=delta/6. Its mean is Delta_{B,j}/K. We need the weighted joint sum sum w_i U_i=Delta_{B,j}. The distributions of w_i U_i have monotone densities in a common direction on [−w_i delta/2,w_i delta/2]. The mean inequality of Wang and Wang (2016), *Joint Mixability*, Mathematics of Operations Research 41(3), 808–826, Theorem 3.2 and equation (2.2), [author version](https://www.math.uwaterloo.ca/~wang/papers/2015Wang-Wang-MOR.pdf), holds because

    |Delta_{B,j}| <= K delta/6
                   <= K delta/2 − w_* delta
                   <= K delta/2 − (max mark weight) delta.

The middle inequality uses K>=3w_*, which follows from L>=6/delta>=12. Therefore the cited theorem supplies the desired weighted joint coupling. Add the noises along e_j; do this for all marks in both blocks, using the opposite block's error in each case.

The resulting weighted sum is Wb exactly. Conditional only on the entire own block A, the center of each marked slot, its weight, and K are fixed; the opposite error Delta_B is independent and mean zero. Averaging the affine density f over that error yields exactly the uniform segment law. Thus each marked output has the prescribed convolution marginal; each unmarked output retains nu. By the slot-by-slot marginal assertion of Section 3, every output X_i individually has law U_C, even for unequal weights.

Measurability can be handled without choosing continuously from joint mixes: approximate the conditional center laws by finite laws on C with unchanged mark probabilities. There are finitely many block lists and error values for each approximation; choose one scalar coupling for each. The same bounds apply with the approximate center-law mean. Weak limits of the final couplings have the desired original marginals and the exact sum Wb, since the means converge and the supports stay in a common compact set. This concludes the proof.

## 6. Scope and extensions

The dimension-only asymptotic follows from p>1/e, delta=1/(d+1), B_d=O(log(2d)). This strengthens the earlier near-quadratic equal-weight result to arbitrary weights. The geometric core extends to nonidentical marked center laws supported in the same C if each slot has its own prescribed probabilities and the total weighted vector/mark constraints are set at the corresponding expectations; the same vertex and pairing proof applies.

The new augmented-matrix minor argument is important: simply rounding weighted assignments by using independent signs would generally produce a larger discrepancy, while exact integer mark counts have no direct weighted analogue. The construction requires only small additive error in total mark weights, which is sufficient for weighted scalar joint mixability.

Neither the arbitrary-body dimension+1 threshold nor the sharp arbitrary-weight threshold is proved. The result depends on the established Jiang–Reis discrepancy theorem and Wang–Wang monotone joint-mixability theorem, and builds on the earlier repository reservoir arguments. Independent mathematical review and scoped external priority assessment remain pending; no additional verified original-problem count.
