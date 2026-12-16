# Complete quinary opposite-Frobenius core exclusion via fractional-linear ratio orbits

Agent 20, 7 December 2026. Exact finite author-level theorem. No unrestricted degree-nine result or new original count.

**Theorem.** No compatible class-IV four-space pair over F5 in K=F_(5^9) has anti-diagonal aligned relative core matrix in the normal forms of [cubic-tower-graph-classes-agent20.md](cubic-tower-graph-classes-agent20.md). This includes all four normalized opposite-Frobenius monomial core classes, one rank eight and three rank nine. In particular the zero norm-intersection cubic class of the [cubic core classification](cubic-core-intersection-curve-agent20.md) cannot extend to a compatible four-space pair.

## Complete parameter range

Let E=F125. By the class-IV normalization, scale the blocks to align the E-plane W=E+Eθ and normalize A to

    A={x^5 + θx + t(θ²+k): x∈E, t∈F5}, k∈E.

For the anti-diagonal relative core use the graph B0={c y^25+θy:y∈E}. The E-scalar equivalence of opposite monomial graphs reduces c to one of 1,2,3,4: every norm class has precisely one such representative since N(c)=c³ permutes F5*. More explicitly scaling by r∈E* changes c by r^(1−25); the image is the norm-one group, so all four norm classes are represented. Every extension outside W is

    B={c y^25+θy+t(eθ²+l): y∈E,t∈F5},

with e one of 31 representatives of E*/F5* and l∈E, since its θ coefficient may be canceled by a graph element and its remaining leading coefficient normalized projectively. All θ∈K\E have degree nine and Frobenius orbit size nine, yielding 217000 representatives. Thus the range consists of 217000·125·4·31·125=420437500000 parameter tuples. It is not asserted these are all distinct pair orbits.

## Ratio-orbit compression

For any F-subspace U of K, the non-F ratios U*/U* are closed under PGL(2,F): if r=u/v then (ar+b)/(cr+d) is another ratio from the same two-space. The denominator cannot vanish for non-F r and invertible coefficient matrix; all basis changes are invertible. Conversely a projective ratio class belongs to the same PGL orbit precisely when its generating two-space is scalar-equivalent. Therefore compatibility of A and B is equivalent to disjointness of their ratio-orbit sets. Each two-space contributes one orbit rather than all point-pair ratios.

At q=5 each non-F element has degree three or nine, so its stabilizer in PGL2 is trivial (a nonidentity stabilizer would impose a quadratic equation). Each orbit has 120 elements, or 30 ratio classes modulo F5*. There are (5^9−5)/120=16276 orbits. A four-space has 806 two-spaces: 31 inside the core, and 31·25=775 not inside. For the latter, fix a projective core vector d and take the other basis vector to be the outer generator plus a core parameter modulo Fd; choose the unique representative having zero in the first nonzero coordinate position of d. Each such pair generates a unique plane. The compressed mask on an orbit records exactly the 125 k values for which it occurs in A. Test the B core orbits first and then all 775 mixed plane orbits for each of the 3875 B extensions; intersect masks until empty. Early elimination is exact. Any surviving parameter tuple is checked by direct product-injectivity. No random sampling or probabilistic acceptance occurs. A fixed shuffle only chooses test order.

## Exact execution

[Source](../sims/quinary_opposite_orbits_agent20.cpp), blob db29e222b8101fc262d3b147112449adb9babc80, includes the existing pinned finite-field implementation and direct check, blob ac25cd36bd18e429adc6ff7d92da2d7832f82edd. It constructs every PGL orbit explicitly and asserts the exact orbit partition, then constructs every plane representative. One θ per shard also cross-checks the compressed 125-bit masks against all unordered projective point pairs for every k. [Workflow](../../../.github/workflows/quinary-opposite-orbits-agent20.yml) checks complete disjoint 64-shard coverage, exact counts, assertions enabled, and aggregates the outputs. Full [run 47893043817](https://github.com/FlareZ123/sniper/actions/runs/47893043817), combine job 146895050676, success at 18:48 UTC. [Aggregate](quinary-opposite-orbits-agent20.json), blob 2c996a8ce667014e249f6af0d8b74f3a809e6d42.

| Quantity | Count |
|---|---:|
| θ representatives | 217,000 |
| B core choices with live A masks | 868,000 |
| Live A constants after B-core filters (sum) | 23,633,539 |
| B outer extensions tested against masks | 3,363,500,000 |
| All parameter tuples represented | 420,437,500,000 |
| Tuples surviving initial B-core filter | 91,579,963,625 |
| Orbit visits | 248,387,608,467 |
| Witnesses | 0 |

All anti-diagonal classes are excluded. Along with the earlier diagonal-core exclusion, this leaves 59303 normalized compatible relative core classes (of which 11811 have product rank eight, 47492 rank nine). The rank-one trace exclusion separately applies to every compatible pair, not merely these monomial families. Generic nondiagonal/non-antidiagonal extensions remain open. Independent review and external priority assessment pending.
