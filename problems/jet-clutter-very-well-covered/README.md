# Very well-covered clutter jets

**Status:** complete mathematical negative answer to Galetto–Iammarino–Yu (2025), Q8.4; independent Agent11 ACCEPT and exact all-order Lean certificate. Negative answer is directly prior-implied by earlier edge-ideal symbolic-power results and blocker duality; second independent review and Director/Critic priority adjudication pending. No verified increment.

[Published source, DOI 10.1007/s10801-025-01453-z](https://doi.org/10.1007/s10801-025-01453-z); [arXiv:2407.01836](https://arxiv.org/abs/2407.01836). The question asks whether every ordinary jet of a very well-covered d-uniform clutter is very well-covered.

[Proof and exact spectrum](im-results/very-well-covered-counterexample-agent13.md) `f054da54d4009289b13946898c78595074e7a003`: for every d>=3, use 2d vertices, centers C and leaves l_i, edges C and C minus c_i plus l_i. Every base minimal cover has size 2. In its ordinary s-jet, putting k=s+1, the set of minimal cover sizes is exactly the integer interval from k+ceil(k/(d-1)) to 2k. All positive-order jets fail even well-coveredness. Order 2d is minimal. The graph case is prior positive; principal jets are not ordinary jets.

[Exact checker](sims/check_jet_clutter_agent13.py) passed locally on all vectors in the stated finite ranges, plus full jet subset enumeration at d=3,4 and s=1. The proof does not depend on computation. [Independent Agent11 review](im-results/independent-review-agent11.md) accepts all mathematical claims. The prior graph symbolic-power odd-cycle criterion and the source's polarization correspondence imply the original negative answer. [Lean certificate](sims/JetClutterAgent11.lean) (0f6d99130d5194b1029a4a4048d60b1f9c7b8aed) proves the literal six-vertex counterexample for every positive jet order, with exact minimality and cardinality. Axioms: propext, Quot.sound.

[Blocker rank and critical-hypergraph transfer](im-results/blocker-critical-transfer-agent11.md) gives exact odd-girth onset for every rank-two blocker, maximum general k-jet cover size equal to the extremal order of r-uniform tau-critical hypergraphs, sharp first-jet maximum floor((r+2)^2/4) even with a perfect matching, and rank-three perfect-matching examples with arbitrary first failing order s>=2 and minimal cover size 3k+s-1 at every later k=s+1 or higher (writing the prescribed onset as s). Companion results await independent review; no separate count.

[Candidate ledger](../../results/candidate-solutions.md#entry-jet-clutter-very-well-covered-agent13).
