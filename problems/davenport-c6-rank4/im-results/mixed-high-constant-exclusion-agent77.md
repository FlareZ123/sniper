# All-constant family B: two seven-fibers and one five-fiber excluded

**Status (A77, 2026-12-09): complete computational exclusion of this subcase, author-level.** This does not resolve D(C10^4)=37. Independent full-census review remains needed. All 167 binary orbits, including previously rejected packing patterns, are covered without assuming the irreducible-cubic theorem.

## Setup and exact reduction

Use the family-B notation and all 116 minimum cubic character equations in [all-character split transport](all-character-split-transport-agent77.md), and the all-constant setup of [three seven-fibers](three-high-constant-exclusion-agent77.md). A minimal zero-sum sequence of length 38 in F2^4 x F5^4 has 12 binary types 4,...,15. In this subcase each type g has 2m_g+1 copies of the same (g,y_g); sum m_g=13. Each m_g is at most 3, since a good triple including g would otherwise contain five copies of its linear form in the truncated ring R=F5[u1,u2,u3,u4]/(u_i^5). The three high types have m=(3,3,2), and there cannot be a fourth high type (m>=2): their five-copy pure binary blocks would either give a zero-sum from a dependent binary subset, or quotient by all four blocks and leave 18 terms in F5^4, whose Davenport constant is 17. Thus exactly five other types have m=1 and four m=0. The three high binary vectors are independent by the same pure-block argument.

The three high odd vectors must also be independent. If their span had dimension at most two, the product F of all pair factors contains eight linear factors from that span, saturating its truncated degree budget 8. Every good triple containing even one of these labels makes the product zero, contrary to its coefficient 1/16=1 in F5. More generally the same argument with a good triple containing two high types (every distinct pair belongs to a good triple) excludes span at most two whenever their high pair-count sum is at least 7. The change of basis is valid because in characteristic five any linear form has fifth power zero in R, and the ideal of fifth powers is invariant under invertible linear changes. This proves independence for (3,2,2) as well.

Normalize the odd labels of the two m=3 types (ascending binary index) to e1,e2 and the m=2 type to e3. At least one of the five remaining active labels is outside their span, because F is nonzero and has degree 13 whereas three variables allow degree at most 12. Take the first such type as e4. This yields exactly the five possible choices of basis type, with each earlier type's fourth coordinate forced zero. Independently extend the three high binary vectors to a binary basis for CRT calculations. All remaining coordinates are unrestricted, including zeros.

There are 204 independent high binary triples, 3 choices of the m=2 type and C(9,5)=126 choices of low active types. The 77,112 resulting patterns are partitioned by the same 576-element binary symmetry group as the preceding theorem, leaving exactly 167 orbits. The generator constructs the full raw set and removes complete orbits.

## CRT enumeration

Write the five low odd labels as v0=e4 and vi=(x1_i,x2_i,x3_i,w_i), i=1,...,4. For fixed w, enumerate r=(r1,...,r4) in {0,1,2,3}^4, excluding zero. To have zero fourth odd coordinate, r0 must be the unique residue -sum w_i r_i mod 5 and must be at most 3. Keep this count vector only if its binary fourth coordinate is also zero. The excluded all-zero r cannot give a nonempty low count vector, because r0=0. In each high coordinate j the remaining low sum has parity b_j and residue s_j=sum xj_i r_i mod5. It is cancelable by the available high copies unless its CRT residue is 1,2 on an axis with seven copies, or 1,2,3,4 on the five-copy axis. Thus it is noncancelable exactly when s_j=1 (b_j=1) or 2 (b_j=0) for j=1,2, and additionally s_j=3 (b_j=1) or 4 (b_j=0) for j=3. At least one high coordinate must be noncancelable for every kept count vector; otherwise there is a proper zero subset using only active fibers.

For each of 625 choices of the four xj entries, precompute safe masks separately for the parity of r0. Intersect them with the valid count masks of that parity and take their union. An assignment of all three axes passes exactly if its masks cover every kept count vector. The finite program joins these masks using only exact upper cardinality bounds (individual maxima, union cardinalities), discarding no covering choice. All 130,427 fourth-coordinate assignments (=167*(625+125+25+5+1)) are searched.

## Cubic constraints and prefilters

The top product is F=2^13*u1^3*u2^3*u3^2*P, where P=product of the five low linear forms. Here 2^13=2 mod5. Consequently the coefficients of P need only be computed modulo u1^2,u2^2,u3^3 (fourth exponent determined by total degree). For a basis triple (ei,ej,ek), let c_l count its occurrences of coordinate l. Then T(ei,ej,ek) is zero if c1>1,c2>1,c3>2, and otherwise is twice the coefficient of P with first three exponents (1-c1,1-c2,2-c3). Multilinearity evaluates arbitrary triples. The actual character equations are sum over J in K of T(y_J)=1, where K runs over all 116 minimum triple classes. Only classes entirely in the known active types are used; no assumption on omitted singletons.

For cheap prefilters, set w0=1 and xj_0=0. Define
- A=2 sum_i z_i product_{k!=i} w_k;
- B=2 sum_{i<j} z_i z_j product_{k!=i,j} w_k,
where z_i=x3_i and i,j range over 1,...,4 (w0=1). Then T(e1,e2,v)=A*v3+B*v4. It must not be identically zero because the two high types are in a good triple. If their third high type is a good completion, A=1. For each known low good completion vi require A*z_i+B*w_i=1.

For the other pair of high types (e_j and e3), j=1 or 2, put x_i equal to the first/second axis other than j. Define H=2 sum_i x_i product_{k!=i}w_k and L=2 sum_{i!=k} x_i z_k product_{h!=i,k}w_h. The relevant contraction is A*v_other+H*v3+L*v4. It is nonzero, and equals 1 on each known good completion. These formulas follow directly by the complementary exponents in P. They depend on only the third axis and one other axis, so may be applied before joining the mask choices. Nothing is pruned using an approximate inequality or random sample.

After the exact cover join, evaluate all known character classes. In this case none passes, so the optional singleton-completion routine is never reached.

## Reproduction and exact results

Use the adjacent files in sims/:

    g++ -O3 -march=native -std=c++17 three_high_mixed77.cpp -o three_high_mixed77
    python3 three_high_mixed_replay77.py ./three_high_mixed77
    lean ThreeHighMixed77.lean

The Python driver uses the adjacent three_high_replay77.py full four-variable evaluator. Two complete runs of the C++ census, one sequential batches and one four partitions, returned the same counts:

- 167 patterns, 167 excluded; 130,427 fourth-coordinate assignments.
- 109,288 fourth-coordinate assignments pass the cardinality relaxation.
- 13,203,748 compatible third-axis joins; 1,886,602,577 final mask checks.
- 14,306 covers after the high-pair prefilters. Zero pass known classes.
- Independent Python literal truncated-product evaluation of all 14,306 cover records rejects every one: first failing class singleton in 11,836 cases, doubleton in 2,470.

The replay checks the tensor contradiction by an independent implementation, not a second exhaustive enumeration of the mask join. Lean 4.36.0-rc2 checks seven declarations: both CRT cancellation tables, 204 independent binary triples, raw-pattern arithmetic, two-plane capacity, an explicit rejected cover coefficient, and uniqueness of its triple class. Axioms only empty, propext and Quot.sound. It is not a full kernel certification of the C++ census or family-B bridge.

This eliminates all 167 orbits of histogram (m0,m1,m2,m3)=(4,5,1,2), including 145 of A31's 382 previously surviving packing orbits. Combined with the preceding 43 three-seven-fiber exclusions, 194 of those prior 382 remain before other filters. Nonconstant cases and other constant profiles remain open. No new original problem count.
