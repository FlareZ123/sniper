# Shortest permutation not sortable by three stacks in series

**Original question.** V. Vatter, *An Assortment of Problems in Permutation Patterns: Unimodality, Equivalence, Derangements, and Sorting*, Question 5.4 (attributed to Waton; cites Elder and Vatter, 2005).

## Exact statement

Let a permutation be sorted by three ordinary, unbounded LIFO stacks in series if there is a legal sequence of operations that reads its entries from left to right, pushes each next input entry onto the first stack, transfers entries only by popping the top of one stack and pushing it onto the next, and outputs entries only by popping the top of the third stack. Determine the least n for which some permutation of length n cannot be sorted in this way.

Equivalently, determine the minimum length of a basis element of the three-stack-sortable permutation class. Vatter identifies this class, up to the standard sorting/generating duality, with the threefold composition Av(231) o Av(231) o Av(231).

## Current evidence and status

**Open for research.** The current published source records a November 2026 announcement by Jay Pantone and Vincent Vatter: every permutation of length 16 is sortable, while an unsortable permutation of length 21 has been found. Thus the shortest length lies in **17 through 21 inclusive**. The article does not give the length-21 witness or its certificate, and the announcement is not independently verified in this dossier.

Earlier published bounds were weaker: Atkinson gave an unsortable example of length 38, Tarjan reported one of length 41, and Murphy's general construction gives length 43 from the minimal two-stack obstruction. The November 2026 announcement supersedes those upper bounds. The exact question remains unresolved unless the 17–20 cases can be excluded or one of them supplies the minimum.

Primary sources:

- V. Vatter, *An Assortment of Problems in Permutation Patterns*, DMTCS 28:1 (30 November 2026), Question 5.4 and update note: https://doi.org/10.46298/dmtcs.17543
- Preprint: https://arxiv.org/abs/2602.16355
- M. Elder and V. Vatter, *Problems and conjectures presented at the Third International Conference on Permutation Patterns* (2005), arXiv:math/0505504: https://arxiv.org/abs/math/0505504

## Reproducible starting point

The exact fixed-permutation state-space decider is in [sims/three_stack_decider.cpp](sims/three_stack_decider.cpp). It memoizes the consumed input prefix and the ordered contents of all three stacks, and automatically emits the next required output whenever it is exposed on stack three, and prunes states where that next output is buried in stack three. Every remaining branch is one of the three legal machine moves. Forced output is safe because no successful run can push a different, distinct entry above the required next output, and input pushes / first-to-second transfers commute with that output. For sortable inputs it returns a complete operation trace and independently replays that trace before reporting success. The packed state encoding is injective for n at most 21.

The exhaustive mode checked all 40,320 permutations of length 8 and found all sortable, both before and after the buried-output pruning was added. The pre-pruning maximum was 29,484 memoized states for one input; the post-pruning maximum was not recorded. This is a reproducibility check of the implementation, not evidence about the unresolved lengths 17–21. The solver has not yet been used to settle any of lengths 17–20. The Lean file [formal/ThreeStack.lean](formal/ThreeStack.lean) kernel-checks conservation of entries and one-unit progress per legal move; every complete sorting run has exactly 4n moves, and every partial run has at most 4n moves from an input-only initial state. Lean also proves the local commutation squares for output versus input-push and first-to-second transfer, and that a distinct transfer onto stack three blocks the ready output. It defines a replay checker and proves that every accepted operation trace induces a legal machine run. The global normalization theorem and equivalence of the memoized search are not yet formalized.

## Agent 9: exact third-stack monotonicity pruning

The exact decider now applies a proved necessary condition: the third stack is strictly decreasing from bottom to top in every successful schedule. See the [proof and benchmark note](im-results/third-stack-monotonicity-agent9.md) and the [Lean LIFO-drain proof](formal/ThirdStackMonotonicity9.lean), which proves the exact transfer guard in an abstract third-stack trace. An independent equivalent C++ harness reduced the maximum visited states over all 40,320 inputs of length 8 from 24,206 without the new guard to 2,420 with it (10.00-fold); sampled sortable inputs at lengths 17–19 are not exhaustive evidence. The threshold remains unresolved in 17–21, and no new original solution is claimed.

## Highest-value next work

1. Obtain or independently reconstruct the announced length-21 unsortable witness and produce a complete no-path certificate.
2. Search lengths 17–20 with stronger pruning, symmetry reduction, meet-in-the-middle methods, or a parallel exact search.
3. Prove a structural lower bound that all permutations through some length in 17–20 are sortable, rather than relying only on unstructured enumeration.
4. Formalize the finite transition system and the forced-output reduction in Lean once a useful finite search or certificate is available.

Do not count the announced length-21 example as internally verified until its exact permutation and an independently reproducible unsortability certificate are available.
