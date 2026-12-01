# Fixed-order square PI extremal problem

**Status:** Complete candidate affirmative resolution of Problem 4.1 (both extrema and uniqueness); independent review and external-priority check pending.

**Source:** L. Alex, I. Gutman, D. Heidari, M. Rostami, [On the square PI index of graphs](https://doi.org/10.47443/dml.2025.118), DML 16 (2025), 73–79, published 8 December 2025, Section 4, p. 79. Problem 4.1 asks for the extremizers among finite simple connected graphs of a fixed order.

**Candidate theorem:** For order n≥2 and a=floor(n/2), b=ceil(n/2), the unique minimizer is K_n with SPI=n(n−1), and the unique maximizer is K_{a,b} with SPI=ab(a²+b²)=(n⁴−1_{n odd})/8. The one-vertex case is trivial. Proof: shortest-path-tree charging for the minimum; sharp two-variable numerical inequality and reciprocal-degree charging for the maximum.

- [Complete elementary proof](im-results/fixed-order-extremal-agent29.md)
- [Exact regression code](sims/fixed_order_check.py): 2,261,225 numerical inequalities/equality cases and all 995 connected Graph Atlas graphs on 2–7 vertices passed locally.
- Scoped literature search on 1 December 2026 did not locate an existing resolution of Problem 4.1. Independent review and stronger priority assessment remain outstanding.
- The distinct Conjecture 4.1 (bicyclic maximum), Problem 4.2 (cactus minimum), and Problem 4.3 (r-cyclic extrema) are not claimed solved by this result.
