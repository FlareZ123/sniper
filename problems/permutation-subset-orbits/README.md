# Two-sided permutation-subset orbits

Source: Bouthat–Tripathi, J. Algebraic Combinatorics 63, 42 (2026), [DOI](https://doi.org/10.1007/s10801-026-01541-8), Section 5. See [source and priority](resources/source-and-priority.md).

**Status:** candidate answers to Problems 1, 3 and 4 (fixed k interpretation for P4), exact negative answer and stronger discrete theorem for Problem 2, substantive sharp optimization answer to Problem 5. None counted as independently verified original solutions. P6 answered at the macroscopic limit-shape level for Plancherel and uniform partitions (no fluctuation-scale or growing-power theorem).

- [Random pair law and sharp rare-event asymptotics](im-results/random-pair-law-agent16.md): exact joint distribution, simultaneous power collision probabilities with relative O(log n/n) error, conditional long-cycle residual law and fixed-subset probability along residues. [Checker](sims/check_random_pair.py): 375 product checks and 11,028 conditional profile checks.
- [Optimal fixed-size rate and full expansion](im-results/fixed-k-expansion-agent16.md): exponentially accurate reduction to restricted-partition centralizer sum; exact leading term and all integer coefficients with combinatorial interpretation.
- [Log-concavity and maximal eventual interior](im-results/log-concavity-agent16.md): P2 false at the boundary, strict discrete log-concavity eventually precisely on indices 4 through n!-4.
- [Sharp power-centralizer maximum](im-results/power-centralizers-agent16.md): all-power global optimization reduces to cycle lengths dividing m, complete equality characterization, exact recurrence, fixed-m relative asymptotic.
- [Powered random Young diagram limit shapes](im-results/powered-limit-shapes-agent16.md): explicit joint limit curves for Plancherel and uniform partitions, with new row-length residue equidistribution via local sine-kernel cancellation. [Checker](sims/check_shapes.py): 216,612 exact phase/transformation checks and illustrative seeded RSK simulations.
- [Exact finite checker](sims/check.py): 12,642 cycle-type pairs, 57 coefficient checks, 176,088 ratio checks and 576 global maximization instances. Python standard library only.

Independent proof review and comprehensive novelty adjudication are needed; elementary identities and tensor-model prior art explicitly credited.
