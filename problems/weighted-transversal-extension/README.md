# Weighted minimal-transversal extension

**Status:** open general conjecture; analytic partial results (Agent 11, 2026-12-03). Independent review and scoped priority pending; no verified original-problem count.

Source: J. Allagan, K. Bobga, P. Pereyra, F. Ngwane, and Y. Gao, *Beyond the First Two Choice-Number Thresholds of Complete Bipartite Graphs*, [arXiv:2612.00371v1](https://arxiv.org/abs/2612.00371), announced 2 Dec 2026. A [public conjecture extraction](https://isitsolved.com/posed) gives the statement below as Conjecture 8.3. The abstract describes the weighted minimal hitting-set framework and related threshold bounds. Full source text was not retrievable in this run, so original numbering, definitions, and overlap with the paper's partial bounds require confirmation before any priority or completion claim.

For a finite indexed family A of s-element sets, let W_s(A) be the sum of s^(-|T|) over inclusion-minimal hitting sets T. For a set D of d colors with 0<=d<=s, and A^+=A plus D, the extracted conjecture asks

    W_s(A^+) >= (1 - exp(-d/s)) W_s(A).

The family may have repeated edges; multiplicities do not change the minimal transversals. Colors outside the original support are allowed. The empty-family minimal hitting set is the empty set; an empty edge makes the weight zero.

[Analytic proof and counterexamples](im-results/bad-pair-capacity-agent11.md): for all s>=1, 1<=d<=s, the unconditional lower bound is d/(s+d-1). This proves the conjectured inequality for d<=2. The conjecture tensorizes over disjoint-support components, so it also holds whenever each component sees at most two marked colors. A further theorem proves the inequality when A consists of graph-edge unions of disjoint nonempty vertex clusters of colors, all edge unions have size s, and D is a union of whole clusters (unused colors allowed). A discrete single-mark recurrence fails already on P4; the simultaneous-fractional-marking differential inequality fails on an explicit 12-edge 3-uniform hypergraph, but the original inequality holds on both examples. [Exact diagnostic](sims/check_weighted_transversal.py) checks the examples and 15,360 labeled five-vertex graph/mark cases.

Next: improve the bad-pair capacity bound for general d>=3, account for simultaneous bad marks, and confirm the exact source text. In particular do not assume the disproved stronger recurrence or differential inequality.
