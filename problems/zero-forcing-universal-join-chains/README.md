# Universal-join chains of equal upper and minimum zero-forcing number

**Status: complete negative candidate to intended Q4.5; independent A/B and priority pending. No verified-count increment.**

Source: Brimkov–Carlson, *Minimal zero forcing sets*, AJC 90(3), 2024, pp.369,375, [primary PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf). Question 4.5 concerns nontrivial finite maximal chains under successive universal-vertex joins among graphs with all minimal zero-forcing sets minimum. The stated one-step relation should be read as a covering relation, and arbitrary finite subchains of infinite rays trivially exist.

[Proof](im-results/universal-join-stabilization-agent6.md): For any nonempty H, J_t=H join K_t, t>=1, let F0 be base seeds whose ordinary closure leaves at most one white; F1 the subfamily with some blue base vertex having all base neighbors blue. With A_H polynomial of minimal F0 sets not in F1, B_H polynomial of minimal F1 sets, the exact minimal-ZF counting polynomial of J_t is z^t A_H(z)+t z^(t-1) B_H(z). Thus every minimal-size spectrum is translated by t-1 from J_1 and the gap upper-Z minus Z is constant. Complete graphs handled separately. Every equality graph with a universal vertex extends infinitely, excluding finite maximal chains with at least two graphs. Source Theorem 2.7 credited for downward preservation.

[Exact replay](sims/universal_join_spectrum_agent6.py): 5,008 atlas joins, 4,347,660 actual seeds, 180,498 minimal sets, 11 empty-base complete graphs PASS. Direct primary text verified; page images cache miss. Scoped priority search found no explicit earlier Q4.5 resolution. Independent review and final priority pending.
