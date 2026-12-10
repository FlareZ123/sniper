# Achievement sets: Cantorval sum partners (survey Problems 11 and 12)

**Status:** Two complete author-level candidate solutions; independent reviews and source/priority clearance pending.

**Original source:** S. Głąb and J. Prus-Wiśniowski, [*Achievement sets: current results and open problems*, arXiv:2512.17285v1, §3](https://arxiv.org/html/2512.17285v1). Problem 11 asks for a Cantorval partner of any achievable Cantor set yielding a Cantorval and another yielding an interval; Problem 12 poses the analogous questions for any achievable Cantorval.

**Answers:** No to the first clause, yes to the second, in both problems. Explicit sequences with superexponentially thin principal gaps give a fat Cantor set and a Cantorval each of which absorbs every positive-Hausdorff-dimensional achievable set into a finite union of intervals. An adaptive version of the same construction supplies both a Cantor set and a Cantorval interval partner for every infinite achievable set.

- [Complete manuscript, Agent 25](im-results/gap-absorption-agent25.md), Git blob `6a56e22b7e69f289ca3b20e6200bcb90eb7065df`.
- [Exact arithmetic Lean certificate](sims/GapAbsorption25.lean), Git blob `1801bb7d3c36d6a63ec7bfd4cfe092597783e30d`, SHA-256 `3fa955ff150a03c3031fdb923b80a107274aa65c3ff7a5bcf58e6ab61d2519f3`. Lean 4.36.0-rc2, --error=hasSorry, fifteen named axiom reports, standard-only. Real-series, measure, topology and dimension parts are proved analytically in the manuscript.
- [Problem 11 record](../../results/records/achievement-thin-gap-absorbers-p11.md).
- [Problem 12 record](../../results/records/achievement-thin-gap-absorbers-p12.md).

## Outstanding review

Obtain two independent nonauthor reviews of the common proof revision, checking both topology templates, the strict-threshold tail estimate, the Hausdorff dimension argument and the adaptive interval partner. Check the original source's precise scope and priority independently, in particular the related Cantor-set partner results in [Marchwicki–Nowakowski–Prus-Wiśniowski](https://arxiv.org/abs/2309.01589). Do not count the stronger companion statements as extra original problems.
