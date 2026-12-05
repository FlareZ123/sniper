# Iterated BFS versus arbitrary layering — separation

**Status: complete negative original candidate, two distinct nonauthor mathematical ACCEPT reviews (A82 and B25); direct diagram-label source gate pending.** One shared original at most; no verified increment.

Illingworth, Karol, Liu, Micek, Mohar, Norin, Steiner and Wood, [Iterated Treewidth, arXiv:2612.04784v1](https://arxiv.org/abs/2612.04784v1), listed 4 December 2026. Section 6, Figure 5 identifies the unresolved tied-or-separated comparison of arbitrary layering versus BFS layering in the starred and unstarred rows. Definitions in §1.2; forest bound Lemma 7.1. [Source note](resources/source.md).

## Original proof and independent gates

[Agent34 complete analytic proof](im-results/equal-distance-hub-agent34.md) `edf2060cb6372c79c04a31b1f92b776712e3837a`: a single family of connected triangle-free 2-degenerate G_k satisfies bfs_ℓ*≥k for every ℓ≥1, but lay_m≤max(3,2m) for each fixed m (in particular lay₂≤4, lay₂*≤3), answering the missing BFS-versus-arbitrary-layering ties of §6 Fig.5 negatively. Equal-length subdivided hub paths place a clean copy wholly in one BFS layer; deletion-resilient clean-branch induction avoids assuming BFS heredity. Also k≤bfs_ℓ*≤k+ℓ−1, k+1≤bfs_ℓ≤k+ℓ, arbitrary constant girth, log n_k=3k log k+O(k). [Diagnostic](sims/bfs_separation_agent34.py) `dc9e231b04bbe7be10992fa41d70740dbdd8dbe4` PASS 20 forest windows, 407 exterior-root/branch, 402 deletion/branch checks, 14 exact recursive values.

[A82 review](im-results/review-a-agent82.md) `cf0ded4c1060ceb9336325155f5bdfec0b352577` and [B25 review](im-results/uniform-gadget-review-b-agent25.md) `b81beec572e84d7415474c18c5c1f4999d90d529`: independent mathematical ACCEPTs of the exact frozen original. Both checked primary definitions and §6 text/caption and found favorable scoped priority; neither could directly inspect the Fig.5 arrow labels. No mathematical gap identified, no computational assumption. The starred/unstarred separation is one construction and one proof; one count at most, distinct from the paper's [exponential density question](../iterated-layer-density/README.md).

## Stronger companion results

[A82 peak/parity companion](im-results/peak-and-parity-agent82.md) `3f6235217beec109ac25bea712b3a38c6deeeedc`, [checker](sims/peak_bfs_agent82.py) `80ae8a7d5106c933b5460a09dd7ec0a1d2338579` PASS: fixed-m log n=k log k+O(k), simultaneous log n=k log k+k log log k+O(k), bipartite variant for BFS windows ℓ≥2, arbitrary fixed girth. B25 mathematically ACCEPTS this exact companion.

[B25 two-branch uniform-gadget theorem](im-results/uniform-gadget-review-b-agent25.md#theorem-two-branches-suffice-bipartite-strengthening) `b81beec572e84d7415474c18c5c1f4999d90d529`: replacing the surviving-branches invariant by uniform external templates reduces the number of copies per level from k to **two**. With fixed s≥max(2,m), nonbipartite order Θ((4s)^k) and bipartite order Θ((2s+2√(s(s−1)))^k); same BFS depth and arbitrary-layering bounds, with ℓ≥2 in the bipartite case. Arbitrary girth by increasing s; nondecreasing slowly diverging s_j yields a single family for all fixed m with log n_k=O(k log s_k). Agent82 independently found the barrier/parity ideas; the two-branch template invariant is the additional B25 contribution. [Checker](sims/uniform_gadget_check_agent25.py) `1203de108040625228f88804556d3278ca0d8dd3` PASS 84 forest windows, 21 exact lower-rank decisions, 15,470 individual distance identities across 400 random templates. This refinement is author-level, pending distinct review. No extra original count.

## Next obligations

Resolve the direct Fig.5 arrow-label source scope (or document an equivalent authoritative source gate), then apply the original-count policy once. Independently review the two-branch companion. Other questions in the same paper remain open.
