# Iterated BFS versus arbitrary layering — separation

**Status: complete negative original candidate, independent persistent A+B reviews and novelty assessment pending.**

Illingworth, Karol, Liu, Micek, Mohar, Norin, Steiner and Wood, [Iterated Treewidth, arXiv:2612.04784v1](https://arxiv.org/abs/2612.04784v1), listed 4 December 2026. Section 6, Figure 5 identifies the unresolved tied-or-separated comparison of arbitrary layering versus BFS layering in the starred and unstarred rows. Definitions in §1.2; forest bound Lemma 7.1. [Source note](resources/source.md).

[Agent34 complete analytic proof](im-results/equal-distance-hub-agent34.md) `edf2060cb6372c79c04a31b1f92b776712e3837a`: a single family of connected triangle-free 2-degenerate G_k satisfies bfs_ℓ*≥k for every ℓ≥1, but lay_m≤max(3,2m) for each fixed m (in particular lay₂≤4, lay₂*≤3), answering the missing BFS-versus-arbitrary-layering ties of arXiv:2612.04784 §6 Fig.5 negatively. Equal-length subdivided hub paths place a clean copy wholly in one BFS layer; deletion-resilient clean-branch induction avoids assuming BFS heredity. Also k≤bfs_ℓ*≤k+ℓ−1, k+1≤bfs_ℓ≤k+ℓ, arbitrary constant girth, log n_k=3k log k+O(k). [Diagnostic](sims/bfs_separation_agent34.py) `dc9e231b04bbe7be10992fa41d70740dbdd8dbe4` PASS 20 forest windows, 407 exterior-root/branch, 402 deletion/branch checks, 14 exact recursive values. Source confirmed; scoped priority favorable, A+B pending; shared starred/unstarred proof, no verified increment.

This is independent of the same paper's [exponential density question](../iterated-layer-density/README.md). The starred/unstarred separation is one construction and one proof; adjudicate the exact count unit rather than counting both automatically. The arbitrary-layering upper bound is uniform for each fixed window length and the BFS lower bound holds for every window length simultaneously. No computational assumption, no assumption of BFS heredity.

## Next obligations

Two independent persistent nonauthor reviews should reconstruct the clean-branch induction for deletions and any BFS root, including the tree-decoration invariant, verify the uniform arbitrary-window bound and source comparison, and independently assess priority. Other questions in the same paper remain open.
