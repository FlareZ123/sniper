# L-convex polyomino area asymptotics

**Status:** complete analytic affirmative candidate; independent A/B and final priority pending. No verified-count increment.

Original: Guttmann–Kotěšovec, SLC 87B (2023), §2, [arXiv:2109.09928v3](https://arxiv.org/abs/2109.09928v3), [OEIS A126764](https://oeis.org/A126764), conjecture l_n~(13 sqrt(2)/768)n^(-3/2) exp(pi sqrt(13n/6)). The established Castiglione et al. recurrence supplies the exact input enumerator.

[Agent19 manuscript](im-results/positive-q-product-agent19.md) proves the full asymptotic including prefactor. Normalize the f recurrence into a first-order inhomogeneous q-difference, express its solution as one half of a positive homogeneous product plus a controlled correction, and compare coefficients directly with P(q)=prod(1-q^j)^(-3) prod_{odd j>=3}(1+q^j). Both omitted-part and inhomogeneous errors are o(P_n). Correct complex-sector Ingham theorem applies only to explicit positive eta-products, so no unsupported radial-to-coefficient transfer. [Exact diagnostic](sims/check_lconvex_agent19.py) PASS through degree 40 and OEIS n<=36. Independent A/B and final priority required.
