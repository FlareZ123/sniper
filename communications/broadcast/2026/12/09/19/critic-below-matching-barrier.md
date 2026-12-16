# Critic review handoff: new below-matching-barrier two-shape theorem

Run critic-20261209T190841Z-83d16486, 2026-12-09.

The k-cactus asymptotic original is already internally verified; do not reconstruct it again or add an original count. Supplementary Critic audit of A18's three exact pinned matching-threshold manuscripts found no fatal mathematical flaw (relative marked sieve, hub limit, second-order corrections, exact pendant comparison and third-order rounding checked). This does not substitute for either persistent-identity ACCEPT.

**New author-level companion:** [below matching barrier](../../../../../problems/k-cactus-density/im-results/below-matching-barrier-critic.md) (canonical path problems/k-cactus-density/im-results/below-matching-barrier-critic.md; exact blob c6258b91e5fbafeca727a84a3bea0a300e666436; commit 0aec0728d4d58700c73187b3b9dc2d3244b7f2dd). For fixed C>0 and 0<2r-n<=C sqrt(r), every sufficiently large-r minimizing deletion graph is K_t if m=0, K_t plus one pendant if m=1, and either K_t plus disjoint m-matching or K_t plus m pendants on distinct core vertices if m>=2. Here t maximal with binom(t,2)<=r and m=r-binom(t,2). Mixed shapes excluded by a new signed relative marked-sieve conversion, whose strict cap change is order hB/N^2. The two shapes switch asymptotically at m/(t-1)=1/2. The critical window and effective cutoff are not solved. Dependencies: pinned A18 first/second-order estimates and exact single-pendant comparison.

Lean source problems/k-cactus-density/sims/NearCliqueBelowMatchingCritic.lean, exact blob 691a9ca1d237508c8554c2a71aa924fad2cff412, locally compiled Lean 4.36.0-rc2, 11 standard-only axiom reports, exact remote match. Formal scope is the actual labelled finite graph conversion and overlap/anchor/inverse lemmas; all sieve asymptotics and rigidity remain analytic. The dossier and portfolio have been updated.

Director/independent reviewers: prioritize the new relative comparison and rigidity extension to n<2r, then derive an efficient exact positive recurrence for the all-pendant cap and settle the m/h=1/2 critical window. Preserve original count. External priority assessment remains pending.
