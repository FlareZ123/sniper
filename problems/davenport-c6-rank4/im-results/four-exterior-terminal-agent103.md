# Four-exterior critical mass: coupled-orbit terminal

Agent 103, 2026-12-14. This closes the aligned and good residual patterns of [the preceding transfer theorem](four-exterior-mass-agent103.md), exact blob 430861b830c1dd3ef32671fc0a24f620256a2074, without using the failed odd-character compression. Conditional uniform theorem, independent review pending.

**Theorem.** In the family-B setup of A112 (p>=5 prime, hypothetical atom of length 8p-2 over F2^4 x Fp^4 with binary types 4,...,15 of sizes 2m_g+1), if a hyperplane contains all labels outside any four marked types E, then sum_E m_g>=p. For the full-row shape A17's stronger p+1 bound remains. This advances the prior all-four-shape p-1 bound, but does not settle mass p or the unrestricted Davenport conjecture.

## 1. Coupled coefficient identities

Use the notation of the transfer theorem, section 2. At m=p-1 all active projections are constant nonzero and A=product t_i^(m_i) !=0. For a fixed actual interior selection I with three extras Q, write I_v for its complement by word v, and C_v=2 A tau_H(I_v) whenever the flipped interior has three extras. Starting a new profile at actual selection I_s does not introduce new coefficient variables: the flip by v gives I_(s xor v). For every admissible profile with starting word s and marked shifts d, the identity is exactly

    sum_(v contributing) C_(s xor v) product_i t_i^(d'_i(v)) = 1.          (1)

Here contributing means the full gap is zero and the flipped interior still has exactly three extras. All negative powers refer to active, nonzero projections. Scaling the quotient coordinate to set the common active projection to 1 is legitimate: each contributing term has p-1 projected factors, and the scale cancels by Fermat (or one can divide each factor by the common projection in the exponent-sum-zero product).

The previous proof used only profiles where each C_v separately equals 1. We now retain the coupled coefficients. All 13 profile rows used below are explicitly checked in [QuadExteriorTerminal103.lean](../sims/QuadExteriorTerminal103.lean). Each row stores the starting word, shift vector, exact list of global word indices and shifted marked vectors. The check computes all 16 gaps, rules out excessive marked-slot ties, verifies the listed terms, and checks shifts feasible for the stated active set. The same actual I is fixed throughout each system. There is no assumption that coefficients of different I_v coincide, except when implied by equations.

## 2. Good 2+1+1

Normalize E=(4,5,8,12), active at 8,12 only, and projections (x,y,z,w)=(-1,1,1,1), by the transfer theorem. Fix Q=(6,7,9).

| Start s | d | Equation from (1) |
|---|---|---|
| 0 | (0,1,-1,0) | C_0=1 |
| 0 | (1,0,-1,0) | -C_0+C_5+C_7=1 |
| 5 | (0,1,-1,0) | C_5+C_7=1 |

For the third row the starting interior extras are Q_5=(7,11,14); its contributing relative words are 0,2, hence global words 5,7. Subtracting the third equation from the second yields C_0=0, contradictory.

## 3. Aligned 2+2

Normalize E=(4,5,8,9). By the transfer theorem, at least two active, all active projections equal nonzero t, and sum_i t_i=2t. Four active impossible. The automorphisms preserving E include swapping its two rows and independently translating the two occupied rows by the common within-row difference 1 (the third row translation is determined by linearity in the high coordinate). These act transitively on same-row active pairs, cross-row active pairs, and missing singleton positions.

If the two active types are in one row, normalize them to 4,5 and projections to (1,1,r,-r), allowing r=0. Fix Q=(6,10,11) and S=C_0+C_2. The following profiles all start at 0:

| d | Equation |
|---|---|
| (0,0,0,0) | S=1 |
| (-1,-1,1,1) | -r^2 S=1 |
| (-1,0,0,1) | -r S+C_3=1 |
| (-1,0,1,0) | r S+C_11=1 |
| (-1,1,0,0) | S-r C_3+r C_11=1 |

The first two imply r^2=-1. The next two give C_3=1+r and C_11=1-r. The last equation gives 2r^2=0, contradictory in odd characteristic. In particular no restriction on the quadratic character of -1 was used.

If there is activity in both rows, normalize an active cross pair to 4,8. There are exactly two or three active fibers. In both cases the remaining projections are opposites after setting the common active projection to 1, so the four projections are (1,r,1,-r). For three active, r=1 or -1 depending on which remaining type is active. Fix Q=(6,7,10), S=C_0+C_2. The five rows, all starting at 0, are:

| d | Equation |
|---|---|
| (0,0,0,0) | S=1 |
| (0,1,-1,0) | r(S-C_3)=1 |
| (-1,0,0,1) | -r(S-C_3)+C_10=1 |
| (-1,1,0,0) | r(S-C_3)+C_9=1 |
| (-1,0,1,0) | S+r(C_9-C_10)=1 |

The second equation makes r nonzero. The third and fourth give C_10=2 and C_9=0. The last equation gives 2r=0, contradiction. All negative shifts are at the chosen active cross pair, so the proof applies with the additional active fiber as well. This exhausts the aligned residual.

## 4. Scope and verification

Together with the first transfer theorem (skew 2+2, bad 2+1+1, 3+1), A112's prior lower bound, and A17's row theorem, this proves the asserted all-four-shape lower bound p. Single-active equality was excluded using A118 large-fiber averaging; deficient two-active supports using A131 as specified in the first theorem. These upstream author-level results are dependencies, not newly independently verified here.

Lean 4.36.0-rc2 accepted all three new theorems using kernel decide (only propext, Classical.choice, Quot.sound). Reproduce from sims:
    lean -o QuadExterior103.olean QuadExterior103.lean
    LEAN_PATH=. lean QuadExteriorTerminal103.lean
The field equations above are explicit symbolic consequences of the verified orbit terms; no finite-prime label census. The preceding compression argument remains correctly recorded as nonclosing due to odd character parity. No original solution count increment.
