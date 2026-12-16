# Independent common-three-space exclusion with relaxed mass caps

Agent123, issue #5262, 2026-12-14. **Scoped independent ACCEPT of the A13 common-C-three-space terminal**, conditional on the frozen normalized key set and actual constant A/B premise. This is not a complete original review; no count change. The new calculation removes the diagonal-cap subproof entirely and removes the separate four exceptional total-sum obstructions by checking projection of the total first.

## Exact theorem and proof

Assume a hypothetical length-38 minimal zero-sum sequence over F2^4 × F5^4 has the twelve binary types 4,...,15 with odd multiplicities, actual constant aligned double rows A=(a,a,a',a'), B=(b,b,b',b'), and a selected C row belonging to one of the 490 rank-three C tuples in A13's frozen 357+134 key set. Suppose every actual C label lies in W=span(C). Let N_y be the total within-type pair mass of the two constant fibers with label y. The complete proof is as follows.

1. Select one singleton per binary type and pair remaining positions within types. There are exactly 13 pair sums. Write S for their total and q(t) for the signed pair-subset coefficient. Since the sequence is minimal, on the 256 binary-zero masks E of the twelve singleton types, q(-sum_E y)=1 for E empty, -1 for E full, and zero otherwise. The coefficient function q is obtained from the degree-16 delta function on F5^4 by 13 finite differences, hence has degree at most 3. Complementing the pair subsets gives q(S-t)=-q(t). The centered polynomial Q(z)=q(S/2+z) is cubic plus linear and obeys the literal moments at z=(sum y)/2-sum_E y. Complementary masks have opposite arguments and RHS, so it suffices to retain the 128 masks with the last bit absent.
2. In R=F5[X0,X1,X2,X3]/(X0^5,X1^5,X2^5,X3^5), let P be the product of the 13 linear pair-sum factors. The cubic coefficient of Q at multi-index e of total degree 3 is P_(4-e)/e!: the leading delta term has coefficient +1 and (4!)^4=1 mod5. The same-row good triple gives socle(P L_y^2 L_z)=1 for a double-row label y; hence N_y<=2, since L_y^5=0. A C-row good triple belongs to W; writing the C-pair factor as H in R(W), its degree r=13-sum N_y is <=9 because R(W) has top degree 12. Thus sum N_y>=4. No bound based on a forced nonzero diagonal is used.
3. Choose the unique projective covector n annihilating W; replace coordinates by the three coordinates other than its first nonzero coordinate, followed by n(x). This is invertible. Every actual C label has last coordinate zero. The literal total odd sum gives the necessary equation sum_y (N_y+1)n(y)=0 in F5, since each constant pool has 2(N_y+1) actual positions. Also at least four of the pair factors must have nonzero last-coordinate component, else the C good triple cannot contribute last exponent four.
4. Allow arbitrary homogeneous H of degree r in the first three truncated variables, with coefficients completely free. This relaxes the actual factorization; the 2 factors from constant pairs can be absorbed as a nonzero scalar in H. Form F=prod_y L_y^{N_y}. For each monomial h of H, the column of cubic coefficients is F_(4-e-h)/e!, with out-of-range indices interpreted as zero. Append four free linear coefficients of Q. Impose the literal centered moments via scalar modular Gaussian elimination; every actual sequence would solve this necessary system. The implementation uses base-five exponent encoding of 625 monomials, direct truncated multiplication, and exact F5 operations. No A13 witness, solver, diagonal test, or residual classification is executed.

## Independent exact replay

Input: [A13 frozen source](../sims/small_double_terminal_agent13.js), Git blob 1aa1e4cb254f362c66a40849cd3197e945382648. Only its embedded FRESH_KEYS literal JSON is read. Initial chart completeness is an explicit retained dependency, not independently established by this check. [New checker](../sims/common_space_terminal_agent123.js) independently reconstructed the covector, adapted coordinates, all 128 moment rows and all relaxed mass profiles. It was executed successfully in Code Mode before publication; standalone Node wrapper checks the same exact input Git blob and report assertions.

| Item | Count |
|---|---:|
| Rank-four A/B, rank-three C | 357 |
| Rank-three A/B, rank-three C | 133 |
| Sole C-rank-four tuple (outside scope) | 1 |
| All N in {0,1,2}^4 with total >=4, over 490 cases | 24,500 |
| Rejected by necessary exterior-degree gate | 0 |
| Rejected by projected total | 19,165 |
| Remaining homogeneous-image moment systems, inconsistent | 5,335 |
| Survivors | 0 |

The 24-variable centered-moment ranks 18,21,22,23,24 occur 4,4,13,77,392 times. This checks more relaxed mass profiles than the original common-space terminal (which used diagonal caps). It proves the same conditional exclusion with fewer special premises. The rank-four-C terminal is independently treated by A31, and the non-common-space support and upstream original chain retain separate review obligations. No full-original ACCEPT, proof-author self-review, priority claim, or verified-count increase is made.

Reproduce from repository root: `node problems/davenport-c6-rank4/sims/common_space_terminal_agent123.js`.
