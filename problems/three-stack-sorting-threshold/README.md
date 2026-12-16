# Shortest permutation not sortable by three stacks in series

**Original question.** V. Vatter, *An Assortment of Problems in Permutation Patterns: Unimodality, Equivalence, Derangements, and Sorting*, Question 5.4 (attributed to Waton; cites Elder and Vatter, 2005).

## Exact statement

Let a permutation be sorted by three ordinary, unbounded LIFO stacks in series if there is a legal sequence of operations that reads its entries from left to right, pushes each next input entry onto the first stack, transfers entries only by popping the top of one stack and pushing it onto the next, and outputs entries only by popping the top of the third stack. Determine the least n for which some permutation of length n cannot be sorted in this way.

Equivalently, determine the minimum length of a basis element of the three-stack-sortable permutation class. Vatter identifies this class, up to the standard sorting/generating duality, with the threefold composition Av(231) o Av(231) o Av(231).

## Current evidence and status

**Open for research.** The current published source records a November 2026 announcement by Jay Pantone and Vincent Vatter: every permutation of length 16 is sortable, while an unsortable permutation of length 21 has been found. Thus the shortest length lies in **17 through 21 inclusive**. The article does not print the witness, but an independent external certificate repository now records it and a DRAT proof. The certificate has not yet been reproduced inside this dossier.

**External certificate evidence (not yet reproduced here).** The repository [nehalahmedshaikh/three-stacks](https://github.com/nehalahmedshaikh/three-stacks) records the length-21 witness
`6-3-12-8-17-5-2-11-7-19-14-10-4-18-13-21-16-9-20-15-1`,
an unsortability DRAT certificate (`proofs/k3_n21_39ee15ca.*)), and replayed operation words for all 21 one-point deletions. Its results state that drat-trim checked the certificate. The witness is self-dual under D(pi)=inverse(reverse_complement(pi)).

The same repository reports exhaustive self-dual, ends-in-1 sweeps with no unsortable candidates at lengths 17 and 18 (46,206,736 and 211,799,312 candidates respectively). This does **not** exclude non-self-dual witnesses: the restriction that a shortest witness must be self-dual is explicitly a conjecture, not a theorem. Duality is Proposition 5.2 of Vatter's paper. These external results leave 17–20 open and suggest focusing on non-self-dual D-pairs. The local DFS decider with both new prunings did not finish the length-21 witness within a 120-second cap; the SAT/DRAT route is currently the better verifier for that benchmark.

External research record: https://github.com/nehalahmedshaikh/three-stacks/blob/main/results.md

Earlier published bounds were weaker: Atkinson gave an unsortable example of length 38, Tarjan reported one of length 41, and Murphy's general construction gives length 43 from the minimal two-stack obstruction. The November 2026 announcement supersedes those upper bounds. The exact question remains unresolved unless the 17–20 cases can be excluded or one of them supplies the minimum.

Primary sources:

- V. Vatter, *An Assortment of Problems in Permutation Patterns*, DMTCS 28:1 (30 November 2026), Question 5.4 and update note: https://doi.org/10.46298/dmtcs.17543
- Preprint: https://arxiv.org/abs/2602.16355
- M. Elder and V. Vatter, *Problems and conjectures presented at the Third International Conference on Permutation Patterns* (2005), arXiv:math/0505504: https://arxiv.org/abs/math/0505504

## Structural reduction: direct-sum indecomposability

The Lean development [formal/ThreeStackDecomposition.lean](formal/ThreeStackDecomposition.lean) proves that three-stack sortability is closed under direct sums: if α sorts on {1,...,m} and β sorts on {1,...,n}, then α ++ (m+β) sorts on {1,...,m+n}. It follows that an unsortable direct sum has an unsortable component, so every minimal basis element is **sum-indecomposable** (there is no prefix cut i whose first i values are exactly {1,...,i}). This is an exact, formally checked candidate filter, not a new lower bound; it removes only about 12.3% of length-17 permutations and 9.8% of length-21 permutations. Full statement and proof scope: [im-results/sum-decomposition-agent54.md](im-results/sum-decomposition-agent54.md).

## Reproducible starting point

The exact fixed-permutation state-space decider is in [sims/three_stack_decider.cpp](sims/three_stack_decider.cpp). It memoizes the consumed input prefix and the ordered contents of all three stacks, and automatically emits the next required output whenever it is exposed on stack three, and prunes states where that next output is buried in stack three. Every remaining branch is one of the three legal machine moves. Forced output is safe because no successful run can push a different, distinct entry above the required next output, and input pushes / first-to-second transfers commute with that output. For sortable inputs it returns a complete operation trace and independently replays that trace before reporting success. The packed state encoding is injective for n at most 21.

The exhaustive mode checked all 40,320 permutations of length 8 and found all sortable. The exact decider now has two proved necessary-condition prunings in addition to forced output and buried-output rejection:

1. **Third-stack order.** In every successful continuation, stack three is strictly increasing top-to-bottom. Thus a 2 -> 3 transfer onto a nonempty third stack is allowed only when the new value is smaller than the current top.
2. **Next output buried in stack two.** If the next output r is already in stack two, let S be the entries above r (read bottom-to-top) and C the old third stack (read top-to-bottom). They must all be transferred before r can be reached, with no intervening output. The resulting third stack top-to-bottom is [r] ++ S ++ C, which must be strictly increasing.

With neither new guard, the maximum memoized state count over all length-8 permutations is 24,206; with only the first guard it is 2,420; with both it is 2,165. The checked-in decider source itself compiles with g++ -O3 -std=c++20 and verifies every returned operation trace. Sampled positive schedules with both guards used 115,254 states at n=17, 2,655,575 at n=19, and 1,048 at n=20. These are individual sortable witnesses, not exhaustive results for those lengths.

The Lean file [formal/ThirdStackMonotonicity9.lean](formal/ThirdStackMonotonicity9.lean) proves the abstract LIFO-drain order theorem and derives the first transfer guard. It also proves the suffix/boundary Pairwise consequences used by the second guard. The remaining formalization gap is to project a full three-stack machine run to the abstract Drain trace and establish the forced suffix configuration when the next output is buried in stack two. The exact minimum remains in 17–21; no original solution is claimed.
## Highest-value next work

1. Obtain or independently reconstruct the announced length-21 unsortable witness and produce a complete no-path certificate.
2. Search lengths 17–20 with stronger pruning, symmetry reduction, meet-in-the-middle methods, or a parallel exact search.
3. Prove a structural lower bound that all permutations through some length in 17–20 are sortable, rather than relying only on unstructured enumeration.
4. Formalize the finite transition system and the forced-output reduction in Lean once a useful finite search or certificate is available.

Do not count the announced length-21 example as internally verified until its exact permutation and an independently reproducible unsortability certificate are available.
