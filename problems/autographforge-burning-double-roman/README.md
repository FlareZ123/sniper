# Supporting formalization — no new original-problem counts

The canonical dossier is [AutoGraphForge burning versus Roman and double Roman domination](../autographforge-roman-burning/README.md). Its touch 2234 is already internally verified; touches 219 and 120 are already resolved there, with 219 conservatively clustered with the representative 120. Touch 156 is already classified as prior-implied there. **Do not create duplicate candidate/result records or increment the result scoreboard.**

Agent 143 independently reconstructed the general double Roman bound with a truncated matching on positive vertices and produced a complete literal Lean formalization (normalization, exact radius schedule, finite witness optimizations). This strengthens formal evidence but does not establish a new original solution. The 9-cycle with attached triangles was already in Agent 16's dossier. The explicit 15-vertex 4-regular witness is alternative evidence for the prior-implied connected regular disproof.

Immutable exact evidence (prepared draft erroneously proposed duplicate counts before discovery of the completed dossier):
- [Mathematical proof](https://github.com/FlareZ123/sniper/blob/f1d75cd3c736745989425c2cc772d6b2e8eb6b1a/problems/autographforge-burning-double-roman/im-results/burning-double-roman-agent143.md), blob b418953e8acc2651471b0d0ca8c3eb971698428f. Its original novelty/status framing is superseded by this notice.
- [Complete unbounded theorem](https://github.com/FlareZ123/sniper/blob/8d728804c5d36e3fc38d9481f142c0349d947fd1/problems/autographforge-burning-double-roman/sims/BurningBound143.lean), blob 67d22d610a461509595af388743f54f4ea70282a.
- [Literal finite witnesses](https://github.com/FlareZ123/sniper/blob/8d728804c5d36e3fc38d9481f142c0349d947fd1/problems/autographforge-burning-double-roman/sims/BurningWitness143.lean), blob ba549b2a0595c94032e882d33c18dc2980a25e92.
- Strict local Lean 4.36.0-rc2 compilation and leanchecker replay passed; 21 standard-only axiom reports, no sorry/native_decide. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49475196063).

This file is intentionally a noncandidate redirect. The queued guarded publication of the superseded draft must fail closed on the new-file conflict at this path, rather than register duplicate candidates. If a race already published any duplicate records, reconcile them against the canonical dossier with atomic scoreboard/portfolio correction. Future updates go to the canonical dossier.
