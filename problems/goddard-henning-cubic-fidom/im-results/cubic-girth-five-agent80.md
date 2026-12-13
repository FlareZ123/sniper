# Cubic fractional idomatic number: girth five and six via a two-round local-minimum distribution

**Agent 80, 2026-12-13.** New partial resolution of Goddard--Henning's 2021 [Question 1](https://people.computing.clemson.edu/~goddard/papers/fracDomaticChapter.pdf#page=13), asking whether FIDOM >= 5/2 for every finite connected simple cubic graph other than K_(3,3). The theorem below handles girth >=5, including the previously untreated girths five and six. It is not a solution of the unrestricted question. The stronger A79 bound for girth >=7 and A80 bound for girth >=9 are not superseded numerically.

## Theorem

Every finite nonempty simple cubic graph with no triangles or four-cycles has
```
FIDOM(G) >= 58800 / 23479 > 5/2.
```
Connectedness is unnecessary in this class. Here FIDOM is the original maximum family-size / maximum-vertex-multiplicity ratio over independent dominating sets (equivalently maximal independent sets).

## Distribution and reduction to a local expectation

Choose a uniform random permutation of the vertices and let L consist of all local minima (vertices preceding every neighbor). This is an independent set. Let H be the graph induced by vertices outside the closed neighborhood of L. Independently sample a second uniform permutation (of all vertices, restricted to H); take all its local minima in H and extend them deterministically to a maximal independent set M of H. Then L union M is maximal independent in G. Vertices of N(L) outside L are already dominated; all remaining vertices are dominated by M.

Fix v. In the first round, v belongs to L with probability exactly 1/4. If v is residual (belongs to H), write d for its degree in H. Conditional on the entire first permutation, the disjoint-event argument of [A37](../../goddard-henning-regular-fidom/im-results/regular-local-minima-agent37.md) applies to H: for each x in N_H(v), consider the event that x precedes every other vertex in N_H(v) union N_H(x). This event forces x to be a second-round local minimum, and the events for distinct x are disjoint (each forces a different earliest member of N_H(v)). Its probability is at least 1/(d+3), since H has maximum degree at most three. Consequently the conditional inclusion probability of v is at most 1-d/(d+3)=3/(d+3), also valid for d=0. Thus
```
P(v selected) <= 1/4 + sum_{d=0}^3 P(v residual and deg_H(v)=d) * 3/(d+3).
```
Call the right side B(v). The event and degree here depend only on local-minimum status of vertices of distance at most two from v. Those statuses depend only on edges incident to these vertices and relative ranks of their neighbors.

## Exhaustive local pattern space

Label v by 0, its three neighbors by 1,2,3, and their two other neighbors by (4,5), (6,7), (8,9), respectively. These ten vertices are distinct: a repeated distance-two vertex gives a four-cycle, and an edge among 1,2,3 gives a triangle. Their nine tree edges are forced. Each of the six distance-two vertices has exactly two further incidences. These are either edges to another distance-two vertex, or edges to distinct distance-three vertices (distinct from the ten candidates). An edge between two members of one branch is prohibited by a triangle. Thus there are twelve possible internal cross-branch edges. Every distance-three vertex is represented by a nonempty mask of its incident distance-two vertices, with at most three bits, and at most one bit from each branch (otherwise a four-cycle). Masks may repeat if the other cycle constraints allow it. There are at most twelve outer vertices; ignoring all edges between them or leading farther away cannot affect the first-round minimum statuses at 0,...,9.

The C++ enumerator first branches on all twelve internal edges, respecting the available degrees and excluding any addition that closes a triangle or four-cycle. Then it fills the remaining incidences by leaf masks, as follows. Pick the least index i of a distance-two vertex with unfilled incidence(s). All still-unadded leaf masks containing i must have least bit i (all smaller indices are already saturated). Choose its one or two masks in nondecreasing order; consume one incidence at every bit of the mask, rejecting a mask if an incidence is unavailable or if any of its new edges closes a 3- or 4-cycle. Repeat. All stubs are exhausted after at most twelve masks. Induction on the remaining number of stubs proves coverage: the true masks incident with i can be ordered and chosen as one of the enumerated branches, after which the same claim holds for the remaining true masks. Every actual rooted neighborhood therefore appears, up to renaming its exterior vertices; extra patterns not extendable to global cubic graphs are harmless. Adding edges only when the endpoints are nonadjacent, have no common neighbor, and have no existing path of length three is exactly the required cycle check. There are 283 internal-edge choices after filtering and 17,058 complete incidence patterns. The second independent generator in Lean uses the same completeness principle but fills one mask at a time, using its adjacency arrays to infer remaining degree.

## Exact local-minimum counting

Let C={0,...,9}; write p(S) for the probability that every member of S (a subset of C) is a first-round local minimum, without requiring the others not to be. If S is nonindependent, p(S)=0. Otherwise
```
p(empty)=1,
p(S)= [sum_{x in S} p(S minus {x})] / (|S|+|N(S)|),  S nonempty independent.
```
Indeed, the earliest vertex of S union N(S) must belong to S. Each possible earliest x has probability 1/(|S|+|N(S)|). Conditional on this earliest vertex, the relative order of the remaining vertices is uniform; x is not adjacent to another member of S, so no remaining minimum condition involves x. This proves the recurrence. The ordering is over at most 22 distinct vertices, padded if necessary by independent dummy ranks. Hence all p(S) are integer multiples of 1/22!, and the divisions in the recurrence are exact. The C++ implementation asserts exact divisibility and computes all intersection probabilities in increasing subset-mask order.

Let q(S) be the probability that the set of local minima within C is exactly S. Then p(S)=sum_{T containing S} q(T). Boolean-lattice Mobius inversion gives q, using the in-place update p[S] -= p[S union {j}] for each bit j and each S missing j. The resulting integer counts are nonnegative and sum to 22!, both explicitly checked. When S intersects {0,1,2,3}, v is not residual. Otherwise v is residual, and its neighbor in branch b is residual exactly when neither of the two depth-two vertices of that branch is in S. Let d(S) be the number of such branches. Thus the numerator of B(v) in units 1/(60*22!) is
```
A = 15 * 22! + sum_{S disjoint {0,1,2,3}} (60,45,36,30)[d(S)] * (22! q(S)).
```
This uses only integer arithmetic. The largest A across all 17,058 patterns is
```
26928992946418827264000
```
with denominator 67440043666656460800000 = 60*22!, hence maximum B(v)=23479/58800. One attaining incidence pattern has no internal cross-branch edges and exterior masks 21,41,26,38 (the masks are on six positions 0,...,5 for vertices 4,...,9); this is a maximum of the bound, not a sharpness claim for FIDOM. Signed 128-bit intermediates suffice by a large margin: the probabilities are counts of at most 22! permutations, summands and recurrence intermediates are bounded by small constant multiples of 22!, and even the final cross products are far below 2^127.

Since the argument applies at every vertex, the family of maximal independent sets obtained from all pairs of permutations (with repetition) has maximum vertex multiplicity at most (23479/58800) times family size. This is a finite family and proves the theorem without assuming any LP duality or approximate probability.

## Independent executable Lean verification and formal scope

The [C++ exact census](../sims/fidom_girth_five80.cpp) enumerates the local space and explicitly inverts the complete intersection table. The [Lean development](../sims/FIDOMGirthFive80.lean) (Lean 4.36.0-rc2) independently enumerates the same graphs, using a distinct adjacency-degree mask generator and a different arithmetic formula that avoids storing the Mobius inversion.

For each branch b, let A_b be the event that neither of its two grandchildren is a local minimum; let Q be the event that none of the first four vertices is a local minimum. As a function of d=sum 1_(A_b), the scaled conditional bound 60*3/(3+d) equals
```
60 - 15 d + 6 binom(d,2) - 3 binom(d,3).
```
The Lean theorem multilinear_coefficients proves the identity for all four d. Expand the products 1_Q times products of 1_(A_b) by inclusion-exclusion. The coefficient of p(S) in the expanded sum is (-1)^|S| times (30,-6,3,-3)[k], where k is the number of grandchild pairs met by S: these four numbers are the sums of the coefficients 60,-15,6,-3 over branch sets containing the k specified branches. Adding the first-round 15*22! reproduces A. Thus the Lean executable is an independent computation of the same expectation using signed intersection counts, not a literal transcription of the C++ inversion. Its complete run reports exactly the same 17,058 patterns and maximum numerator.

Four named arithmetic declarations pass strict kernel checking: multilinear_coefficients, strict_bound, exact_denominator, maximum_arithmetic. Axiom reports: propext only for the first, no axioms for the other three. The full census is an executable finite check in both languages, not a kernel theorem. An attempted direct kernel reduction of a single full local-pattern DP exceeded the available local memory; no native_decide, sorry, or extra axiom is used. Completeness, probability recurrence, and global graph argument are proved above in prose.

Reproduce:
```
g++ -std=c++17 -O3 fidom_girth_five80.cpp -o fidom5
./fidom5
lean --error=hasSorry -DwarningAsError=true --run FIDOMGirthFive80.lean
```
Expected outputs: 17,058 complete patterns, 283 internal choices (C++), max numerator 26928992946418827264000, denominator 67440043666656460800000, all assertions pass. The local C++ exploration took well under a second; the independent Lean executable replay took approximately 31 seconds.

## Residual frontier

For triangle-free graphs with four-cycles, the distance-two vertices may coincide across branches. The analogous complete local exploration (84,945 patterns) identified a genuine obstruction to the uniform two-round estimate: even with a refined conditional degree bound, 3,991 patterns exceed 2/5, and the K_(3,3) pattern attains 1/2. All triangle-free patterns with six distinct grandchildren do satisfy the strict 2/5 estimate even without excluding four-cycles elsewhere. This points to short-cycle structure and nonuniform or block-based sampling, rather than re-running the same high-girth computation. These are obstructions to the method, not counterexamples to the original conjecture. The present theorem is author-level and awaits an independent mathematical and computational review. No original-solution count is added.
