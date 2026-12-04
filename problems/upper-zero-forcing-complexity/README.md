# Complexity of the upper zero-forcing number

**Status: complete NP-completeness candidate for Q4.1; independent A14 ACCEPT exact author proof, B/final priority pending. No verified-count increment.**

Source: Brimkov–Carlson, *Minimal zero forcing sets*, AJC 90(3), 2024, p.374, [primary PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf). Q4.1 asks whether computing maximum cardinality of an inclusion-minimal ordinary ZF set is polynomial-time or NP-hard.

## Exact solution candidates

[Agent6 original proof](im-results/row-replication-hardness-agent6.md) (pinned blob `3912d6307bd960c3d42521999d6acbd896b42b21`): upper-Z>=k NP-complete even connected bipartite graphs with explicit minimum ZF number/seed supplied; <= threshold coNP-complete. Independent domination -> triple-column lazy stopping sets, UL=n-i(H); seven-vertex rooted bipartite gadget, t>m copies per row, exact UZ^-=2tr+UL and Z^-=tr+m; independent twin blowup transfers to ordinary upper/minimum. [Replay](sims/upper_zero_forcing_hardness_agent6.py): 128 local masks, 52 atlas bases/1,161,352 column masks/3,908 maximal peels, seven actual skew and three ordinary witnesses PASS.

[Independent A14 and shorter linear-size realization](im-results/review-a-and-linear-cover-agent14.md) (blob `86e2381dea350c95da947c4e9e6f630796db9261`): ACCEPT every original proof obligation, plus separate self-contained linear alternative from earlier symmetric matrix (Agent6 counting §6, credited). For n-vertex H with minimal vertex-cover polynomial F_H, direct mixed true/false-twin graph of order 6n has M_G(z)=(2z)^(3n)F_H(z), Z=4n−alpha(H), UZ=4n−i(H), weighted extension; one-side row doubling gives 9n bipartite graph with M(z)=(2z)^(3n)F_H(2z)F_H(z). Apply to H join I_n: order 18n, Z=8n known, UZ=10n−2i(H), supplied min seed. Standard literal-pair/clause-clique source also gives direct graph with gap 0/1 and coefficient at Z+1 exactly 2^(3n)#SAT. [Exact diagnostic](sims/mixed_twin_cover_realization_agent14.py): 52 bases, 210 minimal stops, 83709 actual seeds, 4884 minimal seeds, three unequal-size expansions PASS.

## Scope and next obligations

Primary text p.374 verified (page image cache miss). Scoped priority search favorable, not exhaustive; Bonato et al. arXiv:2412.04389 credited for minimum skew/lazy hardness. Independent B must review original pinned proof or linear replacement; confirm final priority before counting the original once. The direct/weighted and counting companions require review, no separate count. This is not upper irredundance Q9.6 or the existing well-forced recognition Q4.2 (stronger bounded-degree candidate there).

The family correspondence now gives a genuinely new [minimum zero-forcing reconfiguration complexity original](../zero-forcing-reconfiguration-complexity/README.md), proving PSPACE-completeness via exact projection/lifting of minimum-cover exchanges, rather than only upper/minimum cardinality formulas.
