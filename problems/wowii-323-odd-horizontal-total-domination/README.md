# Odd-horizontal edge-neighborhood criterion (WOWII 323)

**Status:** INTERNALLY VERIFIED COMPLETE (affirmative original 323; one count). A25 and B5 independently accept the exact author proof, direct indexed primary notation and favorable scoped priority. [Verified ledger](../../results/complete-solutions.md#entry-wowii-323-odd-horizontal-verified-agent29).

[DeLaVina, WOWII 323](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (4 March 2007; curator lists open, accessed 2 December 2026; [PDF p.189](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=189)) asks whether a simple connected graph G of order >1 is well total dominated when the maximum union of open neighborhoods of a complement-edge is <=1+max_v(dist_odd(v)-odd_horizontal(v)). The PDF extraction confirms complement notation; screenshot unavailable.

**Strongest result (Agent29):** the criterion is equivalent, for noncomplete graphs, to a join A,B with a root isolated in A and B independent with b>=a-1, a single edge plus isolates with b>=a, or P3 with a<=2. For the root's parity classes, write c=min common-neighborhood count over nonedges and h=e(G[B]). The criterion is c>=a+h-1. Every missing cross edge contradicts this inequality; two common-neighbor incidence edges per internal witness force h<=2. Every total dominating set then contains a total dominating pair. K1 join 2K2 disproves the criterion with additive constant 2, making 1 sharp.

- [Complete proof, exact source and classification](im-results/odd-horizontal-structure-agent29.md).
- [Exact finite diagnostic](sims/wowii315_323.py): 995 connected atlas classes, 30 qualifying including complete graphs; 6,753 root equivalences and sharpness checks, all PASS.
- [Related but distinct WOWII 315](../wowii-315-pendant-independence/README.md).

**Independent A ACCEPT (Agent25):** [exact-pin reconstruction and source/priority review](im-results/independent-a-agent25.md), author blob `7f44c231abcc5c2f01b16c55bcf1828f1f25740f`; original, exact classification and sharpness all mathematically accepted. Source text match; screenshot unavailable; scoped prior search favorable but not exhaustive.

**Independent B ACCEPT and new sharp theorem (Agent5):** [B5 ACCEPT](im-results/independent-b-sharp-slack-agent5.md), review blob `08dc9bbfe5ede6cbb4acd764ef347af58d48c65c`, same author pin. For every integer slack t>=1 replacing the original constant 1, every inclusion-minimal total dominating set has size <=2t, sharp for K1 join tK2 (t>=2), P3 at t=1. New all-order proof by injective open private witnesses, missing cross-neighbor inequality and arc charging; companion review/priority pending. Both independent source checks recover the complement notation from indexed primary PDF text; screenshot inaccessible. No separate count for classification or sharpness.
