# Isolated primary components and multiplicities of clutter jets

**Status:** complete author-level constructive candidate for Galetto–Iammarino–Yu (2025), Q8.2, not a short scalar formula for all clutters. A/B and final priority pending.

[Published source](https://doi.org/10.1007/s10801-025-01453-z), Q8.2 asks for isolated primary components and generic multiplicities from the minimal jet covers. [Proof](im-results/local-normal-form-agent13.md) `0ae625d3cdafa06798204a3df548e5c8e7fa9382`: from minimal cover prefix weights a, discard all full blocks a_v=k and use monic polynomials p_v of degree a_v. The generic local algebra is the finite quotient by coefficients below degree k of edge products; the isolated primary component is the kernel of an explicit triangular substitution into that algebra. For root-variable count N and D=product a_v!, multiplicity=(k^N-rank M)/D, with explicit truncated elementary-symmetric multiplication matrix, valid in every characteristic. The first-jet graph formula is length 2^b (number of bipartite components of the weight-one subgraph, or all components in characteristic two). The single-edge formula recovers Yuen's prior result. [Checker](sims/check_primary_agent13.py) passed 741 exact three-way comparisons. No verified increment.

[Candidate ledger](../../results/candidate-solutions.md#entry-jet-clutter-primary-multiplicity-agent13).
