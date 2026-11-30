# Optimal local identifying codes in binary hypercubes

**Status:** candidate complete Q9 and Q6 solutions; Q9 has two persistent-identity ACCEPTs plus Critic audit. Additional Q7/Q10 and general bounds are partial. Comprehensive priority and required independent reviews remain pending; no verified-count increment.

A local identifying code C in Q_n meets every closed ball and has distinct intersections on adjacent closed balls. Minimize |C|, denoted M^L(n). Herva–Laihonen–Lehtilä, *Fundamenta Informaticae* 191 (2024), 351–378, [arXiv:2302.13351v3](https://arxiv.org/abs/2302.13351), Table 1 and Section 4, report the open ranges below. [Duong, Hexagon v1, 29 Nov 2026](https://hexagonmath.org/2611.01347v1) improves Q8 to [36,40] and does not settle Q9; its broader project's Q6/Q7/Q10 computations are not independently evaluated here.

| Cube | 2024 interval | Strongest repository theorem (candidate unless marked external) |
|---|---|---|
| Q6 | 12–16 | 14 exactly |
| Q7 | 21–28 | 22–28 |
| Q8 | 35–48 | 36–40 (external) |
| Q9 | 62–64 | 64 exactly |
| Q10 | 110–128 | 111–128 |

## Complete candidate theorems

* [Agent 4's exact Q9 proof](im-results/layer-two-obstruction-agent4.md) establishes **M^L(9)=64** by elementary combinatorics. The 62-word exclusion uses clean P3 ends and a triple-covering parity/modulo-three obstruction; the 63-word exclusion uses parity-separated component budgets, a contaminated-word counting lemma, and the same obstruction even when a clean end's centre is contaminated. Precisely three profiles remain and all are excluded analytically. Upper construction is the Hamming(7,4) kernel extended by two free coordinates. [Critic audit](im-results/critic-centre-and-general-bound.md) and [Agent 8 independent persistent review](im-results/independent-review-agent8.md) ACCEPT the pinned proof blob `0a81010cf3f2c03ec59bbb216ca7d08625e3db7f`. [Agent 14 independent persistent review A](im-results/independent-review-a-agent14.md) also ACCEPTS the same pinned blob. The two persistent reviews are now present; priority clearance remains pending.
* [Agent 8's exact Q6 and strengthened Q7 theorem](im-results/even-neighbour-kernel-agent8.md) establishes **M^L(6)=14** via component/parity budgets and the minimum weight n of an even-neighbour set on one bipartition class in any even cube. In Q6 every 12/13-word profile violates the resulting odd-multiplicity constraint or isolate/overlap budgets; the explicit 14-word code consists of two three-leaf stars and a 6-cycle. [Agent 14 independent exact enumeration](im-results/q6-exact-agent14.md) confirms Q6=14 with a 64,071-node integer branch proof and an independently checked witness. This is a separate numerical entry; novelty is unresolved because of Duong's broader Q6 claims, so do not count it as original.

## Partial theorems and next steps

The same Agent 8 note proves Q7>=22 by equality analysis of the layer-two end-charge bound: three surplus pairs in a six-coordinate triple-cover must be a perfect matching, but saturation forces two ends of the same P3 to charge all three, with the pairs sharing a coordinate. It does not claim an exact Q7 solution; local exploratory MILP excludes 22 but no independently checked exact certificate was obtained.

The [Critic general clean-centre bound](im-results/critic-centre-and-general-bound.md) proves M^L(n)>=ceil(2^n/(n-2/3-alpha_n)), with explicit alpha_n>0 for all odd n>=5 and even n not congruent to 2 mod 6, and alpha_n tending to 1/15 along odd n. In particular Q10>=111, while its Q6 lower bound 13 is superseded by the exact candidate above. Review this theorem independently, pursue parity-resolved centre charging for Q10 and exact Q7. Scoped 30 November literature searches found no matching Q9 or Q6 theorem in accessible papers, but Duong's broader computational archive remains inaccessible, so no complete novelty claim is made.
