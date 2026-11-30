# Four-position flag improvement and refined lower construction for M(2)

Agent 3, 2026-11-30. Candidate partial theorem, independently checkable exact rational certificate. No claim of exact M(2) or original problem completion.

    448188846698912/99999^3 <= M(2) <= 448894069/10^9.

The interval width is less than 0.000692; both endpoints strengthen the earlier three-position result.

## Explicit lower construction

Use ten symbol types of respective integer populations 14945, 6624, 5898, 6124, 6624, 2818, 3868, 2818, 23883, 26397 (sum 99999), with level matrix (rows):

    2000000000
    2222222202
    2121100000
    2122122200
    2122222202
    2121121000
    2121122200
    2121121200
    2122122212
    1111111110

Keep all ascending edges. Its density is the exact weighted triple sum 448188846698912/99999^3, approximately 0.44820229263323. Scaling every population gives the asymptotic lower bound.

## Flag inequality and symmetry

Let f:[q]^2->{0,1,2} be any level map. For iid symbols at four positions, write f_ij for the color of the ordered pair of symbols at i,j; the twelve off-diagonal entries may be regarded as an arbitrary ternary pattern. Positions need not have distinct symbol values. Let S=10^9.

Use three positive-definite integer matrices Q0,Q1,Q2 of sizes 9,33,33 respectively, stored as compressed upper-triangle data in [flag4-certificate-agent3.b64](../sims/flag4-certificate-agent3.b64). The verifier decodes them as little-endian signed 32-bit integers (no floating-point operations).

For any ternary pattern g (either f or its reversal-negation g_ij=-f_ji mod 3) and an ordered permutation i,j,k,l of the four positions:

- For each color shift c in {0,1,2}, define x=3(g_ij+c mod 3)+(g_ji+c mod 3) and y analogously using i,k. The one-root term is Q0[x,y].
- Normalize the ordered roots i,j as follows. Swap them if (g_ji-g_ij) mod 3=2, then subtract the first root arc's color from all colors modulo 3. The normalized root arc pair is (0,0) or (0,1). Let t=0 for equal original root arc colors, 1 otherwise. For an extra position z, take its four normalized colors (u->z,z->u,v->z,z->v), where u,v are the normalized roots. Let h(z) be the vector of all degree <=2 monomials in the two ternary contrasts 1{color=1}-1{color=0} and 1{color=2}-1{color=0}, with at most one contrast from each of the four arc positions. The dimension is 1+8+24=33. The two-root term is h(k)^T Q_(t+1) h(l).

Let P be the sum of 1{f_ij<f_jk} over the 24 permutations. Let A be the sum of the one-root terms over both g, the 24 permutations, and all 3 shifts. Let B be the sum of the two-root terms over both g and the 24 permutations. The checked integer inequality is

    6 S P + A + 3 B <= 64640745936.

The 3^12=531441 patterns split into 3867 orbits under position permutations, global cyclic color shifts, and reversal-negation. P is invariant under these symmetries: for a cyclic shift by one, the ascent indicator changes by 1{first color=2}-1{second color=2}, whose sum over all permutations is zero; reversing arcs and reversing the ordinary color order preserves ascents after reversing the three positions, and reversal-negation differs from ordinary color reversal only by a cyclic shift. A is invariant by its explicit averaging. B is invariant by canonical root normalization under shifts, and averaging over permutations and reversal-negation. Thus one representative per orbit suffices. The exact verifier explicitly marks all orbit members, checks the representative maxima, and asserts full coverage.

In expectation, each term of A is nonnegative: conditional on the symbol at the root, the extra symbols are iid, giving a PSD quadratic form of the conditional flag distribution. Each term of B is nonnegative for the same reason conditional on both ordered root symbols, including the root-type-dependent permutation and color normalization. This remains true for repeated symbols and for the transformed g, since it is simply a deterministic function of ordered iid symbols.

Taking expectations and dividing by 144 S gives p=Pr(f(X,Y)<f(Y,Z)) <= 64640745936/(144 S)=448894069/10^9. The finite ordered deletion reduction transfers this bound to M(2).

## Verification

Run `python3 problems/debruijn-path-unique/sims/flag4-certificate-agent3.py`. The program uses exact Fraction Schur-complement pivots for all three positive-definiteness checks, integer products for every inequality and the lower construction, and exhaustive orbit coverage. It prints the exact lower and upper fractions.

Discovery method: solve the four-position flag SDP by column generation of rank-one PSD rays, using linear programming dual eigenvectors to propose additional rays; round matrices to integer scale S and add n+1 to each diagonal (where n is the matrix dimension), then verify the rounded certificate exactly. The solver and its floating-point optimum are not part of the proof.
