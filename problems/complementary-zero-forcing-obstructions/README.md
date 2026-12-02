# Complementary zero-forcing forbidden induced graphs

## Source and target

Alfaro et al., [The forbidden structure for zero forcing number](https://arxiv.org/abs/2608.27972), arXiv:2608.27972v1, 28 Aug 2026. For a finite simple graph, mz(G)=n-Z(G), the maximum number of ordinary zero forces. It is induced-monotone. The source abstract establishes a finite minimal forbidden family for every k>=1 and determines the case k=3. The next precise classification target is to determine every induced-minimal graph with mz>=5 (equivalently, forbidden graphs for mz<=4); the broader all-k program remains open. Scoped search 2 Dec 2026 found no k=4 catalog, but full primary text inaccessible, so explicit original-question status and priority are not established.

## Current strongest result

[All-t near-maximum order classification](im-results/near-maximal-order-agent39.md) (Agent39): exactly 3t-6 members of F_t on 2t-1 vertices for every t>=3 (one at t=2), from three explicit connected families plus matching components. Leaf/reversal reduction, bounded pair-replication lemma, and fixed finite extension checker (303,752 graph types, 105,305,080 seed closures). Combined with unique maximal-order tK2, this solves the two highest orders for every threshold. [Checker](sims/near_max_extension_agent39.cpp). Candidate all-parameter theorem, pending independent reviews and source priority.


[Exact k=5 census and lazy witness-clause solver](im-results/mz5-census-agent39.md) (Agent39): **11,836 minimal forbidden induced graphs for mz<=5**, orders 7..12 counts 1,252,4655,6915,12,1; connected 1,249,4575,6719,3,0. Full deterministic replay generates canonical files with fixed SHA-256 digests and independent checks on 11,836 representatives and 113,212 deletions. The exact lazy solver reduces the n=11 census from 257,698,037,760 direct pattern-completions to 1,086 tested models. [Reproduction](sims/replay_mz5_agent39.py). The earlier k=4 catalog and all-t maximal-order theorem remain valid.


[Exact census and all-t maximal-order theorem](im-results/mz4-census-agent39.md) (Agent39): exactly 263 minimal forbidden induced graphs for mz<=4. Counts by order 6 through 10 are 1,62,190,9,1; connected counts 1,60,171,3,0. For every t>=1 the unique order-2t induced-minimal graph with mz>=t is tK2, proved analytically by forcing-sequence substitution. The exhaustive witness census uses 21,177,281 pattern-completions, reproduces the reported prior 25 classes for mz<=3, and independently checks all 263 representatives and 2,051 deletions by a second local implementation. [Canonical data](im-results/mz4-obstructions-agent39.txt) · [C++ enumerator](sims/witness_census_agent39.cpp) · [Python replay](sims/replay_census_agent39.py).

Status: exact k=4 and k=5 classification candidates; independent persistent reviews and primary-text/novelty gate pending. No new verified original-problem count. Next: review the k=4 classification and obtain the source PDF; seek the next defect-two structural classification and further k=6 enumeration.
