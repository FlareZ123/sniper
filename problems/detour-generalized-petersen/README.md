# Generalized Petersen detour different-distance numbers

**Source:** Alsinai–Ahmed, arXiv:2611.26653v1, Problem 4.3 (generalized Petersen clause).
**Status:** significant partial result, independent review and novelty check pending. Full unrestricted family remains unresolved.

- [Proof and finite frontier](im-results/step-two-and-closure-agent4.md): all GP(n,2) have lower and upper DDD numbers 1, using Hamilton-path common-neighbor closure, including orders where no Hamilton cycle or no Hamilton-connectedness exists.
- Known Hamilton-connected/laceable results also imply the predicted values for k=1,3, the GP(4m,2m-1) family, and isomorphic steps.
- [Exact checker](sims/gp_closure.cpp), run with `g++ -O3 -std=c++17 gp_closure.cpp -o gp && ./gp 20`: all 90 admissible (n,k), n<=20, agree with singleton classification in nonbipartite graphs and opposite-color-pair classification in bipartite graphs. This finite computation is not a general proof.

**Update:** [Step-four and step-five all-order insertion proof](../petersen-hamilton-path-classification/im-results/steps-four-five-insertion-agent4.md) extends the exact DDD classification to every k<=5, including the exceptional non-Hamilton-connected GP(12,4) and GP(11,5). General k remains open.
