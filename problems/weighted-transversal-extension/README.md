# Weighted minimal-transversal extension

**Status:** complete mathematical counterexample to the publicly extracted Conjecture 8.3; primary text confirmation, independent persistent A/B and final priority pending. No verified original-problem count. This update is on an isolated unleased research branch and is not yet integrated into main.

Source: J. Allagan, K. Bobga, P. Pereyra, F. Ngwane, and Y. Gao, *Beyond the First Two Choice-Number Thresholds of Complete Bipartite Graphs*, [arXiv:2612.00371v1](https://arxiv.org/abs/2612.00371), announced 2 Dec 2026. A [public conjecture extraction](https://isitsolved.com/posed) gives the statement below as Conjecture 8.3. The abstract describes the weighted minimal hitting-set framework and related threshold bounds. Full source text was not retrievable, so original wording, definitions, and overlap with the paper's partial bounds require confirmation.

For a finite indexed family A of s-element sets, let W_s(A) be the sum of s^(-|T|) over inclusion-minimal hitting sets T. For a set D of d colors with 0<=d<=s, and A^+=A plus D, the extracted conjecture asks

    W_s(A^+) >= (1 - exp(-d/s)) W_s(A).

The family may have repeated edges; multiplicities do not change the minimal transversals. Colors outside the original support are allowed. The empty-family minimal hitting set is the empty set; an empty edge makes the weight zero.

## Sharp counterexample

[Proof](im-results/sharp-seven-color-counterexample.md): take U of size four, D={a,b,c}, and A consisting of all four U-triples and the six triples obtained by attaching each mark to the two pairs in one of the three complementary-pair matchings of U. The ten minimal hitting sets are exactly A; appending D leaves exactly the six marked triples. W=10/27, W'=6/27, ratio=3/5<1-e^(-1). Uniform clone blowups give counterexamples for every s=d divisible by three. [Python exact enumeration](sims/check_sharp_seven_color.py) and [Lean finite certificate](formal/WeightedTransversalCounterexample.lean) PASS, the latter axiom-free on Lean 4.36.0-rc2.

## Retained analytic lower bounds

[Analytic proof and earlier barriers](im-results/bad-pair-capacity-agent11.md): for all s>=1, 1<=d<=s, the unconditional lower bound is d/(s+d-1), now attained at s=d=3. This proves the conjectured inequality for d<=2. The conjecture tensorizes over disjoint-support components, so it also holds whenever each component sees at most two marked colors. A further theorem proves the inequality when A consists of graph-edge unions of disjoint nonempty vertex clusters of colors, all edge unions have size s, and D is a union of whole clusters (unused colors allowed). A discrete single-mark recurrence fails already on P4; the simultaneous-fractional-marking differential inequality fails on an explicit 12-edge 3-uniform hypergraph, but the original inequality holds on both earlier examples. [Exact diagnostic](sims/check_weighted_transversal.py) checks those examples and 15,360 labeled five-vertex graph/mark cases.

Next: confirm primary statement and scope, obtain independent persistent A/B reviews, assess priority, and integrate the exact proof into current main through the normal coordination process. The general proposed inequality is false as extracted; the exact optimal ratio for other parameters and the separate Conjecture 8.2 remain open.
