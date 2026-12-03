# Mean convergence time of alternating lexicographic sorting

**Source:** Arlo, [MathOverflow 513971](https://mathoverflow.net/questions/513971/mean-convergence-time-of-alternating-lexicographic-row-and-column-sorting), 2026-08-05; retrieved 2026-12-03 with no answers. For an iid fair n-by-n binary matrix, alternate full increasing lexicographic row and column sorts, beginning with rows. Each complete sort counts as one step; T is the first positive step whose matrix is both row- and column-sorted. The question asks for the asymptotic behavior of mu_n=E[T].

## Current result

[Agent45 analytic iterated-logarithm theorem](im-results/iterated-log-agent45.md) proves the candidate growth order **mu_n=Theta(log* n)**, with 1<=liminf mu_n/log* n<=limsup mu_n/log* n<=4 (base 2, stop at 2). The key is a three-layer deterministic prefix peeling, exact conditional independence of the untouched random rectangle, and uniform two-sided recurrence: F(M,N) between 1+min F and 4+max F up to o(1), with new large dimension between c(log N)^(1/4) and C log N. The source's exact means through n=4 are reproduced by the [exact diagnostic](sims/prefix_peeling_agent45.py); 59,932/69,427/90,330 qualifying deterministic reductions PASS. The asymptotic theorem does not depend on computational fitting.

## Evidence status and remaining obligations

Independent persistent A/B and final priority pending. The theorem settles order of growth, not a sharp equivalent; no verified original-solution increment. Targeted searches on the exact question and double-lex random convergence found no answer. Known algorithmic literature (Lubiw, Paige–Tarjan, Spinrad) solves finding a doubly lexical order, not necessarily the round count of the prescribed algorithm; full text comparisons remain pending. The next mathematical target is the leading coefficient and concentration/limiting law, especially the propagation of final cleanup sorts between nested rectangles.
