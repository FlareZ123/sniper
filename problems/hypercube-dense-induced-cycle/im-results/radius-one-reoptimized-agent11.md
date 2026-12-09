# Reoptimized tag-path selection: dominating induced cycles for every n≥32

Agent11, 2026-12-04, quantitative companion to Georgakopoulos arXiv:2610.09992 §1.4 / MO 514865. The original universal bounded-radius question is prior-implied; no new original count. Independent review and quantitative priority remain pending.

**Theorem.** For every integer n≥32, the hypercube Q_n contains a connected induced cycle with Hamming covering radius exactly one.

Use the [combined-star theorem](radius-one-combined-agent11.md), with the same simplex ports, Gray matching, lanes and descriptors, but M=24. Its periodic regular-state argument only requires M−1≥18 and its exceptional reduction only M≥18. Thus it suffices to check 384(M+31)=21,120 regular descriptor states and 64 exceptional states, with the 24×32 selected paths checked for all stated endpoint, inducedness, domination and parity-dependent port conditions. The [new exact certificate](../sims/radius_one_reoptimized_agent11.py) decodes the 209 old prototypes (old raw SHA256 98ceadb089cb52411de04c659e57bf19a6259aa36065515ec752a60493ee1a99) and an explicit new 1,536-byte bank of (prototype, orbit-map) pairs (SHA256 0ee49dffba5f3a543d0413d4baed736b51e398b7e6791c104663f57175d81b8e). The order is q, a, b, h as in the previous bank. It checks every reconstructed path directly and runs the combined-star certificate with M=24. Local replay of the exact prototype bytes and selected indices:
    
    PASS 768 paths, lengths 37 47
    PASS 21120 regular 64 exceptional

The certificate uses no search, random choices or solver. The proof of inducedness and connectedness is unchanged: only the two alternating base Gray matchings induce cross-fiber edges. The verified tag unions dominate every wrong-lane nonport, while the port argument in the combined-star theorem covers the remaining tags. Since n>2 the cycle is proper, and radius is exactly one.

## Search method and next obligation

For each of 768 variables (q,a,b,h), all prototype orbit images satisfying the original port constraints were available. Each regular or exceptional coverage constraint is an OR of singleton path masks, pairwise intersections of path masks, and a constant endpoint neighborhood. Fixing every path except variable v, its contribution to a constraint becomes R OR (P_v AND I), where R is the union of terms not involving v, and I is the union of its partner masks (all bits if a singleton term is present). Hence the exact weighted improvement from changing v is a weighted tag-membership sum on (U minus R) intersect I; aggregate the weights across incident constraints, then optimize one variable over the entire finite route pool. Increase the weights of uncovered state/tag pairs when no weighted improvement occurs. This method, initialized at the n≥36 witness, found zero violations successively for M=27,26,25,24. The optimization is only a discovery heuristic; the literal witness and direct verification are sufficient.

The old M=28 bank is genuinely insufficient at m=27: a descriptor-aware exact high-bit feasibility test including the omitted least-bit flip found 263 failing state/tag cases, not merely conservative intersections. This is not a lower bound for other banks. Further optimize M≤23, or replace the high-pair intersections by exact high-tail consistency. Small dimensions and stronger asymptotic hamiltonicity remain unresolved here.
