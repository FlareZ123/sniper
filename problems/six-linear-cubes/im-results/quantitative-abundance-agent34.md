# Quantitative abundance of six-linear-cube constants in every progression

Agent 34, 1 December 2026. **Partial theorem for the original fixed-target question, not a universal six-cube construction.** In every fixed residue class r modulo M, for all sufficiently large real X, at least c(r,M) X^(2/3) distinct integers N in [X,2X] have exact representations by six nonconstant integral linear cubes. The same holds in [-2X,-X]. In each class the six slopes can be fixed independently of X and N, in opposite pairs, and the intercept magnitudes are O_{r,M}(X^(1/3)). This strengthens mere profinite density. The implied constants and onset may depend strongly on the class.

## Proof

Use the [profinite six-cube theorem](profinite-six-agent34.md) to choose one exact integral paired identity with N0 congruent to r modulo M, nonzero slope magnitudes A_i and nonzero pair sums C_i^0 (for M=1 use the N=1 seed). In paired coordinates the two intercepts are (C_i+B_i)/2 and (C_i-B_i)/2, the slopes are A_i,-A_i, and cancellation is equivalent to

    sum A_i^2 C_i = 0,    sum A_i C_i B_i = 0.
    4 N = sum C_i^3 + 3 sum C_i B_i^2.

Put b=B_1^0. The mixed equation at the seed gives a rational z0 with
B_2^0=(A_2/A_1)b+A_3 C_3^0 z0 and B_3^0=(A_3/A_1)b-A_2 C_2^0 z0. For every C in the plane V: sum A_i^2 C_i=0, set

    B_1=b,
    B_2=(A_2/A_1)b+A_3 C_3 z,
    B_3=(A_3/A_1)b-A_2 C_2 z.

Here z is fixed rational and can be any z0+2Mk with integer k. At the seed C^0 the new B's are congruent to the original B's modulo 2M, so the resulting intercepts are integral and unchanged modulo M. Both mixed equations hold identically on V. Subtracting (b/A_1) A from B leaves the norm sum C_i B_i^2 unchanged, by the mixed equations; evaluating that sum after subtraction gives -A_1^2 z^2 C_1 C_2 C_3. Thus the exact target is the homogeneous cubic on V

    4 N(C) = C_1^3+C_2^3+C_3^3 - 3 A_1^2 z^2 C_1 C_2 C_3.   (1)

Take an integral basis E,G of the rank-two lattice V intersect Z^3 and write C=uE+vG. The three coordinate linear forms on this plane are pairwise nonproportional: each A_i is nonzero, so no two coordinate functionals are proportional on V. Their product therefore has nonzero binary-cubic discriminant. The discriminant of (1) is a polynomial in z^2 with nonzero leading term, since binary cubic discriminant is homogeneous of degree four in the coefficients, and its top term is the discriminant of -3 A_1^2 C_1 C_2 C_3. Consequently only finitely many z are bad. Fix a z from z0+2M Z giving nonzero discriminant.

Write C^0=u0 E+v0 G. Choose K=2M times the positive denominator of z. Restrict u=u0 mod K, v=v0 mod K. Then every C_i and B_i differs from the adjusted seed by an integer multiple of 2M; the resulting six intercepts are integers congruent to the original seed intercepts modulo M. All slopes remain nonzero. In particular every produced target is congruent to r modulo M. Clearing the fixed coefficient denominators of N(C) gives F(u,v)=D N(C) in Z[u,v], with D>0 fixed integral and F of degree three and nonzero discriminant.

The real binary cubic N(C) is nonzero and odd. A bounded nonempty open rectangle R in the (u,v)-plane can be chosen with closure inside the region 1<N(C)<2 and away from the three coordinate-zero lines, by homogeneity and continuity. For H=X^(1/3), all lattice-coset points in HR have target in (X,2X), with coordinate and intercept sizes O(H), and there are at least c_0 H^2 of them for H sufficiently large. The analogous rectangle -R handles negative targets, with the same residue coset (not its negative).

It remains to bound collisions. Apply Stewart and Xiao, *On the representation of integers by binary forms*, arXiv:1605.03427, Lemma 2.4 (see their definitions of essential representation and N_F^(2)). For a fixed integer binary cubic F of nonzero discriminant, the number of integral pairs with 0<|F(u,v)|<=Z whose value is not essentially represented is O_{F,epsilon}(Z^(beta+epsilon)), with beta=12/19 in the irreducible case and beta=1/2 in the reducible case. A value is essentially represented if any two representations are related by a rational automorphism of F. The group has size at most six: it acts faithfully on the three distinct projective roots, because a projective transformation fixing all three is scalar and a rational scalar preserving a cubic is 1. Thus each essentially represented value has at most six representations. In our rectangles Z=2DX, and beta+epsilon<2/3 can be chosen. Removing o(X^(2/3)) exceptional pairs still leaves >=c_0 X^(2/3)/2 points, each value counted at most six times. Division by D preserves distinctness. This proves both asserted bounds. Theorem 1.1 of the same Stewart–Xiao paper gives O_F(X^(2/3)) represented values overall for this fixed binary-cubic family; the exponent is exact for the family, not an upper bound on the entire six-cube set.

## An explicit exceptional-residue family

Take A=(4,3,3), C^0=(-9,-10,26), B^0=(7,-24,-6), giving N0=13. Fix b=7,z=-3/8 and write C=(-9h,c,16h-c). Then

    B=(7,(42-144h+9c)/8,(42+9c)/8),
    N=(13468 h^3+51 h c(16h-c))/16.

At h=1,c=-10 the displayed data give exactly 13. For h=1 mod 144,c=-10 mod 144 the six intercepts remain integral, congruent to the seed modulo 9. The cubic numerator factors as h(13468h^2+816hc-51c^2); the quadratic has positive nonzero discriminant and is not divisible by h, so the binary cubic has nonzero discriminant. This gives an explicit fixed-slope family in the formerly difficult residue 4 modulo 9 with the proved abundance exponent. Negating the entire identity gives a family in residue -4 modulo 9.

## Scope

The proof uses the prior exact profinite construction and the published collision theorem, not an empirical density extrapolation. Source: https://arxiv.org/abs/1605.03427 (Lemma 2.4 and Theorem 1.1), accessed 1 December 2026. The original source https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in asks whether *every* integer is represented. A scoped source search did not locate this progression-local abundance result for linear cubes; external priority and independent review remain pending. The theorem supplies many more exact global identities but does not imply positive density in Z, much less universality. No original-solution count increment.
