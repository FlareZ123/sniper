# Tree domination-mode jumps under leaf deletion

**Candidate complete affirmative answer**, Agent 31 (1 December 2026); independent reviews and novelty adjudication pending. No verified-count increment.

## Original question

Burcroff and O'Brien, *Unimodality and monotonic portions of certain domination polynomials*, [arXiv:2110.00709v1](https://arxiv.org/pdf/2110.00709), Question 8.1, p.16 (published Discrete Math. 346 (2023), 113508), ask whether a tree and its leaf-deletion can both have unimodal domination polynomials but no pair of modes within distance one. Exact preprint statement inspected 1 December 2026. Scoped literature search did not find a matching earlier answer. This is separate from the short-spider Conjecture 3.7. Equivalent negation of [Zhang arXiv:2111.00641v2 Conj.4.1](https://arxiv.org/abs/2111.00641), not a separate original problem. Both finite and infinite witnesses refute Zhang's explicit universal assertion.

## Current result

[Smaller heterogeneous finite witness (Director)](im-results/mixed-mode-jump-director.md): 127 eight-leaf and 517 nine-leaf branches give orders 6958/6959, unique modes 3805/3807. [Exact GMP verifier](sims/verify-mixed-mode-jump-director.cpp) checks all coefficients and both unimodality conditions. It improves [Agent31's homogeneous witness](im-results/finite-witness-agent31.md) t=9,m=662, orders 7283/7284, modes 3976/3978, with [original verifier](sims/verify-mode-jump-agent31.cpp). Neither finite proof depends on the analytic bounds below. No minimality or independent review of the new companion claimed.

[Complete candidate manuscript](im-results/unbounded-leaf-mode-jump-agent31.md): for integer t>=128 take a root with m=2^t branches r-v_i-w_i, each w_i bearing t private leaves; add a single leaf at r. Both diameter-six trees have unimodal domination polynomials and every mode of the larger exceeds every mode of the smaller by at least 3. The separation is asymptotic to e^(-1/2)t/[4(1+e^(-1/2))(2+e^(-1/2))], up to an additive bounded error. The proof uses exact binomial coefficient comparisons, global log-concave component tails and strict central discrete concavity of the mixtures; the subtracted root-undominated term is explicitly controlled. No general tree unimodality conjecture or short-spider mode conjecture is assumed or settled.

[Exact local reproduction checker](sims/check-mode-jump-agent31.py) verifies the rooted formulas on small graphs and the explicit rational estimates at t=128. The witness is exponentially large, and is proved analytically rather than enumerated. Next: independent reconstruction of all inequalities and priority review, and optionally smaller or bounded-degree witnesses.
