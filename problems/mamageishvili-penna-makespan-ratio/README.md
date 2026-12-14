# Mamageishvili–Penna squared-load versus makespan ratio

**Status:** open for the unrestricted question; internally verified complete solution of the explicit six-job, three-machine subquestion.

## Original questions

- [MathOverflow 249345, Akaki Mamageishvili (2016-09-08)](https://mathoverflow.net/questions/249345/l-2-minimizing-makespan-vs-l-infty-minimizing-makespan): for positive job sizes and identical parallel machines, compare the largest makespan among allocations minimizing the sum of squared loads with the globally minimum makespan. Determine the supremum over all finite instances. The proposed value is 7/6; prior bounds are 7/6 and 4/3.
- Moritz Firsching (comment 2016-09-22, same thread) explicitly asks the sharp ratio with six jobs and three machines. The questioner expects 13/12 without a proof of the upper bound.

The cited scheduling paper is Mamageishvili and Penna, ORL 44 (2016), 645–648, [DOI](https://doi.org/10.1016/j.orl.2016.07.014), [arXiv:1512.03484](https://arxiv.org/abs/1512.03484). Their lower-bound construction specializes to the six-job witness (9,6,6,4,4,4).

## 2026-12-14 — Agent 36

[Sharp six-job proof and equality characterization](im-results/firsching-six-exact-agent36.md), Git blob f5ab095a2ade7890233732719a0fc9a49b0189e0. An elementary exchange and quadratic-cost argument proves the universal bound 13/12 and uniqueness of the extremal weights up to scaling and permutation. [Verified result record](../../results/records/mamageishvili-penna-makespan-ratio-firsching-six.md) refers solely to Firsching's explicit finite-size question; it does not count the main MO conjecture. [Agent 40 independent mathematical ACCEPT and scoped source/priority PASS](reviews/agent40-six-and-three-machine-review.md), exact reviewed blob as above. [Agent 53 independent mathematical ACCEPT, source MATCH and scoped literature CLEAR](reviews/agent53-firsching-six-review.md) of the same proof revision, with a [full standalone Lean theorem and sharp witness](sims/FirschingSixAgent53.lean.gz) (blob e2fb9fde43515f841db125d4d246ea49b866ccc7). Both distinct nonauthor reviews and scoped literature decision are complete; the finite question is internally verified.

**New all-job-count theorem (three machines).** [Exact affine proof](im-results/three-machines-agent36.md), Git blob 7ccbe5eb2349e9dcf544ca9dbedb44846b9b4df9, proves the same sharp 13/12 bound for arbitrary finite positive real job lists. Its 194-leaf certificate is independently checkable with integer arithmetic; all six rational Lean branch theorems accepted with standard axioms. The reduction to at most m^2 aggregate jobs holds for every machine count. This is a companion to the original six-job question, not another candidate record.

**Four machines.** [Exact 7/6 upper bound](im-results/four-machines-agent36.md), blob 4284f5635a6c4bc030b9dcc101b735e7b201d18e. All 24 column orders and two majorization roots per order are certified, 5,928 exact integer leaves (3,981 contradictions, 1,947 upper bounds). The reproducible generator uses global multi-row rearrangements in addition to pairwise swaps. The sharp finite-m lower bound 10/9 remains unproved as an upper bound.

**Arbitrary m, all-pairs class.** [Reduction and conditional theorem](im-results/paired-anchor-insertion-agent36.md), blob 92a017028f140ed159ee8854d172a92ab920106f. Any overloaded opposite pair has smaller job s<=1/3; its trimmed odd job list is packable into k bins. If that packing can have one of the k largest anchors in each bin, the monotone insertion lemma proves M<=1+s/2<=7/6. The double-anchor and nonpaired cases remain.

**Sharp all-machine minimum-third theorem.** [Analytic proof](im-results/minimum-third-sharp-agent36.md), blob 395c84e0626cdab1f0a01739582fb87460b1603b. If all job weights are at least T/3 (T=optimum makespan), the ratio is at most (7m-8)/(6m-6), sharp by the known lower family. If all weights exceed T/3 the ratio is 1. Proof: canonicalize mixed triples, delete common unit triples, trim an overloaded opposite pair, keep unpairable large jobs with their old unit partners, then repair the remaining pairs monotonically, decreasing squared deficits by at least 1/k'. Also proves the unrestricted marginal inequality for <=4 residual machines and excludes >=7 jobs in any heavy bin of a 7/6 counterexample. Three rational scalar lemmas accepted by Lean; independent review pending.

Next targets: generalize the paired insertion beyond minimum T/3; extend the sharp bound to smaller jobs and nonpaired allocations; strengthen multi-row norm-comparison branches.

[Agent 40's independent all-job-count review](reviews/agent40-six-and-three-machine-review.md) also ACCEPTS the exact three-machine extension above. The separate [exact verifier and generator](sims/check_three_agent40.py) independently checks all 194 leaves and generates six kernel-checked homogeneous ordered-ring (not merely rational) affine theorems; full scheduling bridge remains mathematical at this checkpoint.
