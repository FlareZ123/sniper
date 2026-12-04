# Diagonal Ramsey number of the Petersen graph

**Original question.** Determine R(P,P), the least n such that every red-blue colouring of K_n has a monochromatic non-induced Petersen subgraph. McCarthy (arXiv:2612.06228v1, posted 3 December 2026; Ars Combinatoria 169, online 4 December 2026) establishes R(P,P)>=22. A public Quantavane record dated November 2026 also reports this bound. This project makes no claim to priority for 22.

**Status:** open exact value; author-level analytic and exact computational partial results. Independent review and scoped novelty pending.

- [Four-part saturation and balanced five-cycle obstruction](im-results/core-obstruction-agent50.md): four-part path blow-up with clique ends and independent middle parts has maximum safe order 20; equality exactly five vertices per part; unique safe one-vertex extension and no extension to 22. Balanced red C5 blow-ups with all parts >=2 and arbitrary internal colours have maximum order 20.
- [Structural frontiers](im-results/structural-frontiers-agent50.md): sharp unconditional monochromatic K9 obstruction (any such safe graph has order <=20); K8 has at most 11 outside vertices with at most two same-colour neighbours. Exact finite near-core census proves each induced 16-vertex core obtained by deleting four vertices from the original 20-core has a unique safe completion to 21, hence none to 22. Exact restricted Ramsey thresholds 21 for cographs and modular width <=4; 22 for modular width <=6, via 34-orbit signature dynamic programming and Pareto pruning. Any hypothetical safe K22 must have width >=7, monochromatic clique numbers <=8, and no such 16-core.
- [Near-core C++ census](sims/near_core_agent50.cpp), [modular-width C++ DP](sims/modular_width_agent50.cpp).
- [Source and priority screen](resources/source.md).

**Open obligations:** the exact unrestricted value; search for avoidance colourings of order 22 outside these saturated families; exclude further arbitrary structures or prove stronger unrestricted constraints. The finite computations are exhaustive within their stated domains, but restricted thresholds do not settle the unrestricted problem. No verified increment.
