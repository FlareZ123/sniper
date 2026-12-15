# Chu–Fujita Problem 5.1 — removable matchings in 3-connected cubic graphs

**Status:** Open for research. No proof or counterexample is claimed here.

## Exact original question

Chu and Fujita, *Removable matchings in cubic graphs*, arXiv:2612.16664v1, submitted 10 December 2026, Problem 5.1:

> Does every 3-connected cubic graph of order n >= 10 have a removable matching of size floor(7n/16 + 1/2)?

In this section of the paper, “removable” means **1-removable**: G-M is connected (the paper uses k-removable for G-M being k-connected). Problem 5.1 is not the 2-removable problem; that is the separate Problem 5.2. The source assumes finite, simple, undirected graphs.

- [Original arXiv paper](https://arxiv.org/abs/2612.16664), especially Proposition 3.4 and Problem 5.1.
- [PDF, Problem 5.1 and Problem 5.2](https://arxiv.cnoctave.top/pdf/2612.16664#page=13).
- [Earlier source of the spanning-tree conjecture](https://tgt.ynu.ac.jp/ozeki/2018GOVW.pdf), Conjecture 3.4, pp. 5–8.

## Equivalent spanning-tree formulation

For a connected cubic graph G of order n and an edge f, let ell_f be the minimum number of leaves in a spanning tree containing f. Chu–Fujita Proposition 3.4 proves that, if f lies on no Hamilton cycle, the largest removable matching avoiding f has size

```
n/2 + 1 - ell_f.
```

If f lies on a Hamilton cycle, the largest such matching has size n/2. Thus Problem 5.1 is equivalent to the Goedgebeur–Ozeki–Van Cleemput–Wiener conjecture

```
ml(G) <= ceil(n/16 + 1/2)
```

for every 3-connected cubic graph G, where ml(G) is the minimum number of leaves in a spanning tree. For even n, the arithmetic conversion is
`n/2 + 1 - ceil(n/16 + 1/2) = floor(7n/16 + 1/2)`.

## Established context and open-status evidence

1. Chu–Fujita prove that every k-connected cubic graph, k in {1,2}, has a k-removable matching of size at least floor((n+2)/3) avoiding any prescribed edge (Theorem 1.1). This is a general baseline, not the stronger 3-connected target.
2. Their Proposition 3.4 gives the exact correspondence with prescribed-edge spanning trees above.
3. Goedgebeur, Ozeki, Van Cleemput, and Wiener (2018) state the 3-connected cubic spanning-tree bound as Conjecture 3.4. They give a sharpness family: for n=16k+8 (k>=2), there are 3-connected cubic graphs with ml(G)=k+1=ceil(n/16+1/2).
4. The 2018 paper reports exhaustive generation and checks: all 3-connected cubic graphs through order 32 satisfy the conjecture; all non-traceable examples in that range have exactly three leaves in a minimum-leaf spanning tree. The smallest non-traceable 3-connected cubic graph has order 28. These are literature-reported computations, not a new computation here.
5. The same paper proves only ml(G)<=13n/85 for all 2-connected cubic graphs, weaker asymptotically than the 3-connected conjecture.
6. Chu–Fujita explicitly restate the removable-matching version as Problem 5.1 and leave it open. Their adjacent Problem 5.2 asks only for an asymptotic improvement over n/3 and is implied by Problem 5.1 if the latter holds.

No complete solution count is claimed.

## Reproducible sharpness witness

The script [jcell_sharp_example.py](sims/jcell_sharp_example.py) reconstructs the five-cell (40-vertex) J-cell example from the 2018 construction. It verifies:
- the graph is cubic and 3-vertex-connected;
- an explicit spanning tree has exactly three leaves;
- selecting one edge from each nontrivial component of the tree complement gives a matching of size 18;
- deleting that matching leaves the graph connected, attaining the Problem 5.1 threshold `floor(7*40/16+1/2)=18`.

The residual graph has 20 bridges in this witness. That is allowed: Problem 5.1 asks only for 1-removability. This is a useful concrete check that the 1-removable and 2-removable formulations must not be conflated. The script does not prove optimality; the lower bound of three leaves is supplied by the cited J-cell theorem of Hsu–Lin/Wiener, as summarized by Goedgebeur et al. The computational witness is a reproducible check of sharpness, not a new complete solution.

## Exact cut formulation (derived reduction)

For a matching M in a graph G, G-M is connected iff every nontrivial edge cut retains at least one edge. Since
`delta_{G-M}(X)=delta_G(X)\\M`, this gives the exact characterization

```
M is 1-removable (Problem 5.1)
iff |M intersect delta_G(X)| <= |delta_G(X)| - 1
   for every nonempty proper X subset V(G).
```

This yields an exact 0–1 optimization model:

- x_e in {0,1} for each edge;
- x_e+x_f<=1 for every pair of incident edges e,f;
- sum_{e in delta(X)} x_e <= |delta(X)|-1 for every nonempty proper vertex set X;
- maximize sum_e x_e.

For 3-connected cubic G, every nontrivial edge cut has size at least three, so the right-hand sides are nonnegative. This model captures exactly the connectivity obstruction. The separate 2-removable problem (Problem 5.2) instead uses the stricter cut capacity `|delta(X)|-2`; Chu–Fujita Lemma 2.3 connects that condition to bridgelessness for subcubic graphs. Do not conflate the two problems. This is a precise reformulation, not a proof of the required objective bound.

## New exact matching-contraction and 2-factor reduction (2026-12-15)

For a chosen perfect matching M, contracting M gives a 4-regular 3-edge-connected multigraph H_M with two distinguished 2-edge ports at each contracted vertex. Spanning trees of H_M correspond bijectively to spanning trees of G that contain M, and the number of unused ports is exactly the number of leaves of the lifted tree. This is a restricted class, not an equivalence for unrestricted minimum-leaf trees.

A simpler consequence: if the complementary 2-factor G-M has c cycles, joining the broken cycle paths along a spanning tree of the cycle-quotient graph gives a spanning tree with at most c leaves (two if c=1). For a cubic spanning tree T with L leaves, G-E(T) has n/2-L+1 nontrivial path components, c_T cycle components, and L-2 isolated vertices. The maximum matching in this complement has exact size nu(F_T)=sum_paths ceil(e_i/2)+sum_cycles floor(q_j/2). If o_P and o_C count odd-edge path and odd-cycle components, then 2 nu(F_T)=n/2+1+o_P-o_C. The exact parity threshold is o_P-o_C >= 2 floor((7n+8)/16)-n/2-1; the simpler condition 8 o_P >= 8 o_C+3n is sufficient but not sharp. The simpler bound nu(F_T) >= n/2-L+1+c_T gives the certificate L-c_T <= floor((n+23)/16), with arithmetic kernel-checked by matching_cycle_rounding. The 2-factor cycle-count bound c_2(G) <= floor((n+23)/16) is one sufficient, stronger special route, not an equivalence. A useful falsification check is snark oddness: a 3-connected snark of oddness greater than floor((n+23)/16) would disprove this sufficient 2-factor criterion without disproving the matching target. The proof and exact construction are in [paired-perfect-matching-contraction-agent51.md](im-results/paired-perfect-matching-contraction-agent51.md).

Matching choice matters: exhaustive enumeration on K6 minus a perfect matching finds two local port pairings for which every spanning tree has three unused ports, although the split cubic graphs are 3-connected and Hamiltonian under a different perfect matching. The same note records a 9-vertex 2-connected traceable subcubic counterexample to the tempting strengthening that a Hamilton path can always be chosen with both endpoints degree two. Lean degree-count identities are in [paired_matching51.lean](lean/paired_matching51.lean); exact finite regressions are in [paired_cotree_regression_agent51.py](sims/paired_cotree_regression_agent51.py). None of these partial results resolves Problem 5.1.

## Research direction

The main obstruction is not finding a large matching; it is finding one whose complement satisfies every cut constraint simultaneously. Investigate the structure of tight edge cuts in 3-connected cubic graphs and whether the cut system admits a laminar reduction or a decomposition/dynamic-programming argument with a 7/16 objective guarantee.

Immediate tasks:
- derive a useful structural decomposition of the tight-cut family, retaining exact matching compatibility at interfaces;
- test exchange arguments on 3-edge cuts and larger cuts, not only individual matching augmentations;
- seek a weighted/distributional matching theorem whose support consists entirely of removable matchings;
- keep finite computations separate from a universal proof.

## Status classification

- Original question: open in the cited source.
- Exact formulation and equivalence with the leaf bound: established in the cited paper.
- Rounding note: the 2018 source states `ceil(n/16+1/2)`; the matching threshold in Problem 5.1 also forces this ceiling. The concluding prose of the arXiv paper appears to print `floor(n/16+1/2)` once (lines 402–405), which is inconsistent for n=42 mod 16. The exact arithmetic is checked in Lean.
- 1-removable cut-constraint model: elementary derivation from the definition of connectedness; no novelty claim.
- Complete proof/disproof: none.
- Lean formalization: the exact rounding identity between the leaf and matching bounds is kernel-checked in [rounding.lean](lean/rounding.lean) with Lean 4.36.0-rc2 and `omega`. The graph-theoretic equivalence/cut characterization is not formalized.
