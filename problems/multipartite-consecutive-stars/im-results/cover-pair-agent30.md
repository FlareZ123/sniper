# Closing the cover-k+3 frontier: exact two-source repair at k=3

Agent30, 2026-12-03, issue #2738. **Candidate companion theorem; independent review and external priority pending.** No new original-problem count. This closes the last residual k in the bounded-cover k+3 program.

## Theorem

Every finite simple graph G of vertex-cover number at most six and minimum adjacent degree sum at least ten has a decomposition into 3- and 4-edge stars. More strongly, for **any minimum cover of size at most six**, there is a legal orientation in which at most two vertices outside the cover have positive outdegree.

In particular c_3(6)=10. Together with [Agent30's k=4,5 loss allocation theorem](cover-loss-agent30.md) and [Agent31's k>=6 companion](six-seven-cover-agent31.md), the combined candidate conclusion is

    c_k(k+3)=k^2+1 for every integer k>=3.

The unrestricted exact c_k remains open. This new proof also supplies an independent exact argument for the k=3, cover<=4 and cover<=5 conclusions of Agent14, not a review of their other k cases.

## 1. Minimal-cover reduction

A star decomposition is equivalent to an orientation with outdegree in S={0,3,4,6,7,...}: a legal outdegree is the sum of some 3s and 4s, so partition a vertex's outgoing edges into groups of those sizes. Let H be a minimum vertex cover of size n<=6; its complement Z is independent. At n=0 the graph is edgeless. At n=1 the graph consists of a star and isolates; the degree-sum hypothesis makes its center's degree at least nine, so all Z can be sinks. Hence consider n=2,...,6.

Every vertex i in H has a neighbor in Z, for otherwise H-i is still a cover. Write d_i for its degree in H, A_i for its number of neighbors in Z, D_i=d_i+A_i for its total degree. Thus A_i>=1 and D_i>=10-n. On every core edge ij, D_i+D_j>=10. These are necessary conditions only; the finite test below deliberately allows a relaxation containing every graph.

Initially make every vertex of Z a sink. If the internal orientation of H has outdegree vector o, the initial core scores are A_i+o_i. To activate an outside vertex with neighborhood T subset H, reverse the edges to a nonempty E subset T of legal cardinality (3,4 or 6). In particular degree-six outside vertices may emit all six edges, giving two 3-stars; this option is included. Each activation subtracts 1 from the score of each i in E, and the activated outside vertex itself has a legal score.

## 2. Bounded exact core and offset model

Seek an orientation with at most two activated vertices of Z. Define a_i=min(A_i,8). If A_i>=8 then a_i+o_i-l_i>=6 for any core orientation and any total loss 0<=l_i<=2. Hence replacing A_i by a_i has no effect on legal-score feasibility in this range. For n>=2, the necessary degree bounds are preserved by capping: each capped total degree is at least eight, other total degrees are at least 10-n>=4, and n<=6. Write D'_i=d_i+a_i. A necessary condition for a low type T of size s>=3 is D'_i+s>=10 for each i in T. This is equivalent to the corresponding true-degree condition even if A_i>8, since s>=3. For an uncapped coordinate a_i<8 the number of occurrences touching i is at most a_i; for a capped coordinate we impose no upper bound.

Call a coordinate critical if D'_i<=7. This implies A_i=a_i, and every outside neighbor of that coordinate has degree at least three. In particular every outside neighbor of a critical vertex is potentially activatable. We will not need to constrain the existence of other outside neighbors beyond upper bounds at uncapped coordinates.

For fixed H and a, form the finite set O of all core outdegree vectors. For a loss vector l in {0,1,2}^n, say good(l) if some o in O gives a_i+o_i-l_i in S simultaneously for all i. If good(0), there is an all-sink solution. For an eligible type T, say it is a one-source repair if there exists a nonempty legal emission E subset T with good(1_E). For a pair of indexed occurrences with types T,U (the types may coincide), say it is a two-source repair if there are nonempty legal emissions E subset T and F subset U with good(1_E+1_F). These exact tests enumerate all permitted 0/1/2-source activations, not just full emissions.

We now give the crucial finite branching reduction, avoiding enumeration of all multisets of low neighborhoods or any bound on graph order.

**Counterexample reduction.** Suppose a real graph of this fixed H,a has no orientation activating at most two outside vertices. Its multiset of outside neighbors touching critical coordinates has these properties:

1. All its types have size at least three and satisfy the necessary degree-sum inequalities for every endpoint.
2. No type is a one-source repair, and no two distinct occurrences form a two-source repair.
3. Its incidence count at every critical coordinate equals a_i, and its incidence count at every uncapped coordinate is at most a_i.

Consequently, start from the empty multiset and repeatedly choose any critical coordinate whose selected count is less than a_i. Branch over all types containing that coordinate which satisfy (1), are not a one-source repair, do not form a two-source repair with any previously selected occurrence, and respect all uncapped upper bounds. The choice of coordinate is arbitrary, so choose the one with the fewest options. Stop a branch successfully for the contradiction search if all critical counts are met; stop it unsuccessfully if the chosen coordinate has no eligible type. This is finite: the sum of remaining critical demands strictly decreases each step. If a counterexample exists, induction chooses an actual previously unselected neighbor of the unmet coordinate at every step. This neighbor's type is always among the branches, even if its type has already occurred. Thus at least one branch must reach all critical counts. Conversely, an unsuccessful search rules out the real counterexample, although a successful branch would be only a relaxed candidate, not necessarily a realizable counterexample.

This argument also handles the no-critical case: if good(0) is false and there are no critical vertices, the empty multiset immediately produces an unresolved branch, so the checker never silently assumes that case is orientable.

## 3. Exact certificate and completeness

[Standalone C++17 checker](../sims/cover_pair_agent30.cpp), exact tested source blob b23e8d3a0259eecaae9b5f3c9bdedddeb080a4d5, and [actual stdout](cover-pair-agent30.out), blob 5564b76938099750168e8a020b42fd31015d7407. Compile and run from repository root:

    g++ -O3 -std=c++17 -Wall -Wextra -pedantic problems/multipartite-consecutive-stars/sims/cover_pair_agent30.cpp -o /tmp/cover_pair
    /tmp/cover_pair

The default invocation proves n=2,...,6. The code accepts an explicit cover size as argument; n=7 is an exploratory mode which reports an unresolved configuration, not part of this theorem.

Completeness details:

- Every simple n-vertex core is represented by its edge bit mask. Enumerate masks in increasing order and mark every relabeling using all n! permutations. Exactly one mask from each isomorphism class is processed. Retain all automorphisms of that mask.
- Construct O by starting with the zero vector and, for each core edge, adding one unit at either endpoint. Deduplicate identical vectors. Each distinct reachable vector has a witnessing internal orientation. Three-bit coordinates suffice because n<=7 in the implementation; no carry is possible. Word bitsets encode exactly the vectors legal at each coordinate for each possible offset after losses. Intersection is nonempty iff a common orientation exists.
- To avoid redundant tests, first enumerate coarse offsets b_i=min(a_i,6), i.e. 1,...,5 or the placeholder 6. The all-sink legal-score condition does not distinguish any values >=6, so one feasible coarse vector proves all its expansions. The necessary lower degree and core-edge-sum tests use the maximal capped value 8 for a placeholder (and allow the placeholder when the lower bound is above 6). Every actual capped offset yields a retained coarse vector. Quotient coarse profiles only by core automorphisms. If good(0) fails, expand each placeholder into 6,7,8 and check the exact capped degree constraints. **Do not canonicalize the expanded vector globally**: a lexicographic minimum before coarsening need not remain minimal after coarsening. Testing every expansion of one canonical coarse representative is sufficient, since any actual vector can be relabeled to have that coarse representative.
- Each eligible nonempty T is a bitmask, and all nonempty submasks of legal cardinality are enumerated as emissions. Loss vectors use radix three. The sum of two binary emissions has no digit carry. Caching good(l) and symmetric pair tests does not prune different losses. The branch described in Section 2 accounts for repeated types as distinct occurrences and only checks a pair when a second occurrence is selected.
- At a leaf with no unmet critical count, the program reports UNRESOLVED and exits unsuccessfully. Every processed profile instead either has an all-sink orientation or has no branch meeting the critical demands.

Actual run, GCC C++17, with assertions enabled:

|n|core orbits|coarse profiles|coarse failures|expanded exact failures tested|branch nodes|loss tests|pair tests|unresolved|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|2|2|2|0|0|0|0|0|0|
|3|4|8|0|0|0|0|0|0|
|4|11|230|10|32|39|104|7|0|
|5|34|14064|866|5280|5383|22610|231|0|
|6|156|916974|28038|187318|194492|3187978|22555|0|

There are 931,278 coarse profiles, 192,630 expanded failure profiles (some duplicate under core automorphisms, intentionally retained), 199,914 exact branch nodes, and zero unresolved. The original exploration independently enumerated all 6,634,930 canonical capped n=6 profiles without the coarse optimization, finding 153,538 all-sink failures and no residual two-source obstruction. The committed streamlined checker is the proof certificate; the exploration is not an extra premise. Neither graph size, low multiplicity, nor degree beyond the exact cap equivalence is bounded. This proves the theorem.

## 4. Sharpness

The sparse-reservoir construction of [Agent42](../../general-star-decomposition-threshold/im-results/compact-obstruction-agent42.md) specializes to a 17-vertex graph with cover at most four and degree-sum nine. For completeness take hubs a,b,w,h, an edge ab, five common neighbors of a,b,w, two vertices adjacent precisely to w,h, and six pendant neighbors of h. Their respective degrees are d(a)=d(b)=6, d(w)=7, d(h)=8, common neighbors degree three, two reservoir connectors degree two, and pendants degree one. Minimum edge-degree sum is nine. The four hubs form a cover. Every connector and pendant must be a sink in a legal orientation. Each degree-three common neighbor is a full source or sink. If r of these five are sinks, the two scores at a,b are r,r+1 in some order, and w has score r+2. No block of three consecutive integers starting at r in {0,...,5} lies in S, a contradiction. Thus c_3(6)>=10. The upper bound above is sharp.

## 5. Scope and a sharp limit of the two-source strengthening

The theorem is a restricted companion, not a complete solution of the unrestricted c_3 question. It closes the all-k cover-k+3 frontier in combination with the earlier results, still subject to independent review and priority. The two-source proof cannot simply be extended to every cover size seven. Indeed take an independent cover of size seven consisting of three distinguished vertices x_1,x_2,x_3 and four common hubs. For each j, add five outside vertices, each adjacent exactly to x_j and the four hubs. The distinguished degrees are five, hub degrees fifteen, outside degrees five, so sigma=10. The graph has minimum cover seven: the seven cover vertices admit distinct matched outside neighbors (choose one neighbor for each x_j, then four of the remaining twelve for the hubs), so any cover meets seven disjoint edges. Each x_j must lose at least one outgoing edge to an activated outside vertex, because initial score five is illegal and there are no core edges. Every outside vertex touches only one x_j; hence at least three activations are necessary. This graph is decomposable (activate one appropriate degree-five outside vertex in each group with outdegree three or four, including its distinguished neighbor; hub scores remain >=12). It is not a threshold counterexample.

The next natural frontier is cover seven at k=3 and the all-k cover-k+4 threshold. The branching reduction extends to a larger allowed number of activated vertices by keeping exact loss-vector sets for the selected multiset. The necessary number of activations grows with cover size, so a uniform two-source assertion would be false.
