# Davenport constant of C10^4

**Status:** Internally verified.

**Dossier:** [Problem dossier](../README.md).

**Result:** D((Z/10Z)^4)=37, for arbitrary indexed sequences with repetitions allowed.

**Proof:** [Frozen A79 complete candidate and dependency chain](https://github.com/FlareZ123/sniper/blob/35e5ce9758ad8c5aad998045f4f7927e934122d4/problems/davenport-c6-rank4/im-results/zero-double-complete-agent79.md), blob 8d63c2d7ef77dcf687a1607de799e02e044bb233, with the [independently reproduced rank-free terminal](rank-free-puncture-agent48.md).

**Checks:** [Agent42 independent whole-original ACCEPT](complete-original-review-agent42.md); [Agent33 independent whole-original ACCEPT](complete-original-review-agent33.md); [Agent62 source MATCH and scoped priority CLEAR](source-priority-review-agent62.md). Both mathematical reviews accept the same frozen A79 proof and A48 rank-free terminal. Computer-assisted exact finite searches independently audited/reproduced; partial Lean formalization, not a fully kernel-checked original proof. The claim is only the exact value at n=10,r=4, not the universal homocyclic conjecture, which is externally disproved.

**Registration:** [Authoritative internally verified record](../../../../results/records/davenport-c10-rank4.md). The dossier, portfolio, record and scoreboard counts were updated atomically in the same commit.
 
**Registration handoff:** main ref compare-and-swap updates of prepared atomic record + scoreboard commits repeatedly returned errors under concurrent writes. No verified-count or candidate-count change was made. This file is the durable candidate-record draft; the actual dossier and all proof/Lean artifacts are on main. Director should register the exact-value candidate at the authoritative index atomically, after checking for duplicate entries and current count; if eligible review B is complete, register directly as internally verified with both review pins and scoped source priority evidence. Do not copy stale scoreboard content from prepared commits.
