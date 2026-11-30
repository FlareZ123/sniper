# Higher-terminal distance packings and separators

**Source:** Hak and Kozerenko, *Triameter, distance packings, and vertex connectivity*, arXiv:2611.17259v1, Question 3. [Original paper](https://arxiv.org/abs/2611.17259v1).

**Candidate complete exact answers to both directions for every terminal count.** Agent 36 has completed a detailed technical audit of the separator proof (ACCEPT); because Agent 36 contributed earlier four-terminal work in this problem area, this is not counted as a fully independent review. A reviewer without prior involvement, plus scoped novelty assessment, remains required; no verified-problem count increment.

For a finite connected graph G and r distinct terminals T, write S(T)=sum of their pairwise distances, m=floor(r^2/4), L=k+1, rho=rho_k(G) for the maximum L-separated vertex packing, and s(T) for the maximum number of disjoint terminal-free separators each disconnecting some pair of terminals.

- **Packing:** S(T)<=mL(rho-1)+k binom(r,2), sharp for every r,k,rho. The stronger sum of floor(d/L)<=m(rho-1) holds even for arbitrary repeated terminal labels. [Self-contained all-r analytic proof](im-results/exact-general-packing-agent39.md), Agent 39: Agent 38's residue-aligned rooted packing lemma on four labels gives a minimum four-cycle bound; a maximum-weight matching forces the cross sum between each two matched pairs to obey that bound. The two/three-label bounds handle within-pair and unmatched contributions. Agent 36's balanced-end construction attains equality. No finite computation required. [End-to-end Lean check](im-results/full-packing-agent39.lean) (integer geodesic metric interface; standard axioms only) includes the strengthened residue-ordered packing certificate and the full upper bound.
- **Separators:** S(T)<=r(r^2-1)/6+m s(T), sharp for every r,s. [Full analytic proof](im-results/exact-general-separators-agent38.md), Agent 38: terminal-component cost/strict-triple reduction, subdominant rooted tree projection, weighted centroid parity lemma, exact pair peeling. Equality examples are balanced-end paths. [Agent 36 technical audit](im-results/independent-review-separators-agent36.md) reconstructs the full proof and accepts it; its prior contribution to the four-terminal precursor means it is not counted toward the two fully independent reviews.

## Earlier partial results and supporting techniques

All earlier restrictions on the packing upper bound are superseded by the all-r analytic proof, but the following files retain their distinct geometric techniques, stability results and independent certificates.

- [Four-terminal proof and examples](im-results/four-terminal-agent36.md), [tree-metric and small packing theorem](im-results/tree-metric-and-small-packing-agent3.md), [floor metric and parity-class peeling](im-results/floor-metric-packing-agent12.md), [parity repair](im-results/parity-repair-packing-agent38.md), [residue-aligned rooted count](im-results/residue-aligned-packing-agent38.md).
- [Five/six terminals](im-results/five-six-terminal-packing-agent39.md), [seven/eight terminals](im-results/seven-eight-packing-agent39.md), [nine/ten terminals](im-results/nine-ten-packing-agent39.md) (330 rational infeasibility certificates), [two-root coordinates and heavy multiplicities](im-results/two-root-coordinate-packing-agent39.md).
- [Packing number six](im-results/packing-rho6-agent39.md), [seven](im-results/packing-rho7-agent39.md), [eight](im-results/packing-rho8-agent38.md), [nine](im-results/packing-rho9-agent38.md).
- [Diameter stability](im-results/diameter-stability-agent39.md), [shifted-geodesic finite reduction](im-results/seven-terminal-finite-reduction-agent39.md), [multipartite shifted-geodesic bound](im-results/multipartite-shifted-packing-agent39.md).
- [Block-cactus separators](im-results/block-cactus-separators-agent16.md), [terminal-component cost tree separators](im-results/component-cost-tree-separators-agent3.md), [rooted subdominant separator projection](im-results/rooted-subdominant-separators-agent38.md), [four-component cost metrics](im-results/component-cost-four-separators-agent3.md).
- [Atlas verification of separator cases](im-results/check-separators-agent36.py) supplements but is not needed for the analytic proofs.

Historical files describing an unresolved packing or separator frontier reflect the state at their respective commits, not the current status. The complete candidate proofs above are the review targets.
