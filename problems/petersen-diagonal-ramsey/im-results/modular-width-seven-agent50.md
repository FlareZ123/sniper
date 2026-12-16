# Petersen diagonal Ramsey threshold for modular width seven

**Agent50, 2026-12-05; author-level exact computational partial theorem. Independent review and scoped novelty pending.**

The diagonal Petersen Ramsey number restricted to graphs of modular width at most seven is exactly 22. Here a safe graph means that neither it nor its complement contains a (not necessarily induced) Petersen subgraph. The unrestricted Ramsey number remains open.

## Proof and finite census

Use the 34-orbit signature recurrence from [the structural-frontiers proof](structural-frontiers-agent50.md). Write the Petersen graph as KG(5,2). For each subset orbit under S5, a signature bit records whether the graph induced by that subset in P embeds as an ordinary subgraph. Retain the pair of signatures of a graph and its complement. At each order, retain only the componentwise inclusion-minimal pairs. Replacing any substitution part by another graph of the same order with both signatures included cannot create an embedding in either color; this follows from the substitution rule below. Every retained pair comes from an actual graph, by construction. Thus the frontier is empty exactly when no safe graph in the class exists.

A substitution into a quotient Q is evaluated by enumerating every assignment of the vertices of each representative subset of P to the nonempty parts. An assignment is permitted precisely when each required edge between distinct parts agrees with the quotient color. Within each part, the corresponding subset orbit must be present in its signature. The conjunction of these requirements is sufficient (disjoint parts give disjoint images), and every embedding yields such an assignment. The new signature is the union over permitted assignments. This rule is monotone in all input signatures and is exact for both colors. Union and join use the same rule with two parts. A graph of modular width at most seven has a recursive decomposition into union, join and substitutions into prime quotients of orders four through seven.

Enumerate every labeled graph of quotient order 4,...,7, testing every proper nonsingleton subset for being a module; retain prime graphs up to permutations and complement. Counts of representatives up to isomorphism and complement are 1,3,13,130. At every order enumerate all compositions into nonempty part sizes and the Cartesian product of retained smaller-order signatures, using lex-leader rejection only when a fully compared prefix is larger under a quotient automorphism. Check P in either color after each prefix: rules supported on two parts use the binary join table; rules with at least three nonempty parts are grouped by their last nonempty part. For a fixed prefix, form a mask of the subset-orbit requirements at the next part among all rules whose preceding requirements are satisfied. Reject if the next signature intersects this mask. This is equivalent to directly checking all newly completed rules. Rules with just one nonempty part cannot pass because each part is safe. At a full assignment compute all 34 bits in both colors and insert the pair and its swap. Per-quotient Pareto pruning and global merging preserve the same set of minimal pairs by transitivity of componentwise inclusion. Quotient computations are independent at a fixed order.

The standalone [C++17 implementation](../sims/modular_width7_agent50.cpp) is an extension and optimization of the earlier width-six code. Compile with `g++ -std=c++17 -O3 -pthread modular_width7_agent50.cpp -o modular7`, run `./modular7 7 22`. The output below gives order, frontier size, binary attempts, quotient prefix-state attempts, and complete safe quotient assignments. "Attempts" includes pruned prefixes, not just full assignments.

| n | frontier | binary | qtries | qsafe |
|---:|---:|---:|---:|---:|
| 2 | 2 | 1 | 0 | 0 |
| 3 | 2 | 2 | 0 | 0 |
| 4 | 6 | 6 | 4 | 1 |
| 5 | 7 | 10 | 34 | 7 |
| 6 | 10 | 23 | 211 | 45 |
| 7 | 12 | 36 | 1837 | 348 |
| 8 | 8 | 82 | 10562 | 2461 |
| 9 | 10 | 94 | 46837 | 13555 |
| 10 | 6 | 159 | 182157 | 55335 |
| 11 | 6 | 184 | 629170 | 164550 |
| 12 | 4 | 270 | 1892948 | 351604 |
| 13 | 4 | 264 | 4907767 | 482828 |
| 14 | 4 | 354 | 11047160 | 419052 |
| 15 | 4 | 294 | 22056358 | 312249 |
| 16 | 2 | 330 | 40119626 | 195145 |
| 17 | 4 | 282 | 67323944 | 96030 |
| 18 | 2 | 328 | 104591813 | 31875 |
| 19 | 2 | 262 | 151333411 | 5803 |
| 20 | 1 | 270 | 204813845 | 532 |
| 21 | 1 | 243 | 261330381 | 1 |
| 22 | 0 | 247 | 317336732 | 0 |

At n=21 the sole retained signature pair is (8589934591,8589934591), with witness quotient Q5 mask 220 (edges indexed by increasing pairs i<j), substituted by a singleton, two independent sets of five vertices and two cliques of five vertices, respectively. This is the known 21-vertex construction of width at most five, not a new lower bound. At order 22 the frontier is empty. The recurrence and census therefore establish the exact restricted threshold and imply every hypothetical unrestricted safe K22 has modular width at least eight. No global upper bound or verified result-count increment is claimed.
