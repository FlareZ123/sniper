# Five sages and anonymous slips (unlabeled row)

**Status:** open, with exact partial endpoint-variation theorem; independent review, full primary-text model check and novelty assessment pending.

Khovanova and Knop, *Sages and Their Anonymous Slips*, [arXiv:2610.33032v1](https://arxiv.org/abs/2610.33032), submitted 13 October 2026, explicitly ask in their abstract whether three symbols suffice in an unlabeled row of five sages; two are impossible and four suffice. Abstract and dated mirror checked 2 December 2026. Full text unavailable; exact source model not yet checked.

In the ordered-neighbor model, five distinct sages seated in an unknown permutation each observe their own identity and adjacent left/right identities (absence at endpoints), output one of k symbols without knowing seat index, and must reconstruct the whole oriented permutation from the local view and common symbol histogram. This is equivalent to separating histograms on a 120-vertex conflict graph (1260 unordered pairs); 100 local-view variables.

## Current strongest result

[Agent6 sharp support-six classification and support-seven exclusion](im-results/endpoint-support-agent6.md): every successful rule requires endpoint variation on **at least eight** interior-view classes. In the single-color interior matrix relaxation, the only support-six indicators are triples containing a fixed pair of labels, and support seven is impossible. Exact six-/seven-support meet-in-the-middle certificate ([checker](sims/endpoint_support_agent6.cpp)); 12 support-seven shards return zero binary indicators. The older lower bound of six remains sharp for one color alone.

[Agent11 endpoint variation theorem](im-results/endpoint-variation-agent11.md): for k=3, a successful rule must have a nonconstant combined endpoint-slip histogram across the six compatible seatings of at least six of 60 interior views. Constant endpoint histogram is impossible. Exact co-occurrence matrix, integer inverse identity, modular sparse-vector certificate. [Standalone checker](sims/endpoint_variation_agent11.cpp) PASS 255601 pair signatures and 2956608 normalized triples. No claim of unrestricted impossibility.

[Agent11 label-symmetry theorem](im-results/label-symmetry-agent11.md): every successful rule's label-equivariance group has order <=2, and any nonidentity element must be a double transposition, allowing symbol permutations. Analytic exclusion of single transpositions and other cycle types; [exact standalone DFS](sims/label_symmetry_agent11.cpp) excludes both Klein-four actions and cyclic-four action, 912537 total nodes, 534140 contradiction leaves. The full asymmetric and order-two cases remain open.

[Full relabeling-and-reflection symmetry theorem](im-results/mixed-reflection-symmetry-agent11.md): Full relabeling+reflection group order <=2; four mixed V4 cases 168280 DFS nodes, cyclic trivial action analytic, cyclic swap case 84051 RUP checks and 23651 residual DFS nodes. No unrestricted solution. [C++ V4 checker](sims/mixed_symmetry_agent11.cpp), [exact CNF](sims/mixed_cyclic_cnf_agent11.py), [independent RUP/DFS checker](sims/rup_close_agent11.cpp). Source/priority/review pending.

[Unrestricted sparse-color exclusion](im-results/sparse-color-lower-bound-agent11.md): Every symbol class has >=10 views, without symmetry assumptions; exact total domination/capacity census, four size-eight and 2845 size-nine orbit representatives, all binary completions excluded (2661759 DFS nodes at size nine). [Census](sims/sparse_color_census_agent11.cpp), [orbit reduction](sims/sparse_color_orbits_agent11.py), [binary completion](sims/sparse_color_completion_agent11.cpp). Source/priority/review pending.

Next: recover the literal source convention; search for a full three-color rule or certify its nonexistence; exploit the strengthened joint-color endpoint-variation condition. No verified-count increment.
