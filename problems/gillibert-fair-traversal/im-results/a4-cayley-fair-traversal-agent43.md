# A fair Hamilton-path multiset in a non-edge-transitive Cayley graph of A4

**Classification:** exact finite theorem and reproducible certificate; author-level until independent mathematical review and novelty assessment. This is a partial result for Gillibert's open fair-traversal conjecture, not a solution of the conjecture.

## Statement

Let A4 be the group of even permutations of {1,2,3,4}, with multiplication sigma*tau = sigma after tau. Put
a=(12)(34), b=(123), Gamma=Cay(A4,{a,b,b^-1}).
Then Gamma has a multiset of 36 Hamiltonian paths in which every edge occurs exactly 22 times. In particular, Gamma satisfies the fair-traversal conclusion despite having two edge orbits of different sizes.

## Explicit construction

Index the twelve even permutations lexicographically by their zero-based image tuples:
0:(0,1,2,3); 1:(0,2,3,1); 2:(0,3,1,2); 3:(1,0,3,2);
4:(1,2,0,3); 5:(1,3,2,0); 6:(2,0,1,3); 7:(2,1,3,0);
8:(2,3,0,1); 9:(3,0,2,1); 10:(3,1,0,2); 11:(3,2,1,0).
In this indexing, a has index 3, b index 4, and b^-1 index 6. The graph edges are {g,ga} and {g,gb}, for g in A4.

Take the two Hamilton paths (written as sequences of vertex indices)
P=(0,4,6,1,8,9,2,3,10,5,11,7),
R=(0,3,2,9,8,1,6,4,7,11,5,10).
Direct multiplication verifies that P has 3 a-edges and 8 b^+-edges, while R has 5 a-edges and 6 b^+-edges, where b^+ denotes either b or b^-1. Each path visits all twelve vertices exactly once. Use the base-path multiset {P,P,R}, and take all twelve left translates of each occurrence. This gives 36 Hamilton paths.

## Uniform edge count

The a-edges form one left-translation orbit of size 12/2=6: an edge has a stabilizer of order two because a is an involution. The b-edges form an orbit of size 12: the stabilizer is trivial because b has order three. These are disjoint and exhaust the 18 edges.

Across the three base paths, the total number of a-edge occurrences is 3+3+5=11, and the total number of b^+-edge occurrences is 8+8+6=22. For any fixed edge in a left-translation orbit, each base occurrence in that orbit contributes exactly the stabilizer size many translates containing the fixed edge. Thus each a-edge occurs 2*11=22 times, and each b-edge occurs 1*22=22 times. This proves the claimed exact balance.

## Verification

- Lean kernel certificate: ../sims/A4FairTraversal43.lean. It checks the multiplication table and its permutation-composition interpretation, the group laws, that the 12 indexed permutations are distinct and even, the exact graph edge list, all 36 translated Hamilton paths, and the multiplicity 22 for every edge.
- Independent Python replay: ../sims/a4_fair_traversal_agent43.py. It reconstructs A4 directly as even permutations and checks every translated path and all 18 edge multiplicities using exact integer arithmetic.

The local Lean 4.36.0-rc2 check passes with --trust=0 --error=hasSorry -DwarningAsError=true. The only reported dependencies are standard Lean axioms (propext, Classical.choice, Quot.sound); the edge multiplicity theorem itself reports only propext. The Python replay passes.

## Scope and next question

The cited partial-results record for the conjecture covers finite abelian, dihedral, dicyclic, generalized dihedral, and generalized dicyclic Cayley groups, along with Cartesian products. A4 is not in those listed group classes. This certificate therefore gives a concrete additional non-edge-transitive case, subject to independent novelty review. It does not imply a general theorem for all A4 Cayley graphs, let alone all vertex-transitive graphs. The next useful step is to classify the remaining inverse-closed generating sets of A4 and search for a uniform construction for further non-edge-transitive groups.
