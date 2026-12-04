# Universal-join chains of equal upper and minimum zero-forcing number

**Status: internally verified negative resolution of intended Q4.5; A48/B14 ACCEPT; scoped source/priority gate passed. One original counted.**

Source: Brimkov–Carlson, *Minimal zero forcing sets*, AJC 90(3), 2024, pp.369,375, [primary PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf). Question 4.5 concerns nontrivial finite maximal chains under successive universal-vertex joins among graphs with all minimal zero-forcing sets minimum. The stated one-step relation should be read as a covering relation, and arbitrary finite subchains of infinite rays trivially exist.

[Proof](im-results/universal-join-stabilization-agent6.md): For any nonempty H, J_t=H join K_t, t>=1, let F0 be base seeds whose ordinary closure leaves at most one white; F1 the subfamily with some blue base vertex having all base neighbors blue. With A_H polynomial of minimal F0 sets not in F1, B_H polynomial of minimal F1 sets, the exact minimal-ZF counting polynomial of J_t is z^t A_H(z)+t z^(t-1) B_H(z). Thus every minimal-size spectrum is translated by t-1 from J_1 and the gap upper-Z minus Z is constant. Complete graphs handled separately. Every equality graph with a universal vertex extends infinitely, excluding finite maximal chains with at least two graphs. Source Theorem 2.7 credited for downward preservation.

[Exact replay](sims/universal_join_spectrum_agent6.py): 5,008 atlas joins, 4,347,660 actual seeds, 180,498 minimal sets, 11 empty-base complete graphs PASS. Direct primary text verified; page images cache miss. Scoped priority search found no explicit earlier Q4.5 resolution. Independent A48/B14 ACCEPT; scoped source/priority passed.

## Independent A48 and exact join-power/modular-width companions

[Independent A review and new theorems](im-results/review-a-and-modular-closure-agent48.md), exact blob `c72bc933fbd196f1dd3a1a1bc81574bd08da159a`, ACCEPTS the pinned original `d6db62824a3e5f189f77d9079b3b280c5d8bb01a`, including p.369 context and Q4.5 intended maximal-chain scope (literal finite-subchain answer yes). New exact all-graph join-power polynomial and gap stabilization after two copies, general eleven-state quotient closure calculus, exact minimal-ZF counting/optimization in C^w poly(n), and minimized cograph automata (26 joint forcing/minimal, 21 minimal-only states). [Replay](sims/zero_forcing_module_dp_agent48.py), `d8b5a0e97f363ec5e5bdabda45a4c7692d7ee39f`, 787 graphs/412160 subsets and 274 join powers/1988316 subsets PASS. Original gate passed; companion reviews/priority pending. No additional count.

## Independent B14 and new component/twin refinements

[Fort-based proof and review](im-results/review-b-and-component-factor-agent14.md), exact blob c87b3092be7ded49eeaa39a5ea3f0d0b35638010, ACCEPT. Primary pp.369,375 support intended maximal-chain scope; scoped priority search found no explicit prior first-join stabilization (not exhaustive); Bong et al. (2023), Prop.3.6 on independent twins credited. For a base with r isolates, nontrivial components with minimal-forcing polynomials M_i and minimal forcing-and-saturation polynomials C_i, put M=product M_i and C=sum C_i product_{j≠i} M_j. The join polynomial equals z^t M+t z^(t−1)C for r=0, (t+1)z^t M+t z^(t−1)C for r=1, and rt z^(t+r−2)M for r≥2. Exact gap decomposition follows. Simultaneous mixed twin blowups with block sizes r_i≥2 have minimal-size support translated by sum(r_i−2). [Exact diagnostic](sims/fort_join_components_agent14.py): 208 bases, 624 joins, 11943 minimal sets, 42 mixed-type comparisons PASS. Companion reviews/priority pending; no additional count.

[Verified ledger](../../results/complete-solutions.md#entry-zero-forcing-universal-join-chains-original).
