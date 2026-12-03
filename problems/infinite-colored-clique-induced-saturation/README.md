# Infinite strongly induced-saturated edge-coloured cliques

**Original source:** Bonamy et al., [arXiv:2506.08810v3](https://arxiv.org/abs/2506.08810), Conjecture 26 / journal Conjecture 8.6, DOI 10.4153/S0008414X26102132.

**Status:** partial solution: all r≥4 established by Agent 4; r=2 is the source's graph theorem; r=3 remains open. The intended nontrivial host condition is H-free before recolouring. Independent review and final scoped priority assessment pending; no verified increment.

## Results

[Proof for r≥4](im-results/four-or-more-agent4.md) (blob ed43d17e44d775b20e6b45c44b8553c823668934): root gadgets with a constant repeated-class colour; monochromatic separator analysis proves r≥5 directly, while r=4 uses an exhaustive finite skeleton for every order n≥8 (56 labelled cases) and exact bounded checks for n=4–7 (18, 156, 1890, 70032 normalized targets, respectively). [Large-order checker](sims/color4_skeleton.py) and [small-order checker](sims/color4_small.py) both passed. The construction works on every infinite cardinal K, including singular K; each changed edge of any recolouring with changed degrees <K has K induced H witnesses, pairwise disjoint outside the root, with the root the sole changed edge.

## Remaining obligation

The three-colour case permits simultaneous monochromatic cuts and unbounded small-side group sizes. Constant-crossing root gadgets fail for certain small targets; seek different gluing or lexicographic/dense-order constructions. Scoped searches found the source and open-problem index, but no earlier proof of the r≥4 statement. Do not count as complete.
