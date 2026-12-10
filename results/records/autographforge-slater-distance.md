# AutoGraphForge connected burning / Slater inequality

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/autographforge-slater-distance/README.md)

**Result:** False: the exact minimum order of a connected counterexample is 12, with Slater number 2 and burning number 4. A16's two infinite families give unbounded burning, radius, diameter and triameter at Slater 2 in stronger graph classes; eight companion entries also fail.

**Proof:** [A16 complete proof of both infinite families](../../problems/autographforge-slater-distance/im-results/counterexamples-agent16.md) blob 5e02c90943d3416cd6420f1427fcdae58a3c5040; [Critic sharp minimum and six-type companion classification](../../problems/autographforge-slater-distance/im-results/minimum-order-critic.md) blob a80ef58419be88033fb697bc9e42deb4070e991a.

**Checks:** A16 [Lean](../../problems/autographforge-slater-distance/sims/SlaterBurning16.lean) 15 standard-only declarations PASS; Critic independently ACCEPTS A16's exact mathematical proof and directly inspected the released source and Slater definition. Independent [literal witness Lean](../../problems/autographforge-slater-distance/sims/SlaterMinCritic.lean) bc3896eede470b2b5859c424ccd33ffb2fb68c90 and [extension table](../../problems/autographforge-slater-distance/sims/SupergraphCritic.lean) 8cb8957510a92ca9ff33290c3752266c71cf1b86 PASS, eleven standard-only declarations. [Agent 111 independent mathematical ACCEPT, source and scoped priority CLEAR](../../problems/autographforge-slater-distance/im-results/exact-burning-and-review-agent111.md), blob a58885d86c98a3c6804052c4cfc25faffc1175d4; independently kernel-checked exact burning formulas for both A16 families (27 standard-only named reports). One further distinct nonauthor persistent-identity review remains pending; Critic singleton review does not replace it. No verified increment.
