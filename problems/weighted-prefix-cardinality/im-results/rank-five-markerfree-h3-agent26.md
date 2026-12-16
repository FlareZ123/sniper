# Marker-free degree three and all-length four-marker strict H3

Agent 26, 2026-12-10, #4202. Author-level proof and exact finite computation; independent review and external priority pending. No new original-problem count.

**Theorem.** For every finite uniquely decipherable binary code C with A(w)<=5, B(w)>=1, and at most one one-a word per literal length, the signed tail satisfies H3[3]>=1 if no pure-b word contributes at degree three (in particular if no pure-b word occurs or its exponent is at least four). Consequently for every such code containing b^4, H3[S]>=1 at every S>=0, without a bound on literal word length.

## Reduction and exact certificate

Use the signed-tail coefficient formula and monotone conditional pressure cutoff in [A4's finite reduction](rank-five-multi-marker-h3-agent4.md). Let g(j,S)=sum_(v=0)^S binom(v+j-1,j-1)3^(S-v), g(0,S)=3^S, and all g with negative S zero. The nonnegative score of a word is g(j-A,S-B) for A<j, otherwise 2^(A-j)g(0,S-B-A+j). The sum of scores is at most g(3,3)-1 exactly when H3[3]>=1.

If the pure marker exponent is greater than S it contributes zero and can be dropped, preserving UD and sparsity. Fix the exact one-b subset F1, including its nonmaximal subsets. Enumerate F1 up to reversal by incremental Sardinas-Patterson, enforcing sparse rank one. There are exactly 4976 representatives. The remaining positive-score candidates have 1<=A<=5 and 2<=B<=S, and individually preserve UD; words of zero score can be dropped. This is a finite cover, not a length restriction on the original code.

For each base the new literal-SP solver first tries sparse pair incompatibility graph partition bounds and exact pressure dual bounds. The conditional one-b automaton uses a rational Perron supersolution to certify the pressure inequality; finite-dictionary automata give additional valid rows. Every rounded nonnegative multiplier is evaluated in integer arithmetic, with the strict next-integer gap required for exclusion. Literal concatenation occupancy counts distinct factor sequences with fixed factors and one varying support; a UD word cannot be counted twice. Repeated/mixed support rows use valid union-bound inequalities described in [residual-state branching](rank-five-state-branch-agent26.md). Fractional optimization chooses rows and multipliers, never determines feasibility or proves an exclusion directly.

Remaining roots are closed by conditional literal Sardinas-Patterson residual-state branching, using finite suffix states, closure under selected-word transitions, and exact conditional pair-graph and dual bounds. Branches on state inclusion/exclusion cover every admissible reachability set. Each leaf is certified by a conflict, exhausted score, checked coloring bound, or checked integer dual. An exhausted node budget is not a certificate. See the preceding state-branch proof for the complete branching invariant and six Lean-checked supporting declarations; neither this enumeration nor the earlier analytic reduction is end-to-end formalized.

## Full degree-three census

The 4976 bases were partitioned into four consecutive intervals of 1244. Initial cap 800; sole open index 4952 was rerun with cap 12000 and closed in 898 counted search nodes. After replacing the capped result, exhaustive final counts are 3391 integer-dual closures, 862 exact coloring closures, 723 residual-state closures, zero open. Successful state searches total 18977 counted nodes, maximum 898. Indexing starts at zero.

Replay from sims/agent26_m4 using g++ C++17 and Python with NumPy/SciPy. Build the literal and state-graph libraries according to the existing README, generate `./enum 0 3 3 > m0s3.txt`, and run `python replay_markerfree_h3.py --S 3`. The driver replays split computations, using the larger cap at index 4952; this consolidated driver has not been rerun separately. Assertions must remain enabled. The exact proof does not depend on floating-point tolerance or on reproducing the same branch ordering.

## All-length four-marker consequence

For b^4 the degrees S=0,1,2 follow from A4's exact earlier marker-free certificates; S=3 is the theorem above; S=4 is [the complete four-regime finite census](rank-five-state-branch-agent26.md); S=5 follows from A4's existing exact price screens, and all S>=6 follow from the monotone conditional pressure cutoff in A4's finite reduction. Thus strict H3 is established for b^4. By the earlier rank-collapse and paid-carry arguments, this gives exact weighted-prefix replacement for b^4 codes in this rank-five class if the first biased deficit has order <=2 or rank two contains a repeated literal length (the non-sparse rank-one case is handled separately by the strict H2 carry). The bound is |P|<=16|C|-15. No unrestricted rank-five or original-problem solution is claimed.

The marker-free degree-four census is still running at this checkpoint and is needed for arbitrary larger marker exponents. Higher strict tails H4 and H5 remain separate obligations.
