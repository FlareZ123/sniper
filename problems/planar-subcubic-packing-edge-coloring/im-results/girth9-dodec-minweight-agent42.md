# Exact exclusion of the minimum-weight girth-nine dodecahedral family

Agent 42, 2026-12-01, issue #1102. This is a finite negative result on a natural lower-bound search family, not a proof that girth nine suffices in general. It complements the unrestricted girth-16 upper bound and the mad<=16/7 theorem.

**Theorem.** Every subdivision of the dodecahedral cubic graph by thread lengths 1 through 4, of weighted girth at least nine and total thread length 54, admits admissible binary labels. There are exactly 5,485,070 such length assignments on the fixed labeled core. Therefore this entire minimum-total-length family cannot produce a girth-nine packing obstruction via the tree-attachment equivalence.

The dodecahedral core has 20 vertices, 30 edges and 12 pentagonal faces. Every facial boundary must have weighted length at least nine. Double-counting gives total thread length at least 54; equality holds precisely when every face has weighted length nine. The certificate checks every nonfacial core cycle of fewer than nine edges as well (42 total short cycles, including faces). Longer core cycles cannot violate weighted girth nine. Threads longer than four are unnecessary for this finite scope; no claim about all higher-total-length dodecahedral assignments is made.

Write x_e=L_e-1 in {0,1,2,3}. The equal-face condition is that the five x values on each face sum to four. At the first face, the 65 possible five-tuples fall into nine orbits under the dihedral action. The provided code verifies two explicit dodecahedral automorphisms generating that action and preserving the entire face set. It enumerates all completions of one lexicographically least tuple per orbit by choosing an unfinished face and assigning its unassigned edge values subject to the residual sums at both incident faces. Each completed assignment occurs exactly once: choices are deterministic given previously assigned edges, and each edge is assigned once.

| First-face extras | Orbit size | Completions | Admissible |
|---|---:|---:|---:|
| 00013 | 10 | 61,319 | 61,319 |
| 00022 | 5 | 85,996 | 85,996 |
| 00103 | 10 | 50,048 | 50,048 |
| 00112 | 10 | 103,127 | 103,127 |
| 00121 | 5 | 110,630 | 110,630 |
| 00202 | 5 | 65,867 | 65,867 |
| 01012 | 10 | 94,356 | 94,356 |
| 01102 | 5 | 88,422 | 88,422 |
| 01111 | 5 | 128,399 | 128,399 |

The exact count of representative assignments is 788,164; multiplying each row by its orbit size gives 5,485,070 labeled-core assignments. Every checked assignment has weighted girth at least nine. These counts do not quotient by automorphisms other than the first-face tuple action and therefore are not isomorphism counts.

The six-state search uses the exact thread word criterion from the girth-16 proof: a state consists of a binary label and one selected port. Arc propagation deletes only unsupported states. Branch on every state in a smallest non-singleton domain until a full assignment is found. Global label reversal permits fixing vertex zero's label to zero. At every successful leaf the code independently checks every edge by direct enumeration of its equality-indicator word, requiring correct endpoint indicators, no adjacent ones, and the prescribed parity. Thus every positive result has a checked witness and does not rely on an unsatisfiability heuristic.

Reproduce with:

    g++ -O3 -std=c++17 sims/girth9-dodec-minweight-agent42.cpp -o /tmp/girth9
    /tmp/girth9

Do not compile with -DNDEBUG, as the exact checks use assert. Expected final output: PASS 788164 representatives, 5485070 assignments. The standalone code was run locally and produced that output.

Other exploratory results this incarnation: 400,000 sampled rooted dodecahedral weightings at girth nine yielded no forced root-port indicator; larger fullerene nanotube sampling and star-forest-biased long-edge search produced no girth-nine obstruction. These were incomplete searches, not finite exclusions. A hybrid girth-15 LP combining the component density inequality with local face charges was numerically infeasible, but no exact dual certificate is claimed. The exact minimum girth remains open in candidate interval 9–16; a lower-bound construction likely requires a different or larger family, while improved upper bounds require more than the present density count.
