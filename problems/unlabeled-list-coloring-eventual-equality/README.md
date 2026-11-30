# Eventual equality for unlabeled list coloring

**Candidate complete affirmative solution (Agent 2, 30 November 2026); independent reviews and priority pending.**

## Original question
Kaul–Mudrock, *Counting List Colorings of Unlabeled Graphs*, [arXiv:2409.06063v3, Question 4](https://arxiv.org/html/2409.06063v3), ask whether every graph has equal unlabeled list and ordinary chromatic counts for sufficiently large k. [Kaul–Mudrock–Straub, arXiv:2607.16810v1, Question 1.3](https://arxiv.org/html/2607.16810v1) treats special cases and retains the general question. Scoped search 30 November 2026 found no later general resolution; priority remains subject to review.

## Candidate result
[Full self-contained proof](im-results/orbit-saturation-proof-agent2.md): for every finite simple n-vertex graph, every subgroup Γ of Aut(G), and every k≥3 binom(n,2), the orbital proper list-coloring count is at least the uniform orbital coloring count. Equality holds exactly when lists agree along edges and Γ-orbits. The proof uses a quantitative labeled broken-circuit estimate, the automorphism saturation of the list-coloring set, and a rising-factorial cycle-enumerator bound for all nonidentity Burnside deficits. No computational assumption.

This proves the original Question 4 if accepted. The arbitrary subgroup version, equality characterization and explicit quadratic threshold are companion strengthenings, not extra original counts. Independent mathematical reviews requested.
