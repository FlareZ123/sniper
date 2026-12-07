# Modular p-group representation divisibility

**Status:** Complete affirmative author candidate for the modular case in Wang's preprint; all finite p-groups and split local algebras. Independent correctness, final-journal source scope and priority review pending. No verified increment.

Source: Chen Wang, [arXiv:1709.04829v1](https://arxiv.org/abs/1709.04829), printed pp. 2, 17–20; JCTA 167 (2019), 121–154, [DOI](https://doi.org/10.1016/j.jcta.2019.04.005). The modular noncyclic abelian p-group case asks for quadratic lower divisibility. The exact preprint was accessible; final full journal version was not. Scoped searches 2026-12-07 located no later answer; priority remains unestablished.

[Full analytic proof](im-results/fixed-space-agent106.md) `7266eda4a18255492ff5c9e1ea06ca267b784f35`: for G of order d>=2, q=p^v, r=ceil(n/d), the count of labeled representations is divisible by q^E, where E=min_{r<=k<=n} ((k-r)(k-r+1)/2 + k ceil((d-1)(n-k)/d)). Thus the p-adic valuation is at least v(d-1)^2 n^2/d^3-O(n) and at most O(n^2). No commutativity assumed. The companion covers split local finite-dimensional F_q-algebras. The main mechanism is truncated Gaussian inversion over a guaranteed large fixed subspace, combined with a free-cover bound for lifts.

Reproduction: [Lean arithmetic](sims/FixedSpaceDivisibility.lean) `ec5f1e0a068c1be48c87f3885bbaeacda55bf37b`, six kernel-checked declarations in Lean 4.36.0-rc2; module/counting bridge analytic. [Python exact checks](sims/check.py) `3f9c7c20644e309a315ea42fffff98fc3b84e131`: 8,925 Gaussian identities and 29,700 endpoint checks. [C++ exact matrix counts](sims/check.cpp) `1f4b422b451c728ae28c2c49a44d53f4e30ed9b5`: 28 counts from seven groups, n<=4 over F_2. Run `python3 sims/check.py` and `g++ -O3 -std=c++17 sims/check.cpp -o /tmp/check106 && /tmp/check106`.

Distinct broader rank conjecture from the same paper: [disproof candidate](../homomorphism-p-rank-divisibility/README.md). Two independent nonauthor reviews requested.
