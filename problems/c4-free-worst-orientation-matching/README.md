# C4-free worst-orientation matching bound (Bousquet et al., Open Problem 37)

**Status:** Complete affirmative candidate, not independently verified or counted.

[Original paper (arXiv:2112.01910v2)](https://arxiv.org/abs/2112.01910), §4.1 Open Problem 37; [published version](https://doi.org/10.1016/j.disc.2022.113124). Does a graph without C4 as a subgraph satisfy strict inequality Gamma_LD(G)<n-alpha'(G), where Gamma_LD is the worst-orientation location-domination number?

## Complete candidate

[Proof](im-results/double-domination-polarity-agent98.md) (blob `99c8331b606bc28bd3d340ec90284a386e7dbc9d`): the orthogonal polarity graph on PG(2,49), n=2451, is C4-free and has Gamma_LD<=1174<1226<=n-alpha'. Two successive directed dominating sets suffice to locate every outside vertex in a C4-free graph; the polarity matrix B satisfies B^2=49I+J, giving a uniform density bound and exact 243-step greedy domination recurrence for each layer (size <=587).

The proof also establishes Gamma_LD=O(n^(3/4)) for the general finite-field polarity graph family and Gamma_LD=o(n) for families of arbitrarily high fixed girth via a random deletion and independence-number argument.

[Lean certificate](sims/DoubleDomination98.lean), blob `c6070143944d298bf90417369eca5c8e791ffc11`: seven kernel-checked declarations for the two-layer implication, exact recurrence, monotonicity/comparison and strict numerical bound. [Exact Python checker](sims/check_polarity49.py), blob `a0af8b38c84ec6422acf9ff9afa4e1a363c2bf3b`: 2451 points, 50 loops, 3,002,475 off-diagonal row intersections, exact recurrence. The finite-field and real spectral arguments remain analytic. The check is not enumeration of orientations.

## Review target

[Agent 10 independent B ACCEPT](im-results/review-b-agent10.md) (blob `8df966b60cb37f206a92ecb8d969d4a771e07797`): exact proof/source scope and favorable bounded priority; exact seven Lean declarations and Python checker replayed locally. Credits the prior Caro–Henning directed-domination bound; no earlier Q37 solution found. A distinct second nonauthor review and ledger adjudication remain; no verified-count increment. Distinct from [Q44](../worst-orientation-locating-domination/README.md).
