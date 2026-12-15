# Quotient-only reduction for the rank-three `(3,2,2)` pure-label split

**Status: necessary conditions and exact finite census, not an exclusion.** This note addresses one canonical binary placement of the three-block rank-three pattern with respectively three, two, and two pure exterior labels. It does not yet cover all binary placement orbits, the linear lift system, or the full zero-sum-free subset constraints.

## Binary seven-set identities

Use the canonical pure-position set

`P = {0,1,2, 8,9, 16,17}`

in the three eight-position exterior blocks. Reconstruct the 192 complementary seven-set pairs `E_0[i], E_1[i]` by the `setup()` construction in `pairfree_rank3_ninepure129.cpp`. Among the 192 pairs, exactly 12 have at least three pure labels on both sides: eight have pure counts `(3,4)` and four have counts `(3,3)`. The other 180 do not give quotient-only equations on both sides.

The four triples occurring on a three-pure side are

- `T00 = (0,8,16)`
- `T01 = (0,9,17)`
- `T10 = (1,8,17)`
- `T11 = (1,9,16)`.

The eight `(3,4)` identities pair each of these triples with, once each, the four Q-projection positions `(12,13,14,15)` in block 1 and `(20,21,22,23)` in block 2. The four `(3,3)` identities pair `T00` with `T01`, and `T10` with `T11`; the four Q positions on the two sides are respectively `(4,5,6,7)` in the five-projection block and `(10,11,18,19)` across the two six-projection blocks.

For every five-term zero-sum atom in `F_3^2`, all five four-deletion coefficients `Phi_4` equal `1`. Lean kernel-checks this implication for all `9^5=59,049` ordered five-tuples (including non-atoms in the finite domain), and the independent exact enumeration checks all 720 ordered five-atoms. Write

- `c_1 = Phi_4(z_{1,2},z_{1,3},z_{1,4},z_{1,5})`,
- `c_2 = Phi_4(z_{2,2},z_{2,3},z_{2,4},z_{2,5})`,
- `m = Phi_4(z_{1,0},z_{1,1},z_{2,0},z_{2,1})`,
- `p_T = perm_3` of the three pure labels in `T`.

The eight `(3,4)` identities give `p_T c_1 = p_T c_2 = 2` for all four `T`. Hence `c_1=c_2=c` with `c in {1,2}`, and all four mixed pure-triple permanents are equal to `2/c`. The four `(3,3)` identities then give

`(2/c) * 1 + (2/c) * m = 2`,

so `m = c-1`. Thus the quotient-only necessary condition is exactly

`c_1 = c_2 = c in {1,2};  p_T = 2/c for all T in {T00,T01,T10,T11};  m = c-1`.

## Exact six-projection census and pair reduction

For each ordered six-tuple `z_0,...,z_5` of nonzero `F_3^2` vectors with total zero and rank two, form the cofactor matrix `M_ii=0`, `M_ij=Phi_4(z_k : k notin {i,j})`. Retain the tuple when `M a=2*1` is solvable. There are exactly 23,280 ordered tuples. Let `s=sum(a)` (the value is constant over the solution affine space) and `c=Phi_4(z_2,z_3,z_4,z_5)`. Their exact census is:

| `c` | `s=0` | `s=1` |
|---:|---:|---:|
| 0 | 0 | 4,992 |
| 1 | 1,728 | 7,344 |
| 2 | 1,152 | 8,064 |

For two six-tuples, the quotient-only mixed condition is `Phi_4(z_0,z_1,z'_0,z'_1)=c-1`, with the same `c` in both blocks. Grouping by their ordered first pairs gives the following exact ordered-pair counts:

| `c` | `(s,s')=(0,0)` | `(0,1)` | `(1,0)` | `(1,1)` | Total |
|---:|---:|---:|---:|---:|---:|
| 1 | 967,680 | 3,697,920 | 3,697,920 | 12,211,776 | 20,575,296 |
| 2 | 552,960 | 3,428,352 | 3,428,352 | 22,947,840 | 30,357,504 |
| **Total** | **1,520,640** | **7,126,272** | **7,126,272** | **35,159,616** | **50,932,800** |

Thus the quotient-only constraints retain 50,932,800 of the 541,958,400 raw ordered pairs of locally admissible six-tuples (9.3979%). This is a substantial finite reduction, but it is not an exclusion: the remaining pairs still need the pure-vector conditions, all linear lift equations, the remaining nonlinear socle identities, and the full zero-sum-free support test. Other binary placement orbits also remain to be checked.

## Global scalar conservation sharpens the pair census

The pair-free three-block socle system has the independent scalar invariant

    s1 + s2 + s3 = 1 in F_3.

For the block with three pure exterior labels, the five nonpure projections form a five-term atom. The five four-deletion coefficients are all 1, and its local scalar identity is the sum of the five deletion coefficients weighted by the five core coordinates, equal to 2. Hence s1=2.

For each of the two blocks with two pure labels, the six-projection cofactor system is exactly the one classified in the six-orbit note: every solution has scalar total si in {0,1}. Substituting s1=2 into the global invariant gives s2+s3=2 modulo 3. Since both totals are 0 or 1, this forces s2=s3=1. This is a proof-level consequence of the inherited global identity and the exact local classifications, not a heuristic filter.

The exact pair table therefore reduces to its (s,s')=(1,1) entries. For common four-form value c=1, there are 12,211,776 pairs; for c=2, there are 22,947,840. The total is 35,159,616 rather than 50,932,800: 15,773,184 pairs (30.96%) are eliminated before any of the remaining cross-block lift equations are solved. The quotient_322152.py replay now asserts both exact restricted counts. This still leaves a large candidate set and does not exclude the (3,2,2) placement.

The arithmetic implication and the five-atom scalar-sum deduction are kernel-checked in sims/ScalarTotals152.lean with Lean 4.36.0-rc2, --trust=0, --error=hasSorry, and warnings-as-errors. The six-tuple premise si in {0,1} is supplied by the already kernel-checked canonical_six_projection_partition theorem in sims/SixCofactor152.lean.

## Reproduction

`../sims/quotient_322152.py` reconstructs the 192 seven-set pairs, verifies the `(3,4)/(3,3)` incidence pattern and the four mixed triples, enumerates all 720 five-atoms and all 23,280 locally admissible six-tuples, and reproduces the pair-count table. It uses exact arithmetic over `F_3` and the cofactor implementation in `six_cofactor152.py`.

Lean additionally kernel-checks the algebraic implication from the 12 quotient-only equations to `c_1=c_2=c`, all four `p_T=2/c`, and `m=c-1`, for every assignment in `F_3^7`.

The four-form pairing identity

`Phi_4(a,b,c,d) = q_1(a,b)q_2(c,d) + q_2(a,b)q_1(c,d) + q_3(a,b)q_3(c,d)`,

where `q_1(a,b)=a_x b_x`, `q_2(a,b)=a_y b_y`, and `q_3(a,b)=a_x b_y+a_y b_x`, is also kernel-checked for all 9^4 input quadruples in `sims/SixCofactor152.lean`. This identity exposes the mixed coefficient `m` as a bilinear pairing of the symmetric-square coordinates of the two first-pair projections.
