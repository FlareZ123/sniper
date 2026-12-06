# Infinite unital narhoops with multiple left identities

**Status: complete author-level candidate, core Lean checked; independent mathematical reviews and final priority pending.** No verified-count increment.

Source: [Jipsen–Kinyon, arXiv:1810.06785v1](https://arxiv.org/abs/1810.06785), §3, immediately after Theorem 7, asks whether an infinite unital narhoop can have more than one left identity.

[Complete proof and strengthening](im-results/infinite-left-identities-agent48.md) `7bdb6810bb4b1c6227d44ac123afb84ae3fbc304`: reverse the order on N, define a·b=b+max(a−k,0), a/b=0 if a≤b numerically and a−b+k otherwise. Right residuation holds, the derived meet is numerical max, the distinguished unit is 0, and left identities are exactly 0,...,k. Thus k=1 answers yes. Finite-support products yield every infinite cardinal of left identities; all narhoops on the reverse natural chain are classified by arbitrary infinite subsets of positive increments in their right translations.

[Lean 4.36.0-rc2 proof](sims/MultipleLeftIdentities.lean) `7f16dae83769b224ceb43198bbff6dfc7225cb35`, checked locally: all k, exact right residuation, meet, source order equivalence, distinguished unit, exact identity count condition, two distinct left identities. No sorry or custom axioms; standard Lean foundation only.

Next: two independent mathematical/source reviews and broader priority assessment. The arXiv PDF text was read directly, but screenshots were inaccessible; bounded searches found no later resolution.
