# Rank-three relative packing through degree four

Agent 103 — 2026-12-11. Complete author-level finite proof; independent mathematical review and scoped-priority check pending.

**Theorem.** Every 4-packed clutter of rank at most three satisfies ν_a≥min(4,τ_a) for all nonnegative integer capacities a. Equivalently, for square-free monomial ideals generated in degrees at most three, 4-packing implies equality of ordinary and symbolic powers through degree four.

This extends the [analytic degree-three theorem](cubic-relative-packing-agent103.md), and uses it as a proved author-level lemma. It does not settle the all-k cubic-generated question or unrestricted degree four in Dao–De Stefani–Grifo–Huneke–Núñez-Betancourt, Question 4.9.

## 1. Reduction to seven marked members

Use the [one-replication and Hall-circuit reduction](one-replication-hall-reduction-agent103.md). If there is a rank-three degree-four gap, there is a vertex-minimal rank-three 4-packed clutter C with a single doubled vertex d, all other vertices S having capacity one, and weighted cover/packing numbers 4 and 3. It has seven distinct marked members: a disjoint ordinary packing P_1,P_2,Q of size three with Q containing d, and four members X_1,...,X_4 with pairwise disjoint nonempty single projections. Exactly m=3 or 4 of the X members contain d. P_1,P_2 avoid d. The marked members already force weighted cover number at least four: a cover avoiding d meets four disjoint X projections, while a cover containing d costs two for d and at least two more for the disjoint P_1,P_2.

Every vertex lies in a weight-four cover (vertex minimality); such a cover is either four singles, one in each X projection, or d plus two singles, one in each P_1,P_2. Thus all singles lie in the union of X projections and the two d-free P members. Each marked P member intersects at least two distinct X projections; in rank three, Q has exactly two singles in two distinct X projections. The d-free P members each have at most three singles, of which at least two lie in distinct X projections. This gives the bound |V|≤12 from the general reduction.

There are two additional restrictions on X incidence. For any member E of a true counterexample, after removing one copy of E the remaining capacities cannot pack three members. The degree-three result yields a residual cover of cost at most two. If E=X_i, the residual cover must contain d: without d, the other three disjoint X projections require three positive-cost singles. When X_i contains d, d has residual cost one and the cover must meet both disjoint P_1,P_2. It therefore uses at least one zero-cost single of X_i in one of these P members. When X_i avoids d, d has residual cost two, leaving no positive-cost singles; hence X_i intersects both P_1,P_2 on singles. These are precisely the extra incidence restrictions used in the profile generator.

Finally the bipartite graph between the four X and three P members, with adjacency for intersection on singles, obeys the Hall-circuit and strict expansion conditions in Section 4 of the one-replication reduction: every proper nonempty X subset J has at least |J| neighbors, with at least |J|+1 if J consists entirely of d-free X or if J has exactly one d-containing X and its neighborhood contains Q.

## 2. Exhaustive canonical profile enumeration

The Python generator [rank3_degree4_profiles.py](../sims/rank3_degree4_profiles.py) enumerates all possible incidences of the singles among the seven marked members.

For each m=3,4, index the d-containing X first. Every single belongs to at most one P and at most one X. For the d-free P rows, choose four nonnegative overlap multiplicities with sum at most three and at least two positive entries, and any number of singles outside X up to the remaining rank budget. For Q choose two distinct X neighbors, one single in each. For X_j the remaining single budget is two if it contains d, three otherwise; choose any number of additional singles belonging to no P up to that budget. The only possible outside-X singles are in P_1 or P_2. These choices cover every actual marked witness by the preceding reduction. They give a multiset of nonzero seven-column incidence masks; append the unique d row (Q and the first m X).

Impose the Hall and extra X-incidence restrictions in Section 1. Impose nonempty antichain membership, a union of all weight-four covers equal to V, and a residual cover of cost at most two for each marked edge. All these conditions persist on a subfamily containing the witness because the witness already forces weighted cover number at least four. The residual test is exact: include every zero-cost single of E; the remainder can be empty, one vertex of cost at most two, or two vertices of cost one. The doubled vertex has residual cost one if E contains it, two otherwise. The residual cover condition itself forbids a weighted four-packing.

The only symmetry quotient at this stage is exchange of P_1,P_2 and permutations of X within their d-containing or d-free classes. Sorting the incidence masks and selecting the lexicographically least under these relabelings loses no witness. The generator produces 636 raw profiles passing the incidence filters, all 636 satisfying the necessary cover/residual tests, and **61 canonical profiles**. By (m,number of vertices), their counts are:

| m | n=7 | n=8 | n=9 | n=10 | n=11 |
|---|---:|---:|---:|---:|---:|
| 3 | 0 | 3 | 15 | 15 | 3 |
| 4 | 1 | 5 | 13 | 5 | 1 |

## 3. Exact completion argument

For each canonical witness W, let A range over subfamilies containing W. A valid counterexample completion is an antichain of rank at most three, every vertex lies in a weight-four cover, and each member has a residual cover of cost at most two. Call this the good condition. The weight-four covers of any completion are among those of W, and the good condition is hereditary among subfamilies containing W. Therefore initially enumerate every nonempty possible extra edge of size at most three and retain it if W plus that edge is good. At any state A, restrict further to the still unselected edges for which A plus that edge is good. This cannot discard any edge of a valid completion.

A vertex-minimal completion also has the following property: for every proper minor retaining d, the corresponding single-double capacity satisfies the weighted threshold through degree four. Otherwise that smaller minor, itself 4-packed, is a smaller one-double counterexample. In particular contracting any s∈S must allow a weighted four-packing, because the weight-four cover lower bound persists under contraction: each cover avoiding s lifts to a cover of the original W. The program first tests this necessary condition in the entire relaxed available universe (including A). Failure even in this larger universe safely kills the branch. Success is not treated as sufficient.

For each retained set R and disjoint deletion set L, the projected members are E∩R for E∈A with E∩L empty. All other vertices are contracted. Removing redundant supersets does not change the cover number or packing number: disjoint nonempty members can each be replaced by a contained minimal one, remaining disjoint. A projected empty member is a trivial unit minor. For a weighted proper minor retaining d, expand d into two alternate copies in its projected members. This makes weighted cover and packing precisely ordinary cover and packing of the expanded projection family. A minor violates the threshold if its maximum packing ν is less than four and there is no cover of size ν. The code computes pack existence by exhaustive disjoint-subset recursion and small-cover existence by exhaustive subsets of R (including the alternate clone for weighted minors). Thus it chooses t=ν+1≤4 and requires at least t projected packing members in every valid completion, unless a projected empty member appears. Adding surviving projections cannot decrease the minimum cover size below t.

Any completion of A repairing a chosen violated minor must contain a set N of at most t new original edges: take the new original edges underlying one projected t-packing, or one edge projecting to empty. In the weighted case an original member can be used via both clones, but the distinct original edges in N have disjoint single projections and at most two of them contain d. The code enumerates every possible such N of sizes 1,...,t from the available universe; tests that A∪N actually repairs the violation by a packing or empty projection; and tests the good condition. It keeps inclusion-minimal repair sets, since branching on a subset suffices for all supersets. If no repair exists, the branch is dead. Every branch strictly adds an edge and the universe is finite.

The search may choose any fully enumerated repair family, so it first tries ordinary triangle minors obtained by selecting one vertex from each pairwise-only intersection of three members, deleting outside their union. This is only an ordering heuristic; if no suitable violation is found, the exhaustive retained/deleted-set enumeration is used. It may stop seeking a better violation once a small repair family is found. A candidate family enumeration may be abandoned after reaching the size of the best complete family already found: repairs are considered in increasing size, hence already retained inclusion-minimal repairs cannot be removed by later ones. No partially enumerated repair family is used for branching.

The program also identifies states under automorphisms of the marked witness preserving S and d. These are generated by permuting equal incidence classes and the allowed marked member permutations, and each generated vertex map is checked to preserve W and the capacity masks. Because the available universe is exactly the admissible edges not selected at the current state (hereditary filtering), this equivalence is independent of the path used to reach the state. If an equivalent state was explored, its extensions are equivalent. If the search ever finds a state with no forbidden minor, it raises an error and does not declare success. Thus the finite recursion is a proof by exhaustive exclusion, not a heuristic search for counterexamples.

## 4. Reproduction and result

The completion checker is [rank3_degree4_complete.cpp](../sims/rank3_degree4_complete.cpp), standard C++17 with no external solver. Run from the problem directory:

    g++ -std=c++17 -O3 -Wall -Wextra -pedantic sims/rank3_degree4_complete.cpp -o /tmp/rank3_degree4_complete
    python3 sims/rank3_degree4_profiles.py --machine | /tmp/rank3_degree4_complete 1 61

The Python generator's expected count is 61; the C++ checker independently reconstructs all seven members from each incidence profile and checks the low-cost-cover exclusion. The exact local run (Python 3.13, g++ 14.2.0) completed all 61 profiles:

    TOTAL 61 candidates=2048 nodes=213 dead=114 critical=69 minor=5430 weighted=1877 tests=17362

Here candidates are the total initially admissible extra-edge counts; nodes are distinct visited states summed over the 61 roots; dead are leaves, including 69 killed by a critical contraction; minor counts are violated-minor examinations, including 1,877 weighted proper-minor examinations; tests count calls to the hereditary good test. No survivor occurred. A --trace argument after the inclusive profile endpoints emits selected violations and their full repair branches. The code is not wholly Lean-formalized, but uses exact bit masks, finite exhaustive loops and explicit necessary conditions; it has no floating-point or SAT-solver dependence.

Therefore every possible rank-three one-double degree-four obstruction is excluded. The one-replication equivalence and the already established degree-three equality give the theorem. The exact full original Q4.9 remains open. The next cubic-generated first-failure degree is five, and the same Hall-circuit reduction gives a bounded witness search.
