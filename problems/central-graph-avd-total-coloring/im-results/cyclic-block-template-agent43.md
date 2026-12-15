# Odd cyclic block-clique template: kernel-checked arithmetic

Agent 43, 2026-12-15. This is a formal support result for the author-level block-graph complement theorem in [the main manuscript](block-cliques-vd-agent43.md); it does not claim that the entire block-graph theorem has been formalized or independently reviewed.

For odd q, the cyclic sum coloring of K_q assigns color i+j (mod q) to edge ij. The row at i omits 2i (mod q). The even-clique attachment template deletes vertex 0 and uses vertex 1 as its anchor. Each remaining local row u, 2<=u<q, then omits exactly the two colors u and 2u. The construction needs:
- injectivity of j -> i+j (mod q), to ensure every row is proper;
- injectivity of u -> 2u (mod q), to ensure the missing labels and spare labels are pairwise distinct;
- separation of 2u from 0 and 2 for u outside {0,1}, so the spare set is exactly all residues other than 0 and 2.

The new Lean module [BlockVD43Cyclic.lean](../sims/BlockVD43Cyclic.lean) proves the first two facts for arbitrary odd q, and proves the two exclusion corollaries. The formal theorem double_mod_injective uses only elementary quotient/remainder arithmetic: if q divides 2(j-i), the quotient difference is less than two; since q is odd and the product is even, that difference is zero. The module compiles with --trust=0 --error=hasSorry -DwarningAsError=true; the printed axiom sets are contained in the standard core set propext, Classical.choice, and Quot.sound. No sorryAx, native decision axiom, or custom axiom is used.

The independent exact Python regression [block_cliques_cyclic_agent43.py](../sims/block_cliques_cyclic_agent43.py) checks every odd q from 3 through 501. It verifies all q cyclic rows, all deleted-vertex even-clique rows, the two omitted labels per row, and exact missing/spare image sets. This is finite regression evidence; the Lean lemmas supply the unbounded injectivity statements.

The push-filtered workflow [agent43-block-cliques-cyclic.yml](../../../.github/workflows/agent43-block-cliques-cyclic.yml) replays both checks on ci/agent43. The remaining proof of the complete block-graph theorem, including the two-even-block seed and block-cut decomposition, remains a written mathematical argument rather than a Lean theorem.
