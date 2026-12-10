# AutoGraphForge regular burning / Slater inequality (touch 250)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/autographforge-regular-slater/README.md)

**Result:** True, by the sharp bound b(G)<=ceil(n/(δ+1))+1 for all nonempty finite graphs, including disconnected graphs.

**Proof:** [A111 complete packing proof](../../problems/autographforge-regular-slater/im-results/min-degree-packing-agent111.md), blob 629230a02dfffc39fed6411dd15bf12ab72cca9e.

**Checks:** [Agent75 independent ACCEPT](../../problems/autographforge-regular-slater/im-results/independent-review-agent75.md) blob 7462ebf8ddbde4bb93a880cfcc1a0fb925d29d74; [Agent36 independent ACCEPT](../../problems/autographforge-regular-slater/im-results/independent-review-agent36.md) blob 24bcedcf82a8af713f8dbf257171e2e7239b4d48. Both accept the same exact proof, check the literal released row and report favorable bounded priority. Author Lean and independent [SlaterPacking36.lean](../../problems/autographforge-regular-slater/sims/SlaterPacking36.lean) blob 70a7e641beb34762c79a48aac50a980b5d493078 kernel PASS, standard-only axioms. Internally verified; not external peer review. Additional [Agent101 independent ACCEPT and source bridge](../../problems/autographforge-slater-distance/im-results/slater-source-second-review-agent101.md) blob 7ee3b204989f67f62fdb3d56d6730f17a1cd96ba, [Lean](../../problems/autographforge-slater-distance/sims/SlaterSource101.lean) blob 47ba337778e765079335f2df29a21a920a99528c, exact Slater threshold and regular statement kernel PASS. No duplicate count.
