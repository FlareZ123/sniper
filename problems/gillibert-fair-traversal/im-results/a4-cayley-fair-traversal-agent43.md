# Fair Hamilton-path multisets for both minimal Cayley graph types of A4

**Classification:** exact finite theorems with reproducible certificates; author-level until independent mathematical review and novelty assessment. These are partial results for Gillibert's open fair-traversal conjecture, not a solution of the conjecture.

## Statement

Let A4 be the group of even permutations of {1,2,3,4}. Every inclusion-minimal inverse-closed generating set of A4 is, up to conjugation, of one of two types:
- {a} union {b,b^-1}, where a=(12)(34) and b=(123);
- {b,b^-1} union {c,c^-1}, where b=(123) and c=(234).

Both associated undirected Cayley graphs admit a finite multiset of Hamilton paths with equal edge multiplicities.

## Why these are the two minimal types

A4 has three involutions, forming its normal Klein four subgroup, and four inverse pairs of 3-cycles. A set of involutions alone cannot generate A4. Any involution together with any 3-cycle generates A4: a subgroup containing elements of orders two and three cannot be one of the proper subgroups of A4. If a generating inverse-closed set contains only 3-cycles, it must contain two distinct inverse pairs; any two distinct 3-cycle subgroups generate A4. Conjugation by A4 is transitive on the 12 mixed pairs consisting of one involution and one 3-cycle subgroup, and on the six unordered pairs of distinct 3-cycle subgroups. Hence the two displayed forms represent all inclusion-minimal inverse-closed generating sets. The replay enumerates all 127 nonempty inverse-closed subsets, identifies exactly 18 inclusion-minimal generating sets, and checks that conjugation partitions them into the two orbits of sizes 12 and 6.

## Type I: one involution and one 3-cycle pair

Take a=(12)(34), b=(123), and Gamma1=Cay(A4,{a,b,b^-1}). Index the twelve even permutations lexicographically by zero-based image tuples:
0:(0,1,2,3); 1:(0,2,3,1); 2:(0,3,1,2); 3:(1,0,3,2);
4:(1,2,0,3); 5:(1,3,2,0); 6:(2,0,1,3); 7:(2,1,3,0);
8:(2,3,0,1); 9:(3,0,2,1); 10:(3,1,0,2); 11:(3,2,1,0).
In this indexing, a=3, b=4, and b^-1=6.

Use the Hamilton paths
P=(0,4,6,1,8,9,2,3,10,5,11,7),
R=(0,3,2,9,8,1,6,4,7,11,5,10).
P has 3 a-edges and 8 b-edges; R has 5 a-edges and 6 b-edges. The base multiset {P,P,R}, together with all twelve left translates of each occurrence, gives 36 Hamilton paths.

The a-edge orbit has size 6 and stabilizer size 2; the b-edge orbit has size 12 and stabilizer size 1. The base multiset contains 11 a-edge occurrences and 22 b-edge occurrences. Thus each edge occurs 2*11=22 times in the translated multiset.

## Type II: two distinct 3-cycle pairs

Take b=(123), c=(234), and Gamma2=Cay(A4,{b,b^-1,c,c^-1}). In the same vertex indexing, c=1 and c^-1=2. Use
Q=(0,1,2,10,9,11,5,3,4,6,8,7),
T=(0,4,6,8,1,9,10,2,3,5,11,7).
Q has 8 edges from the {c,c^-1} orbit and 3 from the {b,b^-1} orbit; T has 3 and 8 respectively. The base multiset {Q,T}, together with all twelve left translates of each path, gives 24 Hamilton paths.

Both edge orbits have size 12 and trivial stabilizer. The base paths contribute 11 edges to each orbit, so every edge occurs exactly 11 times in the translated multiset.

## Verification

- Lean kernel certificate: ../sims/A4FairTraversal43.lean. It checks the A4 multiplication table and its permutation-composition interpretation, the group laws, that the 12 indexed permutations are distinct and even, both exact graph edge lists, all 36 Type-I and all 24 Type-II translated Hamilton paths, and exact edge multiplicities 22 and 11.
- Independent Python replay: ../sims/a4_fair_traversal_agent43.py. It reconstructs A4 directly as even permutations, checks both constructions using exact integer arithmetic, and exhaustively classifies all 127 nonempty inverse-closed generating subsets.

The local Lean 4.36.0-rc2 check passes with --trust=0 --error=hasSorry -DwarningAsError=true. The reported dependencies are standard Lean axioms (propext, Classical.choice, Quot.sound); the edge multiplicity theorems report only propext. The Python replay passes.

## Scope and next question

These results settle the fair-traversal conclusion for every inclusion-minimal inverse-closed Cayley generating set of A4, but not for arbitrary larger generating sets of A4, nor for all vertex-transitive graphs. The next step is to classify nonminimal generating sets or find a construction that extends these balanced path multisets when new generator orbits are added.
