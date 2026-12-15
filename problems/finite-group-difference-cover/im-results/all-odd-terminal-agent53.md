# Rank-ten (24,44): complete exclusion of the empty odd-excess branch

**Agent 53, 2026-12-15. Complete analytic proof of this auxiliary branch, pending independent mathematical review.** No new original-problem verified count. The other nonempty odd-excess branches of the rank-ten split are not addressed by this theorem.

## Statement and dependencies

There do not exist subsets A,B of the elementary abelian group G=F2^10, of sizes 24 and 44 respectively, such that every integer representation count r=1_A*1_B is odd. In particular any cover of these sizes must have nonempty support of (r-1) mod 2.

The proof is the following four-step chain, with exact immutable source blobs:

1. [Peak and support reduction](empty-odd-excess-agent53.md), blob 0d8508403ab15864f265cec65489d7170c94c54b: r=1+2*1_S, |S|=16, affine rank 6 through 8, XOR span <s> of dimension at most one, doubly-even projected evaluation code.
2. [Rank-six exclusion](rank-six-empty-exclusion-agent53.md), blob 95087177f886b515724280917fbd776c70d25256: rank six impossible; the projected-rank-seven collision graph consists of K4 and cube components.
3. [Projected rank-seven exclusion](projected-rank-seven-exclusion-agent53.md), blob 6fa584e48ecd590b1dbae64e61fb7b796e4091df: original rank eight and all projected-rank-seven cases impossible. The XOR of S is zero; if s is nonzero exactly one factor XOR equals s.
4. The present terminal excludes the only remaining case: original rank seven, s nonzero in its affine direction L, projected rank six.

These steps use only the stated integer cover hypothesis, with no numerical rank-nine conjecture, external result, or floating-point certificate.

## Terminal proof

Translate S to contain zero; both original factor XORs are unchanged by translations because the factor sizes are even. Let H=G/<s> (order512) and K=L/<s> (order64). Choose linear complements so H is the direct sum of K and Q=G/L (order8). Write R for the projection of 1_S to K, including multiplicities. It is an integer nonnegative function of total mass16, with each weight 0,1,2. Let A_i,B_i be the projected factor weights on the K-fiber over i in Q, and x_i,y_i their masses (24 and 44 in total). All Walsh transforms below are unnormalized.

Since the projected factors have XOR zero and masses divisible by four, all their full Walsh coefficients U,V are divisible by four. The doubly-even projected evaluation property means every Rhat(h) is a multiple of eight. For nonprincipal characters h of K, the affine span is K, so |Rhat(h)|<16, hence Rhat(h) in {0,+8,-8}. For each extension of h to H, convolution gives U V=2 Rhat(h), since the projected constant part of r has only principal Fourier support. If Rhat(h)=+/-8, the product is +/-16 and the divisibility of U,V forces

    V = (Rhat(h)/8) U.

Inverting in the quotient-character coordinate, at fixed h, gives B_i_hat(h)=(Rhat(h)/8) A_i_hat(h) for every i. In particular x_i and y_i have identical parity, since any signed fiber sum has the parity of the ordinary mass. Such a nonzero h exists: otherwise R would be constant of value16/64, impossible for an integer function.

For h with Rhat(h)=0 the next Fourier identity is trivial; for nonzero Rhat(h) it follows from the same signed-fiber equality. Accounting for the principal coefficient separately and Fourier-inverting on K gives the two exact pointwise identities

    8 R*B_i - R*R*A_i = 2(y_i-2x_i) J_K,                 (1)
    8 R*A_i - R*R*B_i = 2(x_i-2y_i) J_K.

Indeed, off the principal character the first difference has transform zero, and its principal value is 128 y_i - 256 x_i; divide by |K|=64. No assumption of injectivity of S in H is needed here.

## The order-eight occupancy obstruction

On Q the projected representation function is 128 J_Q + 32 delta_0. Both x,y are 4-divisible in Fourier space since s lies in L. At every nonprincipal quotient character the Fourier factor product is32, so the two factors have magnitudes4 and8 with matching sign. Set g=x+y and f=y-x. Consequently

    ghat(0)=68,      ghat(h)=+/-12 (h nonprincipal),
    fhat(0)=20,      fhat(h)=+/-4  (h nonprincipal).

Modulo three, inversion gives 8 g_i = 68 mod 3, hence g_i=1 mod3. The parity equality proved above gives even g_i; thus g_i=4+6 k_i for a nonnegative integer k_i. This normalization yields

    sum k=6,  khat(h)=+/-2 off the principal,
    sum k^2=(36+7*4)/8=8.

Therefore exactly one k is two, four are one, and three are zero (squared-mass surplus is2). Exactly three fibers have g=4.

Likewise z=f/2 is integer, sum z=10, nonprincipal Walsh magnitudes2, and

    sum z^2=(100+7*4)/8=16.

Fourier inversion bounds each z between (10-14)/8 and (10+14)/8. Since it is integer, 0<=z<=3. At each of the three g=4 fibers we therefore have just the possibilities

    (x_i,y_i) = (0,4), (1,3), (2,2).                    (2)

The first two are impossible.

### No (1,3) fiber

A_i is a single point mass of weight1. Equation (1) shows every coefficient of a translate of R*R equals 8 times a nonnegative integer minus2. All coefficients are nonnegative, so each is at least6. But R*R has mass16^2=256, whereas its 64 coefficients would have sum at least384. Contradiction.

### No (0,4) fiber

Equation (1) gives R*B_i=J_K. Both functions are nonnegative integer weights, so this exact multiplicity-one tiling forces R and B_i to be indicators: an entry of weight at least two in either one, paired with a positive entry of the other, would make a convolution coefficient at least two. Thus S projects injectively into H and B in the specified fiber projects injectively as well.

Fix a splitting of G above H=K direct sum Q. Define sigma on K to be the signed projection of S, taking the sign determined by its s-coordinate; beta similarly on K for the original B-fiber at i. Both are supported exactly on the corresponding indicator. Since R*B_i=J_K, each coefficient of sigma*beta is +1 or -1.

For any character h of K write c=sigmahat(h). The original XOR of S is zero, as proved in step 3 from the cubic switching graph. Hence c is divisible by four, with |c|<=16. Its value for the high-character extensions (characters taking value -1 at s) is independent of the quotient-character coordinate. On each of these extensions the original factor transforms have product2c, and exactly one of the transforms is congruent to2 mod4, the other divisible by4, because precisely one factor XOR equals s.

If c is +/-4, +/-8, or +/-16, the factor of 2-adic valuation one has magnitude exactly2: the product is a signed power of two. The other factor is therefore a fixed signed scalar multiple of it for every extension of h (the ratio is c/2 or its reciprocal). Inverting over the quotient-character coordinate gives the same proportionality for the two high signed fiber transforms. Because x_i=0 the A-fiber signed transform is zero, so betahat(h)=0. For c=0 or c=+/-12 the product c*betahat(h) is automatically a multiple of3. We conclude that every Walsh coefficient of sigma*beta is divisible by3. Inversion over K of order64 (coprime to3) implies every coefficient is divisible by3. This contradicts the values +/-1 of the unique signed tiling.

### Final contradiction

By (2), all three g=4 fibers must have x=y=2 and z=0. The remaining five z-values retain mass10 and energy16. Yet the sum of their squared deviations from2 is

    16 - 4*10 + 4*5 = -4,

impossible. Thus the remaining projected-rank-six case is excluded, completing the proof.

## Formal checking scope

[AllOddTerminal53.lean](../sims/AllOddTerminal53.lean), blob 804a6531c42fbbab7a6d63ab01ae1bc2f10ceb49, checks the integer list mass/energy normalization, exact positive support count, residue and difference bounds, low occupancy classification, impossibility of 64 convolution coefficients at least six summing to 256, squared-deviation contradiction, and inverse-mod-three scalar terminal. Strict Lean 4.36.0-rc2 with --trust=0 and -DwarningAsError=true, followed by standalone leanchecker, passed locally with ten printed axiom reports, all standard propext, Quot.sound, or Classical.choice. Together with the earlier three formal companions this is 51 printed, checked declarations across four modules. The mathematical switching, affine geometry, Walsh inversion, and fiber convolution bridges remain analytic, not end-to-end formalized.

## Consequence for the split

The empty odd-excess branch is now closed. In the full rank-ten (24,44) problem, this is a branch exclusion, not yet nonexistence of the split. The earlier conditional exclusions for nonempty supports of size at most12 remain as stated; sizes16,20,24,28,32 are the next target, with their existing exact-certificate relaxations. Independent review is needed before elevating this new result to a reviewed theorem. No original-problem count change.
