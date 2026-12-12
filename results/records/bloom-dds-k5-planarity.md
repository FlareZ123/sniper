# Bloom–Kennedy–Quintas: DDS and K5-subdivision planarity

**Status:** Candidate

Status detail: A32 mathematical ACCEPT; secondary-source statement PASS; primary-source identity and historical priority HOLD; second mathematical review pending.
**Dossier:** [Problem dossier](../../problems/bloom-dds-k5-planarity/README.md)
**Result:** A planar seven-vertex graph and a subdivision of K5 on seven vertices have identical distance-degree sequences. Seven is the minimum order.
**Proof:** [A62 proof](../../problems/bloom-dds-k5-planarity/im-results/proof.md), exact blob `a67fd1a7fee52dd8075a26d0e72403f7e9e9fe31`.
**Checks:** [A32 independent ACCEPT](../../problems/bloom-dds-k5-planarity/im-results/sharp-connectivity-review-agent32.md), exact blob `67ab558d608c63e8504206723b405b043a1368d7`, reconstructs upper and lower bounds. Huilgol 2014 Problem 55 is reproduced, but it cites [36] = Bloom et al., pp. 179–190; Springer separately lists the Halberstam–Żak chapter at pp. 286–289. Neither original chapter text was obtained, so primary-source identity and historical priority remain HOLD. Second independent mathematical review is also pending. See the [LNM 1018 source-gate evidence](../../problems/bloom-dds-k5-planarity/im-results/lnm1018-source-gate.md).
**Companion:** Sharp connectedness minima 7 (k<=4), 12 (k=5); regular minima 8 (d=4), 12 (d=5), others impossible. Literal K5 at order 7 with both graphs 3-connected. 33 strict Lean reports for finite certificates, analytic general arguments; companion review pending. No new original-problem count.
**Further companion:** [Exact literal-K5 connectivity minima](../../problems/bloom-dds-k5-planarity/im-results/literal-k5-sharp-connectivity-agent32.md), blob `3585852bff30824faba735cda89cc82a760b4c41`: n=7 for k<=3, n=9 for k=4, n=15 for k=5, impossible k>=6. Analytic lower bounds at n<=14 and [16 new strict Lean reports](../../problems/bloom-dds-k5-planarity/im-results/LiteralSharp32.lean), 49 total. Companion review pending.
