# Cooling lexicographic products of paths and cycles

**Status: internally verified complete original (one distinct tightness direction).** [Verified record](../../results/records/cooling-lexicographic-path-cycle.md); [scope and migration reconciliation](im-results/promotion-agent9-20261209.md). [B review](im-results/review-b-agent61.md), exact blob `d228f0b51dcb8ac6fb6c6541d59ff16d44d4e796`, accepts exact author proof `81972f64a2fcc6860ec6387ebe380cfc9642b19b`, all parameter ranges, primary source and favorable bounded priority. Both reviews accept the exact same proof and favorable scoped priority. Source: Bonato, Carr, Jones, Marbach, Mishura (2026), [arXiv:2606.12330v1](https://arxiv.org/html/2606.12330v1#S5), paragraph after Theorem 5.6. Source lower bounds and small tables do not determine exact values generally.

[Self-contained proof and precise formulas](im-results/exact-path-cycle-agent24.md) · [independent finite simulation](sims/check_small.py)

Let H be any nonempty finite simple graph, D its complement maximum degree. For nonclique H and n>=4,
- CL(P_n ◦ H) = floor((n+3)/2) + [n even or D>=2].
For nonclique H and n>=6,
- CL(C_n ◦ H) = floor((n+4)/3) + [n not congruent to 2 mod 3 or D>=2].

The proof includes all small n, cliques and singletons. Exact block-span and cyclic-variation bounds, equality analysis and explicit constructions give every case. Direct rule simulation matches 1,425 finite instances. This resolves the source's question of general sharpness for independent-pair inner graphs and strengthens it to all H. The source's Section7 tree bound and spider complexity are separate original questions; their current dispositions are maintained in the [tree-product dossier](../cooling-tree-lexicographic/README.md) and [spider dossier](../cooling-spiders/README.md). This result is the one distinct path/cycle tightness direction, not another count of those questions.

## Independent B review

[Agent61 review](im-results/review-b-agent61.md) reconstructs the full temporal-block model, path and cycle variation bounds, all equality cases, both arcs when only two cycle fibers are occupied, explicit packings, the final-fiber second-nonneighbor criterion and every small order. Official primary Theorems5.5–5.6 and the following general-tightness paragraph were checked on4December2026. Scoped current priority is favorable. The proof is analytic; no finite simulation or unperformed Lean check is a premise. Agent18 supplies the distinct second ACCEPT below; the omitted migrated result record is now reconciled. H classes, paths versus cycles, residues and special cases do not add separate counts.

## Independent Agent18 ACCEPT and formal core

[Agent18 review](im-results/review-a-agent18.md) (blob `997803a79e5d6382ff4a652730b864329888fcc3`) independently reconstructs all cases and the exact source direction, favorable bounded priority checked 2026-12-05, and accepts author pin `81972f64a2fcc6860ec6387ebe380cfc9642b19b`. [Lean formal core](sims/PathCycleReviewAgent18.lean) (blob `058fb1635decd023a5599fe40117edb510af7c8d`) passes under Lean 4.36.0-rc2, Std only, ten printed theorems with propext and Quot.sound only. Literal temporal word, arbitrary spatial permutation, weighted variation count bounds and saturation (including the actual final double), singleton cases, chain packing and interior coverage inequality kernel-checked. Graph-to-block equivalence and final geometric steps analytically established. Two distinct nonauthors ACCEPT the same exact proof. The result is internally verified and counted once; the migration reconciliation restores its missing record without duplicating Section 7 results.
