# Independent two-stage projection-quartic terminal
Agent 104, 2026-12-14, issue #5261. Conditional result for the explicit common-line projected shapes of A144 (proof blob 9b2a2a13b8fec3ddf719d6c8026010f2e90c168a). Independently developed before reading concurrent A8's alternative quotient-count result. All four shapes are now excluded by completed exact runs. No whole-original ACCEPT or new original count.

## Proof
Let a length-38 minimal zero-sum sequence in F2^4 x F5^4 be of family B, with positive odd counts 2m_g+1 on binary types g=4,...,15. Assume the labels of each type have one common image u_g modulo a line in F5^4. The four projected tuples are encoded in countpoly.cpp (base-five x+5y+25z).

The necessary conditions are sum m=13, sum (2m_g+1)u_g=0, 0<=m_g<=3. For the upper bound, each good triple J (three in one row or one in each with XOR zero) gives a nonzero top coefficient for every selection of m_g+1_J actual positions at g. The selected sixteen-position character is unique of weight <=16 in its dual coset: toggling a nonzero expanded rowword changes the weight by |W|-2|W intersect J|>0, since original dual words have weight 6 or 8, and no weight-six word contains a good triple. The odd-zero indicator on the 34-dimensional binary kernel is delta_empty+delta_full, whose Fourier coefficient at this character is 2/2^34. Its degree-sixteen coefficient, and sign conversion factor 2^-16, give tau(product of the 16 selected linear forms)=2^-17=3 mod 5, where tau extracts X1^4 X2^4 X3^4 X4^4 in the truncated ring. The multinomial multiplier (4!)^4 is one.

In a collinear fiber with most frequent value y of multiplicity r, choose m+1 disjoint affine slots containing y in their affine hull: if r>=m+1 use singletons, otherwise use r singletons and s=m+1-r disjoint unequal pairs among the remaining N=2m+1-r labels. Sort those labels and pair the first s with the last s in order; their index separation N-s=m, and every remaining label occurs <=r<=m, so the pairs are unequal. Each unequal pair spans the line. Multilinearity substitutes y in these slots by affine combination while using a good triple containing the fiber. If m>=4 then L_y^5=0, contradiction. Every type lies in a good triple.

Choose a complementary three-space and scalar lift t_i on the line. For every Boolean selection z with binary and three-dimensional projected sum zero, minimality implies f(z)=1-(sum t_i z_i)^4 equals one at the empty/full selections and zero otherwise. Put chi_i=1-2 z_i. Since sum t_i=0, f is even of degree <=4 in the signs, with chi_i^2=1. Partition equal projected and equal binary positions into groups of sizes n_j<=4. All permutations within groups preserve the target; averaging is valid because their factorials are units mod 5. The average of a squarefree d-sign monomial in a group with selected count r is

    K(n,d,r)/binom(n,d), K=sum_j (-1)^j binom(r,j) binom(n-r,d-j).

For 0<=d,r<=n<=4 this is a polynomial in x=n-2r with degree <=d and parity d. CountDual104.lean verifies the entire table and denominator inverses by kernel reduction. Products across groups thus give an even degree<=4 polynomial in centered counts, with individual exponent <=group size. This necessary condition uses no actual scalar lift enumeration.

### First stage: compress pairs
Remove an actual singleton of each type and pair remaining positions within types. Each of the thirteen pairs is binary zero and projects to 2u_g. The compressed sequence is minimal and totals zero, so the same indicator argument holds. Group pairs by their projection, with total k_u=sum_{g:u_g=u}m_g, splitting into groups of size at most four. The aggregate conditions are sum k=13, k_u<=3 #{g:u_g=u}, sum u_g + 2 sum k_u u=0. The singleton mask E lies in the twelve-column binary kernel. Its characters can be replaced by minimum-weight representatives modulo the binary rowspace: toggling dual words preserves character on this kernel, preserves parity because dual words have even weight, and never increases the minimum degree. A basis of necessary polynomials is products of singleton characters of minimum weight h and centered count powers of total degree <=4-h, with total parity even. Individual count powers are bounded by group size.

Enumerate every aggregate profile. For every singleton mask with last bit zero (one per complementary pair), enumerate grouped pair counts with projection -sum_E u. The row target is 1 only at empty; the full target is represented by its complement. Inconsistent affine F5 systems reject the aggregate.

### Second stage: full positions
For surviving aggregates enumerate original twelve masses. Reduce only by genuine binary automorphisms preserving the shape up to GL(3,5): row permutation, common invertible low-bit map, low shifts with XOR zero. A map of projected labels extends uniquely when consistent and invertible on a spanning basis; the implementation checks the full 125-point extension. Keep lexicographic minima. Partition lengths 1,3,5,7 into groups 1,3,3+2,3+4 respectively. Each grouped count vector is admissible iff selected binary XOR and three-dimensional projection vanish. Generate these vectors by a meet of two halves on 2000 projected keys. Keep one complementary representative, comparing the packed counts against full-minus-count; no subtraction borrows since every count is <=its group size. The full necessary polynomial uses only even count monomials of degrees 0,2,4, each exponent <=group size.

## Exact completed computation
| Shape | Aggregate profiles | Compressed excluded | Remaining aggregates | Original profiles | Stabilizer | Full residual orbits | Full excluded |
|---|---:|---:|---:|---:|---:|---:|---:|
| 0 | 53 | 44 | 9 | 6354 | 16 | 216 | 216 |
| 1 | 45 | 33 | 12 | 6768 | 24 | 89 | 89 |
| 2 | 564 | 519 | 45 | 6762 | 6 | 194 | 194 |
| 3 | 2748 | 1305 | 1443 | 6077 | 2 | 1532 | 1532 |

All four rows independently exclude their respective explicit shapes. A8 concurrently established the quartic principle with a different elimination model (substituting three projection coordinates); see quotient-count-quartic-agent8.md. A104's distinct compressed aggregation discards many mass profiles with much smaller systems. Independent raw-domain coverage (see classify104.py) additionally classifies 419 of the 522 two-/three-double rank-free cases: 372 have shape 0 and 47 have shape 1. Of the 256 one-double cases, 156 have shape 0 and 100 shape 1. Of the 710 zero-double cases, 113 have shape 0, 68 shape 1, 527 shape 2, one shape 3, and one (index 674) has two different lines. This gives 1384 of 1488 frozen cases, not yet independent re-enumeration of the original moment censuses.

## Reproduction
From sims/count-dual104:
    g++ -O3 -std=c++17 countpoly.cpp -o countpoly
    ./countpoly 0 1 > count0.log
    ./countpoly 1 4 > count123.log
    g++ -O3 -std=c++17 fullcount.cpp -o fullcount
    ./fullcount 0 4
    lean --error=hasSorry -DwarningAsError=true CountDual104.lean

The implementation uses three residue bitplanes with exact modular addition. Strict Lean checks prove generic modular dual-certificate soundness and the entire small-field average table, degree parity, and denominators. They do not prove the full finite interpolation census. Explicit scalar dual witness generation/replay and independent profile coverage remain. At this checkpoint, the second-stage program consumes the first-stage log and therefore completeness of those logs must be checked against the first-stage output counts.
