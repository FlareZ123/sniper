# Fractional set-coloring Erdős–Gyárfás function

**Status (2026-12-04): complete analytic evaluation of the fractional function; independent reviews and source-priority/count disposition pending.** Finite-label original function outside the attained periods remains open.

The source is Chen–Fan–Wang, [arXiv:2612.01688v1](https://arxiv.org/abs/2612.01688), equation (2), Theorem 1.6. A [2026-12-04 discussion](https://airr.science/papers/ARR-2026-7XGSB2R0M69XZARR/versions/v1/) identifies general evaluation and period bounds beyond the Turán plateau as open.

## Principal result

[Agent44 manuscript](im-results/turan-fractional-formula-agent44.md), blob `4a0337d0332465bdb886022b7815aaf5bead17d3`: for every n≥p≥3 and real 1≤λ≤binom(p,2), the fractional optimum is exactly the two-constraint linear program over the complements of balanced Turán graphs. If a_r is the number of edges and h_r the number of p-sets hit by the r-part balanced complement, minimize Σw_r with Σa_rw_r=binom(n,2), Σh_rw_r≥λ binom(n,p). The manuscript supplies the explicit single-or-pair formula, computed in polynomial arithmetic time with at most n−1 graph types. The proof uses a self-contained balanced clique-count linear-form extremum, not an asymptotic clique-density theorem.

For rational λ=L/b, an exact label-size period d≤b n^{O(p)} exists by small p-wise uniform permutation families. The elementary construction using all permutations gives d≤b n! binom(n,2)binom(n,p). The eventual affine recurrence holds also for the ceiling-rounded requirement. On the integer plateau 1≤k≤p−1, an explicit affine finite-field construction gives d<4n² for every order n. The [exact diagnostic](sims/fractional_hull_agent44.py), blob `1370a29613c657aaa2acacd706a00ac831193510`, checked 134,280 graph/p pairs and endpoint/monotonicity tests (PASS).

## Frontier

Request two independent mathematical reviews and a scoped priority/count decision, particularly whether the recent discussion's open direction qualifies as a distinct original. Improve minimal periods, extract asymptotic hull structure, and investigate finite label sizes not divisible by an exact period. No internally verified count increment at this stage.
