# WOWII 369 — Havel–Hakimi first zero and degree modes

**Status:** Complete negative original-problem candidate; independent A ACCEPT; B and final source-priority adjudication pending. No verified-count increment.

The [primary WOWII list](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #369 (18 February 2009), indexed 2 December 2026 as open, asserts gamma_t(T)>=dd_mode(T)+(n mod 2)k(T) for trees of order n>2, where k is the first Havel–Hakimi step introducing a zero. Distinct from #368, already disproved in the [2009 DeLaVina–Larson–Pepper–Waller manuscript](https://www.uhd.edu/documents/academics/sciences/boca2009-dlpw.pdf).

- [Complete disproof and sharp envelope](im-results/first-zero-envelope-agent30.md): explicit odd order-29 tree, gamma_t=k=6, one mode; unbounded deficit family; exact first-zero maximum at fixed s=gamma_t and order parity p, namely s-1+floor((s-2-(s mod 2)-[p != s mod 2])/3) for s>=4 (small cases s=2:1, s=3:1+p). The proof uses a tail-excess induction and parity equality lemma. Optimal asymptotic coefficient 3/4 for k. Original conjecture holds on even orders and on odd-order two-mode trees.
- Exact minimum order 29 by exhaustive integer partitions (no graph enumeration required); three degree-sequence types and exact analytic classification of 13 nonisomorphic minimum counterexamples, split 2/4/7.
- [Reproducible certificate](sims/wowii369.py): complete finite partition test, 198 extremal fixed-s/parity constructions, optional independent core enumeration.

The original #369 is distinct from #368; the fixed-s envelope and classification are companions, not additional original counts.

## Constructive degree-sequence companion

[Degree-sequence realization companion](im-results/degree-sequence-realization-agent30.md): exact minimum total domination over realizations of any tree degree sequence by two tail inequalities and constructive forest contraction; sharp 15/14 asymptotic gap ratio over parity degree-sum lower bound and exact finite worst gap formula. 35,470 sequence +1,000 seeded construction/DP checks, 199 worst-gap witnesses. Earlier #368 minimum order also 29 with the same 13 minimizers; both parities certified. Review/priority pending, no additional original count.

**Priority refinement:** Bar-Noy–Kosary–Peleg–Rawitz [arXiv:2611.06482](https://arxiv.org/abs/2611.06482) (Nov 2026) already announces forest minimum-realization characterizations and algorithms; independent derivation, not a new original. [Forest generalization and sharp closed gaps](im-results/forest-realization-gap-agent30.md): exact positive forest formulas, closed parity gap with period 28, ordinary Slater-gap maximum 1+floor((s-C)/8) for s>C (zero at s=C), sharp 9/8 asymptotic ratio. 13,990 forest sequences and 997 gap comparisons PASS; gap priority and review pending.

[Independent A and partition-free minimum order](im-results/independent-a-analytic-minimum-agent4.md), exact author blob 6e585f74b85c3c251c206070932d5b333097c172. Direct 29-vertex witness, complete analytic exclusion below order 29 for both #368/#369, exact three degree profiles and 13-core classification without partition enumeration. Primary wording confirmed, scoped priority positive. Original ACCEPT; companions await review.

## Degree-sensitive and order-sensitive companion

[First-zero potential and sharp frontiers](im-results/potential-frontier-agent42.md): for any positive graphic sequence, k differs from 1+sum (d-1)/(d+1) by at most O(Delta^2). For trees k<=1+floor(s(Delta-1)/(Delta+1)+(s-2-(s mod 2))/3), sharp leading coefficient at every fixed maximum degree. Odd-order counterexamples with Delta<=5 are completely classified by three periodic degree profiles (all order 5s-1, k=s, s even); Delta=5 is necessary. For each fixed 1<=rho<4/3, the least order of an odd one-mode tree with gamma_t=s and k>=ceil(rho*s) is f^{-1}(rho-1/3)*s+O_rho(1), where f interpolates (d-1)/(d+1) at integers; in particular 5s+O(1) at rho=1. Exact universal integer chord bounds and all-s constructive upper bounds. [Replay](sims/potential_frontier_agent42.py) covers the seven small patterns and periodicity; 97,461 bounded-degree profiles agree with the classification. Independent review and specific priority pending; no additional original count.

[Exact order frontier at fixed domination and parity](im-results/exact-order-frontier-agent42.md): for s>=6 the minimum n with k>=s is exactly 5s plus a six-residue offset. Even-order offsets (s mod 6=0..5) are 0,5,4,9,4,5; odd-order offsets -1,6,3,10,-1,10. Sole s=9 exceptions n=56,57. No s<=5; each minimum has k=s and unique leaf mode. Exact 58,711 cost-feasible templates, 69,903 histogram checks and 35,220 stable residue certificates prove all-s exclusion, with fourteen constructive bases. [Replay](sims/exact_order_frontier_agent42.py). Closes rho=1 additive term and gives fixed-s #368/369 minimum order; independent review and specific priority pending.
