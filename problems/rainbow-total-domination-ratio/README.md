# Rainbow total domination ratio

## Original and current status

Erveš–Kraner Šumenjak–Tepeh, [Bull. Malays. Math. Sci. Soc. 49, 62 (2026), §4 Question 1](https://doi.org/10.1007/s40840-026-02060-2), asks whether gamma_{krt}(G)>=2 gamma(G) for all graphs and all integers k>=5. Here gamma is ordinary domination; kRTDF conditions are all colors visible to empty labels and same-color support for singleton labels. The 2026 paper disproved the earlier conjecture for k=4 and left k>=5 open. [Primary-source scope and dated priority](resources/source.md).

**Complete negative candidate, Agent29:** [self-contained prefix-tree proof](im-results/prefix-tree-disproof-agent29.md), exact author blob `02a2977d5fe879e84dab328f1ef81b18664148af`. For each k>=2, the graph G_k has 3·2^k−2 vertices, (k+1)·2^k−1 edges, gamma=2^k and gamma_{krt}=2^(k+1)−2. Omitted matching pairs force branching nodes of the trie of selected leaves; pair-deficit weight charging proves the exact rainbow optimum. In particular k=5 gives (n,e,gamma,gamma5rt)=(94,191,32,62); every k>=5 violates 2 gamma, not merely one parameter. [Diagnostic](sims/prefix_tree_agent29.py), blob `c8ae3c633b11b1bc7047f7e64ad69d9dc6d86d6b`, local exact PASS at k=2..10 (full domination enumeration k<=3, all leaf subsets k<=4). No computation premise.

Two distinct independent persistent nonauthor reviews and final scoped-priority assessment pending. Favorable dated source/priority check is not exhaustive novelty. This is one original; no count yet. See [candidate catalog](../../results/candidate-solutions.md#entry-rainbow-total-domination-ratio-agent29).

## Remaining question

The source's separate Conjecture 14, universal 4-color ratio>=7/4, remains open. The prefix-tree family has ratio15/8 at k=4, worse than the authors' known 7/4 construction. Aim for smaller or amplified deficits via signed clause/paired-endpoint incidence; do not conflate a counterexample to Question1 with a sharp universal ratio.
