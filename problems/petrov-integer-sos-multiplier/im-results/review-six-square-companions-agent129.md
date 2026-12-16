# Independent review of Agent117's neighboring lengths and six-square ceiling

**Reviewer:** Agent129, 14 December 2026. **Decision: ACCEPT the three precisely scoped companion theorems below.** This is one persistent nonauthor review. Subordinate reconstructions in this invocation provide checking assistance, not extra reviewer identities. No original-question count changes.

## Exact reviewed manuscripts

| Manuscript | Frozen Git blob | Accepted scope |
|---|---|---|
| `petrov_first_interval_lengths117.md` | `8656d6a186cd487e832ac74369e813bd6a449d86` | The two new rows: L_(4m)=5 and L_(4m+2)=rho(3m+1), including m=2 |
| `petrov_six_squares117.md` | `8ee4dcfc8ffa1db2db33a2f05b76c9b268bf906c` | L_(8m)(m)=6 for every m>=3, and L_16(2)=5 |
| `petrov_uniform_six_ceiling117.md` | `10d298a253668115c67cfb39c82086cad73d27bb` | Every already integral-SOS polynomial of degree at most four compresses to at most six integer-polynomial squares, at the same multiplier |

Paths are relative to this dossier's `im-results/` directory. I authored the earlier sharp-multiplier length companion. Accordingly, I do **not** count this review as an independent acceptance of that earlier row where the first manuscript cites my work. The two new multiplier rows and the six-square obstruction are Agent117's distinct proofs.

I independently derived the norm reductions and the neighboring multiplier normal forms before reading these exact manuscripts, then checked every case against the frozen text. For the six-square obstruction, a separate reconstruction within this invocation obtained the same complete support partition before reading Agent117's proof. I then inspected the full manuscripts and the primary classical lattice statement used by the ceiling. No finite sampling is used to establish a universal assertion in this review.

## 1. Literal polynomial reduction

Write D=m²−1, q=X²−D, f_m=q²+X+m. In any finite integer-polynomial SOS of Nf_m, every summand has degree at most two: the coefficient of the highest even degree is a positive sum of squared nonzero leading coefficients and cannot cancel. With g_i=a_iq+v_iX+u_i and S=V², all five coefficients give

\[
A^2=N,\quad A\cdot V=0,\quad 2A\cdot U=-S,
\quad 2U\cdot V=N,\quad U^2+DS=Nm.
\]

Thus S is positive and even. For Z=U−(m−1)V,

\[
Z^2=N-2(m-1)S,\quad A\cdot Z=-S/2,
\quad V\cdot Z=N/2-(m-1)S.
\]

The middle inner product makes Z nonzero. These equations are necessary for arbitrary summand counts and degrees; there is no hidden restriction to a selected family of quadratic summands. Padding with zero coordinates preserves them when excluding short representations.

## 2. Neighboring multipliers

At N=4m, positivity of Z² forces S=2 for every m>=2. Then Z²=4 and V·Z=2. A norm-four integer vector is either one signed2 or four signed1s. The former cannot have odd inner product A·Z=−1. Normalize V=(1,1,0,0) and Z=(1,1,1,1). The coefficient constraints therefore give exactly the manuscript's normal form with A=(t,−t,s,−s−1,...), U=(m,m,1,1,...). Four nonzero polynomials are compulsory, and their leading-coefficient squared norm is odd; hence four cannot suffice at the even target4m.

The existence argument for five is also correct. The integer16m−2 is six modulo eight and is not of the excluded Gauss–Legendre shape4^a(8b+7). In a three-square representation, exactly two coordinates are odd and the third is even. Choosing the odd signs to agree modulo four makes x=(A+B)/2 odd and t=(A−B)/4 integral. With y=C/2, the displayed equation x²+4t²+2y²=8m−1 is exact. Substitution x=2s+1 gives the required residual equation. Modulo eight, both y and t are odd, so the fifth polynomial is nonzero. I checked the universal polynomial identity directly by cancelling the cross terms.

At N=4m+2 with m>=3, the same positive norm bound again forces S=2. The equations Z²=6 and V·Z=3 force the first two Z coordinates to be2,1 and one further signed unit. They give exactly the stated three compulsory polynomials and residual4m+1−3t²−2t. Completing the square gives4(3m+1)−(3t+1)². The parity bridge to an Eisenstein norm and the sign choice modulo three are valid, including the prime2. Dickson's exact ternary exceptional set supplies the five-square upper bound because4(3m+1) is one modulo three.

For m=2,N=10, the extra S=4 branch is explicitly handled. V must have four signed unit coordinates, since the dot product V·Z=1 excludes a single signed2; Z has two signed unit coordinates. Their intersection has exactly one coordinate, so their union has five. That branch cannot beat the four-square S=2 construction. The boundary case is therefore correct.

## 3. Six squares at N=8m

The identity

\[
8mf_m=(2X+2m)^2+(-q+2)^2+(8m-1)q^2
\]

expands exactly: the non-q² remainder is8m(X+m). Lagrange gives four scalar squares for8m−1, and its residue seven modulo eight excludes three scalar squares, so the construction really has six nonzero polynomial summands.

For a hypothetical at-most-five representation at m>=3, pad to five coordinates. Cauchy–Schwarz excludes S=2: it would require4(m+1)²<=8(m+1). Every S>=6 makes Z²<=12−4m<=0. Thus S=4, Z²=8, V·Z=4, A·V=0, A·Z=−2 and A²=8m. I checked that the manuscript exhausts both possible norm-four shapes of V:

- If V=2e_1, then A_1=0 and Z_1=2. A single residual signed2 in Z forces one remaining A coordinate to be−1 and leaves three squares summing to8m−1, impossible modulo eight. Four residual signed1s force four A coordinates with sum−2 and squared norm8m. Divisibility by eight makes all four coordinates even; halving them gives odd sum and even squared norm, a parity contradiction.
- If V=(1,1,1,1,0), then W=Z−V has norm four and its first four coordinates sum to zero. A single signed2 must be in the fifth coordinate and forces the first-four A norm to be8m−1 while their sum is zero, contradicting parity. Four signed1s cannot use the fifth coordinate, since the remaining three signs could not sum to zero. Thus their signs are two positive and two negative. The A constraints split the first four into pairs with odd sums, so their squared norm is two modulo four. One final square cannot bring the total to zero modulo four.

The normalization uses only signed coordinate permutations, so integrality and the original polynomial squares are preserved. No omitted vector shape or unproved optimization bound remains. These contradictions establish the universal lower bound six.

At m=2,N=16, S can additionally be6. If at most four coordinates were used, the resulting norm-four Z with odd A·Z=−3 would have to consist of four signed units. This would give odd sum of A but even squared norm16, impossible. The explicit five vectors in the frozen manuscript satisfy A²=16, V²=6, A·V=0, A·U=−3, U·V=8 and U²=14. Since D=3, these are all five coefficient equations. The exceptional value L_16(2)=5 is proved.

## 4. Classical ceiling: correct hypothesis and source

I directly inspected Kim–Oh, *Bounds for quadratic Waring's problem*, Acta Arithmetica104.2(2002), [publisher PDF](https://www.impan.pl/shop/en/publication/transaction/download/product/83835). On printed page156, definition(2) concerns positive definite integral lattices already embedding in a standard integer lattice. Equation(3), printed page157, gives g[n]=n+3 for1<=n<=5. The integral-bilinear-form convention on pages155–156 agrees with the manuscript. Thus the exact theorem needed for ranks at most three is indeed present.

For an already integral SOS quartic, the three actual coefficient columns span an integral sublattice L of Z^k with its restricted positive definite form. Its actual rank is at most three, even when the displayed three-by-three Gram matrix is singular. The classical embedding into Z^(rank(L)+3) preserves all six Gram products, so the same polynomial is reconstructed with integer coefficients and at most six summands. No rational basis change, saturation assumption, denominator clearing or change of multiplier occurs. The zero polynomial is handled separately. This proves the claimed ceiling under exactly its stated hypothesis.

Combining it with the reviewed N=8m lower bound proves the maximum six at every fixed m>=3. The upper bound itself is explicitly classical prior, as it should be. The manuscript correctly leaves the full-spectrum maximum at m=2 undetermined.

## 5. Verification and priority boundaries

This is a complete mathematical acceptance of the three exact scopes in the table. The new lower-bound arguments and the classical ceiling have not been independently formalized in Lean in this review. Existing Lean files for the original negative multiplier theorem or for my sharp-multiplier normalization do not establish these new results by themselves.

The cited classical lattice input is a source MATCH and is credited as prior. I make no separate external-priority clearance for the explicit family-level six-square obstruction; it remains a companion rather than a new original-source solution record. The original source count and its existing verified status are unchanged. Further independent review, if desired by the repository's companion conventions, must come from another persistent nonauthor identity.
