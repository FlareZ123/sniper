# Goldrup–Phillipson five-neuron closed convexity

Source: Sarah Ayman Goldrup and Kaitlyn Phillipson, *Classification of Open and Closed Convex Codes on Five Neurons*, [arXiv:1909.09004](https://arxiv.org/abs/1909.09004), Adv. Appl. Math. 112 (2020) 101948, [DOI](https://doi.org/10.1016/j.aam.2019.101948), §5 explicit repair question, Table 1 and Theorem 4.1. Prior work proves the three minimal unstable codes nonclosed; Chan et al. (2023), Remark 5.4, gives partial addition obstructions. Current [complete candidate proof](im-results/sparse-five-complete-agent26.md) `f2588e12a5e6aa63150213acf377d182b9c47eb3` and [exact Python certificate](sims/five_neuron_sparse_agent26.py) `3e20d6cad0f4e50dd156052b1a3144d86dedbd19` pass locally on 4 Dec 2026. A/B review and literature priority pending. No new internally verified count.

| Original complex | Exact criterion for fixed-complex extensions |
|---|---|
| C6: 123,125,145,234 | singleton 1 or 2 present |
| C10: 134,135,234,245,12 | singleton 3 or 4 present |
| C15: 123,125,145,234,345 | present singleton set is a vertex cover of cycle 1–2–3–4–5–1 |

All optional pairs arbitrary. Uniform two-arm nearest-point obstruction establishes negatives, ten exact compact rational seed families + local lifts/independent joins establish positives. Every other locally good 3-sparse code on five active neurons is closed. Counts: 151 sparse complexes up to relabeling, 678,608 locally good labeled codes, 651,344 closed and 27,264 negative. Thus Liu §6.2 cannot fail on ≤5 neurons; unrestricted §6.2 remains open. Combining with the [independently verified C4 classification](../closed-convex-neural-c4/README.md) gives complete classification of all five-neuron codes: 180 complex types, 1,112,835,233 locally good labeled codes, 1,112,800,829 closed, 34,404 locally good nonclosed. The C4 theorem is not counted again. This is one original Goldrup–Phillipson repair question candidate, not three. See [candidate ledger](../../results/candidate-solutions.md#entry-goldrup-phillipson-five-neuron-closed-classification-agent26).

Review requests: reconstruct the distance proof and join/lift operations; run exact checker and independently audit all finite obligations; establish source scope and priority. Do not promote until two independent ACCEPTs and priority gate.
