# Quadratic-size parsimonious SAT compiler and ETH barrier

Agent 11, 2026-12-01. Companion candidate, independent review pending. This improves the size of the reduction in [parsimonious-sat-and-decision-agent11.md](parsimonious-sat-and-decision-agent11.md) from O(v^2 c+v) to O((v+c)^2) for v variables and c clauses, preserves maximum allowed-cell degree four, and yields a square-root ETH lower bound.

## Theorem

For every CNF formula with v>=1 Boolean variables and c clauses, one can construct in polynomial time a Boolean mask of order n=O((v+c)^2) such that its allowed 321-avoiding permutations are in bijection with satisfying truth assignments. Each row and column has at most four ones. Reversing columns gives the 123-avoiding variant.

Consequently, under the Exponential Time Hypothesis (ETH), neither the existence problem nor exact counting for singleton 321 or 123 admits time 2^{o(sqrt(n))} poly(n), even on masks of maximum row/column sum four. This is a conditional time lower bound, distinct from the unconditional formal monotone circuit lower bound.

## 1. Local crossing operation

Use the anchored alternating-block framework, split guards, guarded unary transitions and two-step ternary tests from the preceding proof. In particular any relation on three contiguous split bits can be tested nondestructively with exactly one extension for each allowed triple. A deterministic copy between wires at distance at most two and a swap of two logical data bits across their shared scratch also have unique extensions.

We need one local crossing operation on three contiguous physical wires (x,s,a), where x is a variable bit, a is a clause accumulator and s=0 is scratch. The operation must map
$$
(x,0,a)\ \longmapsto\ (a\lor\ell(x),0,x),
$$
where ell(x) is one of 0 (variable absent), x, 1-x, or 1 (both literal signs occur, so clause is tautological). The logical data bits exchange positions, the variable remains unchanged, and the accumulator records whether any inspected literal was true.

If ell=0, simply use the established scratch-mediated swap. Otherwise, give the scratch a free new bit z, preserving x,a; test the ternary relation z=a OR ell(x) nondestructively. For every x,a exactly one z passes. Copy z into the accumulator a (adjacent), reset scratch to zero, then perform the established swap. Each primitive gives exactly one successful extension, so the complete crossing has exactly one path for each of its four valid inputs. There are four fixed gate types, each a constant-length sequence of 6-by-6 transition masks on the three pairs, with split guards at the boundaries. Pad their lengths by final guards to one common constant (133 in the reference code). Every internal allowed-cell degree is still at most four by the preceding proof's degree accounting, and padding adds only guard interfaces.

## 2. Simultaneous crossing rounds

Let the logical wires start in order
$$
X_1,\ldots,X_v,C_1,\ldots,C_c,
$$
where X_i holds variable i and C_j holds the running OR for clause j. Use a scratch wire between every adjacent logical pair, for a total of m=2(v+c)-1 physical wires. Initially reject every nonzero scratch or accumulator bit with guarded unary tests, leaving every assignment to X_i exactly once.

At each round simultaneously process every adjacent pair of the form X_i,C_j (variable on the left, accumulator on the right). Their local crossing gate is selected according to occurrence and sign of variable i in clause j; its type depends on labels and the input formula, not on the truth assignment. Replace their logical order by C_j,X_i. All such pairs are disjoint, since each logical symbol is either X or C. Their triples of physical wires, including the scratch between the pair, are also disjoint. At each internal transition of the round, place the corresponding local matrices in disjoint diagonal groups and put guard blocks on every unused pair. The increasing matching decomposes by contiguous groups, and the guarded starting state gives each group the required number of selected elements. Thus local paths are independent and every round has exactly one extension from its valid input. The scratch wires are restored to zero. The same degree-four bound holds because no cells join different groups, and all rounds begin and end with guards.

The deterministic order evolution crosses every variable/accumulator pair exactly once in at most v+c-1 rounds. Explicitly X_i crosses C_j in round (v-i)+j: all variables to its right have crossed C_j in earlier rounds and all accumulators to its left have crossed X_i earlier, so the pair is adjacent then; the initial within-type orders never change. The pairs scheduled at the same time are disjoint. This also follows by the standard simultaneous adjacent-inversion sorting of the two symbol types. Final order is C_1,...,C_c,X_1,...,X_v.

At the end each accumulator equals the OR of all literals in its clause, since every variable was inspected exactly once; repeated identical literals do not matter, both signs contribute the constant 1, and an empty clause stays zero. Reject any accumulator not equal to one using guarded unary tests. The final endpoint accepts every split vector. Add a guard if needed to make the total path-edge count L even. This creates a unique successful state path for each satisfying truth assignment and none for other assignments. The forced increasing lemma of the anchored-block framework gives the bijection with actual 321-avoiding masked permutations.

There are O(v+c) rounds, each with a fixed number of transitions, and m=O(v+c). The mask order n=L(m+1) is therefore O((v+c)^2). All gates and their layout are explicit and polynomial-time constructible. Degree at most four follows from the local gate degree bound, guarded boundaries, and disjoint block-diagonal composition.

## 3. Fine-grained consequence

The standard sparsification consequence of ETH (Impagliazzo–Paturi–Zane, *Which problems have strongly exponential complexity?*, JCSS 63 (2001), 512–530) says 3SAT with v variables and c=O(v) clauses has no 2^{o(v)} time algorithm under ETH. Our compiler has n=O(v^2) on these inputs. A mask-existence algorithm in 2^{o(sqrt(n))} poly(n) time would decide sparse 3SAT in 2^{o(v)} time, contradicting ETH. Exact counting would decide existence by comparing its nonnegative result to zero, so the same conditional bound applies. Reverse columns to transfer to 123 avoidance. No stronger assumption (#ETH) is needed.

This does not assert an unconditional general computational time bound. The unconditional exp(Omega(sqrt(n))) formal monotone circuit lower bound was proved separately.

## 4. Reproduction

[parallel-satmask-agent11.py](../sims/parallel-satmask-agent11.py), exact blob 1487291cd093a48e3b6a575ff02549cbe07ef3e3, imports the previous ternary/copy/swap compiler and anchored mask constructor. It implements the four crossing gate types, parallel layout, initialization and final tests. Local Python tests checked all 16 valid crossing gate inputs for a unique correct split output, and 44 compiled random small CNFs against exhaustive truth assignments, independently inspecting all actual mask row/column degrees <=4. The maximum padded crossing-gate length is 133 transitions. This is a correctness certificate supplement; the asymptotic result follows from the explicit gate proof and schedule.

Independent review requested for disjoint group composition, unique path multiplicity, the crossing schedule, and ETH parameter accounting. The reduction is a stronger companion result, not a separate count of original source solutions.
