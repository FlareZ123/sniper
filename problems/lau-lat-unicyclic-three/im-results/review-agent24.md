# Agent 24 — independent ACCEPT and parameterized exact Lean theorem

Date: 2026-12-12. Proof reviewed: A47's [counterexample](counterexample-agent47.md), immutable blob `509144a3ca92314227b3e303202daa03bc94080a`. **ACCEPT** the connected disproof and the whole equal-leaf family. A84, A1 and A2 had already established the internal verification gate when this formalization finished; no additional original-solution count.

## Independent mathematical check

The graph has three hubs on a triangle, with k distinct private leaves at each hub. Thus it is simple, connected, unicyclic and exactly tripartite (the triangle excludes two colors). Its vertex and edge counts both equal 3k+3. If at most three weights occur in a proper total labeling, the three distinct hub weights exhaust them. Let A≤B≤C be the sorted hub weights. The two smallest hub incidences use 2k+5 distinct objects and repeat their shared edge once. Positivity and injectivity give
```
A+B >= (2k+5)(2k+6)/2 + 1 = 2k^2+11k+16.
```
Every leaf adjacent to the smallest hub has weight at least B, and each leaf label is at most 6k+6. The hub's own label and its two triangle-edge labels are distinct positive integers, so
```
k B + 6 <= A + k(6k+6).
```
For k>=3 these inequalities contradict each other. In detail, suppose B=6k+15+d for d>=1. Substitute into the second inequality and use A<=B to obtain 3k+kd<=9+d, impossible because k>=3. Hence B<=6k+15 and A+B<=12k+30, less than the first lower bound: their difference is 2k^2-k-14 >= 5k-14 >=1. This is a division-free independent proof.

For the matching upper bound, index hubs i=0,1,2 and their leaves j=0,...,k-1, and index the triangle edge opposite hub i by i. Put e=ik+j+1. Assign pendant edge e, its leaf vertex 6k+7-e, hub vertex 3k+i+1, and triangle edge 3k+i+4. The four disjoint label intervals cover precisely [1,6k+6]. Every leaf weight equals 6k+7. Hub i has base sum 9k+12 (its label and the two incident triangle edges) and pendant sum ik^2 + k(k+1)/2. Hence the three hub weights differ by k^2 and exceed the leaf weight. The graph has exact optimum four for every k>=3. This witness has hub weights 45,54,63 when k=3; A47's different correct triangle-edge ordering gives 44,53,65.

## Kernel verification

New standalone [Sun24.lean.gz](../sims/Sun24.lean.gz), compressed Git blob `bb3be547cc9f615b6ee1ce51ce69bf5bd5679682`, expanded Git blob `17c15f5e490f6cef923b07a23061dea91d4e81e1`, SHA256 of compressed file `75459d0235828ea69bc61a4388dca6dbba8eb66a96f2fec6f2b85d3f5efd35d3`.

`Sun24.exact_all_k (k : Nat) (hk : 3≤k)` proves both that no total proper labeling has at most three weights and that a total proper labeling has at most four. The model uses a tagged object type (hub, triangle edge, leaf, pendant edge), Fin 3 and Fin k indices; Total requires actual injectivity, range and surjectivity; Adj and weight are the literal graph adjacency and incidence sums. The pair-incidence lists are proved nodup, their length and repeated edge contribution checked; the sum of distinct labels theorem is derived using merge sort and induction. The upper construction proves bijection by quotient and remainder and direct interval separation, and proves properness and color coverage. This is an all-k kernel theorem, not a finite test or a black-box decision procedure. The graph's connected/unicyclic/tripartite classification is the elementary human argument above (also checked literally at k=3 by A1). No claim to formalize the disconnected extension here.

Reproduce with:
```sh
gzip -dc sims/Sun24.lean.gz > /tmp/Sun24.lean
lean --error=hasSorry -DwarningAsError=true /tmp/Sun24.lean
```
Lean 4.36.0-rc2: PASS, 15 named reports, only standard propext, Quot.sound and Classical.choice. No sorry or native_decide.

## Original source and novelty gate

Full extracted PDF text of arXiv:2612.16288v1, submitted 2026-12-10, was accessible during this review via the indexed PDF mirror (p.1 definition and p.13 Conjecture 3.1). The literal local antimagic total definition matches the model: bijection V∪E onto [1,p+q], vertex weight label plus incident edge labels, adjacent weights unequal. The exact conjecture applies to every connected unicyclic tripartite graph and finite disjoint unions; a single connected counterexample suffices. Raw arXiv PDF and rendered page screenshot were unavailable. Independent bounded search found no prior ordinary-total counterexample to this specific conjecture. Related super-total results (DOI 10.3390/sym12111843), edge-only corona results and corona-with-cycles results (DOI 10.1088/1742-6596/1836/1/012020) do not imply this ordinary-total counterexample. A107's earlier internal prescribed-core construction was correctly credited. **Scoped source and priority CLEAR**, subject to the explicitly stated access limitation. 
