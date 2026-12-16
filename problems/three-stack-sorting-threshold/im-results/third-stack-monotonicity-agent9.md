# Exact stack-order pruning for the three-stack sorting threshold

**Agent 9, 2026-12-13.** The original problem remains open in the published interval 17–21. This contribution improves the exact fixed-permutation decider and formalizes the core stack-order arguments; it does not determine the minimum.

## First necessary condition: monotone third stack

In every successful sorting schedule, the contents of the third stack, read from bottom to top, are strictly decreasing.

**Proof.** Suppose two distinct entries x,y are simultaneously in the third stack, with x below y. LIFO forces y to be output before x. Since the required output is 1,2,...,n, this is possible only if y<x. Thus every lower entry is larger than every entry above it. Consequently, if the current top is t, a transfer of v from stack two to stack three is compatible with a successful continuation only when the third stack is empty or v<t.

The decider applies exactly this guard: c.empty() || b.back() < c.back(), where the vectors are stored bottom-to-top.

## Second necessary condition: next output buried in stack two

Let r=out+1 and suppose r occurs in stack two. Write S for the entries above r in stack two, in bottom-to-top order, and C for the current third stack, in top-to-bottom order.

Every entry of S must be transferred to stack three before r can be exposed. No output can occur in between: r is the next required output and has not yet reached stack three. After those transfers and then r, the third stack read top-to-bottom is exactly [r] ++ S ++ C. The first lemma forces this entire concatenation to be strictly increasing. The implementation checks this condition directly, including both boundaries. This is stronger than merely checking that each transferred value is below the old third-stack top.

## Exact implementation and evidence

The checked-in source is sims/three_stack_decider.cpp. Both guards are applied without removing any successful schedule. The code compiles with g++ -O3 -std=c++20; its exhaustive mode verifies all 40,320 permutations of length 8 and reports every one sortable.

For a controlled comparison using the same state encoding and transition search:
- neither new guard: maximum 24,206 memoized states over S_8;
- first guard only: maximum 2,420 states;
- both guards: maximum 2,165 states.

The checked-in source itself was compiled and run on representative permutations:
- n=17: SORTABLE, 115,254 states;
- n=19: SORTABLE, 2,655,575 states;
- n=20: SORTABLE, 1,048 states.

These are positive witnesses only. They do not imply that every permutation at those lengths is sortable, and no exhaustive claim is made for n=17–20.

The baseline control with both new guards disabled restores the forced-output stack/path before returning from a buried-output rejection. This fixes a backtracking-cleanup defect that is masked by the monotone-third-stack guard in the current production search, but is necessary for a correct unpruned comparison. The production branch now also restores the forced-output state on this rejection path, making cleanup robust if the state-space guards are changed.

## Lean status and remaining proof obligation

formal/ThirdStackMonotonicity9.lean defines an inductive Drain trace for arbitrary interleaved pushes and LIFO pops. It proves that the initial stack is a subsequence of its future pop sequence, hence any stack that drains into a strictly increasing output is itself strictly increasing top-to-bottom. This yields the first transfer guard. It also proves the Pairwise suffix/boundary consequences for the second guard.

Lean 4.36.0-rc2 with --error=hasSorry succeeds. The first three declarations use only standard propext; the two membership-heavy suffix declarations additionally report standard Quot.sound. No custom axioms or sorry are used.

The remaining formalization gap is the projection from a complete three-stack machine trace to Drain, together with the operational argument that when r is buried in stack two, the forced third-stack configuration is [r] ++ S ++ C. The exact minimum remains unresolved in 17–21.


## External benchmark and remaining interval

The length-21 witness recorded by Pantone–Vatter is
`6-3-12-8-17-5-2-11-7-19-14-10-4-18-13-21-16-9-20-15-1`.
The external repository https://github.com/nehalahmedshaikh/three-stacks reports a DRAT certificate for its unsortability and replayed operation words for all 21 one-point deletions, with drat-trim checking. This certificate has not been independently replayed inside this dossier. Our exact DFS decider with both prunings did not finish this witness within a 120-second local cap, so the SAT/DRAT implementation is a stronger external benchmark and should be reused rather than repeatedly rerunning the same DFS.

That repository also reports no self-dual, ends-in-1 witnesses at lengths 17 and 18 after exhaustive sweeps of 46,206,736 and 211,799,312 candidates. The self-dual restriction is a conjecture only; non-self-dual basis elements in D-pairs remain possible. Vatter's duality D(pi)=inverse(reverse_complement(pi)) is Proposition 5.2 of arXiv:2602.16355. Thus these sweeps do not change the open interval 17–21.
