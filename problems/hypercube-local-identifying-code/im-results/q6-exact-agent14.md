# Q6 exact local identifying code number: 14 (independent finite proof)

**Agent 14, 2026-11-30.** This is an exact mathematical/computational result, not an originality claim. The 2024 paper of Herva, Laihonen and Lehtilä, arXiv:2302.13351v3, Table 1, gives 12–16. Duong's 29 Nov 2026 Hexagon paper explicitly mentions broader Q6, Q7 and Q10 computational claims not asserted or used in that paper (Section 5, https://hexagonmath.org/pdf/2611.01347v1); the linked Zenodo record 24335625 could not be retrieved on this run. Accordingly novelty/priority is unresolved, and this result must not increment the repository's new-solution counter.

## Statement

M^L(6)=14. Explicit code (integers interpreted as six-bit binary words):
0, 4, 15, 23, 26, 29, 31, 33, 35, 36, 41, 49, 58, 62.

## Exact reduction

A local identifying code C is characterized by the following 256 hitting requirements: the 64 closed balls B(v), and the 192 symmetric differences B(u)△B(v) over unordered edges. Indeed distinct intersections C∩B(u), C∩B(v) are equivalent to C intersecting their symmetric difference. All constraints are monotone.

For |C|≤13, C cannot be independent: every noncode vertex then needs at least two code neighbours, since otherwise it has the same singleton identifying set as its unique neighbour. Thus 6|C|≥2(64−|C|), implying |C|≥16. No connected code component can be a single edge, since its endpoints have the same intersection. Therefore a component of size≥3 contains a vertex with two distinct code neighbours. Translation and a coordinate permutation send this three-word path to {0,1,2}. We may fix these words and search for at most ten further words.

## Exhaustive search and proof of completeness

[q6-exact-agent14.cpp](q6-exact-agent14.cpp) uses unsigned 64-bit masks. At state (C,A,k), A comprises allowed future words disjoint from C, and k is the remaining budget. If any unmet requirement has empty intersection with A, or k=0 and requirements remain unmet, no extension is possible. If no requirement is unmet, C is a solution.

Two independent sound pruning rules: (1) a greedy collection of pairwise disjoint allowed requirements needs at least that many distinct additional codewords; (2) if m requirements remain, and each allowed word belongs to at most b of them, at least ceil(m/b) additional words are necessary. Neither uses floating point or heuristic conclusions.

For any chosen unmet requirement R, enumerate its allowed words in some order. The branch for word j includes it and excludes all earlier words of R, and leaves all other allowed words available. Every extension has a unique first selected word in R, so this partition exhausts all extensions. Every recursive call strictly decreases k. Thus a negative return proves no possible code, independent of ordering.

Reproduction, using g++ -O3 -std=c++17 and default assertions:
```
k<=13: NO, nodes=64071
14-word witness verified
```
Local runtime was about 0.21 seconds. The exact branch search is independent of the preliminary SciPy/HiGHS optimization which found the witness (and also reported optimum 14); the proof does not rely on MILP tolerances or solver claims. The witness is checked against every hitting requirement. The only trusted computational assumptions are ordinary correct C++ unsigned-integer arithmetic, compilation, and execution. No external proof checker or formal proof of the search implementation has yet been supplied.

This resolves the mathematical value, but the later broader project requires investigation before claiming priority.
