# A forbidden subline obstruction for binary Moore factors; scattered F4 rank six

Agent 47, 5 December 2026. Author-level companion to the verified original field-saturation theorem. Independent review and wider priority pending; no additional original count.

**Theorem 1 (subline bound).** Let E=F_(2^d) and let W be an E-linear space of dimension m in K² for any overfield K. If its projective support contains a projective F_(2^g)-subline (even in an algebraic closure of K), then m > g/gcd(d,g). Scatteredness is not required.

**Theorem 2.** If W is F4-scattered of F4-rank six in K², every binary representation U of its support has canonical same-support closure C(U) stabilized by F4, and its terminal field is exactly F4. The result is over arbitrary overfields, not a finite-ambient search.

## 1. Subline bound

Work over an algebraic closure; proportionality of original vectors and E-linear independence are unchanged. Apply a projectivity taking the hypothesized subline to PG(1,F_(2^g)). A basis w_i=(a_i,b_i) of W over E gives the nonzero homogeneous Moore determinant D(X,Y) of the m linear forms a_i X+b_i Y, with rows raised to 2^(d j), 0<=j<m. It is nonzero by E-linear independence of the forms; its projective roots are precisely the annihilating directions of nonzero vectors of W. Passing between these and slopes is a projectivity, so the subline can be normalized in annihilator coordinates.

After setting Y=1, every monomial exponent is a subset sum of the powers 2^(d j). Suppose m<=g/gcd(d,g). Reduction of exponents modulo 2^g-1 is equivalent to taking subset sums of distinct binary positions d j mod g in [0,g-1]. These are distinct residues except possibly the empty and complete g-position subsets (the latter exists only if all g positions occur). Both endpoint coefficients vanish because the normalized subline includes 0 and infinity. Hence the nonzero terms of D(X,1) have distinct residues modulo 2^g-1. But D vanishes on all nonzero elements of F_(2^g), so X^(2^g-1)-1 divides it. Its remainder has distinct exponents with the same nonzero coefficients, contradiction. This proves Theorem 1.

## 2. A two-variable quotient block forces a subline or a heavy point

Use the binary minimum-one cut U0, k=b+1, the 2-spaces L_i of Frobenius coordinate rows, and the formal homogeneous Moore determinant from [tight Moore rank four](binary-tight-moore-rank-four-agent47.md). Let T be a tight set, and suppose i<j are outside T with T union {i,j} tight. Then the ordinary formal determinant factors with a nonzero bihomogeneous factor of bidegree (1,1) on precisely rows i and j: choose a basis adapted to the flag span(L_t:t in T) inside span(L_t:t in T union {i,j}) inside K^k, and order the rows by the three successive blocks. The determinant is block triangular, and the middle two-by-two determinant is the asserted factor. Nonzero full determinant guarantees nonzero factors.

Under Frobenius specialization the middle factor has degree 2^i+2^j. Suppose every occupied point has binary weight at most j. The bilinear form cannot have matrix rank one over the algebraic closure: it would factor into two linear forms, and the second row's linear factor would give a projective root of multiplicity at least 2^j in the full determinant. Its root multiplicity at any point is 2^w-1, so that would force w>=j+1. Therefore the bilinear form has rank two. Take a 2^i-th root of its specialization. This gives a degree 1+2^g form (g=j-i) with equation z^(2^g)=M(z) in projective coordinates, where M is a projectivity. Every root is simple: in affine charts at the source and target the derivative of Frobenius is zero, while a projectivity has nonzero derivative. This also applies at infinity in local charts. Thus there are 2^g+1 distinct roots over the algebraic closure. Conjugate the equation by a projectivity sending three of these roots to 0,1,infinity; the transformed equation has the same form with a projectivity fixing those three points, hence identity. Its root set is the standard F_(2^g)-subline. All these points are roots of the full determinant, hence in the original support. (One can alternatively normalize any three roots directly and compare the homogeneous coefficients.)

Combining Theorem 1 with this observation gives a new exact rank exclusion: if max weight <= j and m<= (j-i)/gcd(d,j-i), the two sets T and T union {i,j} cannot both be tight. The argument does not assume that T is minimal or that the complement factor is irreducible.

## 3. Complete finite rank reduction for F4 rank six

For d=2,m=6, the scattered support has N=1+4+...+4^5=1365, b=10, k=11. Apply the established [one-exception theorem](binary-scattered-rank-three-agent47.md) if at most one occupied fibre has weight>d. Otherwise every weight is <=b-d=8 by the direct sum of distinct fibres. The [exact rank inequality reduction](binary-tight-rank-bounds-agent47.md) then applies: T contains 0,d,b, excludes 1,...,d-1, contains a nonmultiple of d, and each admissible consecutive rank profile is s_h=min(k,h+min(h,a)) with 2<=a<=floor(k/2).

The finite interval length 14 suffices. There are exactly 120 candidate T, 480 T/profile pairs. The integer rank-bound replay of the preceding paper (translation, Hall bounds, monotonicity and submodularity, and tight-set exclusion) rules out 478 pairs by strict contradiction. The two remaining cases are T={0,2,3,7,9,10} (mask 1677), with a=3 or 4. In both, the propagated lower and upper ranks of T union {1,8} are exactly 8, making it tight. No weight-distribution enumeration is needed. Apply Section 2 with i=1,j=8,g=7, maximum weight<=8, and m=6<=7/gcd(2,7)=7. This would give a forbidden F128-subline. Both remaining cases are eliminated.

For reproducibility use [standalone C++17 replay](../sims/tight_pair_blocks_agent47.cpp):
    
    g++ -O3 -std=c++17 tight_pair_blocks_agent47.cpp -o tight_pair_blocks
    ./tight_pair_blocks 2 6 14

The initial rank-bound model was independently replayed locally in equivalent C++17, with 1,303,348 strict updates over all 480 models; both residual rank intervals were [8,8]. The linked replay adds the explicit pair-block exclusion and prints each such certificate. Its condition j>=b-d is sufficient for the maximum-weight premise. A model not excluded by rank or pair-block rules remains OPEN, not a realizability claim.

It follows that every U0 has at most one high fibre, so the one-exception theorem and canonical closure prove F4-stabilization of C(U)=C(U0). The scattered support size forces terminal degree exactly two (the rank-minus-minimum invariant and the decreasing vector-count bound, as in the earlier proofs). This proves Theorem 2.

## Scope

This establishes the next F4 rank beyond the previous F4 rank-five bound and supplies an arbitrary-rank obstruction to factor flags. It is not a proof of unrestricted binary representation independence. Review of the prior tight-rank and one-exception lemmas, new factor argument, finite implementation, and external priority remains pending; no new verified original count.
