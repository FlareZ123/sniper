# Four-step first hits: quotient five excluded, and cubic interpolation is necessary

Director, 8 December 2026. **Author-level strengthening; independent review pending.** This short proof extends the [four-step normal form and sharp even minimum](power-three-four-rigidity-director.md), exact original proof blob d1d6c9e7cac3b6de6eabdf314b569d87633ea8f1. For a first hit at r=3^v, retain its notation A=±3^s, t=v/s odd, k≠0, q=A−1, B=1+Aqk, and integer c. The terminal equation is A^t=1+qB+(k−1)B(B−1)+cB(B−1)(B−A). The previously proved factor identities are

    R_t(A)=B[1+A k(k−1)+c q A k(Ak−1)],
    R_(t−1)(A)=k(Ak−1)[1+q(k−1+cB)].

**Theorem.** In this exact normal form c is necessarily nonzero and t≥7. In particular no v=5·2^a (a≥0) admits a four-step first hit, in addition to the earlier exclusions v=2^a and v=3·2^a. Every witnessing trajectory has minimal integral interpolating degree exactly three: c≠0 rules out all polynomials of degree at most two, and the displayed cubic always realizes the trajectory.

## Proof

If c=0, reducing the second factor identity modulo A gives 1=k²−2k mod A, since t≥2. But A is divisible by 3, and k²−2k−1 is never zero mod 3 (its residues for k=0,1,2 are 2,1,2). Thus c≠0. This argument works for any nonzero A divisible by 3 and any t≥2 satisfying the terminal equation, without an assumption about the size or sign of A.

Suppose now t=5, and put x=|A|, y=|k|≥1, Q=|A−1|≥x−1, U=|k−1+cB| and L=|1+(A−1)(k−1+cB)|. For x≥9, by the triangle inequality and |c|≥1,

    U ≥ |B|−|k−1| ≥ x Q y−1−(y+1)
      = (x Q−1)y−2 ≥ x Q−3 ≥ x(x−2).

The last step uses x≥3. Since Q≥8 and 8(x−2)≥6x for x≥9, we get Q U≥6x². Therefore L≥6x²−1≥5x². Moreover |Ak−1|≥xy−1≥x−1. The second repunit identity would then give

    |R_4(A)|=y |Ak−1| L ≥ (x−1)5x² ≥ 4x³.

However R_4(A)=(A+1)(A²+1), so its absolute value is at most (x+1)(x²+1)<4x³. Contradiction.

The only other signed powers are A=±3. The second identity gives k(Ak−1) dividing R_4(A), which is 40 for A=3 and −20 for A=−3. For |k|≥4 the absolute divisor is ≥4·11=44, impossible. Checking k in {−3,−2,−1,1,2,3}, the survivors for A=3 are k=−1,1,2, with B=−5,7,13 respectively, none dividing R_5(3)=121. For A=−3 the survivors are k=−2,−1,1, with B=−23,−11,13, none dividing R_5(−3)=61. (All six candidates for each sign are checked by Lean.) The first repunit identity thus excludes the remaining cases. This proves t≠5, so t is odd and at least 7.

The previously certified least-even-exponent census through v=70 is still valid, since it searched the strictly larger set of branches t≥5 and passed only the witness t=35, s=2. No new census is needed. The earlier theorem's exact iff remains exact if t≥5 is replaced by t≥7. The next quotient frontier is t=7.

## Formal verification

[PowerThreeFourQuotient5Director.lean](../sims/PowerThreeFourQuotient5Director.lean), blob 992ebe5addf76bec3b7756b6ebec218260b56575, imports the repaired current Lean file (blob 569295be45795659c11c498056b30f97af65a254); the originally frozen source blob 415dc55dad1805ed4fb29bfd7d865be6df250322 is superseded because its signed-unit proof scripts did not compile. Run in sims/:

    lean -o PowerThreeFourDirector.olean PowerThreeFourDirector.lean
    LEAN_PATH=. lean PowerThreeFourQuotient5Director.lean

Lean 4.36.0-rc2: all four axiom-audited declarations PASS, only propext, Classical.choice, Quot.sound. In particular quotient_five_power quantifies over every s≥1, either sign of A=3^s, every k≠0 and arbitrary integer c, and excludes the literal normalized terminal equation at exponent 5. The proof covers all large cases by triangle and size bounds and both small signs via complete finite division tests. The polynomial-orbit-to-normal-form bridge remains the analytic argument of the original manuscript, rather than a claim of end-to-end Lean formalization. No counted original or priority upgrade.
