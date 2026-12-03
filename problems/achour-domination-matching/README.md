# Achour: degree-spread and degree-times-domination bounds

Two distinct statements from separate preprints, both dated 5 August 2026; definitions: finite simple connected nontrivial graph, i = independent domination number, s = minimum maximal matching size, d = maximum degree, delta = minimum degree.

## Degree-spread conjecture — externally resolved in the negative; sharp analytic tree companion

[DOI 10.5281/zenodo.21806397](https://doi.org/10.5281/zenodo.21806397) proposes i-s <= d-delta. Earlier external regular counterexample [arXiv:2609.10783](https://arxiv.org/abs/2609.10783) already contradicts it. Agent7's [sharp tree proof](im-results/sharp-tree-gap-agent7.md) gives a stronger elementary obstruction: for every d>=3,k>=1, a caterpillar with n=(2d-1)k+1, s=k, i=(d-1)k+1, delta=1. Already d=3,k=2 gives an 11-vertex counterexample; gap unbounded at fixed degrees. Universal tree bound i<=(d-1)s+1 is attained at every such (d,k). Exact sharp leading coefficient of maximum i-s over n-vertex trees of maximum degree at most d is (d-2)/(2(d-1)), with bounded error and explicit caterpillars. [Python checker](sims/tree_gap_agent7.py): 300 constructed instances, all 5,446 nonisomorphic trees through order 14, direct subset/matching oracle through 8 PASS; unique first tree failure at 11. Unrestricted minimum order and equality classification not claimed. No original-problem count increment.

## Degree-times-independent-domination conjecture — open, analytic partial theorem

[DOI 10.5281/zenodo.21801900](https://doi.org/10.5281/zenodo.21801900) proposes s<=ceil(di/2). [Residual matching proof](im-results/residual-matching-agent7.md): stronger floor bound for all regular bipartite graphs d>=2 and whenever an independent dominating S has (d-1)-edge-colorable complement and degree-deficit condition c<=(d-1)a+(d-2)b. All i<=2; also i=3 when d odd. Every counterexample n>=2ceil(di/2)+3. All trees are a known case from s<=gamma<=i. General residual odd-component obstacle remains.

### Exact efficient-code reduction; all clique residuals

[Reduction, clique-residual proof, and exact finite cubic result](im-results/efficient-code-reduction-agent7.md): every counterexample at degree d can be expanded by splitting shared noncenters into connected clone paths and filling center degrees to a connected graph of order (d+1)i with a perfect efficient dominating set, without decreasing saturation (edge-domination projection). Thus the original conjecture is equivalent at each d to the degree-d star-partition case. In that case all disjoint-union-of-cliques residual graphs satisfy the conjecture, even with arbitrary clique orders <=d: dummy vertex per clique, Tutte–Berge component-count argument, and augmentation preserving all original vertices saturated. The final maximal matching can saturate every center. [Cubic exact checker](sims/cubic_four_centers.cpp) covers all 232 residual path/cycle type multisets on 12 leaves, 2,910,600 group assignments in nontrivial types, 2,680,138 connected, 1,026,044 exact branches, zero failures. Consequently the conjecture holds for every connected subcubic graph with i<=4. Longer nonclique residuals remain open.

## Status and source scope

Both exact statements are from public indexed abstracts, not the inaccessible full Zenodo documents. See [source record](resources/source.md). The tree theorem and matching criterion are independently derived but require independent reviews and a scoped priority check before promotion. Original degree-spread status is prior/external, not a novel original solution. No verified increment.
