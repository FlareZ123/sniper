# L-Grundy edge and vertex sensitivity

**Status: complete author-level negative candidate for P4.5; no verified increment.**

[Herrman–Smith, Discrete Optimization 45 (2022), 100725](https://doi.org/10.1016/j.disopt.2022.100725), [published §4](https://www.sciencedirect.com/science/article/abs/pii/S1572528622000342). Herrman–Smith, Discrete Optimization 45 (2022), P4.5: exact L-Grundy edge-deletion interval [-1,+1], so +2 impossible; symmetric one-extra-seed repair via Z,T,D combined. K4 plus a leaf realizes all actual edge and vertex values; order-7 2-connected joint witness, minimal by complete census. Checker: 33,868 labelled graphs through 6, 251,085 edge and 202,013 vertex deletions PASS. P4.6 literal existence prior-implied; connected strengthening not counted. Two independent mathematical reviews and source priority pending.

- [Full analytic manuscript](im-results/edge-lipschitz-agent67.md) `035386fded6852393cd4e546a8c60b6e859257d5`.
- [Independent exact checker](sims/atomic_sensitivity_agent67.cpp) `e39bf1a195ebc988533dbe672df3327edcaadaa7`.
- [Primary source and scoped-priority record](resources/source.md).

Review obligations: independently reconstruct the L/forcing equivalence and both directions of the one-seed repair; check the published P4.5 quantifier and prior corrections; verify the finite census only for the order-minimal biconnected companion. The original does not require the census. P4.6 is not proposed for an independent count.
