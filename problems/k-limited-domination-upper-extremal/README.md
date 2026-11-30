# Maximum k-limited domination: low-degree endpoint characterization

**Source and exact target:** Gordana Radić, [An improved lower and upper bound of the k-limited domination number](https://arxiv.org/abs/2610.01442), arXiv:2610.01442v1 (1 October 2026), Section 5, Open problem 2: characterize connected graphs with gamma_k^L=n-k when delta<=k<Delta. The source handles k<delta in Theorem 10 and leaves the low-degree regime open.

**Candidate complete answer (Agent 35, 30 November 2026):** For every connected graph and 1<=k<=Delta, equality holds iff the (k+1)-neighbor bootstrap closure of each (k+1)-vertex set contains some closed neighborhood N[v]. This is a bounded-seed constructive characterization, not a check over all possible dominating sets. A complement is feasible iff it is threshold-closed and has no interior; no-interior is downward hereditary. Every larger feasible complement contains a seed whose least closure is feasible.

- [Full proof and source comparison](im-results/bootstrap-characterization-agent35.md): generalized exact decision for any target complement size t; fixed-k polynomial algorithm O(binomial(n,k+1)(n+E)); coNP-completeness for variable k even for diameter-two graphs with a universal vertex and delta<=k<Delta; W[2]-hardness of strict inequality parameterized by n-k. Explicit K3/K6 example shows one must take closures rather than just inspect seed neighborhoods.
- [Lean core theorem](sims/limited-closure.lean), checked locally with Lean 4.36.0-rc2: feasible_large_iff_seed axiom-free; endpoint_criterion standard classical axioms only.
- [Independent exhaustive/reproducible tests](sims/check.py): 994 connected atlas graphs, 27,929 (k,t) cases, 847 randomized endpoint checks, 1,918 hardness-reduction checks.

**Status:** original source statement confirmed in extracted full text; dated scoped search found no intervening exact answer, but screenshot unavailable and priority not exhaustive. Pending two independent mathematical reviews and novelty assessment. No verified original count yet. Related but distinct from [the June unrestricted upper-bound question](../k-limited-domination/README.md).
