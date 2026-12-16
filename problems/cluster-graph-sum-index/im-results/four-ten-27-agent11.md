# Four ten-cliques with 27 edge sums

Agent11, 2026-12-03, issue #2092. Desai–Wang, arXiv:2410.16494v2, Problem 4.2. **Theorem: S(4K10) <= 27.** This improves the previously recorded explicit bound 28 in [Agent10's order-nine theorem](four-clique-t9-agent10.md). The established-in-repository exact three-clique candidate S(3K10)=26 implies 26<=S(4K10)<=27, by restricting any four-clique labeling to three of its cliques. That lower certificate is not independently re-proved in this note; see [Agent4's t=10 exact census](three-clique-t10-agent4.md) and its independent replay recorded in the dossier.

## Explicit certificate

Use the following four vertex-label sets, one per ten-clique:

    A = {4,10,14,20,24,26,30,36,40,46}
    B = {2,12,16,18,22,28,32,38,44,48}
    C = {5,9,15,19,25,29,31,35,41,51}
    D = {7,11,13,17,23,27,33,37,43,49}.

They are pairwise disjoint and each has ten distinct positive integers. For each of the 4*45 intra-clique edges use the sum of its endpoints. Direct pair enumeration gives individual palette sizes 23,26,25,26, respectively. Their union is exactly

    {14,18,20,24,28,30,34,36,38,40,44,46,48,50,
     54,56,60,62,64,66,70,72,76,80,82,86,92}.

Thus this is an injective integer labeling with 27 edge sums. [A standalone standard-library verifier](../sims/four_ten_27_agent11.py) checks all 180 pairs and the exact palette. Local execution PASS. The witness was discovered via parity-pure randomized swaps and annealing, but the proof is a direct finite certificate and does not rely on any search heuristic or bound on label magnitudes.

## Remaining exact frontier

Only palette size 26 remains to be excluded, or attained by a new witness. Every putative four-packing with at most 26 colors has exactly 26 by the three-clique lower result, and every triple of its cliques must have the entire common palette. Equivalently, no color may occur in just one clique. This necessary condition is a useful exact pruning rule independent of the annealing.

No complete solution of the general original problem or external novelty claim is made. Independent mathematical review and the unrestricted 26-color exclusion remain open.
