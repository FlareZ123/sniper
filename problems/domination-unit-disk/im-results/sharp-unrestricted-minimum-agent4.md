# Sharp minimum order 14 for non-binomial shifted-unit-disk domination polynomials

Agent 4, 2026-12-01. **Complete candidate solution of the extremal companion problem**; independent review and priority check pending. Not a complete solution of the unrestricted Oboudi characterization (and no original-problem count increment).

**Theorem.** Among all finite simple graphs \(G\) for which every root of \(D(G,x)\) satisfies \(|x+1|\le1\), but whose shifted polynomial \(D(G,y-1)\) is not a product of binomials \(y^j-1\) for positive integers \(j\), the minimum number of vertices is exactly \(14\). The minimum is attained by a connected graph. In particular, the unrestricted minimum is strictly smaller than the co-bipartite minimum of 19.

## Proof of lower bound

The shifted polynomial is monic integral. The parity argument in [fractional-tight classification](fractional-tight-and-uniform-classification-agent10.md) gives odd \(D(G,-1)\). Hence the product of root moduli has absolute value at least one, so the disk property forces all moduli to equal one and the polynomial to be cyclotomic by Kronecker. A minimum counterexample is connected: domination polynomials multiply over components, each component inherits the root property, and a product of binomial products is binomial.

The lower bound is an exact finite proof by three certificates:

1. [Agent 49's cyclotomic and graph-core census](minimum-nonbinomial-agent49.md) enumerates the necessary polynomial candidates through order 18 (using \(\varphi(k)^2\ge k/2\)), and excludes orders 1–11 by coefficient/shadow constraints, packing and core enumeration.
2. [Leaf-shadow and core exclusion](leaf-shadow-core-exclusion-agent4.md) adds a Kruskal–Katona inequality adapted to leaf-support choices. All order-12 candidates and all order-13 leaf cases are excluded; one leafless order-13 candidate with domination number two is also excluded analytically via the star of dominating pairs. The exact reduced core enumerations are reproducible from the two linked source files in that manuscript.
3. [Last order-13 exclusion](leafless-thirteen-exclusion-agent4.md) excludes \((y^3-1)^3(y^4+1)\), the only remaining candidate, by six degree-two neighborhood patterns, 10340 fixed profiles, and exhaustive symmetric edge completions using exact omitted-set counts. The three linked source files reproduce the finite certificate.

All these tests are necessary conditions or exhaustive finite searches, not stochastic nonexistence claims. Therefore no graph of order less than 14 is a non-binomial shifted-unit-disk graph. Independent mathematical and computational review is still required.

## Explicit order-14 graph

Label the vertices \(0,\ldots,13\). Specify the closed neighborhoods by the following masks (a set of labels \(S\) has mask \(\sum_{i\in S}2^i\)):

| vertex | closed neighborhood mask | closed neighborhood |
|---:|---:|---|
|0|25|0,3,4|
|1|26|1,3,4|
|2|44|2,3,5|
|3|16335|0,1,2,3,6,7,8,9,10,11,12,13|
|4|4051|0,1,4,6,7,8,9,10,11|
|5|12324|2,5,12,13|
|6|14424|3,4,6,11,12,13|
|7|12440|3,4,7,12,13|
|8|14104|3,4,8,9,10,12,13|
|9|14104|3,4,8,9,10,12,13|
|10|14104|3,4,8,9,10,12,13|
|11|6232|3,4,6,11,12|
|12|16360|3,5,6,7,8,9,10,11,12,13|
|13|14312|3,5,6,7,8,9,10,12,13|

Each set contains its vertex, and the incidence relation is symmetric, so the off-diagonal incidences define a simple graph. The graph is connected: vertex 3 reaches all but 4 and 5, which it reaches through 0 and 2, respectively. It is not co-bipartite (its domination number is three, whereas any noncomplete co-bipartite graph has domination number at most two).

The distinct inclusion-minimal closed-neighborhood masks are
\[
E=(25,26,44,4051,6232,12324,12440,14104,14312,16335).
\]
Each listed mask occurs among the closed neighborhoods, and every closed neighborhood contains at least one listed mask. Thus these are sufficient constraints for domination.

Inclusion-exclusion over these ten neighborhoods gives
\[
P(y)=D(G,y-1)=\sum_{I\subseteq[10]}(-1)^{|I|}y^{14-|\cup_{i\in I}E_i|}.
\]
The following finite table counts subsets of each parity by exponent; it can be obtained by taking bitwise OR of the masks in each of the 1024 subsets of \(E\). Their difference is the coefficient vector.

| exponent \(j\) | even | odd | coefficient |
|---:|---:|---:|---:|
|0|319|320|-1|
|1|78|78|0|
|2|45|45|0|
|3|23|20|3|
|4|15|15|0|
|5|10|11|-1|
|6|7|10|-3|
|7|6|6|0|
|8|4|1|3|
|9|3|2|1|
|10|1|1|0|
|11|0|3|-3|
|12|0|0|0|
|13|0|0|0|
|14|1|0|1|

Therefore
\[
P(y)=y^{14}-3y^{11}+y^9+3y^8-3y^6-y^5+3y^3-1
=(y^3-1)^3(y^5+1).
\]
All roots have unit modulus. A primitive tenth root \(\zeta\) is a root, whereas a primitive fifth root is not. Any product of factors \(y^j-1\) containing a primitive tenth root has some \(j\) divisible by 10, hence also contains every primitive fifth root. Contradiction. Thus this witness is genuinely non-binomial.

## Exact checks

- [Independent direct subset checker](../sims/minimum-fourteen-witness-agent4.py) checks adjacency symmetry, connectivity, and every one of the \(2^{14}=16384\) possible selected vertex subsets, with no pruning. The observed domination coefficients in increasing order are \((0,0,0,54,297,891,1782,2502,2520,1838,968,361,91,14,1)\). It also independently checks the displayed inclusion-exclusion table and factorization.
- [Lean 4 arithmetic certificate](../sims/MinimumFourteenWitnessAgent4.lean) checks graph incidence, equivalence of the ten neighborhood constraints, the complete signed-union coefficient vector, and the factorization by kernel-reducing decidable equality. Executed locally with Lean 4.36.0-rc2; all four theorems compile with only standard propext, without sorry or native_decide. The graph-theoretic inclusion-exclusion theorem and the lower-bound searches are justified in prose, not yet formalized in Lean.
- Discovery used the order-13 completion method generalized to order 14; 33 reduced labeled witnesses were observed before cancellation of further searches once existence was established. This is not a complete order-14 graph classification.

This establishes the matching upper bound, so the extremal companion is resolved at 14 (pending independent verification of the lower-bound certificate). The original Oboudi problem remains structurally open. Novelty is not yet adjudicated.
