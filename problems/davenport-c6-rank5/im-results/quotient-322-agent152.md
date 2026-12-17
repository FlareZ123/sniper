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

## Symmetric-square compression of the quotient-only pair stage

For `a=(a1,a2)` and `b=(b1,b2)` in `F_3^2`, define

    q(a,b) = (a1*b1, a2*b2, a1*b2 + a2*b1) in F_3^3,

and `B(u,v)=u1*v2+u2*v1+u3*v3`. Direct expansion gives the exact factorization

    Phi4(a,b,c,d) = B(q(a,b), q(c,d)).

This is kernel-checked by `four_form_pairing_identity` and `symmetric_square_norm_is_determinant_square` in `sims/SymmetricSquare152.lean` (the first identity is also present in `sims/SixCofactor152.lean`); the replay independently exhausts all 8^4 nonzero-vector quadruples. Algebraically, expanding `B(q(a,b),q(c,d))` yields the two pure products plus the four terms from `(a1*b2+a2*b1)(c1*d2+c2*d1)`, exactly the six degree-two coefficient terms of `Phi4`. Likewise `B(q(a,b),q(a,b))=2*a1*a2*b1*b2+(a1*b2+a2*b1)^2=(a1*b2-a2*b1)^2` in F3. Thus the twelve quotient-only identities depend on each six-tuple only through `(c,q(z0,z1))`, where `c=Phi4(z2,z3,z4,z5)`. The scalar total `s` is retained as a histogram attached to each key, not as part of the compatibility key.

The 23,280 ordered local six-tuples compress to **56 symmetric-square keys**: 16 at `c=0`, 20 at `c=1`, and 20 at `c=2`; maximum combined multiplicity is 648. The `c=1` and `c=2` layers each contain all 20 possible pair-symmetric vectors `q(a,b)`, while the `c=0` layer contains 16. The scalar supports are exact: all 16 `c=0` keys have only `s=1`; at `c=1`, 12 keys have both `s=0,1`, four only `s=1`, and four only `s=0`; at `c=2`, 12 have both and eight only `s=1`.

Enumerating unordered compatible key pairs under `B(q,q')=c-1` gives **144 pairs**: 72 at `c=1` and 72 at `c=2`. The 20 `q` vectors split under the induced `GL_2(3)` action into three orbits: 12 from independent pairs (`det(a,b) != 0`), four from equal pairs `q(a,a)`, and four from opposite pairs `q(a,-a)`. The induced action is kernel-checked to be equivariant with `q`, and `B` is kernel-checked to be `GL_2(3)`-invariant. The orbit cardinalities, disjointness, and exhaustive union are also kernel-checked in `sims/SymmetricSquareOrbits152.lean`. The `q` map from unordered vector pairs has fiber sizes 2 on the independent orbit, 2 on the equal-pair orbit, and 1 on the opposite-pair orbit; these representative counts and their `GL_2(3)` invariance are kernel-checked in the same file. The `c=0` layer omits exactly the opposite-pair orbit; the `c=1,2` layers contain all three. The self-pairing `B(q,q)` takes value 0 on the eight dependent-pair vectors and 1 on the twelve independent-pair vectors, in agreement with the Lean identity `B(q(a,b),q(a,b))=det(a,b)^2`.  The total edge counts `|B=0|=72`, `|B=1|=72`, `|B=2|=66` on unordered q-pairs are kernel-checked in `SymmetricSquareOrbits152.lean`; hence the 144 compatible q-key pairs are not merely a Python census. The compatibility graph has these orbit-pair counts (orbit order independent/equal/opposite): for `B=0`, `(ind,ind):12`, `(ind,eq):24`, `(ind,opp):24`, `(eq,eq):4`, `(eq,opp):4`, `(opp,opp):4`; for `B=1`, `(ind,ind):36`, `(ind,eq):12`, `(ind,opp):12`, `(eq,eq):6`, `(opp,opp):6`. Restoring scalar histograms, multiplicities and both orientations reproduces exactly the full eight-entry `(c,s,s')` table and **50,932,800 ordered candidate pairs**. This symmetric-square stage is lossless for the twelve quotient-only equations but by itself leaves all 50,932,800 ordered candidate pairs. The global pure-set stabilizer below supplies a further exact quotient of those ordered pairs while preserving all 192 incidence identities. Equivariance of the additional 216-by-51 lift system under this action remains to be established. The local affine stabilizer has the exact normal form `(x,y,z) -> (x+a*y+b*z+t, y, z+c*y)` and is isomorphic to `D_8 x C_2`; its action on the four residual positions factors through the natural order-eight dihedral group. This alone does not permit independent local quotienting. Exhaustively testing all `16^3=4096` triples of local stabilizers against the full 192 ordered complementary seven-set pairs gives the exact global incidence-preserving subgroup: `((a,b,0,t_0),(a,b,0,t_1),(a,b,0,t_2))`, with common `a,b` and `t_0+t_1+t_2=0`. It is elementary abelian `C_2^4`, not `D_8^3`. The 64 XOR triples split into 16 orbits of size four, indexed by their even-parity `y`- and `z`-coordinate triples (their `x`-parity is always zero); equivalently, the 192 seven-set identities split into 48 orbits of size four. This is an exact symmetry reduction of the entire 192-identity incidence family, not a proof of inconsistency of the remaining lift equations. Reproduction: `sims/stabilizer_322.py`, `sims/stabilizer_322_group.py`, and `sims/stabilizer_322_global.py`. The 16-element group action and exact orbit decomposition are kernel-checked in `sims/GlobalOrbits322.lean` (Lean 4.36.0-rc2, `--trust=0`, no `sorry`).

The 3+2+2 pure set `P={0,1,2,8,9,16,17}` has an order-eight stabilizer inside `C_2^4`. On each two-pure block, order the six nonpure positions as `[4,5,2,3,6,7]`; the subgroup acts by independent swaps of the three pairs `(z_0,z_1)`, `(z_2,z_3)`, `(z_4,z_5)`. The two blocks are coupled: if block 1 swaps by `u=(u_0,u_1,u_2)`, block 2 swaps by `phi(u)=(u_2,u_0+u_1+u_2,u_0)`. This is a diagonal `C_2^3` action. It preserves the six-cofactor solution set, scalar total, 56-key signature, and the complete 192-identity incidence family. The 23,280 ordered local six-tuples form 3,960 orbits (sizes 1:48, 2:432, 4:1,368, 8:2,112). Applying the coupled action to the 50,932,800 compatible ordered tuple pairs gives exactly **6,479,424 orbits**, with sizes 1:576, 2:23,040, 4:190,080, 8:6,265,728; the weighted orbit sizes sum back to 50,932,800. This is a factor-7.8607 reduction in representatives. It is exact for the quotient/cofactor/incidence candidate set; it is not yet asserted for any extra labeled rows or columns of the 216-by-51 lift system. Reproduction: `sims/pairfree_322_global_orbits152.py`.

Reproduction: run `python sims/quotient_322_signature152.py` from the problem directory after `six_cofactor152.py` is available. The script asserts the symmetric-square factorization on all 8^4 quadruples, local partition witnesses, the 56-key support, 144 compatible key pairs, and the exact weighted pair table.

## Reproduction

`../sims/quotient_322152.py` reconstructs the 192 seven-set pairs, verifies the `(3,4)/(3,3)` incidence pattern and the four mixed triples, enumerates all 720 five-atoms and all 23,280 locally admissible six-tuples, and reproduces the pair-count table. It uses exact arithmetic over `F_3` and the cofactor implementation in `six_cofactor152.py`.

Lean additionally kernel-checks the algebraic implication from the 12 quotient-only equations to `c_1=c_2=c`, all four `p_T=2/c`, and `m=c-1`, for every assignment in `F_3^7`.

The four-form pairing identity

`Phi_4(a,b,c,d) = q_1(a,b)q_2(c,d) + q_2(a,b)q_1(c,d) + q_3(a,b)q_3(c,d)`,

where `q_1(a,b)=a_x b_x`, `q_2(a,b)=a_y b_y`, and `q_3(a,b)=a_x b_y+a_y b_x`, is also kernel-checked for all 9^4 input quadruples in `sims/SixCofactor152.lean`. This identity exposes the mixed coefficient `m` as a bilinear pairing of the symmetric-square coordinates of the two first-pair projections.


## Independent Burnside verification of the coupled-orbit count

The 6,479,424-orbit count has now been independently recomputed by Burnside's lemma, without using the stabilizer-intersection orbit-size calculation. Encode the three pair swaps in the first six-tuple by (g\in C_2^3); the second block is acted on by the coupled element
\[
\phi(u_0,u_1,u_2)=(u_2,u_0+u_1+u_2,u_0).
\]
For each (g), enumerate the exact local tuples fixed by (g) and by (phi(g)), retain their ((c,q)) signature and scalar-total multiplicities, and count compatible ordered pairs using (c=c'\in\{1,2\}) and (B(q,q')=c-1). The exact fixed-point census is:

| (g) | (phi(g)) | fixed first tuples | fixed second tuples | fixed ordered candidate pairs |
|---:|---:|---:|---:|---:|
| 0 | 0 | 23,280 | 23,280 | 50,932,800 |
| 1 | 6 | 2,448 | 336 | 112,320 |
| 2 | 2 | 2,448 | 2,448 | 537,408 |
| 3 | 4 | 336 | 2,448 | 67,392 |
| 4 | 3 | 2,448 | 336 | 67,392 |
| 5 | 5 | 336 | 336 | 5,184 |
| 6 | 1 | 336 | 2,448 | 112,320 |
| 7 | 7 | 48 | 48 | 576 |

The fixed-pair counts sum to **51,835,392**, so Burnside gives
\[
\frac{1}{8}\sum_{g\in C_2^3}|\operatorname{Fix}(g)|
=\frac{51,835,392}{8}
=6,479,424.
\]
This independently agrees with the prior stabilizer-intersection calculation. Reproduction: `sims/pairfree_322_burnside152.py`. The result validates the orbit count for the quotient/cofactor candidate set; it does **not** establish equivariance of the additional 216-by-51 lift system and does not exclude the (3,2,2) branch.


## Exact stabilizer-subgroup distribution

The same exact local histograms permit Möbius inversion on all 16 subgroups (H\le C_2^3). Let (F(H)) be the number of ordered candidate pairs fixed by every element of (H), and (E(H)) the number whose stabilizer is exactly (H). Then
\[
F(H)=\sum_{K\supseteq H}E(K),\qquad
E(H)=F(H)-\sum_{K\supsetneq H}E(K).
\]
Because (C_2^3) is abelian, every point in an orbit has the same stabilizer (H), and such an orbit has size (8/|H|). The nonzero exact-stabilizer classes are:

| Nonzero elements of (H) | (|H|) | ordered pairs with exact stabilizer (H) | orbit size | orbits |
|---|---:|---:|---:|---:|
| (arnothing) | 1 | 50,125,824 | 8 | 6,265,728 |
| ({1}) | 2 | 88,704 | 4 | 22,176 |
| ({2}) | 2 | 493,056 | 4 | 123,264 |
| ({3}) | 2 | 43,776 | 4 | 10,944 |
| ({4}) | 2 | 43,776 | 4 | 10,944 |
| ({5}) | 2 | 2,304 | 4 | 576 |
| ({6}) | 2 | 88,704 | 4 | 22,176 |
| ({1,2,3}) | 4 | 21,888 | 2 | 10,944 |
| ({1,4,5}) | 4 | 1,152 | 2 | 576 |
| ({2,4,6}) | 4 | 21,888 | 2 | 10,944 |
| ({3,5,6}) | 4 | 1,152 | 2 | 576 |
| ({1,2,3,4,5,6,7}) | 8 | 576 | 1 | 576 |

All other order-two and order-four subgroups have zero points with that exact stabilizer. The resulting orbit-size histogram is (8:6,265,728; 4:190,080; 2:23,040; 1:576), summing to 6,479,424. This refines the earlier orbit-size-only census and identifies the precise stabilizer types. The exhaustive subgroup-lattice inversion is included in `sims/pairfree_322_burnside152.py`.


## Kernel-checked pure-set stabilizer action

`sims/GlobalOrbits322.lean` now also checks the 3+2+2 pure-set stabilizer itself. Within the 16-element global incidence group, the stabilizer has order 8 and satisfies (t_0=a). In each two-pure block, the six nonpure positions ordered as ([4,5,2,3,6,7]) are acted on by three independent pair swaps; all eight swap codes occur in each block. The two codes are coupled by
\[
\phi(u_0,u_1,u_2)=(u_2,u_0+u_1+u_2,u_0),
\]
and Lean checks that (phi) is bijective and involutive. The file passed local Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`. This kernel-checks the group action used by the quotient-orbit computation; it still does not establish equivariance of the additional 216-by-51 lift system.


## Additional simultaneous (GL_2(3)) symmetry: 135,158 orbits

The local cofactor candidate set has a second exact symmetry: apply any (A\in GL_2(3)) simultaneously to all six vectors in each block. Invertibility preserves nonzero vectors, zero sum, and rank two. Exhaustive checks over all 48 matrices and all local tuples verify that the quartic (Phi_4), the cofactor solution set, and its scalar total are preserved. The symmetric-square signature transforms equivariantly, and its bilinear pairing (B) is invariant; the script checks this on every vector quadruple. This value action commutes with the position-pair swaps. Therefore the candidate-pair set carries an action of
\[
G=C_2^3\times GL_2(3),\qquad |G|=384.
\]

Burnside is evaluated over the eight pair-swap elements and the eight conjugacy classes of (GL_2(3)), whose sizes are (1,1,6,6,6,8,8,12). Only three classes contribute fixed candidate pairs:

| (GL_2(3)) class | class size | nonzero fixed-pair counts by swap element (g=0,\ldots,7) | sum per matrix |
|---|---:|---|---:|
| identity (I) | 1 | 50,932,800; 112,320; 537,408; 67,392; 67,392; 5,184; 112,320; 576 | 51,835,392 |
| scalar (-I) | 1 | only (g=7: 9,216) | 9,216 |
| non-scalar involutions (eigenvalues (1,-1)) | 12 | (g=5:256, g=7:4,416) | 4,672 |

The other 34 matrices have zero fixed candidate pairs for every (g). Hence the product-group fixed-point sum is
\[
51,835,392+9,216+12(256+4,416)=51,900,672,
\]
and
\[
|X/G|=51,900,672/384=\mathbf{135,158}.
\]
Equivalently, on the 6,479,424 (C_2^3)-orbits, the (GL_2(3))-fixed orbit counts are 6,479,424 for (I), 1,152 for (-I), 584 for each of the 12 non-scalar involutions, and zero for the other 34 matrices; their Burnside average is ((6,479,424+1,152+12\cdot584)/48=135,158). This is a further factor-47.94 reduction from the pair-swap orbit set and a factor-376.84 reduction from the 50,932,800 raw ordered candidate pairs.

Reproduction: `sims/pairfree_322_burnside152.py`. As before, this is a quotient-stage candidate symmetry result. It does **not** yet prove that the full 216-by-51 lift system is equivariant under (C_2^3\times GL_2(3)); that is the next critical proof obligation.
