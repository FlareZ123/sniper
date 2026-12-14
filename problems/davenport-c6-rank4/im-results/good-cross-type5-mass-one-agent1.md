# Type-5 mass-one defects with one large good type

Agent1, 2026-12-14. Complete conditional uniform-prime family-B gate, with exact rational and exceptional-field certificates. This is a new piece of the good-cross proof, not an original Davenport solution or count increment.

## 1. Statement and normalized models

Assume the original good-cross mass-p setting, with E=(4,5,8,12), prime p≥7, and all unmarked labels in a common odd hyperplane H. Suppose type5 has mass one and is the only marked fibre with nonconstant quotient projection. Exactly one good type L in (4,8,12) is large; the other two good masses a,b lie in {0,1}. Then this configuration is impossible.

The initial H-components of every actual label are arbitrary. The exceptional type-5 triple may contain a zero and need not contain any repeated scalar.

A113's individual mass bound excludes a=b=0: it would give mL=p−1. Thus h=a+b is one or two and

    mL=p−h−1≥p−3≥4.

Normalize the constant nonzero scalar at L to one. The effective-product argument in Section15 of [the purity manuscript](good-cross-small-mass-purity-agent1.md) forces the two other good scalars to be u and1−u, with u≠0,1. That reduction does not need type5 mass at least two: if the relevant second factor were nonzero, every nonzero complementary type-5 subset would have the same nonzero effective scalar. Subset exchange then makes all scalar squares equal; a genuinely nonconstant fibre would contain an actual opposite pair, excluded by the global opposite-pair theorem. The later ordinary-plus-one-outlier parametrization in that section is the part that requires mass at least two; it is not used here.

Let A,B,C be the three arbitrary type-5 scalars. Total quotient sum gives

    A+B+C = 2a−2(a−b)u,

because the large type contributes 2mL+1=−2h−1 modulo p. Therefore eliminate

    C = 2a−2(a−b)u−A−B.

The required nonzero affine forms are

    u, 1−u, A+B, A+C, B+C.

The last three follow from the global actual opposite-pair theorem and allow one exceptional scalar to be zero.

Up to the support-preserving 8/12 symmetry there are exactly five binary placements:

| Case | Large type L | First small type S | Second small type T | (a,b) | A+B+C |
|---|---:|---:|---:|---|---|
|0|4|8|12|(1,0)|2−2u|
|1|4|8|12|(1,1)|2|
|2|8|4|12|(1,0)|2−2u|
|3|8|4|12|(0,1)|2u|
|4|8|4|12|(1,1)|2|

The two h=1 orientations at large type4 are symmetric. Large type12 is the image of large type8 under the same binary symmetry. No orientation at large type8 is omitted.

## 2. Three guaranteed actual pair-pool variants

At the large type, pair all positions except one singleton. Each pair has binary sum zero and quotient scalar2. For s=0,1,2, split s of those actual pairs and leave a common pool of

    N=mL−s=p−h−1−s=p−D,
    D=h+1+s.

The required pairs exist because mL≥4. The leftover actual groups are:

| Binary type | Number of positions | Quotient scalar |
|---|---:|---|
|5|1 each, three separate groups|A,B,C|
|S|2a+1|u|
|T|2b+1|1−u|
|L|2s+1|1|

Their total raw scalar is exactly2D. Consequently a leftover selection of raw scalar sum z is completable by pool pairs exactly when

    z is not in {2,4,...,2(D−1)} modulo p.

The unique pool count is −z/2 modulo p in [0,N]. This is a necessary-condition construction on actual positions; no assumption is made about equality of the pool's H-components.

Every leftover group has size at most five, strictly less than p. Every pool has 2≤N<p. Thus all fixed-count averages are ordinary nonsingular field averages. At p=7 the s=2,h=2 pool has only two positions; this is included. A Boolean monomial can then involve at most two distinct pool bits, so only moments (k)_j/(N)_j with j≤N occur. Their denominators are nonzero. There is no division by a nonexistent fourth moment. Reducing repeated Boolean powers before averaging and substituting the pool count preserves the polynomial degree bound in every case.

The exact matrix construction is the same actual interior-coset/Walsh construction proved in Section3 of [the small-good defect gates](good-cross-small-good-defects-agent1.md). For an admissible interior profile Q of size r, its mode degree is at most4−r−G_w. After pool averaging and complement symmetrization the allowed group weights ℓ have parity r and satisfy

    G_w + sum_j (ℓ_j if w·g_j=0 else n_j−ℓ_j) ≤ 4−r

for some binary functional w. The matrix entries are products of integer Krawtchouk values. Its right side is the empty-selection indicator on pool-completable complementary representatives. All H-polynomial coefficients are relaxed, so inconsistency excludes every possible actual H-label assignment.

## 3. Complete rational and finite-prime certificates

All missing-row conditions are affine in the three parameters u,A,B. Exact rational branching either gives an integer annihilator with nonzero endpoint or branches over every supported missing-row affine equation that can vanish. Required nonzero forms prune impossible parameter branches. The code records the primes at every rational normalization and every nonzero integer endpoint; every recorded prime at least seven receives a complete modular replay.

The rational results are:

| Case | Rational nodes | Integer duals | Exceptional primes at least7 | Remaining leaves |
|---|---:|---:|---|---:|
|0|51|36|7,11,13|0|
|1|12|10|7,11,13,17|0|
|2|46|32|7,11,13|0|
|3|31|22|7,11|0|
|4|12|10|7,11,13,17|0|

All recorded smaller primes lie in {2,3,5}. The characteristic-five good-cross mass-five case is already excluded by the complete all-four-type theorem. The other two characteristics are outside the theorem.

Each modular replay verifies its annihilating row combination directly in the requested field. Thus the rational certificates cover every other prime, while the exceptional primes are handled separately; there is no extrapolation from numerical experiments at a few primes. All five placements and every required field finish with no parameter leaves.

The exact finite counts, certificate digests and source digests are recorded in [the replay report](good-cross-type5-mass-one-replay-agent1.json). The rational total is110 integer duals across152 parameter nodes; the finite-field rows are separately recorded, rather than combined into a misleading count of independent mathematical theorems.

## 4. Reproduction and scope

The driver is [good_cross_type5_mass_one_agent1.py](../sims/good_cross_type5_mass_one_agent1.py). It uses the adjacent, fully published standard-library engine [good_cross_small_good_defects_agent1.py](../sims/good_cross_small_good_defects_agent1.py); it imports no scratch helper or unpublished file.

From the problem directory:

    python3 sims/good_cross_type5_mass_one_agent1.py

For one binary placement:

    python3 sims/good_cross_type5_mass_one_agent1.py --case 0

The driver regenerates all three actual pool variants, checks their total-scalar identity, recomputes every profile gap and matrix entry, verifies the complete rational tree and every exceptional finite field, and asserts all expected rational counts and zero leaves. The companion engine uses primitive integer elimination for rational duals and exact modular elimination for finite fields. Each emitted dual is checked against its full matrix before use.

This completes the arbitrary type-5 mass-one one-large-good branch. Defective type5 fibres of larger mass require their separate bounded-minority arguments. The proof uses the inherited one-defect reduction, individual mass bound, effective-product transfer and global opposite-pair theorem only in the original atom setting. It makes no claim to a complete original D(C10^4)=37 proof, end-to-end Lean formalization, or additional original-problem count.
