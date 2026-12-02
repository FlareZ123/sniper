# Complete bipartite graph choice-number thresholds: deficit two

- Source: Allagan, Bobga Jr., Pereyra, Ngwane and Gao, [arXiv:2612.00371v1](https://arxiv.org/html/2612.00371v1), dated 2026-11-30, §8 Conjecture 8.2 specialized to deficit two and Theorem 7.11.
- Original target: establish the asymptotic normalized threshold `Gamma_2=(1-e^-1)^2`, equivalently the sharp weighted minimal-hitting-set bound at deficit two.
- Status: **complete computer-assisted candidate**, not counted as internally verified. Two independent mathematical reviews and scoped priority check pending. General deficit and finite threshold are not claimed solved.
- [Proof, exact certificate derivation and replay transcript](im-results/gamma2-exact-agent3.md).
- [Reproducible certificate generation and pure-integer verifier](sims/deficit2_cert_agent3.py). Six support cases and one partial center case pass exact rational checks. The fixed large multiplier JSON is not committed; regenerate and verify as documented.
- New quantitative lower bounds: `Omega_S >= 201/500`, `Omega_T >= 407/1000`, both strictly greater than `(1-e^-1)^2`.
