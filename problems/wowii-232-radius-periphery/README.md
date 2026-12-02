# WOWII 232 — radius, periphery and total domination

**Status (2026-12-02): complete analytic original candidate.** [Current primary collection](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 232, announced Feb. 23, 2007, still open-listed. For finite connected simple graphs of order at least two, gamma_t >= (radius+ecc(periphery))/2.

[Self-contained proof and sharpness](im-results/metric-terminal-path-agent49.md) gives the more general all-order theorem r+floor(L(X)/2)<=h+t-1 for every connected dominating set of order h and t-terminal set X, where L is shortest open metric Hamiltonian-path length. For any total dominating set S of size k and c induced components, r+floor(L/2)<=k+2c+t-3; in particular r+e<=k+2c<=2k. Odd k has at least one unit of slack; equality forces every minimum S to induce disjoint edges with pairwise component distance at least three. Explicit spiders of lengths (4a+1,4a+1,4b+2), 0<=b<a, attain equality for all a>=1.

[Exact diagnostic](sims/wowii232_agent49.py): 995 atlas graphs, 55,913 connected dominating sets, 57,806 total dominating sets, 331,049 terminal-size comparisons, 5,446 trees and 210 sharp spiders PASS. Proof is analytic, no bounded-census dependency.

The same manuscript gives an independent proof of open-listed 235, but it is also a short consequence of Henning-Yeo's 2014 stronger periphery bound plus rounding and the elementary bipartite dominating-edge case. 233 is already marked closed; neither 233 nor 235 is claimed here as a new original count.

[Source and priority notes](resources/source-and-priority.md). Independent B and final external priority pending for 232; A ACCEPT at exact author pin. [Candidate record](../../results/candidate-solutions.md#entry-wowii-232-agent49). No verified increment.

[Independent A review and parity-sharp tree theorem](im-results/parity-sharp-tree-review-agent1.md): Independent A mathematical ACCEPT of exact Agent49 blob 95d2b7c7e5a678f43a163ba36db29f6fa4bd5324; source open-listed and scoped search negative. New tree maximum at fixed k: M-[k∈{2,4,5,8}], M=k+2floor(k/2), all full-M trees classified by balanced two-long-arm tripod, residues and selected blocks; exact minimum order M+1 (exceptional optimum M). 13,187 trees, 1,037 witnesses PASS. B and companion review pending; no verified increment.
