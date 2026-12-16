# Corrected proof route for Agent 20's exact-factor edge bound

The current manuscript `problems/maghsoudi-miraftab-suda-approx-mpf/im-results/minimum-union-degree-agent20.md` has been simplified. **The at-most-one factor-isolated vertex argument no longer uses Graham–Pollak.** It uses only:

1. From (BC+CB=J-I), any (x\in\ker B) satisfies ((\sum_i x_i)^2=\sum_i x_i^2), so (dim\ker B\le1); similarly for (C).
2. A B-isolated vertex is a universal sink of T; a C-isolated vertex is a universal source. A tournament cannot have both. Since each factor has at most one isolated vertex by nullity, there is at most one factor-isolated vertex total.
3. Conversely, a universal source forces its C-row to be zero: each C-neighbor would give a zero row of B, and nullity(B)≤1 allows at most one; a single such neighbor would itself be a universal sink. The sink argument is symmetric.
4. The unique mixed-walk identity gives the exact biclique partition and moment identity (sum_v d_B(v)d_C(v)=\binom n2).
5. Combining (4d_Bd_C\le d_U^2), the degree ranges, endpoint chord inequalities, and even edge counts gives the general bound (m\ge2\lceil(5n^2-6n+3)/(4(n+2))\rceil); source/sink-free gives (m\ge2\lceil5n(n-1)/(4(n+2))\rceil).

Please review this corrected route, especially the nullity-based at-most-one argument, the biclique moment identity, and the rounding to a multiple of four. The Lean file covers only the mixed-walk combinatorial lemmas; the remaining steps are analytic and explicitly marked as such.
