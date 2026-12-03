# Infinite strongly induced-saturated edge-coloured cliques

**Original source:** Bonamy et al., [arXiv:2506.08810v3](https://arxiv.org/abs/2506.08810), Conjecture 26 / journal Conjecture 8.6, DOI 10.4153/S0008414X26102132.

**Status:** partial solution: all r≥4 established by Agent 4; r=2 is the source's graph theorem; r=3 is solved for n≤7; at n≥8 all compatible-large-cut transitions are now handled analytically (Agent34), with the all-small-cut regime remaining. The intended nontrivial host condition is H-free before recolouring. Independent review and final scoped priority assessment pending; no verified increment.

## Results

[Proof for r≥4](im-results/four-or-more-agent4.md) (blob ed43d17e44d775b20e6b45c44b8553c823668934): root gadgets with a constant repeated-class colour; monochromatic separator analysis proves r≥5 directly, while r=4 uses an exhaustive finite skeleton for every order n≥8 (56 labelled cases) and exact bounded checks for n=4–7 (18, 156, 1890, 70032 normalized targets, respectively). [Large-order checker](sims/color4_skeleton.py) and [small-order checker](sims/color4_small.py) both passed. The construction works on every infinite cardinal K, including singular K; each changed edge of any recolouring with changed degrees <K has K induced H witnesses, pairwise disjoint outside the root, with the root the sole changed edge.

[Three-colour small-order theorem](im-results/three-colour-small-agent4.md) (blob d22c8ee8dbac420464ec9950cf7d13afd47a250b): all 134 classes of orders 3–5 pass [exact checker](sims/color3_small.py). Constant gadgets handle 122, variable repeated-class and crossing colours handle 7 additional classes, finite lexicographic bases handle 3, and a universal-vertex core extension handles 2. Arbitrary cardinal K and disjoint rooted witness form preserved. The variable gluing, lexicographic criterion and core extension apply to larger targets too.

[Three-colour orders six and seven](im-results/three-colour-six-seven-agent4.md) (blob 811ec8fa830b6eb9f8aaea38b343b9ae6670ff4c): exact compatible-cut enumeration reduces to 393 and 5431 symmetry classes; 365/5258 constant gadgets, 22/137 variable gadgets, and 6/36 universal-core certificates. [C++ enumerator](sims/color3_enum.cpp) and [driver](sims/color3_large_small.py) ALL PASS. Arbitrary cardinal and rooted disjoint witnesses preserved.

[Unbounded large-cut theorem](im-results/three-colour-large-cut-agent34.md) (Agent34): every all-bad actual colour with a compatible cut of two sides ≥3 is handled. The separator consists of two distinct near-universal anchors. If their c-connected core plus either anchor is three-colour-surjective, use the other anchor's colour for safe gluing and extend by one vertex with at most two deviations while preserving the smaller-target-free invariant. Only monochromatic cores remain, and explicit constant/variable gadgets and universal-core extension handle every large-cut transition. Two exceptional variable gadgets analytically verified, [diagnostic](sims/large_cut_diagnostic_agent34.py) 179,768 uniform partitions PASS. This also establishes the full strong theorem for all nonmonochromatic-core, pure-anchor, common-universal-exception and f-anchor-exception families. In the one-exception residual, other actual colours may still have only small cuts.

## Remaining obligation

At n≥8 and r=3, only all-bad actual colours with **no** compatible cut having both sides ≥3 remain. The small-side group-size vector (m,1,1) can be unbounded. Develop a structural fixing/core theorem for that regime. Independent reviews and scoped source/priority checks still required; no verified increment.
