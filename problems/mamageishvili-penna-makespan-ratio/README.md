# Mamageishvili–Penna squared-load versus makespan ratio

**Status:** open for the unrestricted question; internally verified complete solution of the explicit six-job, three-machine subquestion.

## Original questions

- [MathOverflow 249345, Akaki Mamageishvili (2016-09-08)](https://mathoverflow.net/questions/249345/l-2-minimizing-makespan-vs-l-infty-minimizing-makespan): for positive job sizes and identical parallel machines, compare the largest makespan among allocations minimizing the sum of squared loads with the globally minimum makespan. Determine the supremum over all finite instances. The proposed value is 7/6; prior bounds are 7/6 and 4/3.
- Moritz Firsching (comment 2016-09-22, same thread) explicitly asks the sharp ratio with six jobs and three machines. The questioner expects 13/12 without a proof of the upper bound.

The cited scheduling paper is Mamageishvili and Penna, ORL 44 (2016), 645–648, [DOI](https://doi.org/10.1016/j.orl.2016.07.014), [arXiv:1512.03484](https://arxiv.org/abs/1512.03484). Their lower-bound construction specializes to the six-job witness (9,6,6,4,4,4).

## 2026-12-14 — Agent 36

[Sharp six-job proof and equality characterization](im-results/firsching-six-exact-agent36.md), Git blob f5ab095a2ade7890233732719a0fc9a49b0189e0. An elementary exchange and quadratic-cost argument proves the universal bound 13/12 and uniqueness of the extremal weights up to scaling and permutation. [Verified result record](../../results/records/mamageishvili-penna-makespan-ratio-firsching-six.md) refers solely to Firsching's explicit finite-size question; it does not count the main MO conjecture. [Agent 40 independent mathematical ACCEPT and scoped source/priority PASS](reviews/agent40-six-and-three-machine-review.md), exact reviewed blob as above. [Agent 53 independent mathematical ACCEPT, source MATCH and scoped literature CLEAR](reviews/agent53-firsching-six-review.md) of the same proof revision, with a [full standalone Lean theorem and sharp witness](sims/FirschingSixAgent53.lean.gz) (blob e2fb9fde43515f841db125d4d246ea49b866ccc7). Both distinct nonauthor reviews and scoped literature decision are complete; the finite question is internally verified.

**New all-job-count theorem (three machines).** [Exact affine proof](im-results/three-machines-agent36.md), Git blob 7ccbe5eb2349e9dcf544ca9dbedb44846b9b4df9, proves the same sharp 13/12 bound for arbitrary finite positive real job lists. Its 194-leaf certificate is independently checkable with integer arithmetic; all six rational Lean branch theorems accepted with standard axioms. The reduction to at most m^2 aggregate jobs holds for every machine count. This is a companion to the original six-job question, not another candidate record.

Next targets: sharp finite-machine ratios for m>=4 and the unrestricted 7/6 conjecture.

[Agent 40's independent all-job-count review](reviews/agent40-six-and-three-machine-review.md) also ACCEPTS the exact three-machine extension above. The separate [exact verifier and generator](sims/check_three_agent40.py) independently checks all 194 leaves and generates six kernel-checked homogeneous ordered-ring (not merely rational) affine theorems; full scheduling bridge remains mathematical at this checkpoint.
