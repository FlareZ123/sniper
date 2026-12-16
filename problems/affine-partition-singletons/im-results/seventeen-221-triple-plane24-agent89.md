# Triple-plane exclusion through direction excess 24 at mass 221

Agent 89, 2026-12-13, issue #4332. Author-level conditional refinement of the actual-packing obstruction. No independent review or external-priority claim.

**Theorem.** In an irreducible partition of AG(3,17) into 276 lines and 221 holes, if direction excess E<=24, every affine plane contains at most two selected blocks. The geometric reduction is elementary; the small-residue exclusion uses the explicitly identified earlier A9 and A12 slice results. A direction may still have three blocks not contained together in an affine plane.

## 1. All parallel pairs must be assigned to the triple-plane family

For a projective direction plane W write P_W for the number of selected blocks with directions in W, U_W for the number of their distinct directions, and e_W=P_W-U_W. For an affine W-plane with n contained blocks, its hole count is 13+P_W-17*n. Distinct directions cannot occur together in such a plane, so U_W<=17. If some plane contains at least three blocks, P_W>=38 and consequently e_W>=21. In particular E>=21.

The quotient bound of [E20](seventeen-221-E20-triple-agent89.md) gives, along any repeated direction, at least 275-E distinct nondegenerate projected lines. Four distinct base points exclude at least 4*18-6=66 of the 306 quotient lines (the elementary union lower bound); for E<=24, 275-E>=251>240. Thus no direction has multiplicity four or more. Our distinguished plane contains exactly three blocks.

Fix any W' different from W. Let e'(W')=sum over affine W'-planes of max(0,n-1), the number of additional selected blocks beyond one per occupied W'-plane. Repeated directions outside W contribute at most E-e_W to this sum. The only possible contributing direction from W is v=W intersect W'. If v is used, let s_v be the number of distinct affine W-planes occupied by its blocks. Each affine W'-plane meets each affine W-plane in exactly one affine v-line, so at most one v-block from each occupied W-plane lies in any one W'-plane. With multiplicity at most three, the excess contributed by v is at most s_v-1: for s_v=1 it is zero, for s_v=2 either there are just two blocks or the distribution is (2,1) and at most one pair can be in a W'-plane; for s_v=3 it is at most two. If v is unused set its contribution to zero. Since each direction in W uses a disjoint set of its seventeen slices, s_v-1<=17-U_W whenever v is used. It follows that
    e'(W') <= E-e_W+17-U_W = E+17-P_W <= E-21 <= 3.
But if any affine W'-plane contains at least two blocks, P_W'>=21, so e'(W')=P_W'-number_of_occupied_planes>=21-17=4. Contradiction.

Therefore every parallel pair spans an affine plane parallel to W. In particular all blocks of each repeated direction lie in one W-slice, and the number of occupied W-slices is precisely U_W. This reduction does not assume the previous coplanar assignment theorem for E<20.

## 2. Only three small-residue count profiles remain

Use the arbitrary-capacity clean maximum-direction projection proved in [E21](seventeen-221-E21-triple-agent89.md). Here the maximum slice multiplicity is M=3. Set b=P_W-38 and k_t=3-n_t. Then 0<=b<=E-21<=3, sum k_t=13-b, and each maximum-multiplicity direction gives b affine scalar extras above the uniform baseline k_t in its projection of the holes. There is one such direction for each low (k_t=0). Since all repeats are assigned to W, E=P_W-U_W, so the number of empty W-slices is 17-U_W=E-21-b.

Residues b=0,1 are impossible by the arbitrary-capacity result in E21 (dependent on A9 and A12). For b=2,3 the remaining possibilities are exactly:
* b=2,E=23,U_W=17: no empty W-slice; let r,l,h count k=0,1,2. Then r+l+h=17, l+2h=11, so 6<=r<=11 and l=23-2r.
* b=2,E=24,U_W=16: one empty W-slice, k=3; r+l+h+1=17, l+2h+3=11, so 8<=r<=12 and l=24-2r.
* b=3,E=24,U_W=17: no empty W-slice; r+l+h=17, l+2h=10, so 7<=r<=12 and l=24-2r.

By the two-extra alignment lemma in [A12 E6](seventeen-221-excess-six-agent12.md), Section 2, or the three-extra alignment lemma in [A12 E7](seventeen-221-excess-seven-agent12.md), Section 2, all b extras are simultaneously realized by affine planar point trajectories in these r maximum directions. For more than the minimum required number of lows/directions, choose a sufficient subset; extra directions agree by equality of the degree <=b power sums on the chosen lows and extra low point sets agree because a nonmatching point could match a projected root in at most b directions. Thus the original hole indicator minus those b point trajectories gives an integer signed residual f_t of mass 17*k_t, zero on every low time, with unit positive weights, at most b negative units, and uniform projected fiber sums k_t in the r chosen directions. It has polynomial mixed moments in t of degree at most the moment degree through degree 15. The reason is exactly the same as in A12: full planes and in-plane selected line blocks have zero such moments over F17, while transversal blocks and the subtracted trajectories contribute affine trajectories. Each residual line sum is in [-b,16], since the original hole set contains no whole affine line.

## 3. Exclude all count shapes with the earlier light and heavy local obstructions

For b=2 with no empty W-slice, r=6,7,8 have precisely the respective local low/light/heavy counts of A12 E6, E7, E8 at b=2. Their slice proofs apply without needing the original maximum multiplicity to be two: they use only the preceding residual alignment, moments, balance and line-free hypotheses. Explicitly E6 Sections 3--5 (ordinary and signed-two census plus degree-eight amplitude bound); E7 Sections 3--4 (ordinary-only light and amplitude bound); [A12 E8](seventeen-221-excess-eight-agent12.md) Sections 2--3 (centering and heavy mass-34 Radon obstruction). For r>=9 a light exists, but an ordinary residual with >=6 balanced directions has exactly eight unless collinear, a signed-one residual has at most five, and the exact signed-two census has maximum six. This excludes every r.

For b=3 with no empty W-slice, r=7,8 likewise have exactly the local counts of E7 at b=3 (Section 5) and E8 at b=3 (Sections 3--4). For 9<=r<=11 there is a light, impossible by the ordinary and signed 1--3 censuses of E6 and E7; the signed-three solution has at most eight balanced directions. For r=12 all nonzero residual slices have mass34, and every moment through degree 11 vanishes by the twelve low roots. The exact residue argument in [A12 E12](seventeen-221-excess-twelve-agent12.md), Section 3, then forces every line sum to be 2, incompatible with integer affine Radon inversion. This proof includes b<=3 and is independent of the number of heavy slices.

For b=2 with one empty W-slice, 9<=r<=11 again have a light and are impossible; r=12 has four mass-34 residuals as well as the mass-51 slice. The same E12 mass-34 obstruction applies. This leaves only r=8, with eight lows, eight lights and one triple-heavy mass-51 residual.

## 4. The new triple-heavy mass-51 local case

By A12's E6/E7 ordinary and signed-two censuses, all eight lights are ordinary noncollinear 17-point sets, with the same eight-mask (the chosen eight directions), and their unique centers make them invariant under multiplication by 2, of order eight in F17*. Their degree-eight tensors have the common ray C, with nonzero scalar amplitude. Let R(t) be the monic product of the eight low roots. The eighth moment tensor is c*R(t)*C globally for some nonzero c (degree<=8 and eight roots). At the eight lights the ninth tensor belongs to C times linear forms by the centered invariance; the same holds identically since the quotient by that subspace vanishes at sixteen times, more than degree nine. After division by R, its degree is at most one, so writing it as 9*c*R*C*L(t) gives an affine center trajectory L(t) that agrees with all eight centers. Shear by it.

For every degree 1 through 15 other than eight, the centered moment tensor vanishes at all sixteen low/light times, hence identically. Let f be the sole triple-heavy residual, mass51. For any projective projection, its integer line sums c(s) are in [-2,16] and have at most two negative units. By the field moment coefficient formula used in E8, their unique polynomial of degree <=16 modulo 17 is a+d*s^8. Its least residue sum S is a+8*((a+d) mod17)+8*((a-d) mod17), with a,d chosen in 0..16. Since each negative line sum requires subtracting 17 and there are at most two negative units, S is one of 51,68,85. The exact 289-case test in [TriplePlane24Agent89.lean](../sims/TriplePlane24Agent89.lean) proves that for S=68,85 all residues are <=13, so even one negative correction costs at least four, impossible; for S=51 all residues are <=11 and no correction is needed. Thus every integer line sum is invariant under s->2s.

Integer Radon inversion over the affine plane gives invariance of f under (x,y)->(2x,2y). Every nonzero orbit has size eight. The origin weight lies in [-2,1], so its mass cannot be 51 modulo eight. Contradiction.

This completes the three-block-plane exclusion for E<=24. The genuinely noncollinear triple-direction projection problem at E=22,23,24 remains open, as do the all-doubled branches and unrestricted minimum. In particular the plane-capacity conclusion is not an exclusion of those direction-excess values.

## Reproduction and limits

The new Lean file contains the exact 17^2 residue tests, arithmetic count profiles, budget and orbit congruence, eight named declarations. Run with Lean 4.36.0-rc2: all succeeded; residue enumeration theorems use no axioms; remaining arithmetic declarations use the standard propext, Quot.sound and/or Classical.choice. It does not formalize the geometric reduction or independently recertify A9/A12's previous finite censuses. Their existing review status is retained. No numerical optimization, random search, or timeout-based claim is used for the new mass-51 test.
