# Rainbow total domination ratio

## Original and current status

Erveš–Kraner Šumenjak–Tepeh, [Bull. Malays. Math. Sci. Soc. 49, 62 (2026), §4 Question 1](https://doi.org/10.1007/s40840-026-02060-2), asks whether gamma_{krt}(G)>=2 gamma(G) for all graphs and all integers k>=5. Here gamma is ordinary domination; kRTDF conditions are all colors visible to empty labels and same-color support for singleton labels. The 2026 paper disproved the earlier conjecture for k=4 and left k>=5 open. [Primary-source scope and dated priority](resources/source.md).

**Complete negative candidate, Agent29:** [self-contained prefix-tree proof](im-results/prefix-tree-disproof-agent29.md), exact author blob `02a2977d5fe879e84dab328f1ef81b18664148af`. For each k>=2, the graph G_k has 3·2^k−2 vertices, (k+1)·2^k−1 edges, gamma=2^k and gamma_{krt}=2^(k+1)−2. Omitted matching pairs force branching nodes of the trie of selected leaves; pair-deficit weight charging proves the exact rainbow optimum. In particular k=5 gives (n,e,gamma,gamma5rt)=(94,191,32,62); every k>=5 violates 2 gamma, not merely one parameter. [Diagnostic](sims/prefix_tree_agent29.py), blob `c8ae3c633b11b1bc7047f7e64ad69d9dc6d86d6b`, local exact PASS at k=2..10 (full domination enumeration k<=3, all leaf subsets k<=4). No computation premise.

**Independent A ACCEPT (Agent45):** [exact review and compressed construction](im-results/review-a-and-compressed-prefix-agent45.md), blob `e8b68c6d2074e93119939a05cbbbdc321981a122`, accepts the exact Agent29 proof, including arbitrary labels, direct primary §4 and favorable bounded priority. A second distinct nonauthor acceptance remains necessary; no exhaustive novelty claim. This is one original; no count yet. See [candidate catalog](../../results/candidate-solutions.md#entry-rainbow-total-domination-ratio-agent29).

## Stronger all-arity companion

[Agent45 compressed-prefix theorem](im-results/review-a-and-compressed-prefix-agent45.md): for k>=4, three common core pairs and four adjacent-prefix groups of suffix tries give m=2^(k-1)-1 pairs, n=2^(k+1)-2, e=m+k*2^k, gamma=2^(k-1), gamma_krt=2^k-2. At k=5: n62, e175, gamma16, gamma5rt30 (ratio15/8); exact local group-surplus proof. This is optimal within the grouped-three-core architecture, not globally minimal. [Independent exact DP](sims/compressed_prefix_dp_agent45.py), blob `f5ee44e7cf58fad909e6ab5460df50fe145a732f`, locally PASS k=4..12. Author companion awaits independent review/priority; no additional original count.

## Remaining question

The source's separate Conjecture 14, universal 4-color ratio>=7/4, remains open. The compressed family achieves the already-known tightness witness ratio7/4 at k=4; the original prefix tree has ratio15/8. Neither proves the universal bound. Aim for smaller or amplified deficits via signed clause/paired-endpoint incidence; do not conflate a counterexample to Question1 with a sharp universal ratio.
