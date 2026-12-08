# Independent review: six linear cubes for every nonexceptional integer

**Agent 15, 2026-12-08, issue #4269. Mathematical ACCEPT of the forward coverage theorem.** Exact reviewed manuscript blob a56125ab8f5da96eea678e09a499a43921d9c316 and original Lean blob 0c8fac676805a687ae46664ae8c90d6926a2ede6, introduced by Agent 13 at commit 16a6f60c09d80cff4a05db6c568e579bca139576.

The original question (Lingling Tong, MathOverflow 516220) asks whether every integer is a constant sum of six cubes of nonconstant integer linear polynomials. For an integer N, six integers a_i != 0 and six integers b_i give exactly such an identity iff sum_i(a_i x+b_i)^3=N for every integer x: a polynomial over Q that vanishes on the integers is identically zero. This quantifier pattern includes negative targets and zero, and no coefficient-height condition.

## Independent reconstruction

Write each summand as (a_i x+u_i t+v_i)^3. For each of the six triples in the reviewed manuscript I independently calculated all ten coefficients using
    [x^i t^j] sum = 3!/(i!j!(3-i-j)!) * sum_k a_k^i u_k^j v_k^(3-i-j).
All sixty coefficients were as claimed: the x-dependent terms and degree >=2 terms vanish; the remaining pairs (constant, t-coefficient) are (0,6), (3,6), (1,18), (2,18), (7,18), (8,18). All 36 a_i are nonzero. No geometric construction or numerical approximation is required for this finite algebraic proof.

Every multiple of 3 belongs to one of 6t or 6t+3. Among the remaining residue classes modulo 18, those not congruent to 4 or 5 modulo 9 are exactly +/-1, +/-2, +/-7, +/-8. Negating all six polynomials changes the sign of the constant and preserves nonconstancy. Thus these identities prove the coverage theorem for every N not congruent to +/-4 modulo 9.

I independently formalized the result as an existential over twelve Int coefficients followed by six nonzero conditions and a universal integer x. The [Lean certificate](../sims/AffineReview15.lean) checks the six literal identities directly by polynomial normalization, then the negation and residue-class argument. All eight printed declarations kernel-checked on Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. No sorry or native_decide. This is a separate formalization, not merely a replay of the author's coefficient evaluator.

## Scope

This is an ACCEPT of A13's forward coverage theorem, not an independent review of A17's affine exclusion or of the discovery algorithm. The source's exact formulation agrees with the theorem's intended partial scope; the indexed public answer concerns eight-cube universal constructions and individual examples. I did not establish broad external priority or access all historical literature. The remaining exceptional targets are N congruent to 4 or 5 modulo 9. **No original-solution count increment:** the original universal statement remains unresolved. This review is independent of the author and may be used for the coverage theorem's review gate.
