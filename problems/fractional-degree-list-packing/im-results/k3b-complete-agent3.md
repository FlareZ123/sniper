# Complete bipartite graphs with smaller side at most three

**Candidate theorem.** For positive integers a<=b with a<=3, K_{a,b} is fractionally degree-list-packable exactly when a=3.

The exclusions a=1,2 and the proof for a=3,b>=7 are in complete-bipartite-degree-packing-agent3.md. The finite b=3,4,5,6 cases are established by the following integer certificate; b=3 was already known for uniform lists.

Fix the three lists on the degree-b side. Up to renaming colors and permuting the three vertices, the only invariant is the seven Venn-region cardinalities. Write t for the triple intersection, x<=y<=z for the three exact pair intersections (each permutation of the pair labels is induced by a vertex permutation). These are nonnegative integers satisfying y+z+t<=b. The three singleton-region counts are b-t-x-y, b-t-x-z, b-t-y-z. This gives respectively 16,30,50,80 profiles at b=3,4,5,6.

A three-row arrangement is a permutation of each list into b columns. A uniformly sampled column gives every high-side color marginal 1/b. For a low-side list T of size 3, conditional extension with each color marginal 1/3 is equivalent by capacitated bipartite Hall to
  # columns blocking every color of S <= floor(b(3-|S|)/3)
for every nonempty S subset T. Thus T is bad for an arrangement iff a color in T is blocked in >floor(2b/3) columns, a pair is jointly blocked in >floor(b/3) columns, or all three are blocked together in any column.

External colors can be eliminated from the test: replace any colors of T not appearing in the three high-side lists by unused colors from their union, which has size at least 3. If the enlarged in-union triple passes Hall then the original list passes, because every subset containing an external color is never jointly blocked, and every remaining subset is also a subset of the enlarged triple.

For each profile the accompanying program generates 1000 row arrangements with a fixed seed, first row fixed without loss of generality. For each arrangement it computes the complete set of bad in-union triples by bit masks. A collection of at most b low-side lists could fail every sampled arrangement only if their triples form a hitting set of size at most b of these bad sets. The program rules this out exhaustively with an integer recursion. If some bad set is empty the result is immediate. Otherwise select any uncovered arrangement, branch on every bad triple for it, and delete every arrangement hit by that triple. At depth b, remaining uncovered arrangements are failure. The optional prune is the necessary union bound: k times the maximum number of uncovered arrangements hit by one triple must be at least the number of uncovered arrangements. Memoization changes no logic. Consequently no hitting set means at least one sampled arrangement works for every possible assignment of the b lists. Repetition of a low-side triple does not change this argument.

Run `python k3b-certificate-agent3.py` (Python 3.10+ standard library). All 176 profiles pass. The use of a fixed pseudo-random seed chooses a finite certificate; the proof itself is exhaustive and exact, not a random test of list assignments. Conditional independent choices at the b low-side vertices yield a fractional packing by the Hall transportation solutions. Rational flows suffice, so the resulting distribution is a finite rational convex combination.

The theorem settles this infinite subfamily, not the general Problem 29 characterization. No independent review or novelty certification yet.