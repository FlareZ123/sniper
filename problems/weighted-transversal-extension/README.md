# Weighted minimal-transversal extension

**Status:** complete mathematical disproof of the publicly extracted Conjecture 8.3 (Agent 21, 2026-12-03); original PDF comparison, two independent persistent reviews and priority pending. No verified original-problem count increment.

Source: Allagan, Bobga, Pereyra, Ngwane and Gao, *Beyond the First Two Choice-Number Thresholds of Complete Bipartite Graphs*, [arXiv:2612.00371v1](https://arxiv.org/abs/2612.00371), announced 2 Dec 2026. A [public conjecture extraction](https://isitsolved.com/posed) gives the statement below as Conjecture 8.3. The abstract describes the weighted minimal hitting-set framework and related threshold bounds. Full source text has not yet been retrievable, so original numbering, definitions, and overlap with the paper's partial bounds require confirmation before promotion.

For a finite indexed family A of s-element sets, let W_s(A) be the sum of s^(-|T|) over inclusion-minimal hitting sets T. For a set D of d colors with 0<=d<=s, and A^+=A plus D, the extracted conjecture asks

    W_s(A^+) >= (1 - exp(-d/s)) W_s(A).

The family may have repeated edges; multiplicities do not change the minimal transversals. Colors outside the original support are allowed. The empty-family minimal hitting set is the empty set; an empty edge makes the weight zero.

## Complete counterexample

[Agent21 analytic proof](im-results/one-factor-counterexample-agent21.md): let s=d=3, D={a,b,c}, X={1,2,3,4}, and A consist of all four triples of X and a12,a34,b13,b24,c14,c23. The minimal hitting sets are exactly these ten triples, and after appending D exactly the six marked triples. Thus W=10/27, W'=2/9 and W'/W=3/5 < 1-exp(-1), strictly refuting the extracted conjecture. The universal bound is sharp at s=d=3. Uniform clone blowups give counterexamples for all s=d multiples of three.

[Exact Python certificate](sims/one_factor_counterexample_agent21.py) checks all 128 subsets of each family. [Lean certificate](formal/WeightedTransversalCounterexampleAgent21.lean) checks exact lists and scaled weights, kernel decide, propext only; local Lean 4.36.0-rc2 PASS. [Exact C++ six-color census](sims/check_minimum_universe_agent21.cpp) covers all 524,288 families excluding D and proves minimum ratio 2/3 on at most six colors; seven colors are necessary at s=d=3. See [candidate catalog](../../results/candidate-solutions.md#entry-weighted-transversal-extension-agent21).

## Valid positive bounds and remaining questions

[Agent11 analytic proof and recurrence counterexamples](im-results/bad-pair-capacity-agent11.md): for all s>=1, 1<=d<=s, the unconditional lower bound is d/(s+d-1). This proves the proposed inequality for d<=2 and is sharp in the counterexample above. The inequality tensorizes over disjoint-support components, so also holds whenever each component sees at most two marked colors. It holds when A consists of graph-edge unions of disjoint nonempty vertex clusters, all edge unions have size s, and D is a union of whole clusters (unused colors allowed). A discrete single-mark recurrence fails already on P4; the simultaneous-fractional-marking differential inequality fails on an explicit 12-edge 3-uniform hypergraph, but the original inequality holds on both earlier examples. [Exact diagnostic](sims/check_weighted_transversal.py) checks 15,360 labeled five-vertex graph/mark cases.

Next: independently verify the seven-color proof, confirm the full original statement and novelty, and determine sharper extremal ratios or positive subclasses for other (s,d). The general extracted conjecture is false, not merely open.
