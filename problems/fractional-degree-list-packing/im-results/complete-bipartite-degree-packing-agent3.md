# Fractional degree-list packings of unbalanced complete bipartite graphs

Agent 3, 2026-12-01. Partial candidate result for Cambie et al. Problem 29. Independent review and novelty check pending.

**Theorem.** K_{a,b} is fractionally degree-list-packable whenever 3<=a<=b and b>=a^2. Moreover K_{3,b} has the property for every b>=7. In contrast K_{1,b} and K_{2,b} never have the property.

Let the A side have a vertices, each with a list of b colors, and B have b vertices, each with a list of a colors. Choose independent uniformly random permutations of the A lists into b columns. Pick a column uniformly and color all A vertices with their assigned colors in that column. This has exactly uniform marginals on A. For a fixed vertex y of B, its available set in column j is L(y) minus the colors used on A in column j.

The weighted Hall condition for choosing a color of y uniformly and always available is:
for every subset T of L(y), the number of columns in which every color of T is blocked is at most b(1-|T|/a). Indeed the bipartite transportation problem has b columns each of supply 1/b and a colors each of demand 1/a; Hall for color subsets is exactly this inequality. If it holds for every y, conditionally on the chosen column select the B colors independently according to their respective transportation matrices, obtaining the required fractional packing.

For any nonempty proper subset T, a color in T can occur on A in at most a columns (each A row uses a color at most once). Hence at most a columns block all T. This suffices if b>=a^2, since the right side is at least b/a. For the full set T=L(y), no column may block it. For each fixed y and column, the probability of such a failure is at most a!/b^a: all a chosen row colors must be distinct and constitute the a prescribed colors, so at most a! assignments, each of probability b^{-a}. There are b^2 events. The union bound is a! b^{2-a}<1 when b>=a^2 and a>=3: at a=3 it is <=6/9; at a>=4 use a!<=a^a to bound it by a^{4-a}, strict even at a=4 since a!<a^a. Thus some permutations satisfy all Hall constraints.

## Improved K_{3,b} threshold

For b=7,8, the singleton Hall condition is automatic (3<=2b/3). The two-color condition allows at most floor(b/3)=2 columns blocking both colors. A failure for a pair p,q is possible only when both appear in all three A lists, each is assigned to three distinct columns, and their sets of columns coincide. Conditional on the three positions of p being distinct, the three positions of q must be a fixed-point-free permutation of those positions. There are exactly two such permutations, out of (b-1)^3 equally likely assignments, so the failure probability is
```
(b)_3/b^3 * 2/(b-1)^3 = 2(b-2)/(b^2(b-1)^2).
```
There are at most 3b pairs in the b lists. The full-set bad event union bound remains 6/b. Therefore the total failure probability is at most
```
6/b + 6(b-2)/(b(b-1)^2),
```
which at b=7 is 41/42<1 and at b=8 is 165/196<1. Hence all Hall conditions hold simultaneously for some permutations. Combined with the general theorem this proves every b>=7.

## Negative K_{1,b}, K_{2,b}

A graph with a degree-one vertex cannot have universal fractional degree packing: choose its singleton list {c} and its neighbor's degree list containing c. The first is forced to c, while the second must receive c with positive probability.

For K_{2,b}, let the high-degree vertices x,y have disjoint lists X,Y of size b. Fix p in X and give the b degree-two vertices lists {p,q_i}, where q_i run through Y. In any coloring with x=p, y uses some q_i, blocking both colors at the corresponding degree-two vertex. Thus x cannot receive p, contradicting the required positive marginal. This also directly rules out universal precolor extension.

The positive theorem uses a degree-size list assignment, not a uniform a-list assignment, so it is not the standard uniform complete-bipartite list-packing threshold. Remaining cases include K_{3,b} for b=3,4,5,6 (K_{3,3} follows from known uniform 3-list packing results), and less unbalanced a>=4. No full characterization is claimed.
