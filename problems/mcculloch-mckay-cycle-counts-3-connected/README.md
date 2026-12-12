# Cycle counts of simple 3-connected graphs — Section 6(a)

**Open for research.** Source: McCulloch, McKay, Salahshoori and Zaslavsky, [The Cycle Counts of Graphs](https://link.springer.com/article/10.1007/s00373-026-03047-3), Graphs and Combinatorics 42:53 (2026), §6(a); [arXiv:2507.02260](https://arxiv.org/abs/2507.02260).

Conjectural spectrum: every positive integer other than 1–6, 8–12, 16–20, 27, 30, 32–34 is the number of simple unoriented cycles of a finite simple 3-connected undirected graph. The source reports examples through 3000 outside its missing list. This dossier addresses (a), not the separate cubic graph questions.

## Current result

- A62 [explicit cofinite theorem](im-results/cofinite-three-poles-agent62.md): every count at least 7,979,658,413 is realized, by 3-terminal pieces glued to a triangle and exact integer interval overlap. [Lean finite gadget certificates](sims/ThreePole.lean), six axiom-free kernel checks. General proof is written mathematics; independent review and priority pending.
- The original finite gap remains open. Next: reduce the threshold (cone over subdivided multigraphs with adjustable parallel bundles is promising), prove exclusions at low counts by complete 3-connected graph generation, and obtain a compressed finite witness cover.
- No complete-candidate or verified-count increment. Scoped literature search did not identify a resolution of (a); priority remains to be independently checked.
