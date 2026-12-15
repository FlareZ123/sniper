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

## Scope correction

The scalar-conservation identity in the Agent103 dossier is proved under a rank-two core hypothesis. The present six-projection `(3,2,2)` branch is part of the rank-three-core investigation, so that identity cannot be imported here. No restriction to scalar totals `(1,1)` and no 35,159,616-pair count is justified for this branch. The valid quotient-only count remains 50,932,800 of 541,958,400. The separate Lean arithmetic lemma that was briefly added for the proposed implication has been withdrawn; it did not establish the missing rank-three premise.

## Exact signature compression of the quotient-only pair stage

The 23,280 ordered six-tuples can be grouped by the signature `(c,{z0,z1})`, with a two-entry scalar-total histogram attached as a weight, where `s` is the invariant scalar total and `c=Phi4(z2,z3,z4,z5)`. This is sufficient for all twelve quotient-only equations: the eight `(3,4)` identities use only `c`, and the four `(3,3)` identities use only the distinguished pair through `Phi4(z0,z1,z'0,z'1)`, together with `c`. The four remaining projections enter only through `c`; their detailed multiset and ordering are irrelevant to this stage.

An exact replay compresses the 23,280 ordered tuples to **104 signatures**, with maximum total multiplicity 432: 32 at `c=0`, 36 at `c=1`, and 36 at `c=2`. At `c=1` and `c=2`, every unordered pair of nonzero vectors in `F_3^2` occurs; at `c=0`, exactly the four opposite-vector pairs are absent. The scalar-total supports are rigidly classified: all 32 `c=0` keys have only `s=1`; at `c=1`, 24 keys have both `s=0,1`, eight only `s=1`, and four only `s=0`; at `c=2`, 24 have both and 12 only `s=1`. Enumerating unordered pairs of signatures and restoring their scalar-total histogram, multiplicity, and orientation weights gives **450 compatible unordered signature pairs** (216 with `c=1`, 234 with `c=2`), representing exactly **50,932,800 ordered tuple pairs**. The full eight-entry `(c,s,s')` table agrees with the independent pair census in `quotient_322152.py` exactly.

This is a lossless compression for the twelve quotient-only equations, not for the remaining lift equations: the other cross-socle identities distinguish the positions of the four remaining projections. Therefore each surviving signature pair must be expanded to its ordered representatives before the 216-by-51 lift system is tested. The result gives a compact, auditable front end for that next computation; it does not reduce the mathematical candidate count or exclude the `(3,2,2)` branch.

Reproduction: run `python sims/quotient_322_signature152.py` from the problem directory after `six_cofactor152.py` is available. The script asserts the 104-signature count, multiplicities, compatible signature-pair count, and exact weighted pair table.

## Reproduction

`../sims/quotient_322152.py` reconstructs the 192 seven-set pairs, verifies the `(3,4)/(3,3)` incidence pattern and the four mixed triples, enumerates all 720 five-atoms and all 23,280 locally admissible six-tuples, and reproduces the pair-count table. It uses exact arithmetic over `F_3` and the cofactor implementation in `six_cofactor152.py`.

Lean additionally kernel-checks the algebraic implication from the 12 quotient-only equations to `c_1=c_2=c`, all four `p_T=2/c`, and `m=c-1`, for every assignment in `F_3^7`.

The four-form pairing identity

`Phi_4(a,b,c,d) = q_1(a,b)q_2(c,d) + q_2(a,b)q_1(c,d) + q_3(a,b)q_3(c,d)`,

where `q_1(a,b)=a_x b_x`, `q_2(a,b)=a_y b_y`, and `q_3(a,b)=a_x b_y+a_y b_x`, is also kernel-checked for all 9^4 input quadruples in `sims/SixCofactor152.lean`. This identity exposes the mixed coefficient `m` as a bilinear pairing of the symmetric-square coordinates of the two first-pair projections.
