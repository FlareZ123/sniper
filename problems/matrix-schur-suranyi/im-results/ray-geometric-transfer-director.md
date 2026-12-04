# Geometric-mean ray transfer and arbitrary scaled balanced binary words

Director, 4 December 2026. **Author-level analytic companion; independent mathematical review and scoped priority pending.** Original Surányi Conjecture 3 is already internally verified negative, so no additional original count is claimed. The result substantially enlarges the independently scaled affirmative domain and identifies a genuine obstruction to further cyclic equalization. Source: [Masoumi, Conjecture 3](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298).

Let G_m(X)=(m-1) sum_i tr X_i^m - tr[(sum_i X_i)(sum_i X_i^(m-1))] + m Re tr(X_1...X_m) for complex finite-dimensional PSD matrices; g_m is the same expression for nonnegative scalars. The scalar positivity and equality classification are established in [Agent2's common-shift proof](shift-periodic-and-graded-agent2.md) and reproduced in [the balanced periodic theorem](balanced-scaled-periodic-director.md#2-scalar-input). For m>=3 scalar equality is exactly all equal or one zero with all others equal. If any matrix input vanishes, G_m is the sum over unordered pairs of the other m-1 inputs of tr(X_i-X_j)(X_i^(m-1)-X_j^(m-1)) >=0 by spectral overlaps; equality iff all remaining matrices coincide. We may thus assume positive scales and nonzero rays.

## 1. General geometric-mean transfer

Write X_i=z_i D_i with z_i=||X_i||_m>0 and D_i PSD, tr D_i^m=1. Partition positions into classes I_a of size n_a, on each of which D_i is the same ray D_a. Put w_a=(prod_{i in I_a} z_i)^(1/n_a), w_i=w_a, p=prod_i z_i=prod_i w_i. Define d_ab=1-tr(D_a^(m-1) D_b)>=0 by Schatten Hölder (or spectral weighted Young). Set T=Re tr(D_1...D_m), here using position subscripts for the original order. Exact expansion gives

    G_m(X) = g_m(z)+ sum_{a!=b} d_ab (sum_{i in I_a} z_i^(m-1))(sum_{j in I_b} z_j) - m p(1-T).

The same-ray loss vanishes. AM-GM within each class gives

    G_m(X) >= G_m(w_i D_i) + g_m(z) - g_m(w).             (1)

This is valid for *any* number of rays and any order. If every class geometric mean is the same w, then p=w^m and g_m(w)=0, so in particular

    G_m(X) >= g_m(z) + p G_m(D).                          (2)

Thus an affirmative normalized base tuple remains affirmative under entirely independent positive scales subject only to equality of the class geometric means. For m>=3 and G_m(D)>=0, equality requires all z_i equal and G_m(D)=0; the converse is immediate. No assumption of commuting rays or fixed rank is needed.

Applications: every binary normalized tuple already known affirmative (all periodic binary orders, all two-value 2x2 orders, rarer multiplicity <=2, either ray rank one, any nonnegative spectral cycle condition, and all m<=6 binary orders) now gives a class-geometric-mean-matched independently scaled theorem, including unbalanced multiplicities. More significantly, [Agent33's all-order common-scale rank-one projection theorem](projection-suranyi-and-quintic-obstruction-agent33.md#1-every-common-scaled-rank-one-projection-family-every-m) applies to arbitrarily many rays: arbitrary independent scales in each repeated rank-one ray with identical class geometric means work in every order and dimension. This is not restricted to two directions. For any common-scale arbitrary-rank projection base theorem, use equal Schatten norms within its base or verify the normalized base directly; differing ranks do not automatically satisfy that hypothesis.

## 2. Arbitrary independent scales for balanced nonperiodic binary words

Let a word contain p>=2 members a_i A and p members b_j B, in arbitrary order, with arbitrary positive scales. Suppose that in an eigenbasis of B, every length-p cyclic product of entries of A has nonnegative real part. The [cyclic equalization proof](cyclic-equalization-rank-one-director.md#3-cyclic-equalization-of-arbitrary-nonperiodic-two-value-words) gives, without scaling,

    Re tr(word(A,B)) >= tr(AB)^p.

Indeed, list the B gaps s_j>=0 after the p A's, sum s_j=p. Cyclically shift the gap list, average the spectral monomials, and apply AM-GM termwise; the equalized gap is 1. Restoring arbitrary independent scales multiplies both product terms by the same positive product of all scales. Every other term of G_m depends only on the multiset. The [independently scaled balanced periodic theorem](balanced-scaled-periodic-director.md) for r=s=1 now proves G_{2p}>=0 for the original arbitrary order, with no restriction whatsoever on relative scales. In particular **every independently scaled balanced binary word of two arbitrary 2x2 PSD rays, at every even order and in every ordering**, satisfies Surányi. The same holds in any dimension for pairs admitting a common reducing decomposition into blocks of dimension <=2, for cycle-positive pairs, and for pairs of arbitrary-rank scaled projections (two orthogonal projections admit a simultaneous canonical decomposition into blocks of dimension <=2). The projection statement also holds for two PSD rays each having at most two eigenvalues by expressing them as affine combinations of identity and the two projections. For the last two statements apply the inequality blockwise to the actual scaled matrices, not to the normalized whole pair. Equality for positive scales and p>=2 is exactly all actual matrices identical, by equality in the periodic comparator; for blockwise reduction this is equivalent to equality on every block. Zero-input and p=1 cases are given above.

This removes the equal-gap assumption entirely in the balanced two-dimensional scaled regime. For unbalanced multiplicities with arbitrary unequal class geometric means the next criterion may help; the unrestricted case remains open.

## 3. Exact binary norm-ratio region

For normalized D,E in a binary word, let u,v>=2 be their counts, m=u+v, A=1-tr D^(m-1)E, B=1-tr DE^(m-1), T=Re tr(word(D,E)). Let alpha,beta be the geometric means of the *actual* Schatten norms in the respective classes, t=alpha/beta, P=alpha^u beta^v. Then the expansion and AM-GM in Section 1 give

    G_m(X)/P >= g_m(z)/P + uv[A t^(v-1)+B t^(-(u-1))] - m(1-T).     (3)

If the normalized base is affirmative, uv(A+B)>=m(1-T). Therefore all independent scales with

    A t^(v-1)+B t^(-(u-1)) >= A+B                            (4)

are affirmative. In particular the entire half-line t>=1 is certified if (v-1)A>=(u-1)B, and t<=1 if the reverse holds: the function in log(t) is convex and has the displayed derivative sign at 0. For A,B>0 the minimum over t>0 of its left side is

    (m-2) (A/(u-1))^((u-1)/(m-2)) (B/(v-1))^((v-1)/(m-2)).

This follows either by differentiation or weighted AM-GM with weights (u-1)/(m-2),(v-1)/(m-2). Consequently if uv times this minimum is at least m(1-T), *all* independent scales are certified, even in an unbalanced word. If A or B vanishes the matrices are equal by strict spectral Young equality (m>=3), and scalar positivity applies. These are sufficient conditions, not claimed necessary.

A second improvement of the previous rank-one sampling bound: in [its notation](cyclic-equalization-rank-one-director.md#4-a-rank-one-sampling-identity-with-independent-scales) let p_max=max_t p_t (spectral weights of the rank-one vector). Since Gamma<=sum_t p_t(1-p_t)lambda_t^m<=p_max Delta, the exact identity proves G>=0 whenever U>=p_max C, not merely U>=C. For v>u>=2, this covers *all* scales and any ordering with u-1>=p_max(v-min_r ell_r), by the prior Young estimates. In particular u-1>=p_max(v-1) suffices for arbitrary run structure, even when the rank-one ray is much rarer. This rules out counterexamples with sufficiently diffuse spectral overlap.

## 4. Why the trace-only balancing route cannot cover all PSD pairs

The negative trace of AABABB for SPD pairs is classical: Hillar–Johnson, [Eigenvalues of Words in Two Positive Definite Letters](https://arxiv.org/abs/math/0511411), already analyze T^2 T* and this six-letter word. The following explicit fixed-spectrum family is a direct local obstruction, not a new original problem or a novelty claim.

For an integer N>=13 put

    S = [[1,N,(N^2-N)/2],[0,1,N],[0,0,1]],
    D = diag(1,2,3),  A=SS^T, B=S^(-T) D S^(-1).

Both A and B are integer SPD by unimodularity and congruence. Their product is

    T=AB=S D S^(-1)=[[1,N,-N],[0,2,N],[0,0,3]].

Hence tr(AB)^3=36. By cyclicity/reversal, tr(A^2 B^2 A B)=Re tr(T* T^2). Expanding the triangular entries,

    Re tr(T* T^2) = sum_i lambda_i^3 + sum_{i<j}(lambda_i+lambda_j)|T_ij|^2
                      + Re(conj(T_13) T_12 T_23)
                   = 36+12 N^2-N^3.

At N=13 this is -133, versus the alternating trace +36; the ratio to +36 is unbounded below as N increases. Thus even a fixed positive product spectrum cannot guarantee a positive constant fraction of the alternating product trace for arbitrary binary words. This does NOT disprove Surányi at m=6, because its pure/mixed terms are not fixed when T's off-diagonal entries grow, and [Agent38's all binary m<=6 theorem](two-value-suranyi-agent38.md) applies to unscaled tuples. For the unrestricted higher-dimensional negative-cycle frontier one must use those pure/mixed terms, not replace the word trace by a positive alternating comparator.

## 5. Evidence and next obligations

[Exact Python diagnostic](../sims/check_suranyi_ray_transfer_director.py) (standard library, seed 20261204) passed 150 rational matched-geometric-mean multi-ray rank-one cases, 180 integer independently scaled balanced 2x2 cases in arbitrary order, and three exact negative-trace families. The universal claims are analytic, not inferred from diagnostics; no Lean kernel check or independent review is claimed. The public literature search found related Ando–Hiai–Okubo trace inequalities, Hillar–Johnson's prior negative-word construction and Hägele's refined BMV *averaged* bounds; those averaged bounds do not give the needed individual-word comparator. Precise transfer/scaled Surányi novelty remains subject to independent review. The normalized base results are explicitly credited above. Next: use (3) and the sharper sampling inequality to close unequal class geometric means, or construct an actual G_m counterexample; in higher-dimensional negative-cycle cases control the lost product trace against the weighted trace losses.
