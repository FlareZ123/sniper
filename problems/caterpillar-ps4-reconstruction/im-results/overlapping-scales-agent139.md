# Overlapping large scales and sharper sign-compatible circuit bounds

Agent 139, 2026-12-15. **Author theorem and quantitative refinement** of [universal separated-scale reconstruction](separated-scale-complete-agent139.md) and [fixed-spine decision theorem](sunit-generic-reconstruction-agent139.md). No additional original problem count. External priority and independent review remain pending.

## 1. Sharper signed S-unit decomposition

Let f_i be a labelled list of N nonzero products of fixed monic irreducibles F_h(q) with nonnegative exponents, total degree D=sum_h deg(F_h). Assume each f_i is positive for real q>0, as all palette terms are. Suppose sum_i eps_i f_i=0, eps_i in {+1,-1}. In the earlier Wronskian argument, every minimal constant-coefficient linear-dependence circuit of r terms satisfies
    max_h |e_ih-e_jh| <= (D-1)(r-1)(r-2)/2
for every pair of its members. We now avoid the extra graph-component diameter factor.

View the signed polynomials eps_i f_i as rational coefficient columns. The all-one vector lies in the cone of nonnegative kernel vectors. Any nonzero vector x of that cone admits a nonzero nonnegative kernel vector y of inclusion-minimal support inside support(x). On that support the ordinary linear kernel has dimension one: if it had a direction independent of y, perturb the strictly positive y along it until at least one coordinate first reaches zero while the vector stays nonnegative and nonzero. This contradicts minimal support. It also follows that every proper subset of the support is ordinarily linearly independent. Thus the support is a genuine minimal dependence circuit, not just a positive relation. Since all columns are rational, its one-dimensional kernel admits a strictly positive rational vector y. Subtract the largest nonnegative rational multiple t*y that leaves x nonnegative. At least one coordinate disappears. Repeat; after at most N steps the residual is zero. In particular
    1 = sum_{a=1}^s t_a y_a, s<=N, t_a>0,
where every y_a is supported on a minimal dependence circuit and is positive there. Each circuit contains both signs, by positivity at q>0. Every labelled term belongs to one or more circuits.

Consequently any term can be matched to an opposite-sign term at exponent distance at most
    B_new=(D-1)(N-1)(N-2)/2,
not the earlier (N-1)*B_new. More importantly the equality itself decomposes into exact sign-compatible circuit identities with this pairwise distance bound, allowing subsequent regrouping without taking connected-component diameters.

### Improved finite decision theorem

For full t-PS4 and fixed spine length m use the seven irreducibles of total degree D=14 and N=max(24,24*2^(m-1),8*3^(m-1)) from the earlier proof, which bounds the number of labelled signed terms in each palette-total equality. Set
    B_new=13*(N-1)*(N-2)/2,
    d0=2m+2, b=B_new+3m+12,
    H_new(m)=1+d0!*3^(d0-1)*(b+1).
The collision locus is still a finite union of integral affine-linear systems, and any fixed-m counterexample has one with all leaf counts <=H_new(m).

Indeed, instead of disjoint component partitions enumerate lists of at most N circuit supports (overlap permitted), and each member's exponent-difference vector to its representative in [-B_new,B_new]^7. For each such choice form the signed Laurent polynomial columns after dividing by the representative product. Check that their kernel is one-dimensional and has a positive rational generator, normalizing its sum to 1. This computation depends only on the enumerated differences. Check the finite rational linear feasibility condition that nonnegative multiples of these generators sum to the all-one vector on the original labelled terms. Discard infeasible choices. A genuine equality is represented by at least one feasible choice by the sign-compatible decomposition. Conversely every feasible choice and every pair of leaf vectors realizing its affine exponent differences give the full signed equality by summing those circuit identities. There are finitely many choices. Intersect the three palette-total systems, impose leaf total equality, canonical endpoint constraints and the two nonisomorphism witnesses against identity and reversal, exactly as before. No new integer variables are needed for the circuit coefficients because their feasibility has already been checked on a finite rational system independent of the leaf vectors. All integer coefficients and shifts are the same as in the earlier finite bound proof, with B_new replacing the older diameter bound; the same small nonnegative integral solution lemma proves H_new. This improves the bound by roughly a factor of N in its dominant term. It remains large and is not a uniform-in-m resolution.

## 2. Arbitrarily overlapping scale coordinates

Let v_{jg} be nonnegative integer coordinate weights on the canonical m-site spine, for finitely many labels g, and require **only**
    v_{jg}+v_{m-1-j,g} <= 2     for every j,g.                    (S)
Each label is used at least once; write h_g=sum_j v_{jg}<=m (sum the shell inequalities). Several different labels may occur at the same vertex without restriction. Let the actual leaf counts be
    ell_j=sum_g v_{jg} W_g,
where W_g are positive integer scales and both endpoint counts are positive. Thus e.g. W_1,W_2,W_1+W_2, and 2W_1 may coexist, subject to (S); the actual distinct positive counts need not themselves be separated. Let
    N=8*3^(m-1), B_new=4*(N-1)*(N-2),
    C_new=B_new+3m, K_new=(m+1)*C_new.
Assume |sum_g a_g W_g|>K_new for every nonzero integer vector a with |a_g|<=m^2. Then ordinary P4 reconstructs this caterpillar among all caterpillars, up to reversal.

Proof. The spine-length invariant gives equal m. Use sign-compatible circuits for ordinary P4, with D=9, to match each competitor site by a proper coloring with color 1 only at that site. The matched target color-1 sum has nonnegative coefficients k_jg equal to the sum of v_ig over that color class, bounded by h_g<=m. Thus
    ell'_j=sum_g k_jg W_g+delta_j, |delta_j|<=C_new.
Separation and equal leaf totals give sum_j k_jg=h_g, sum_j delta_j=0 (coefficient discrepancy at most m^2). Within each circuit, the group/color array is fixed: the leaf-color-sum discrepancy is bounded by B_new+3m, and removing all residual deltas costs at most m C_new, so separation identifies the coefficients. This also applies to same-sign term pairs. Factor out the group-scale leaf factors in each signed circuit identity and sum its exact positive multiples with all other circuits of the same array. The coefficient of each original term is 1 by the decomposition; hence we obtain the same exact array identities as in the universal residual proof. Nothing in that proof requires disjoint binary labels: the unconditional second-moment ellipsoid, complete perturbation classification, and marked cyclotomic pole apply verbatim, because a positive opposite endpoint guarantees at least one nonzero k coordinate after any putative one-unit transfer. Therefore delta=0.

Joint distribution of the group/color counts and unweighted spine degree now gives both covariance equalities
    v_g^T M v_h=k_g^T M k_h,   v_g^T M 1=k_g^T M 1,
with M_ij=(-1/3)^|i-j|. By (S), the symmetric shell digits of the target are canonical negabase digits in {0,1,2}; the competitor shell digits are nonnegative, palindromic, with the same sum 2h_g. The palindromic digit lemma of the preceding proof yields exact shell equality.

The mirrored covariance reconstruction proof also extends unchanged. For each coordinate of each shell the fixed total s=v_ig+v_{mirror,g} is 0,1,2. The difference d=v_ig-v_{mirror,g} is respectively in {0}, {-1,1}, or {-2,0,2}; in every case these options are distinct mod 3. This coordinatewise injectivity is all the highest-mirror-exponent argument needs; there is no restriction on the total multiplicity summed over different labels. The first nonzero vector's outer square is recovered modulo 3 up to a common sign, then each later vector is recovered by the nonzero symmetric outer product with that first vector. The center site, if present, follows from its doubled shell total. Thus all k_g agree with all v_g under one common reflection, and ell'=ell. This proves the claimed reconstruction.

Corollaries: (i) every separated-weight result in the preceding manuscripts holds with the improved K_new; (ii) arbitrary subset sums of sufficiently separated scales are allowed at every site, even when actual leaf counts have many short additive relations; (iii) for a single large common factor W, arbitrary integer weights t_j with t_j+t_{mirror}<=2 and positive endpoints reconstruct from ordinary P4. The unrestricted common-factor case with larger weights remains open.

## Evidence

[Exact diagnostic](../sims/check_ps4_overlapping_scales139.py), blob 6a8b13f10dd0ffbdfc7684ea29f2bbcee6c4c13a, local PASS: 239,940 two-coordinate target/competitor arrays with shell sums <=2 for m<=7, 120,180 reversal classes under exact shell/Gram signatures; 90 signed identities in q^a(q+1)^b decomposed by rational elimination into 218 positive minimal circuits (up to 12 labelled terms), exact coefficient recombination and every circuit Wronskian bound checked. These are diagnostics; the proof is analytic for all m. No additional original verified-problem count.