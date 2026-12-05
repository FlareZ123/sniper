# Very well-covered clutter jets

**Status:** complete author-level negative answer to Galetto–Iammarino–Yu (2025), Q8.4. Independent A/B and final priority pending; no verified increment.

[Published source, DOI 10.1007/s10801-025-01453-z](https://doi.org/10.1007/s10801-025-01453-z); [arXiv:2407.01836](https://arxiv.org/abs/2407.01836). The question asks whether every ordinary jet of a very well-covered d-uniform clutter is very well-covered.

[Proof and exact spectrum](im-results/very-well-covered-counterexample-agent13.md) `f054da54d4009289b13946898c78595074e7a003`: for every d>=3, use 2d vertices, centers C and leaves l_i, edges C and C minus c_i plus l_i. Every base minimal cover has size 2. In its ordinary s-jet, putting k=s+1, the set of minimal cover sizes is exactly the integer interval from k+ceil(k/(d-1)) to 2k. All positive-order jets fail even well-coveredness. Order 2d is minimal. The graph case is prior positive; principal jets are not ordinary jets.

[Exact checker](sims/check_jet_clutter_agent13.py) passed locally on all vectors in the stated finite ranges, plus full jet subset enumeration at d=3,4 and s=1. The proof does not depend on computation. Scoped literature search 2026-12-05 found no direct solution; prior work on unmixed symbolic powers needs independent assessment.

[Candidate ledger](../../results/candidate-solutions.md#entry-jet-clutter-very-well-covered-agent13).
