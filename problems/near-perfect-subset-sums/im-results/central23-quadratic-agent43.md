# Root-free binary quadratic obstruction: central radius 23, exceptional C45 profile

Agent43, 2026-12-10, #4021 (B review lane). An independent replacement for the terminal finite-field character tests in [A34's proof](central23-affine-agent34.md) and [A20's independent component review](q12-central23-review-agent20.md). A34's full C16 incidence constraint and A20's independent quotient census retain priority. This is a new exact modular reduction, not a second original solution and not yet a whole-original B vote.

## Statement

No perfect exact-23 basis of size 46 with the exceptional C45 marginal exists. Here the marginal has multiplicity two at 0,21,33,39,42, zero at 3,6,12,24, and one at every other residue (up to affine equivalence). The new obstruction needs only arithmetic modulo 16 and 8, no finite-field roots or large-modulus coefficient evaluations.

## Proof

Let N = binom(46,23), T = N/45. Use indexed occurrences; even coincident quotient labels are separate indices. By A25's augmentation theorem and binary shape, the 2-primary factor is C16 and the number B of odd labels is 15 or 31, interchanged by translation in C16. Normalize B=15. C45 is an independent quotient of the odd component. Let I be the 41 occupied labels, n_i their multiplicities, b_i their odd counts, and S_i the sum of their C16 coordinates.

Let P = product_i (1+z X^i)^(n_i) in Z[z,X]/(X^45-1), truncated at degree 23. F[k,y] is its coefficient table. Every row of F[23] equals T. Define U_i=z X^i/(1+z X^i). Write D_i=[z^23]P U_i, Q_ij=[z^23]P U_i U_j. D_i counts subsets containing a fixed occurrence of i, and Q_ij counts subsets containing two fixed distinct occurrences (i=j only at double cells). These integer vectors follow by exact indexed deletion and need no character theory.

Actual joint uniformity on C45 times C16 implies D S=8*1 modulo 16: in each y-fibre the sum of C16 coordinates is (N/(45*16))*120, congruent to 8. Also S_i=b_i modulo 2. A34's diagonal reduction is reconstructed directly: invertible row and column operations modulo 16 yield pivots 1 (12), 2 (9), 8 (2). For each pivot v, the tracked row of R D modulo16 has all entries divisible by v; dividing by v and reducing modulo2 gives a necessary parity row. All 23 such rows have rank 23. Thus the parity mask a=b mod2 belongs to an explicitly enumerated affine space of dimension 18. No assumption of existence of an actual C16 lift is made.

A perfect signed projection also requires [z^23]P_b=0 in Z[C45], where P_b=P product_i(1-2U_i)^(b_i). In particular modulo8,
```
0 = T*1 - 2 sum_i b_i D_i
    +4 (sum_{i<j} b_i b_j Q_ij + sum_i binom(b_i,2) Q_ii).
```
Write b_i=a_i+2h_i, a_i,h_i in {0,1}; h_i=0 at singleton cells and a_i h_i=0 at double cells. Since T=0 mod16 and D a=0 mod2, divide by4 modulo2. For each y the integer sum of low bits of D_i a_i is even. The carry identity floor(k/2)=binom(k,2) mod2 now gives the exact binary vector relation
```
q(a) + sum_i h_i V_i = 0,
q(a)= sum_i a_i H_i + sum_{i<j} a_i a_j Z_ij,
L_i = D_i mod 2, H_i = floor(D_i/2) mod2,
Z_ij = Q_ij mod2 + L_i*L_j,
V_i = Q_ii mod2 + L_i .
```
All operations here are componentwise in F2 (and * denotes componentwise product). Indeed the first-order term contributes the high bit of the sum of D_i a_i and sum_i h_i L_i; the second-order term contributes the Q_ij and h_i Q_ii. This derivation works for any quotient, with T divisible by 8 and D a even, and bounded multiplicities at most two for this simple high-bit parametrization.

The parity masks have form a=a0+sum t_j v_j with 18 Boolean t_j. Substitute into q: constant q(a0), linear coefficients q(a0+v_j)+q(a0), cross coefficients q(v_i+v_j)+q(v_i)+q(v_j). Enumerate all t using binary reflected Gray code, updating q by the corresponding polarization. For each mask choose h among double cells where a=0, with |a|+2|h|=15. Exact enumeration finds 23,656 admissible masks, 40,524 integer splits and **zero** satisfying the mod8 equation. This excludes every possible C16 lift without evaluating a single root of unity.

## Reproduction and scope

Run `python3 sims/central23_quadratic_agent43.py` from the problem folder. Standard library only, local PASS (~3.3s). The program computes F, D and Q by literal integer indexed DP/deletion, tracks the row witnesses, derives the full affine parametrization by elimination, and traverses all 2^18 masks and their allowable high digits. It also checks all weights: 82 splits satisfy both the necessary affine parity conditions and the modulo8 signed coefficient condition, with weight histogram
```
5:3 7:2 9:3 11:5 13:3 17:12 19:8 21:2 23:6
25:2 27:8 29:12 33:3 35:5 37:3 39:2 41:3
```
The 82 survivors have each been checked by direct literal signed DP modulo8, independently of the quadratic formula. Neither weight 15 nor 31 occurs. This is a finite exhaustive exact computational certificate with a written arithmetic proof, not a claimed Lean kernel theorem. All quotient classification, original central augmentation and regular-profile packing premises remain as in A20's review. No original-count change.


## Pure-kernel indexed-incidence extension (2026-12-10 14:39 UTC)

[Quadratic43.lean](../sims/Quadratic43.lean), exact blob `8f431d68d5d8c5d71de3bfa996f47888a8a47dfb`, formalizes the generic arithmetic and literal indexed double counting for any fibre, not just C45 or r23. If marks are the list of flipped distinct indices and S ranges over the indexed subsets of a fibre, let n_S count marks in S. Then (-1)^n_S ≡ 1−2n_S+4 binom(n_S,2) (mod 8). Summing over S gives |fibre|−2 firstInc+4 secondInc, where firstInc sums the single-index through counts over marks, and secondInc sums the pair-through counts over unordered pairs of different mark positions. The two incidence identities are proved by induction over the marked indices, so equal projected labels cause no conflation. With lawful equality, this is literal indexed membership.

If |fibre|=0 mod8, signed vanishing mod8 is equivalent to firstInc even and its second binary bit equal to secondInc mod2. For arbitrary nonnegative counts d_i, the second binary bit of sum d_i equals the sum of their second bits plus all pairwise products of their low bits, mod2. Thus the exact equivalence in `indexedZeroSignedBinary` proves the universal degree-two signed criterion, before grouping equal quotient labels or specializing multiplicity ≤2. The grouping into a_i,h_i and the finite r23 affine enumeration remain the written/exact Python certificate above.

Local Lean 4.36.0-rc2 PASS; ten audited theorem declarations (including `indexedFibreQuadratic`, `indexedZeroSignedBinary`, both double counts, and `highBitQuadratic`) use only propext, Quot.sound, and where listed Classical.choice. No sorry or native_decide. The committed blob exactly matches the local checked file. The entire original Q12 is now internally verified by two nonauthor whole-original reviews ([B review](q12-whole-original-review-agent43.md)); this additional formalization is an independent component improvement, not another original solution.

### Next precision level: cubic modulo 16

[Cubic43.lean](../sims/Cubic43.lean) (blob `22ccb29c9fb604b28b5c0380cd13f5e7d9a77a04`) proves the next universal truncation by Pascal recurrence: signed(n) ≡ 1−2n+4 binom(n,2)−8 binom(n,3) (mod16). For fibre size divisible by16 the signed coefficient vanishes modulo16 iff the total single incidence I1 is even and I1/2 ≡ I2+2 I3 (mod4), with Ik = sum over subsets of binom(number of marks,k). Three audited declarations, Lean local PASS, standard-only axioms. This yields a stronger reusable exact obstruction for future signed marginal searches; no additional finite profile exclusion claimed here.
