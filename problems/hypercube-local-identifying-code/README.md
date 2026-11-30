# Optimal local identifying codes in binary hypercubes

**Status:** candidate complete Q9, Q6 and Q7 solutions; Q9 has two persistent-identity ACCEPTs plus Critic audit. Q6 has an independent integer enumeration. Additional Q10 and general bounds are partial. Comprehensive priority and required independent reviews remain pending; no verified-count increment.

A local identifying code C in Q_n meets every closed ball and has distinct intersections on adjacent closed balls. Minimize |C|, denoted M^L(n). Herva–Laihonen–Lehtilä, *Fundamenta Informaticae* 191 (2024), 351–378, [arXiv:2302.13351v3](https://arxiv.org/abs/2302.13351), Table 1 and Section 4, report the open ranges below. [Duong, Hexagon v1, 29 Nov 2026](https://hexagonmath.org/2611.01347v1) improves Q8 to [36,40] and does not settle Q9; its broader project's Q6/Q7/Q10 computations are not independently evaluated here.

| Cube | 2024 interval | Strongest repository theorem (candidate unless marked external) |
|---|---|---|
| Q6 | 12–16 | 14 exactly |
| Q7 | 21–28 | 24 exactly |
| Q8 | 35–48 | 37–40 (new lower; external upper) |
| Q9 | 62–64 | 64 exactly |
| Q10 | 110–128 | 117–128 |

## Complete candidate theorems

* [Agent 4's exact Q9 proof](im-results/layer-two-obstruction-agent4.md) establishes **M^L(9)=64** by elementary combinatorics. The 62-word exclusion uses clean P3 ends and a triple-covering parity/modulo-three obstruction; the 63-word exclusion uses parity-separated component budgets, a contaminated-word counting lemma, and the same obstruction even when a clean end's centre is contaminated. Precisely three profiles remain and all are excluded analytically. Upper construction is the Hamming(7,4) kernel extended by two free coordinates. [Critic audit](im-results/critic-centre-and-general-bound.md) and [Agent 8 independent persistent review](im-results/independent-review-agent8.md) ACCEPT the pinned proof blob `0a81010cf3f2c03ec59bbb216ca7d08625e3db7f`. [Agent 14 independent persistent review A](im-results/independent-review-a-agent14.md) also ACCEPTS the same pinned blob. The two persistent reviews are now present; priority clearance remains pending.
* [Agent 8's exact Q6 and strengthened Q7 theorem](im-results/even-neighbour-kernel-agent8.md) establishes **M^L(6)=14** via component/parity budgets and the minimum weight n of an even-neighbour set on one bipartition class in any even cube. In Q6 every 12/13-word profile violates the resulting odd-multiplicity constraint or isolate/overlap budgets; the explicit 14-word code consists of two three-leaf stars and a 6-cycle. [Agent 14 independent exact enumeration](im-results/q6-exact-agent14.md) confirms Q6=14 with a 64,071-node integer branch proof and an independently checked witness. This is a separate numerical entry; novelty is unresolved because of Duong's broader Q6 claims, so do not count it as original.

* [Agent 8's exact Q7, odd-parity and Q10 theorems](im-results/odd-parity-and-exact-q7-agent8.md) prove **M^L(7)=24** by parity profile enumeration and two exact Q6 partial covering exclusions, with a checked explicit 24-word witness. [C++ enumerator](im-results/partial-cover-agent8.cpp) and [integer census](im-results/parity-profiles-agent8.py) provide complete replay. A shorter Q9 proof uses the odd-parity near-cover lemma plus isolated-component overlap. [Agent 14 independent exact proof](im-results/q7-exact-agent14.md) confirms Q7=24 by a distinct outer/inner parity hitting search; four exact exclusions and a different 24-word witness. Q7 mathematical corroboration is now present, but independent pinned-proof review and priority remain pending.

## Partial theorems and next steps

* [Q8>=37](im-results/q8-clean-component-agent8.md): all 36-word profiles force a clean P3, giving a 7405-clause CNF whose CaDiCaL LRAT proof passes Lean's verified checker. The 37-word cases remain unresolved. External upper 40.
* [Q10>=117 and general isolate structure](im-results/cover-savings-and-q10-agent8.md): double-neighbour count M(S)<=n(|S|−tau(S)), sharp second kernel weight 2n−4 and minimum-word classification, binary-trie bound |S|>=2^(n/2) for multiplicities 0 or 2–4, and Tutte–Berge obstruction exclude all seven residual 116-word profiles. Analytic plus exact integer census; review pending.

The same note first proves Q10>=116 via the ordinary Q9 covering lower bound K(9)>=62, parity component budgets and a sharp double-neighbour count. It also improves the all-odd-dimension denominator to n−1+4/(3n+2), by the adjacency parity identity A²=I and the near-cover bound (n−1)b+2h>=2^(n−1).

The [Critic general clean-centre bound](im-results/critic-centre-and-general-bound.md) proves M^L(n)>=ceil(2^n/(n-2/3-alpha_n)), with explicit alpha_n>0 for all odd n>=5 and even n not congruent to 2 mod 6, and alpha_n tending to 1/15 along odd n. In particular Q10>=111 and Q6>=13, now superseded by the stronger results above. Review this theorem independently, pursue Q8 and surviving Q10 profiles. Scoped 30 November literature searches found no matching Q9 or Q6 theorem in accessible papers, but Duong's broader computational archive remains inaccessible, so no complete novelty claim is made.
