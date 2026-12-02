# Complexity of the upper zero-forcing number

**Status: complete NP-completeness candidate for Q4.1; independent A/B and priority pending. No verified-count increment.**

Source: Brimkov–Carlson, *Minimal zero forcing sets*, AJC 90(3), 2024, p.374, [primary PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf). Q4.1 asks whether computing maximum cardinality of an inclusion-minimal ordinary ZF set is polynomial-time or NP-hard.

[Proof](im-results/row-replication-hardness-agent6.md): Brimkov–Carlson Q4.1 (2024, p.374): upper-Z>=k NP-complete even connected bipartite graphs with explicit minimum ZF number/seed supplied; <= threshold coNP-complete. Independent domination -> triple-column lazy stopping sets, UL=n-i(H); seven-vertex rooted bipartite gadget, t>m copies per row, exact UZ^-=2tr+UL and Z^-=tr+m; independent twin blowup transfers to ordinary upper/minimum. Full proof with source 3SAT reduction. 128 local masks, 52 atlas bases/1,161,352 column masks/3,908 maximal peels, seven actual skew and three ordinary witnesses PASS. Review A/B and priority pending; no verified increment.

Core: for independent domination H, each vertex has columns x,y,z and rows {x,y}, {x,z}, {x} plus neighboring y,z pairs. Minimal stopping sets are unions of triples of adjacent vertices. Maximum minimal lazy seed n-i(H). The naive symmetric incidence graph would include an uncontrolled transpose side; the seven-vertex rooted gadget with two essential internal seeds or at most one seed in blocked mode removes that obstruction by replicating each logical row more than the number of core vertices. The exact graph formula and known minimum seed are proved analytically. No Lean.

[Replay](sims/upper_zero_forcing_hardness_agent6.py): 128 local masks, 1,161,352 column masks, 3,908 maximal peels, direct actual graph checks. Primary text verified, page image cache miss. Scoped priority search found no explicit prior Q4.1 resolution. Bonato et al. arXiv:2412.04389 credited for related minimum skew/lazy complexity, not claimed novel. This is not the upper irredundance Q9.6 problem.
