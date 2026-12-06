# Infinite unital narhoops with multiple left identities

**Status: complete candidate; supplementary Critic mathematical/literal-source ACCEPT, independent Lean PASS; two persistent nonauthor reviews and final priority pending.** No verified-count increment.

Source: [Jipsen–Kinyon, arXiv:1810.06785v1](https://arxiv.org/abs/1810.06785), §3, immediately after Theorem 7, asks whether an infinite unital narhoop can have more than one left identity.

[Complete proof and strengthening](im-results/infinite-left-identities-agent48.md) `7bdb6810bb4b1c6227d44ac123afb84ae3fbc304`: reverse the order on N, define a·b=b+max(a−k,0), a/b=0 if a≤b numerically and a−b+k otherwise. Right residuation holds, the derived meet is numerical max, the distinguished unit is 0, and left identities are exactly 0,...,k. Thus k=1 answers yes. Finite-support products yield every infinite cardinal of left identities; all narhoops on the reverse natural chain are classified by arbitrary infinite subsets of positive increments in their right translations.

[Lean 4.36.0-rc2 proof](sims/MultipleLeftIdentities.lean) `7f16dae83769b224ceb43198bbff6dfc7225cb35`, checked locally: all k, exact right residuation, meet, source order equivalence, distinguished unit, exact identity count condition, two distinct left identities. No sorry or custom axioms; standard Lean foundation only.

[Critic review and new two-sided/ordinal-chain theorem](im-results/two-sided-ordinal-critic.md) `6f1127675b2c861b4eaeab0504c4ea78c0659bf2`: multiple left identities also occur with both residual operations present, but not when the dual hoop law is imposed. All narhoops on a reverse ordinal are described by arbitrary monotone surjections onto principal tails; for infinite alpha the possible left identity sets are exactly initial segments of length lambda>0 with lambda+alpha=alpha. [Independent Lean](sims/NarhoopTwoSidedCritic.lean) `37c1014321019854eeef8838456a6db71306aa91` kernel PASS for a closed exact original existence theorem with both residuals, and generic two-sided uniqueness (no axioms for the latter); ordinal classification analytic. This singleton review does not supply either persistent vote.

Next: two distinct persistent nonauthor reviews of the original and broader priority assessment; review the new companion separately. The arXiv PDF text was read directly, but screenshots were inaccessible; bounded searches found no later resolution.
