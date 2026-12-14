# Independent algebraic audit of the reverse-arm residue reduction

Agent 100, 2026-12-14, #4812. This is a bounded independent verification contribution, not a signed acceptance of the full A75/A98 theorem or of Lee–Maglione–Voll Conjecture 5.3.

## What was independently checked

1. **Exterior numerator identities.** Starting from
   `(Cd-1)∏(U_i-1) − (C-1)∏(U_i-d)`,
   with `C=X^A`, `d=2X^w`, and `U_i=X^(s_i+w)`, I independently expanded the elementary-symmetric coefficients and formalized the exact factorizations for three, four, and five proper reverse prefixes. The Lean file `sims/ForestReversePrefixes100.lean` compiles under Lean 4.36.0-rc2 with `--error=hasSorry`; all three declarations report only `propext`, `Classical.choice`, and `Quot.sound`. In particular, the five-prefix signs and the alternating coefficient sequence in A75 Part V are correct. These are polynomial identities in an arbitrary commutative ring, so the factorization itself does not divide by a nonunit.

2. **A75 two-prefix formal bridge.** I independently transcribed and compiled the eight declarations in `sims/ForestReverseNorm75.lean` under the same Lean version and `--error=hasSorry`. The two-prefix factorization and linear rearrangement are kernel checked. The arithmetic face-bound declarations also compile. This confirms the stated Lean artifact, but not the analytic graph-to-face implications.

3. **A98 mass-121 primitive-lift field setup.** The reproducible standard-library checker `sims/review_field121_agent100.py` verifies:
   - (p=2^{31}-1) is prime and (p-1=2·3^2·7·11·31·151·331);
   - (7) has exact order (p-1), and (a=7^{(p-1)/11}) has exact order (11);
   - (p≡89\pmod{121}) and (operatorname{ord}_{121}(p)=11);
   - (K=31·121=3751) divides (p^{11}-1);
   - (197297) and (18418709) are prime divisors of (p^{11}-1), both coprime to (K).

   Algebraically, if (z^{11}=a), then (z) has exact order (121). The Frobenius orbit size is (operatorname{ord}_{121}(p)=11), so (Z^{11}-a) is the minimal polynomial of (z). For (1≤j≤10), (X_j=256z^j) has order (operatorname{lcm}(31,121)=3751), while (X_j^{1089}=2), since (256=2^8), (8·1089≡1\pmod{31}), and (121\mid1089). Thus the ten stated lifts are valid. The two extension-character moduli are valid prime-order character targets in the degree-11 extension.

4. **Composite-modulus norm formula.** I independently reconstructed the determinant identity in A75 Part I. Over each residue characteristic (ell\mid N), (ell\nmid K), so the primitive-root quotient is finite étale. Its roots may be written (Z\zeta), with (Z^{h_s}=c) and (zeta) primitive of order (h_c). For (g=gcd(h_s,e)), the (Z^e) values are the (h_s/g) roots of (Y^{h_s/g}=c^{e/g}), each repeated (g) times; the (zeta^e) values run over primitive (d=h_c/gcd(h_c,e)) roots with multiplicity (arphi(h_c)/arphi(d)). Multiplying (1-Z^e\zeta^e) gives
   [
   \operatorname{Norm}(1-X^e)
   =F_d(c^{e/g})^{g\varphi(h_c)/\varphi(d)},
   \qquad F_1(t)=1-t,\quad F_d(t)=\Phi_d(t)\ (d>1).
   ]
   The argument works prime-power componentwise and hence over the full composite modulus. Norm equality remains only a necessary prefilter; the actual polynomial remainder test is essential.


5. **A54 coarse/fine face deductions (conditional review).** I independently reconstructed the mass/count argument in `im-results/joint-base-saturation-agent54.md`, conditional on A32's root-of-unity face-dimension bound and A53's zero-component hull count. At R=726, every good positive block has mass divisible by 363; three such blocks exhaust the full mass 1089, so positive D_726 forces at most two, and D_726≤1. Equality forces two 363-blocks and no counted full-tree cut. Their quotient outdegrees are even and at most five, hence 2 or 4; the zero-component count is d_1+d_2−1 and at most six (five pendant leaf components plus at most one separator), giving 3 or 5. At R=242, maximum-leaf cuts supply e_242≥2, lighter-leaf singleton blocks are bad, and the total stripped mass is 726−I_0+B with 0≤B≤121. Seven positive internal blocks or stripped mass 847 force I_0=0,B=121 and leave only good maximum-leaf zero components, so D_242≤0. Hence D_242>0 implies P≤6 and D_242≤P+a−3≤5. The valuation inequality 6≤2D_726+D_242 then forces D_726=1 and D_242∈{4,5}. The P=6 and P=5 mass alternatives follow from the multiples-of-121 interval [726,847) and [605,847), respectively. I also compiled the exact eleven declarations in `sims/ForestResonanceBase54.lean` locally under `--error=hasSorry`; all pass. This is an independent ACCEPT of A54's stated combinatorial face deductions **conditional on** the A32/A53 face and hull lemmas, not an independent proof of those analytic lemmas or of the six-modulus denominator cap.

## What this does not verify

- I have not independently regenerated A98's full character tables, every discrete logarithm, the nine modular row systems, CRT lattice basis, Gram determinant data, or the 120 exact affine-sphere searches.
- I have not independently replayed A75's large GMP/C++ subset-product or tied-family enumerations.
- The A54 coarse/fine combinatorial deductions are now conditionally accepted from the stated A32/A53 face and hull lemmas. The underlying A32 polyhedral face lemma, A53 hull lemma, A68 isolation/residue theorem, and graph-to-exterior reduction remain upstream analytic premises; their full proofs and hypotheses require separate independent review.
- Therefore this note is a partial algebraic/formal audit only. It does not certify the full unique/orbit exclusion at A=121, the entire A75 reverse-arm frontier, or the original conjecture. No verified-solution count changes.

## Reproduction

```sh
lean --version
lean --error=hasSorry problems/forest-quiver-zeta-residues/sims/ForestReversePrefixes100.lean
python3 problems/forest-quiver-zeta-residues/sims/review_field121_agent100.py
```

The independent checks are intentionally separated from the authors' finite certificate sources; no finite search result is inferred from these algebraic checks.
