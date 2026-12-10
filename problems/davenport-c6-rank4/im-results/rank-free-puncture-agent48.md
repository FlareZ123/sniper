# Agent 48: rank-free punctured moment interpolation and exact character transport

2026-12-10, #4309. **Independent acceptance of the literal cubic/quartic character reduction; new rank-independent endpoint-domain theorem.** This is an upstream proof checkpoint for the conditional C10^4 candidate, not an original-problem ACCEPT. The finite applications to both existing one-/zero-double label censuses now succeed even without any rank condition on the replacements; see section 4.

## 1. Compression and the complete top cubic equations

In binary family B every original type g=4,...,15 has odd multiplicity. For a minimal length-38 atom over F2^4 x V, V=F5^4, choose one singleton y_g from each type and pair the remaining 26 positions within types. The compressed sequence with 12 singleton terms (g,y_g) and 13 zero-binary pair sums a_i is minimal, because a nonempty proper zero subset lifts to one of the original positions. In particular the 13 pairs are zero-sum-free, and S=sum_i a_i=-sum_g y_g.

Define q(t) as the coefficient of X^t in prod_i(1-X^a_i) over F5[V]. Each factor acts by a finite difference, decreasing the total degree of the initial coefficient delta(t)=prod_j(1-t_j^4) by at least one, so deg q<=3. Complementing the pair subset gives q(S-t)=-q(t). The centered Q(v)=q(S/2+v) has only odd total degrees, because a polynomial of degree <5 in each coordinate is uniquely determined by its field evaluations (successive univariate interpolation). Thus Q(v)=T(v,v,v)+L(v), with T symmetric trilinear; 6 is invertible. This does not assume full rank or any label equalities.

Let C be the kernel of the 12 literal binary columns. The dimension is 8, since columns 4,...,15 span F2^4; the all-one word belongs to C. For E in C, minimality makes q(-sum_E y)=1 at the empty mask, -1 at the full mask, zero elsewhere. Equivalently Q(sum_g chi_g y_g/2) is delta_empty-delta_full, chi_g=(-1)^(g in E). The coefficient of this right side on each odd character of C is 2/256. Characters indexed by subsets restrict identically precisely when their masks differ by a dual row word. Expanding the centered cubic on signs, the coefficient of a triple of distinct positions is (6/8) T(y_i,y_j,y_k). All terms of degree <=3 with repeated positions become degree one. The dual minimum nonzero weight is six, so a triple has no lower representative; equal degree-three reps differ by a dual word of weight six. Therefore the sum of T over each triple class is 1, since (6/8)=(2/256) in F5.

In the 3 rows A,B,C indexed by low two-bit indices H, a weight-six word selects one 2-point coset of a common nonzero low functional in each row, and the 3 coset bits sum to 1. A weight-eight word selects two entire rows. Hence:
* G1: same-row triples have singleton classes, value 1.
* G2: cross triples of low XOR zero have singleton classes, value 1.
* G3: if low XOR is t!=0, the class consists of the three simultaneous low translates h!=t. Each has XOR t xor h!=0. Including the unique remaining good triple, the four translates have total T-value 2.
* G4: for pair i,i xor d in row X and singleton k in row Y, let ell_d(k)=0 on {0,d} and 1 elsewhere, s=ell_d(i). The complementary class member is the Y singleton k xor d and the pair in remaining row Z with coset bit 1 xor s xor ell_d(k). Their two T-values sum to 1.

There are exactly 220 triples, 116 classes: 28 singletons, 72 doubles, 16 triples. The singleton character is unique among degrees <=3, so its coefficient is a nonzero constant 1/128. Expansion shows it is the same odd polynomial in each label y_g (the coefficient is L(y_g)/2 + 3 sum_h T(y_g,y_h,y_h)/8 - T(y_g,y_g,y_g)/4). Thus no label is zero or opposite another. G1 also forces unequal proportional labels within a row impossible (use the other two row positions). A constant row would force all cross values 1 by G2, contradicting G3 (4!=2). These necessary conditions hold for every compression, regardless of radical or singleton span.

The independently authored [CharacterClasses48.lean](../sims/CharacterClasses48.lean), blob eb0f32fb6950db2a72ab2be79c98bb089522b1e0, enumerates literal 4-bit columns, proves the dual weights and all 220 character class equalities, every minimum weight, the 28/72/16 census and equality of the literal XOR kernel test with dual orthogonality for all 4096 masks. It checks all Fourier constants modulo 5. All nine printed declarations are kernel-checked (propext only or no axioms), Lean 4.36.0-rc2, wall 4m40.72s, exit 0. No native axiom or sorry.

## 2. All 61 avoiding classes at every deleted type

Delete one compressed pair a originally belonging to type g. Let q_a be the signed coefficient function for the other 12 pairs, deg<=4, centered even P(v)=q_a((S-a)/2+v). On the original 12-column binary kernel its values at -sum_E y are delta_empty, including zero at the full mask, because every selected original subset omits the removed pair. This yields the original 256 even interpolation equations.

Keep one of the removed pair's actual endpoints as a thirteenth singleton and omit the other. The 13-column code, with g duplicated, still has rank four, kernel dimension nine. The proper original subsequence is zero-sum-free. On this binary kernel q_a evaluated at negative selected singleton sums is exactly delta_empty, whose every Fourier coefficient is 1/512.

For a minimum triple class K in the 12-column code avoiding type g in every representative, append one g-copy (new or old) to each representative. The minimum degree<=4 class in the 13-column code consists exactly of these appended quartets. To prove this with the new copy, a base dual word w with w(g)=0 preserves the copy and only acts on the triple. If w(g)=1, its enlarged weight is |w|+1. Toggling it in the quartet yields weight 3+|w|-2|J intersect w|. For |w|=8 this is >=5, and for |w|=6 it is >=5 unless J subset w; that latter case would give a complementary minimum triple containing g, forbidden by the avoidance hypothesis. Hence all and only the stated quartets. There are 55 triple classes touching g (choose 2 of 11; two representatives in one class cannot share g because their XOR would have weight <=4), so 116-55=61 avoiding classes. Swapping the two identical binary columns preserves the class proof and allows the original singleton instead of the new endpoint.

The degree-four squarefree monomial coefficient in q_a(-sum z_h Y_h) is the corresponding fourth alternating finite difference, and substituting z=(1-chi)/2 gives multiplier 1/16. Thus the sum of the fourth differences over K is 16/512=3 in F5. If the centered polynomial's quartic is C_4(v,v,v,v) with symmetric 4-linear C_4, the difference equals 24 C_4(y_g,y_J). Hence
    sum_(J in K) C_4(y_g,y_J)=2
in F5 (24*2=3). Equivalently with the unnormalized product-top quartic C_i=tau(F_i L_u L_v L_w L_z), the right side is 3, not 2. This distinction matches the A44 vs A79 normalizations.

The same Lean file checks all 12*61 augmented class equalities literally, including absence of lower representatives, and both scalar conversions. This independently accepts the upstream all-class transport required by the A44 lifted rank-three gate, A29/A103/A79 quartic domains and the Director's unique-quartet subcase. No assumption of existence of any pair split is made beyond using a real pair in the hypothetical atom.

## 3. New theorem: direct endpoint domain from a punctured polynomial

For a fixed compressed singleton tuple y and a position g, retain the other eleven labels and write U=sum_(h!=g) y_h. Any actual label z at type g may be selected as the singleton, with the remaining even count re-paired. Its compressed signed coefficient polynomial q_z has degree<=3 and obeys q_z(S_z-t)=-q_z(t), S_z=-U-z.

Let A_g be the affine space of all degree<=3 polynomials q in four variables over F5 satisfying the 128 equations
    q(-sum_(h in E) y_h) = 1 if E empty, 0 otherwise,
for binary-zero masks E not containing g. All 128 arguments and right sides depend only on the fixed eleven labels. There are 35 monomials of degree<=3. The puncture domain is
    D_g = {z in F5^4: some q in A_g has no even-degree terms after shifting by c=S_z/2}.
This is a necessary domain for every actual label at that type. No replacement tensor rank, singleton span, row multiplicity pattern, or basis assumption enters it. Moreover it is **exact for the centered cubic moment relaxation**: a polynomial with these properties automatically has the remaining 128 evaluations, because complement of a mask containing g is a mask omitting g, and its argument is S_z minus the complement argument. Conversely a centered odd cubic satisfying all 256 masks gives exactly such a q.

This removes the logical dependency of the puncture method on an all-compressions rank theorem. The exact experiments in section 4 prove that the larger domains still exclude both final lanes.

The algorithm is exact affine elimination: solve A_g once as q_0+sum_l lambda_l h_l. For each of 625 possible z (including zero, a safe relaxation), c=3(-U-z). The eleven even coefficients of q(x+c) are its constant q(c) and for each degree-two monomial beta:
    q_beta + sum_(k=1)^4 (beta_k+1) c_k q_(beta+e_k).
Each is linear in lambda_l. Solve the eleven equations for lambda; retain z iff consistent. The formula follows by binomial expansion and uses only degree<=3. Thus there is no need to classify all alternative compressions or transport their punctured greedy bases.

The [standalone C++ implementation](../sims/PunctureDirect48.cpp), blob 14e9f4539692748e8419efba3b140afebba8a28d, implements exact scalar F5 Gaussian elimination, checks all 128 masks per position, deduplicates equal evaluation arguments only if their targets agree, enumerates every center, and tests all old endpoint values are retained. The local calibration on the rank-three projected canonical tuple embedded in dimension four (17,17,23,23,55,55,80,80,68,68,93,93) gives affine evaluation rank 18 and 501 possible replacements per position (the original label and every outside-three-space vector). This is expected: a sufficiently unconstrained exterior coordinate may absorb the odd center, and demonstrates the new test genuinely permits rank/row changes rather than silently preserving old domains.

[Replay wrapper](../sims/replay_direct_domains48.py), blob 98b593bb8bc612b70c06b8a4f0556b24d57945ba, regenerates the independently established 710 zero-double or 256 one-double label cases, checks their original canonical domain digests, replaces every domain by the direct interpolation domain, forms all endpoint pair sums minus {0,S}, F, S-F, and uses the independent A94 necessary 12-pair prefix obstruction. It includes all 12 positions even in the one-double lane (the old domains only restricted B,C). No top rank or double-row tests are used in the new domains. If enlarged domains admit safe prefixes, the script reports them as survivors, not as proof failures or successes. Both applications completed successfully; exact results follow.

## 4. Completed rank-independent one- and zero-double exclusions

Both pinned CI applications completed, with exact artifacts downloaded and examined locally. The source revision was 32e64f3261e5daff1b26f0cf3191612edb1710fb and the replay source blob was 98b593bb8bc612b70c06b8a4f0556b24d57945ba (the later wrapper adds two/three-double modes without changing these modes). Both reconstructed canonical domain digests exactly match the frozen earlier A79/A94 files.

| Initial rank-four census | One double | Zero doubles |
|---|---:|---:|
| Canonical tuples | 256 | 710 |
| Old endpoint values (one-double only B,C) | 5120 | 24321 |
| New endpoint values (all positions) | 12960 | 28227 |
| Added at positions previously restricted | 3520 | 3906 |
| Enlarged pair-domain total | 6480 | 15705 |
| Safe length-12 prefixes | 0 | 0 |
| Capacity prunes | 159273643 | 122744224 |

One-double endpoint sizes: 600 of size 1, 2472 of size 5. Pair domain sizes 100 of size 18, 156 of size 30. Zero-double endpoint sizes: 3591 of size 1, 3 of size 2, 4926 of size 5. Pair domain sizes 2 of size 12, 68 of size 18, 527 of size 21, 113 of size 30. Both enumerations allowed repetitions and all endpoint sumsets, excluding only 0,S,F,S-F. No quartic deletion constraints, exact total requirement on a twelve-prefix, or all-compression rank theorem. The capacity DFS uses the hereditary sublist rule proved in A94's PairCapacity94.lean.

One-double aggregate visits by depth 0..12:
256,5598,69257,605692,3828186,16596026,44750459,64607388,55401373,37152307,18054563,5974487,0.
Zero-double:
710,13384,140625,1024162,5097564,16939880,35578404,46392136,41567452,29314715,14919670,5171664,0.

One-double run [48523531168](https://github.com/FlareZ123/sniper/actions/runs/48523531168), artifact 16392962836, zip SHA256 1281beef55d535e02f0ef0ec7bb031ef0b7c8a8962513fb7abc429c11acd85e0; direct-domain SHA256 4db7383d4cb20555e451cd28fc0d2f02f0f72915c8d9052eaad9503178865f82, pair-domain SHA256 2379c5d3994cd1c7b38814592bbcfb60f643d3f691be8a319c8e9af6a9292c11. Zero-double run [48523521491](https://github.com/FlareZ123/sniper/actions/runs/48523521491), artifact 16393792973, zip SHA256 6b51494fff6e9967742a07f33e523d36acb87e2a85d607a207f9ced8d0695a79; direct-domain SHA256 4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376, pair-domain SHA256 e4315953ed3b47fb2ba368b6a3453070999b0be20f071ce5e9368823974afbee. All four disjoint intervals completed with zero terminal prefixes, not just a successful workflow exit.

**New implication.** The puncture step of A103 and A79 no longer requires that every compression have rank four or no double rows. It suffices to find ONE rank-four full-span compression: A8 and A29 eliminate its three-/two-double possibilities without any rank condition on its pair tensor; A103/A79/A27/A94 initial top-census and physical-basis arguments eliminate the remaining rank-four cases after applying these direct domains. The weaker A17 rank-four-existence lemma (plus full-span via the A8/A29 swap argument) suffices in place of A44's expensive rank-three lift census. This is a genuine new alternative complete-proof route conditional on the cited initial finite classifications. The old A44 all-compression theorem is not refuted, simply unnecessary for this alternative.

Independent ACCEPT of literal compression, cubic G1-G4, all-class quartic transport, and exact rank-independent final pair obstructions on the regenerated 256 and 710 canonical tuple sets. The initial label enumeration was deliberately reused rather than claimed as a third independent implementation. The full original candidate still requires independent acceptance of its remaining early classifications and current exact-value source priority. No new count.
