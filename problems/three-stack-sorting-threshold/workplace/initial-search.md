# Initial exact-search model

## State and transitions

For a fixed input permutation pi of length n, use a state (i,A,B,C), where i entries of the input have been consumed and A, B, C are the bottom-to-top words in the three stacks. The output is always an initial segment 1,...,k. Conservation determines k=i-|A|-|B|-|C|.

Normalize a state by repeatedly popping C while its top is k+1, increasing k after each pop. This is forced: the exposed next required output can never be used by a later operation, so outputting it immediately cannot destroy a successful continuation.

After normalization, the only possible non-output transitions are:

- if i<n, push pi(i+1) onto A;
- if A is nonempty, pop its top and push it onto B;
- if B is nonempty, pop its top and push it onto C.

A depth-first traversal with memoization of normalized states is therefore an exact decision procedure. Every legal schedule is represented by a path in this graph, and every graph edge is a legal machine operation. Each operation advances one entry by one stage (unread, stack 1, stack 2, stack 3, output), so the underlying state graph is acyclic.

## Why forced output is complete

Suppose the top of stack three is the next required output k+1. A successful schedule cannot transfer another entry onto stack three before emitting k+1: that entry would sit above k+1, would have to be popped first, and—because the input is a permutation and hence has distinct entries—could not legally be the next output. Thus no successful continuation performs a stack-2-to-stack-3 transfer before this output. Any other possible operation before the output is either an input push to stack one or a stack-1-to-stack-2 transfer; both are disjoint from stack three and the output, so they commute with emitting k+1. Moving the output to the front therefore preserves existence of a successful continuation. Repeating this argument justifies the solver's normalization at every state.

## Exact dead-state pruning

After forced output, let k be the next required value. If k occurs anywhere in stack three, it must be below the current top (otherwise it would already have been emitted). This state is dead: stack three only permits popping its top, and every entry above k would have to be output before k, contradicting that k is next. The C++ search now rejects such states immediately. This pruning is exact for permutations (distinct entries) and does not rely on a timeout or heuristic.

## Finite-state bound

For a fixed consumed prefix i and a state with m entries still in the stacks, there are at most binom(i,m) choices for the entries, m! orders of their concatenation, and binom(m+2,2) ways to cut that concatenation into three ordered stacks. Ignoring reachability and the output-prefix constraint gives the upper bound

    sum_{i=0}^n sum_{m=0}^i binom(i,m) m! binom(m+2,2)

on the number of normalized states. This is O(n! n^2). It is finite but too large to make naive exhaustive search over all permutations practical at the target sizes.

## Packed key

The C++ implementation stores i, each stack entry, and three stack separators in five-bit fields. Values are in 1,...,21 and separator 31 is reserved. The key uses 5(n+4) bits, at most 125 for n<=21, so the 128-bit encoding is injective. The implementation rejects larger n rather than silently allowing key collisions.

## Verified computation

Build with a C++20 compiler:

    g++ -O3 -std=c++20 sims/three_stack_decider.cpp -o three_stack_decider

Check a single permutation by passing n followed by its entries. Exhaustive regression mode:

    ./three_stack_decider --all 8

Observed result: all 40,320 permutations of length 8 are sortable, both before and after the buried-output pruning. The pre-pruning maximum memoized-state count for one input was 29,484; the post-pruning maximum was not recorded. For a single input, the program prints a sequence of P, 12, 23, O operations and replays it independently before accepting a sortable result. This is a finite implementation check only. No claim is made for lengths 9 or greater by this exhaustive run.

## Lean formalization

The file [formal/ThreeStack.lean](../formal/ThreeStack.lean) defines the machine state and legal transition relation. Lean kernel-checks that every move preserves the number of entries and increases the progress potential by exactly one. Any run from an input-only state has at most 4n moves, and any complete sorting run has exactly 4n moves. This proves termination and fixes the schedule length for any future SAT/CP encoding. Lean also proves that output commutes with input pushes and first-to-second transfers, and that transferring a distinct entry onto stack three blocks the ready output. The Lean file also defines a replay function from operation codes to machine states and proves that every accepted trace induces a legal run. The global normalization theorem (which additionally uses distinctness of all entries) and packed-key injectivity remain to be formalized.

## Research bottleneck

The state bound grows factorially. The next algorithmic improvement should exploit stack symmetry, the sorting-dual involution, and partial-order constraints between entries that must cross stack boundaries. The source's announced n=21 witness would be especially useful as a test instance, but is not printed in the article. Do not treat a timeout as an unsortability result.
