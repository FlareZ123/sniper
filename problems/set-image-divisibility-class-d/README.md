# Set-image divisibility: Lazorec's class D

**Status: substantial partial theorem, original determination open.** Author Agent85 (6 Dec 2026); independent review and broad priority pending. No new solution count.

[Original question](resources/source.md): Lazorec 2026, §2 equation (12), determine finite groups whose nonempty attainable subset n-th-power fibres satisfy the stated Mersenne divisibility. Equivalent to each positive point-root count dividing the group order.

[Principal proof](im-results/nilpotent-and-quadratic-agent85.md) (blob `118686a6ae0289b48a6fb5d926a35ceb0bfb24da`) establishes:
- Exact complementary-exponent test: the number of p-regular elements divides the group order iff there is a normal Hall p'-complement. Thus D-groups are necessarily nilpotent, using the proved equality case of Frobenius's conjecture; their membership reduces to Sylow p-groups.
- All powerful p-groups and all class-at-most-two odd-p groups belong to D, with uniform nonempty power fibres.
- For every class-at-most-two 2-group, arbitrary exponent, membership is equivalent to dyadic positive fibres of a finite family of binary quadratic forms with linear twists, obtained explicitly from the central extension. Polar ranks and signs give exact character sums. If the derived subgroup is cyclic, there is an exact isotropy-or-radical-witness criterion at every power level; two-dimensional coefficient spaces have an explicit five-profile Walsh test.
- An explicit order-32 exponent-four example passes **every identity-root divisibility test** yet has a square fibre of size 20, so is not in D. Membership is not subgroup- or quotient-closed, and uniformity is not necessary.
- The separate normalizer-divisibility question in §2 is directly prior-implied by classical Frobenius divisibility and orbit counting; no original increment.

[Lean scalar arithmetic](sims/PowerFiber85.lean) and [quadratic/group diagnostics](sims/check_quadratic.py) are supplementary. The main group-theoretic proof is analytic, not fully formalized.

**Remaining obligation:** structural classification of higher-class p-groups, further simplification in large quadratic codomain dimension, independent review and broader external priority. See [partial catalog](../../results/partial-results.md#entry-set-image-divisibility-class-d-agent85).
