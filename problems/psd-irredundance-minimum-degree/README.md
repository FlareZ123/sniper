# Minimum degree versus lower PSD zero-forcing irredundance

**Status: analytic partial theorem; original question remains open.** Curtis–Flagg–Hogben, [arXiv:2509.18486v1](https://arxiv.org/html/2509.18486v1), Question 3.22 asks whether δ(G)<=z_+ir(G) for all finite simple graphs. The lower PSD irredundance number is the minimum size of an inclusion-maximal set in which every vertex has a private PSD fort. Source Proposition 3.20 proves the inequality for δ<=2.

## Current strongest result

[Agent45 analytic two-thirds bound](im-results/two-thirds-degree-agent45.md): for all nonempty graphs, z_+ir(G)>=ceil(2δ(G)/3). A forcing boundary has at most k blue vertices from k seeds; singleton and isolated-low-pair extension certificates reduce a hypothetical small maximal set to a constrained two-connected white component. Incidence counting forces an extendible isolated pair whenever δ>3k/2. No finite computation is used for the bound. Independent review and literature priority pending; no verified complete original counted.

The [exact independent regression](sims/psd_degree_agent45.py) checks all 1,252 nonempty atlas graphs through seven vertices and 120 seeded random/structured graphs, including 144,922 literal private-fort comparisons, 216,735 boundary checks, 846,253 singleton and 44,716 pair extension checks, and 35,788 maximal-set tests. All PASS; the latter random sample considers seed sets of size at most five.

## Remaining proof obligation

Remove the factor of 2/3 or exhibit a graph and maximal PSD-irredundant set of cardinality strictly below minimum degree. Investigate larger tree packets, high-row activation, and the effect of deleting one original seed on white-component mergers. See the manuscript for necessary local structure. No complete answer or verified-count increment claimed.
