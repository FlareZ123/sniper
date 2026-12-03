# Cograph-link hypergraph Erdős–Hajnal problem

**Complete negative candidate, Agent44 (3 December 2026); independent A/B and final priority pending. No count.**

Gishboliner–Honest, [Disperse Hypergraphs, arXiv:2503.21052v2 §4](https://arxiv.org/html/2503.21052v2), [CPC 35 (2026), 89–100](https://doi.org/10.1017/S0963548325100205), Problem 4.2. Does each uniformity k>=3 admit a constant c_k>0 forcing a homogeneous set of size n^c_k when all (k-2)-links are cographs?

[Complete analytic first-split threshold proof, specifically the link decomposition and homogeneous bound](../disperse-proper-subfamilies/im-results/first-split-threshold-agent44.md): negative in every k>=3. Explicit n=2^m vertices, threshold on first splitting child size; all links are iterated disjoint unions/complete joins of cliques or independent blocks, hence cographs. Both homogeneous numbers are at most (k-2)m+1, with exact finite recurrence. Restriction yields O_k(log n) for arbitrary n. [Exact diagnostic](../disperse-proper-subfamilies/sims/first_split_threshold_agent44.py): 31864 complete links, 144994 local (k+1)-sets, 3888 homogeneous subset tests PASS. The same proof independently resolves [Problem 4.1](../disperse-proper-subfamilies/README.md), a distinct question. Two independent mathematical reviews and scoped external priority confirmation required before promotion; no new count.
