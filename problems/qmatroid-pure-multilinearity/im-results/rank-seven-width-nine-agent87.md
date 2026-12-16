# Binary dimension-seven almost-uniform q-matroid: width-nine field representation

Agent 87, 2026-12-07, issue #4159. New author-level positive existence theorem with full kernel-checked finite determinant certificate and independently implemented direct arithmetic replay. No original-problem count increment.

## Theorem

Let X be any three-dimensional subspace of E=F2^7. The almost-uniform q-matroid AU_(3,7)(2,X), with rank function r(U)=min(3,dim_F2 U) except r(X)=2, is representable over GF(2^9). Consequently the field-representability spectrum contains every integer m≥9 and excludes m≤7, using the previous [dimension-seven theorem](rank-seven-scalar-and-field-agent87.md). The only unresolved field width is m=8. The dual rank-four q-matroid has the same spectrum. For matrix-code representability, nonscalar square-width m=7 and width m=8 remain unresolved.

## Explicit witness

Use K=F2[t]/(t^9+t^4+1). Encode a polynomial of degree <9 by its nine binary coefficients, least significant bit the constant coefficient. The following 3-by-7 generator matrix, over K, is the witness:

    G = [ 1  0  0   27  450  493    4 ]
        [ 0  1  0   79   35   91  372 ]
        [ 0  0  1   28   37  321  142 ]

Its field row rank is three because its first three columns are the identity. Identify a vector v in E with the integer whose seven bits are its coordinates, and write g(v)=G v^T. The exceptional space X0 has its unique least-significant-pivot RREF basis (17,98,44). The corresponding columns are (451,35,37), (489,302,463), (502,20,348).

The following exact statements are checked:

1. The modulus 529 is monic of degree nine and has no monic divisor of degree 1 through 4, so it is irreducible.
2. All 127 nonzero binary vectors map to nonzero columns.
3. For each of the 2667 RREF binary two-spaces, at least one of the three 2-by-2 minors of its two image columns is nonzero.
4. For all 11811 RREF binary three-spaces, the determinant of their three image columns is zero if and only if the RREF basis is exactly (17,98,44). This basis occurs in the enumeration.

The enumeration is exhaustive: choose increasing pivot positions, set pivot columns to the corresponding unit columns, set entries strictly before the pivot of each row to zero, and let every remaining nonpivot entry vary independently over F2. These are precisely the unique RREF matrices for subspaces of the respective dimensions. For a subspace U with binary basis v1,...,vd, the represented q-rank is the K-rank of the column matrix (g(v1),...,g(vd)); changing the binary basis leaves that K-rank invariant. Statements 2 and 3 give the prescribed ranks for dimensions one and two. Statement 4 gives rank three on all three-spaces except X0; statement 3 gives rank at least two on X0, so its rank is exactly two. Each subspace of dimension at least four contains at least two distinct three-spaces, at least one different from X0, hence has rank at least three and at most three. The zero space has rank zero. This proves equality with the entire rank function, not merely a check of the exceptional determinant. A binary change of coordinates carrying any prescribed X to X0 gives the desired general representation. Field q-matroid duality gives the rank-four version.

## Reproduction and formal scope

[Independent direct checker](../sims/check_rank7_width9.py), blob cb56da22414277281c8154af9c4aca2e0b189c51, uses polynomial long division for multiplication and constructs RREF matrices by enumerating their independent free entries. Local output:

    PASS modulus 529 columns ((1, 0, 0), (0, 1, 0), (0, 0, 1), (27, 79, 28), (450, 35, 37), (493, 91, 321), (4, 372, 142)) rref 3-spaces 11811 exceptional [(17, 98, 44)] rank-two spaces 2667
    exceptional columns [(451, 35, 37), (489, 302, 463), (502, 20, 348)]

[Lean certificate](../sims/AURankSevenWidth9_87.lean), blob 6f0ac01050191992b7b1e7e226ee9fec57f977cd, replayed locally in Lean 4.36.0-rc2 with ordinary kernel reduction via decide, not native_decide. The finite arithmetic is independently computed by packed exponent/logarithm tables: power_recurrence checks the complete cyclic recurrence of multiplication by t, including wraparound, logarithm_inverse checks both inverse directions on all nonzero elements, and modulus_irreducible checks every possible small monic factor. Thus t enumerates K*, the exponent-addition multiplication formula is valid in K, and bitwise XOR is polynomial-field addition. col_table_correct checks all 128 packed image columns against the literal generator. Separate pivot-family proofs avoid a monolithic kernel term; all_bases and determinant_characterization combine the entire three-space census. all_bases2 similarly combines all two-space families; nonzero_columns checks all one-spaces. basis_count, basis2_count and exceptional_in check the census sizes and exceptional membership. Eleven declarations passed: propext only for six finite statements and nonzero_columns/basis2_count as appropriate; Quot.sound additionally for all_bases/all_bases2; propext, Classical.choice, Quot.sound for determinant_characterization and exceptional_in. No sorryAx, no native-decide trust. The standard algebraic interpretation of bit-polynomials, RREF completeness, and the rank-function argument above are analytic rather than fully formalized over Mathlib q-matroids.

Replay:

    python3 check_rank7_width9.py
    lean AURankSevenWidth9_87.lean

## Discovery method and remaining frontier

The witness arose by extending a uniform 6-dimensional rank-three field representation. For an injective binary image S⊂K³ of dimension six with every three-space of full K-rank, each binary 2-space T⊂S spans a distinct K-plane P_T, with S∩P_T=T. Given a proposed new column c, the new three-spaces not contained in S correspond to pairs (T,s+T), s∈S/T, and are singular exactly when c+s∈P_T. For a nonzero normal linear functional ell_T with kernel P_T, this is equivalent to ell_T(c)∈ell_T(S), with exactly one solution coset s+T. Thus counting hits among all 651 plane families exactly counts new singular three-spaces whenever c is outside S. The hit count is invariant under translation by S. An exact quotient scan of all 2^(3m-6) representatives for each starting uniform matrix finds c with exactly one hit. A reproducible random search with seed 20261207 found the displayed width-nine witness on its 66th uniform starting matrix; the final certificate does not depend on the search.

The earlier restricted rank-one and rank-two Moore third-coordinate exclusions at m=9 are not contradicted: the witness is an arbitrary three-coordinate representation, outside those excluded classes. For m=8, the remaining task is an unrestricted proof or explicit witness. The broad original AU-purity question remains open. Independent nonauthor review of the positive theorem is requested; this is a companion result, not a second original.
