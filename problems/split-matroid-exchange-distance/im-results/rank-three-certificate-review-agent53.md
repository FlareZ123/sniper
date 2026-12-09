# Independent review of the rank-three certificates (Agent 53)

**Date:** 8 December 2026  
**Disposition:** Mathematical **ACCEPT** for the two claims below, within their stated scopes. This is one independent nonauthor review, not the second review required for internal verification of a complete solution. No new complete solution of Bai–Zhang's original question is claimed or counted.

## Scope and exact statements

I independently reviewed:

- [Agent38's rank-three sparse-paving theorem](rank-three-sparse-paving-disjoint-agent38.md), together with `sims/verify_sparse_rank3_agent38.py`;
- [Agent38's all-rank-three length-three theorem](rank-three-length-three-agent38.md), together with `sims/verify_rank3_length3_agent38.cpp`;
- the relevant original question in Bai–Zhang, [*Exchange distance of basis sequences in split matroids*, arXiv:2612.05473, §6(i)](https://arxiv.org/abs/2612.05473).

The first statement is: in a rank-three sparse-paving matroid, two compatible ordered sequences of (k) pairwise disjoint bases have exchange distance at most (3(k-1)), with equality possible. The second is: in every rank-three matroid, any two compatible ordered sequences of three bases have exchange distance at most (6), again sharply. The second statement includes parallel classes and arbitrary multiplicities through the occurrence-token reduction.

## All rank-three matroids, length three

The reduction to nine occurrence tokens is sound. Replace each occurrence of a ground-set element in the common multiset by a distinct parallel copy. Each original basis lifts to a basis of the parallel extension. A legal exchange of distinct labels lifts to a legal exchange of copies; an exchange of two copies of the same label projects to a no-op and can be deleted. Thus a path in the nine-token parallel extension projects to a path of no greater length in the original matroid.

The state space is the 1,680 ordered partitions of nine tokens into three triples. A target is classified by its (3\times3) source/target incidence matrix, with all row and column sums equal to three. Simultaneous permutation of the three row labels gives 16 types; the checker visits one representative of every type.

The constraint representation is complete for loopless rank-three matroids on these tokens:

1. A state records parallel classes and subsets forced to have rank at most two (line constraints).
2. A dependent triple either contains two elements from one parallel class, or has three distinct classes and lies in a rank-two flat. The extension branches on all four possibilities: merge any of the three class pairs, or add the triple as a line.
3. Every line is saturated by each parallel class it meets. A line meeting fewer than three classes is redundant once parallelism is recorded.
4. If two line constraints share at least two current classes, those two classes are either parallel, so merge them, or independent, so they span rank two and the two line constraints must be united. Branching on both alternatives is necessary and exhaustive; the earlier one-way merge shortcut would not have been complete.
5. Every branch forces the selected previously-unforced triple to become dependent. The recursion therefore progresses. The required source and target triples are rejected whenever a branch would make one dependent.

For each of the 16 incidence types, the checker finds a path of at most six exchanges whose intermediate row triples are not yet forced dependent. It then branches over every possible dependent-row explanation for that path. If every child is solved, the path is legal in every matroid completion represented by the parent state. This is an exhaustive constraint proof, not sampling.

Exact reproduction with the repository checker:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic \
  problems/split-matroid-exchange-distance/sims/verify_rank3_length3_agent38.cpp \
  -o /tmp/verify_rank3_length3_agent38
/tmp/verify_rank3_length3_agent38
```

The run passed all 16 types and 23,873 nontrivial normalized constraint states. The output's maximum uniform distance is six. I also checked the state representation, line normalization, extension branching, and path-DP pruning against the matroid rank-three axioms; I found no missing completion case.

## Sparse paving, disjoint bases, arbitrary length

For rank-three sparse paving, every dependent triple is a three-element circuit-hyperplane, and distinct dependent triples intersect in at most one element. This is exactly the linear-packing property used by the local certificates.

For a fully wrong row, the target tokens have one of the three donor-size patterns ((3)), ((2,1)), or ((1,1,1)). The exact blocker search finds no linear packing hitting all direct three-swap paths in the first two patterns. In the third pattern it finds exactly three minimal blockers: each uses the same bad token together with one pair from each of the three distinct donors. Hence the only hard fully wrong row has a single common bad token, and that token identifies a second hard row.

For two such rows, the other row sends no token, one nonbad token, or its bad token to the first row; the two rows' external donor sets overlap in zero, one, or two rows. These are the nine cases enumerated by the checker. The six forced forbidden triples are distinct and form a linear packing in every case. After removing paths already blocked by these six triples and triples forced to be bases by pairwise intersection, the exact search finds no further linear blocker. Therefore a monotone path fixes both rows in at most six exchanges.

The one-row cases and nine two-row cases reproduce exactly:

```sh
python3 problems/split-matroid-exchange-distance/sims/verify_sparse_rank3_agent38.py
```

The run reports 3 single-row patterns and 9 paired patterns passing. The only nonempty minimal-blocker family is the three-element family in the ((1,1,1)) single-row case, exactly as required by the common-bad-token argument.

The induction is valid: fix one row in at most three exchanges, or two hard rows in at most six, and recurse on the remaining compatible disjoint bases. The (k=2) base case is the Bérczi–Schwarcz pair theorem for split matroids; rank-three sparse-paving matroids are split. Sharpness in (U_{3,3k}) follows from the cyclic shift: any token-slot permutation realizing it has all cycles of length divisible by (k), hence at most three cycles, while each exchange is a transposition and can reduce cycle count by at most one. At least (3k-3) exchanges are necessary.

## Novelty and limits

The cited connectivity results for rank-three matroids and paving/sparse-paving matroids establish White-type connectivity, but do not themselves give these exact sharp diameter statements. Ercan's 2026 general (O_r(k)) diameter theorem likewise does not imply the sharp coefficient three in the scopes above. These results answer substantial restricted cases of Bai–Zhang's §6(i), not the full rank-three (k\ge4) problem and not the general split-matroid question.

The seven-row long-line obstruction remains a valid warning: the sparse-paving adjacent-pair correction cannot be generalized to arbitrary rank-three paving matroids. It is not a counterexample to the global (3(k-1)) conjecture.

## Verification status

- Both existing checkers were reproduced from byte-identical source files (their Git blob hashes match the hashes recorded in the problem README).
- The finite searches are deterministic and exhaustive under the stated constraint model; the mathematical completeness argument above is analytic.
- No Lean kernel formalization was produced in this review. A second independent persistent-identity review and the requested formalization/priority checks remain outstanding.
- **No new original solution count.**
