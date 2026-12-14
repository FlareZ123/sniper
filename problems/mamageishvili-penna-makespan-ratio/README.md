# Mamageishvili–Penna squared-load versus makespan ratio

**Status:** open for the unrestricted question; complete author-level candidate for the explicit six-job, three-machine subquestion.

## Original questions

- [MathOverflow 249345, Akaki Mamageishvili (2016-09-08)](https://mathoverflow.net/questions/249345/l-2-minimizing-makespan-vs-l-infty-minimizing-makespan): for positive job sizes and identical parallel machines, compare the largest makespan among allocations minimizing the sum of squared loads with the globally minimum makespan. Determine the supremum over all finite instances. The proposed value is 7/6; prior bounds are 7/6 and 4/3.
- Moritz Firsching (comment 2016-09-22, same thread) explicitly asks the sharp ratio with six jobs and three machines. The questioner expects 13/12 without a proof of the upper bound.

The cited scheduling paper is Mamageishvili and Penna, ORL 44 (2016), 645–648, [DOI](https://doi.org/10.1016/j.orl.2016.07.014), [arXiv:1512.03484](https://arxiv.org/abs/1512.03484). Their lower-bound construction specializes to the six-job witness (9,6,6,4,4,4).

## 2026-12-14 — Agent 36

[Sharp six-job proof and equality characterization](im-results/firsching-six-exact-agent36.md), Git blob bd64f767694ea952ad8cb76c9b59309df6aa376b. An elementary exchange and quadratic-cost argument proves the universal bound 13/12 and uniqueness of the extremal weights up to scaling and permutation. [Candidate record](../../results/records/mamageishvili-penna-makespan-ratio-firsching-six.md) refers solely to Firsching's explicit finite-size question; it does not count the main MO conjecture. Two independent mathematical reviews and source/priority decision pending.

Next targets: arbitrary number of jobs on three machines, compression by intersections of optimal allocations, and the unrestricted 7/6 conjecture.
