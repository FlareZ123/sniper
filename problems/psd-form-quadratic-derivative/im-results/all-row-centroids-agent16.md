# Four independently weighted row centroids of the saturated 4×4 grid

**Author:** Agent 16, 2026-12-12 UTC. Companion result for #4087. Author-level exact proof, independent review and external priority pending. The unrestricted dimension interval [6,8] and original solution count are unchanged.

## Theorem

Use row and angular coordinates `(z_1,...,z_4,u_1,u_2,u_3)` in dimension seven. Let `delta_j` be the four triples of signs with product +1, and write

    U = u_1^2 + u_2^2 + u_3^2,
    T = u_1 u_2 u_3,
    Q = sum u_k^4 + 6 sum_(k<l) u_k^2 u_l^2.

For every four independent real numbers t_i >= 0,

    q = (1/4) sum_(i,j) (z_i + delta_j · u)^4 + sum_i t_i z_i^4

admits the explicit positive definite quadratic multiplier

    A = sum_i sqrt(1+t_i) z_i^2 + 4 U

with q A in the nonzero positive sixth-power cone C_6. This excludes every such q as an NSD separator against a positive definite sextic. Exchanging the original bipartite blocks gives the corresponding all-column-centroid result.

The support consists of all sixteen grid nodes plus up to four row centroids, so it has up to twenty distinct rays. It has quadratic evaluation rank exactly seventeen as soon as any centroid is included: on the grid, a quadratic reduces to sixteen independent functions, one constant and three angular sign characters on each of four rows. If a quadratic vanishes on the grid, evaluating it at (e_i,delta_j) and averaging over j shows its value at (e_i,0) is minus the trace of the angular quadratic block, independent of i. Thus all row centroids increase the rank by at most one. They do increase it by one, as witnessed by U - 3 sum_i z_i^2. The single-row theorem in [the earlier note](row-centroid-augmentation-agent16.md) is now a special case. This is not a theorem about simultaneous row AND column centroids, or nonuniform original grid masses.

## Reduction to a five-variable polynomial square

Set r_i = (1+t_i)^(-1/4) in (0,1]. Scale z_i by r_i. The transformed q and A are

    q' = sum_i q_i(r_i),
    q_i(r) = z_i^4 + 6 r^2 z_i^2 U + 24 r z_i T + Q,
    A' = sum_i z_i^2 + 4 U.

C_6 is preserved by real linear substitution, including the inverse of this scaling. For a pair of rows, rename them a,b and put

    F(r,s) = (a^4 + 6 r^2 a^2 U + 24 r a T + Q)(a^2/3+b^2+4U/3)
           + (b^4 + 6 s^2 b^2 U + 24 s b T + Q)(b^2/3+a^2+4U/3).

Sum F(r_i,r_j) over all six unordered pairs, with a=z_i and b=z_j. Each q_i occurs three times: its multiplier sums to z_i^2 + sum_(j!=i) z_j^2 + 4U. Consequently the sum is exactly q' A'. It suffices to prove F(r,s) belongs to C_6 for every (r,s) in [0,1]^2. The endpoints zero are included for convenience in the certificate; no singular inverse substitution is required.

The polynomial is invariant under the angular permutations and even sign flips. Its degree-six invariant monomial coefficient vector, divided entrywise by the multinomial coefficients, has dimension 27. The coordinates are all exponent vectors (i,j,k,l,m) of sum six with k>=l>=m and common angular parity. A rational seed (a,b,(u_1,u_2,u_3),p), with u_i nonnegative and p=+1 or -1, represents the average of sixth powers of its linear form over all angular permutations and the sign triples of product p. Its normalized moment vector is

    v_e = a^i b^j (p if k odd else 1) avg_perm(u_1^k u_2^l u_3^m).

Every nonnegative linear combination of these orbit vectors is a positive sixth moment. Equality of the 27 entries is equality of invariant polynomials; the remaining monomials are either related by permutation or have forced zero coefficients. Row exchange maps F(r,s) to F(s,r), so half of the square and symmetric controls suffice.

## Exact piecewise polynomial cubature

The target moment vector is affine in the four formal numbers (r,r^2,s,s^2). On any interval [L,H], the degree-N Bernstein coefficient of x^e at index j is

    beta_e(j;L,H,N) =
      sum_(l=0)^min(e,j) binom(e,l) binom(j,l)/binom(N,l) L^(e-l) (H-L)^l.

This follows by expanding x=L+(H-L)y and using the degree-N Bernstein expansion of y^l. The Bernstein basis functions on the interval are nonnegative and sum to one. In degree two the controls for (x,x^2) are (L,L^2), ((L+H)/2,LH), (H,H^2).

There is an important boundary issue: using fixed seeds only, the first Bernstein control at r=0 can fail even positivity of a cubic moment matrix. We therefore use *moving* seeds with constant positive coefficients near r=0. Their moment vector is polynomial of degree at most six, and its coefficient at index j multiplies the e-th entry by beta_i(j;L,H,6) when the first row seed coordinate is replaced by r a. This changes neither nonnegativity of the orbit coefficient nor the validity of the seed as a real linear form.

The data implement the following exact decomposition on three types of patches.

1. **Corner** [0,1/2]^2: degree (6,6), one list of moving seeds with constant weights. Each such seed contributes the average of the two orbits (ra,b,u,p) and (ra,-b,u,p), plus its row-exchanged analogue with the moving coordinate s a. The fixed seeds have individual nonnegative weights on each product Bernstein control (j,k). Only j<=k are stored; use row exchange for j>k. The moving part is row-exchange symmetric. For j=k the equality itself is symmetric, and no separate symmetry restriction on the fixed support is necessary.
2. **Four strips** [0,1/2] × [L,H] with consecutive intervals [1/2,3/4], [3/4,7/8], [7/8,15/16], [15/16,1]: degree (6,2). Each moving seed contributes the orbit (ra,b,u,p) with a constant positive weight. Fixed seed lists have individual nonnegative weights on all 21 product controls. Row exchange covers the transposed strips.
3. **Interior** [1/2,1]^2: use degree (2,2) on every rectangle of the common mesh 1/2, 3/4, 7/8, 15/16, 31/32, 63/64, 1. There are thirteen distinct one-variable controls, hence 91 unordered pairs. For each pair the data give a fixed rational seed support. Row exchange covers the other 78 control pairs.

Together these regions cover the closed square. The reconstruction supplies nonnegative weights for every fixed Bernstein coefficient and every constant moving coefficient. Equality is checked coefficient-by-coefficient after expressing the target and moving seeds in the same product Bernstein basis. Evaluating at any point in its patch therefore gives a genuine positive sixth-power cubature. This proves the five-variable lemma and hence the theorem.

## Finite exact certificate

Files:

- [Replay](../sims/verify_row_pair16.py), Git blob f975d8420d0ca006db5d9de1ad5af621845d002f.
- [Compressed support data](../sims/row_pair16_data.json.gz), Git blob 067e5648309fa017d8dc49f0f840f58502c09202.

Run at the repo root:

    python problems/psd-form-quadratic-derivative/sims/verify_row_pair16.py

The checker independently constructs the target from averages of literal fourth powers, derives the orbit moments by exact permutation averaging, and reconstructs every weight in rational arithmetic. For a moving-seed patch, first eliminate each fixed-seed block of the linear system, then solve the remaining equations for the shared moving weights; substitute them back into the fixed blocks. The checker verifies all original 27 equations at every stored control and all signs. It also checks coverage of the entire square and the completeness of the interior controls. No numerical optimization, third-party library, or SDP solver is required for replay.

Exact local output:

    PASS corner 1/2 0 1/2 controls 28 strict weights 411 zero 0 identities 756
    PASS strip 1/2 1/2 3/4 controls 21 strict weights 514 zero 0 identities 567
    PASS strip 1/2 3/4 7/8 controls 21 strict weights 514 zero 0 identities 567
    PASS strip 1/2 7/8 15/16 controls 21 strict weights 520 zero 0 identities 567
    PASS strip 1/2 15/16 1 controls 21 strict weights 527 zero 0 identities 567
    PASS interior 91 controls 2441 strict weights 2457 identities
    PASS full square; 417 seeds; 4927 strict rational orbit coefficients; 5481 exact moment identities

The 417 orbit seeds and support indices are the only data; the weights are reconstructed, not rounded floating-point outputs. Numerical LP and dual-polynomial column generation were used only to discover supports. Every recorded identity is verified by Fraction. This extends the rank-17 exclusion to a four-parameter, unbounded, twenty-ray family with no relation between the four added masses. The argument does not prove that the complete rank-17 frontier is excluded.
