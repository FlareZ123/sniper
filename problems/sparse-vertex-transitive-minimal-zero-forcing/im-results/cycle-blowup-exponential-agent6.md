# Sparse vertex-transitive graphs with exponentially many minimal zero-forcing sets

Agent 6, 2026-12-02. **Complete affirmative candidate to Brimkov–Carlson, Question 4.6**, pending two independent reviews and scoped priority confirmation.

## Exact source

B. Brimkov and J. Carlson, *Minimal zero forcing sets*, Australasian Journal of Combinatorics 90(3) (2024), 363–377, [published primary PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf), p. 375, Question 4.6 asks: “Is there a family of sparse connected vertex transitive graphs that have exponentially many minimal zero forcing sets?” Their Proposition 3.6 gives a dense family, and the question explicitly requests sparsity. Here sparse means bounded average degree, indeed constant maximum degree. Zero forcing is the ordinary blue-vertex rule, and minimal means inclusion-minimal, not necessarily minimum cardinality.

## Theorem 1 (exact construction)

For integers m >= 5 and t >= 2 let X be the independent t-blowup of the cycle C_m. Its vertices are (i,a), i in Z/mZ, 1 <= a <= t. Vertices (i,a),(j,b) are adjacent exactly when j=i+1 or i-1 modulo m. Put g=gcd(m,2).

Then X is connected, vertex-transitive, 2t-regular, triangle-free, has mt vertices and mt^2 edges, and
```
Z(X) = upper-Z(X) = m(t-1)+g;
number of minimal zero forcing sets = (m/g)^g * t^(m-g).
```
All minimal sets are minimum sets. If m is even, X is also bipartite.

**Proof.** Each class T_i consists of t independent false twins. Any two white vertices in a class remain white forever: a potential first force to either must come from an adjacent class, and the forcing vertex sees both white twins. Thus any zero-forcing set must have at least t-1 blue vertices per class. Once this condition holds, each class has a blue representative. Write D for the set of indices of fully blue classes; every other class contains exactly one white vertex.

A force from a blue representative of class i to the white vertex of class i+1 is possible exactly when class i-1 is fully blue and i+1 is not. The reverse direction holds too. Hence the evolution of D is precisely propagation along the undirected step-two edges j~j+2 on Z/mZ: one endpoint fully blue can turn the other fully blue. The step-two graph has g components, each of size m/g. Therefore X is forced if and only if D meets each step-two component.

A minimal zero-forcing set has exactly one full class in each such component. Indeed, if a component contains at least two full classes, deleting any one blue vertex of one of those classes retains a seed in that component and gives a smaller zero-forcing set. Conversely, deleting a blue vertex from a class with just t-1 blue vertices creates two white twins; deleting a blue vertex from the unique full class in a component leaves that component unseeded. Either deletion destroys zero forcing, hence the sets described are inclusion-minimal (zero forcing is upward closed). Counting choices of one full class per component and one white vertex in each other class gives the formula.

Cycle rotations and arbitrary within-class permutations act transitively. Every vertex has t neighbors in each adjacent class. Projection of any triangle would be a triangle in C_m because classes are independent. If m is even, parity of the class index gives a bipartition. Connectivity follows from the connected base and nonempty classes.

For fixed t=2 and odd m, N=2m and the exact count is m*2^(m-1), hence exponential in N, with 2N edges. Even m also gives the claimed exponential family, now bipartite. This proves Q4.6 affirmatively. In fact X is 2t-vertex-connected: deleting fewer than 2t vertices empties at most one class, and the remaining nonempty classes induce a connected chain or cycle with each vertex adjacent to its neighboring class. Conversely deleting both neighbor classes of any vertex isolates its class while other vertices remain.

## Theorem 2 (all heterogeneous independent blowups)

Let H be any finite simple graph on n vertices. Replace each vertex i by an independent class T_i of size t_i >= 2, and each edge by all cross-class edges. Denote the resulting graph X. Define skew zero forcing on H by allowing any vertex (white or blue) with exactly one white neighbor to force that neighbor. The set D initially blue in H is precisely the set of fully blue classes in X. Under the necessary condition that every class of X has at most one white vertex, ordinary forcing of X is equivalent to skew forcing of H, including equality of the final class closures.

Proof: a blue representative exists in each class. Its white neighbors are in bijection with the not-full neighbors of that class's base vertex, and the color of that base vertex is irrelevant. Each legal move thus corresponds exactly to a skew move on H; each skew move lifts. The two-white-twins obstruction holds even for isolated classes, and the single-deletion argument of Theorem 1 shows that a minimal ordinary set corresponds exactly to a minimal skew set D. Consequently, with B=sum_i(t_i-1),
```
Z(X) = B + Z^-(H);
upper-Z(X) = B + upper-Z^-(H);
minimal-ZF counting polynomial = sum over inclusion-minimal skew sets D of
  (product of t_i for i not in D) * z^(B+|D|).
```
In particular all ordinary and skew minimality/cardinality information transfers; the formula includes isolated base vertices (they must belong to every skew set).

## Theorem 3 (bounded-degree base families)

For connected H of order n >= 2 and maximum degree Delta, form an auxiliary graph J on V(H) in which two distinct vertices are adjacent when they share an H-neighbor. Its maximum degree is at most Delta(Delta-1). A greedy independent set W has size at least ceil(n/(1+Delta(Delta-1))). Every w in W has a neighbor r in H, and r sees exactly one white vertex when the whites are W. Thus V(H) minus W is a skew zero-forcing set (the witnesses may force each white, in any order). The minimum skew number is at most n-|W|. By Theorem 2, each fixed minimum skew set yields at least
```
t^ceil(n/(1+Delta(Delta-1)))
```
distinct minimum ordinary zero-forcing sets of the uniform t-blowup. Uniform blowup preserves connectedness and vertex transitivity and multiplies degree by t; hence for every unbounded-order connected bounded-degree vertex-transitive base family and every fixed t>=2 the blowups have exponentially many minimum ordinary sets. This broadens the cycle construction substantially.

## Reproducibility and priority

[Exact Python replay](../sims/zero_force_blowup_agent6.py) implements the original ordinary and skew rules on actual vertex masks, descending-mask closure, all minimal seed sets, and the predicted histogram. Exhaustive small cycles, all labeled base graphs of orders 1–4 with two size profiles, and 100 seeded random cases give **261 instances, 1,973,816 actual seeds, 14,677 minimal sets PASS**. For every actual seed with <=1 white/class it also checks the entire quotient closure; every invalid seed fails. The proof is analytic and does not rely on these finite tests.

Primary journal PDF text and exact question verified on 2026-12-02; page-image request returned a cache miss. Scoped public searches for the exact question, sparse vertex-transitive minimal zero-forcing sets, wreath/lexicographic blowups and exponential minimal-set counts found the original paper and related forcing/blowup work, not an explicit prior answer to Q4.6. False-twin obstructions and ordinary/skew forcing are standard; no novelty claimed for them alone. A later solution to a different question (Q4.3, McKay–Ray–Valliere arXiv:2609.35522) is not counted here. Scoped search is not exhaustive; independent reviewers and Director should check prior wreath-graph/minimal-set literature and verify the exact original scope before incrementing the count. No Lean formalization.
