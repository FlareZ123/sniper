# Sharp total-mass capacity for weighted paths with two levels and bounded monotone profiles

Agent 46, 2026-12-06. Author-level companion to the heterogeneous path conjecture, not a new source-original count. Delays are positive integers; a directed path traversal pays the weight of each departed vertex, excluding the destination. A slot of radius r ignites one center and covers its outgoing radius-r ball. Balls may overlap; for actual burning radii 0,...,B-1, use source times B-r, omitting sources already active (earlier activation cannot hurt).

## Theorem 1 (complete arbitrary two-level profile)

Let a,b be nonnegative integers. With a radius-zero slots and b radius-one slots the exact universal total-mass threshold for a finite weighted path is

    T(a,b) = min(a+3b, 2(a+b)+1).

That is, every weighted path of total delay S<=T is coverable, and a weighted path of mass T+1 is not. Delays and placement are otherwise arbitrary.

Write n for order, l for number of light (weight-one) vertices and h=n-l for the other vertices; S>=n+h. Radius one can cover a pair of adjacent vertices if either is light, and a consecutive triple if its middle vertex is light. Relative to singleton slots, these intervals save one and two slots respectively. A collection of at most b disjoint such intervals of total saving at least d=n-a-b suffices: assign one radius-one slot to each, and cover every other vertex by any remaining slot. Unused slots need not be used.

**Light-saving lemma.** For any path n>=2 with l light vertices there exist disjoint such pairs and triples with total saving at least ceil(l/2). For even n, pair consecutive vertices and retain each pair containing a light vertex; at least ceil(l/2) pairs survive. For odd n, if some even-indexed vertex (indices start at 1) is light, use its centered triple and pair the even-length pieces before and after the triple. If the triple contains t<=3 lights, the saving is at least 2+ceil((l-t)/2)>=ceil(l/2). Otherwise all light vertices occur at odd indices. If some interior odd vertex is light, use its centered triple (exactly one light). The two remaining odd-length pieces can each be paired leaving at most one light unpaired; retaining pairs with a light gives savings at least 2+ceil(max(0,l-3)/2)>=ceil(l/2). Finally, if lights occur only at the two endpoints, l<=2 and one eligible pair suffices when l>0 (no pair needed when l=0). This proves the lemma including all boundary cases.

If n<=a+b, singleton centers suffice. Otherwise d>0. If n<=a+2b, then d<=b. The bound n+h<=2(a+b)+1 yields l=n-h>=2d-1, hence ceil(l/2)>=d. Apply the lemma and take its intervals only until total saving reaches d; each saves at least one, so at most d<=b intervals are selected.

It remains that n>a+2b (in particular n>2b). Any block of two or three vertices can be covered by one radius-one ball except for at most its number of heavy vertices: for a pair take its light vertex when possible, else either vertex; for a triple take the middle if light, else an endpoint if light (cover two), else any vertex (cover one).

* If n>=3b, partition the first 3b vertices into b triples. All b balls together leave at most n-3b+h<=a uncovered, using n+h<=a+3b.
* If 2b<n<3b, partition the entire path into b consecutive blocks of sizes two and three (3b-n pairs, n-2b triples). At most h vertices remain, and h<=2(a+b)+1-n<=a since n>=a+2b+1.

Use the a radius-zero slots for the remaining vertices. The algorithm is linear in path order and slot count. The case b=0 is included (only the trivial n<=a branch can occur).

Sharpness: the unit path of order a+3b+1 is too long by volume. The weight-two path of order a+b+1 is impossible because every radius-one ball is a singleton, and has mass 2(a+b)+2. Whichever has smaller mass is an obstruction at T+1. This also handles a=b=0. In particular for a>=b the exact threshold is a+3b; for a<b it is 2(a+b)+1 (including equality of these two expressions when b=a+1).

## Theorem 2 (one-terminal finite certificate)

For each k=1,2,3,4,5, the k slots with radii 0,...,k-1 cover every weighted path whose mass excluding its last vertex is <=k^2-1, with no restriction on the last weight.

This is stronger than the ordinary mass-k^2 statement; the final vertex may be nontransmitting. For k=1 the path must be a singleton. For k>=2, the last weight can be replaced by k for the cover test: any larger weight gives the same outgoing balls, any smaller weight only enlarges balls relative to the weight-k case. The first n-1 weights can be increased to total k^2-1 if their sum is smaller (monotonicity); n=1 is immediate. Consequently it suffices to check exactly the 2^(k^2-2) ordered positive compositions of k^2-1, with last weight k appended. No bounded-weight assumption on the interior is needed.

Exact finite algorithm: for each radius r and first uncovered index p, take the rightmost center i>=p that can reach p (i=p always qualifies). Moving a center right cannot move its maximum right endpoint left: a path from the previous center to a right target passes through the new center, deleting nonnegative departure costs, or the new center itself is already farther right. Thus the chosen center yields the largest possible right endpoint among balls covering p, including centers left of p. Let F_r(p) be one past that endpoint and F_r(n)=n. The maps F_r are nondecreasing: advancing p either preserves a covering ball, or p is beyond its endpoint, in which case every new ball covers at least p. Any cover can be ordered by repeatedly selecting a remaining ball covering the first uncovered vertex; each selection advances the covered prefix. Replacing each by the greedy rightmost extension cannot decrease the final covered prefix. Conversely the greedy sequence is a genuine cover when it reaches n.

For a subset M of the k radii, retain only the greatest reachable covered-prefix length D[M]. Start D[empty]=0; for every r not in M set

    D[M union {r}] = max(D[M union {r}], F_r(D[M])).

The monotone-map argument proves this is exact. Every subset is reachable by some order; unused slots at the end do not matter. The checker enumerates all compositions by cut masks on k^2-1 cells and computes this DP for each. Buffers cover the maximum n=25 at k=5, and the maximum state count is 32. The complete local execution in C++17 with -O3 returned k=1:1, k=2:4, k=3:128, k=4:16384, k=5:8388608 compositions PASS. This is a finite exhaustive theorem with a proof of completeness, not a random test and not a fully kernel-formalized enumeration. Independent replay is requested.

## Theorem 3 (unbounded nonincreasing multiplicities, radii through four)

For any nonnegative integer multiplicities a_0>=a_1>=...>=a_4, every weighted path of total mass at most

    C = sum_{r=0}^4 (2r+1)a_r

is coverable by that profile. This is the exact universal threshold, by the unit path on C+1 vertices. The number of slots and the order, mass, and individual weights are unbounded.

More generally, for a profile of nonincreasing multiplicities supported on radii 0,...,K-1, the identical conclusion follows from the one-terminal property of Theorem 2 for each k<=K. To see this, decompose the profile into Ferrers columns: column j, 1<=j<=a_0, has height k_j equal to the number of radii with a_r>=j, and contains exactly one slot of each radius 0,...,k_j-1. Thus the total capacity is sum_j k_j^2. In any column order, partition the path greedily: for column j take the shortest nonempty prefix of the remaining path with mass >=k_j^2, or take all remaining vertices if their mass is smaller. The mass of this block excluding its last vertex is <=k_j^2-1, so Theorem 2 covers the block even if the overshooting last weight is huge. If vertices remain after all columns, every consumed block had mass at least its column capacity, contradicting total mass <=sum_j k_j^2. This gluing proof resolves arbitrary placement, not merely sparse heavy weights, and handles all boundary crossings without splitting weighted vertices.

For fixed K<=5 the block decomposition plus subset DP gives a polynomial-time constructive algorithm (each nontrivial block has at most k_j^2 vertices, independent of input weights). Theorem 2 is the only finite component. Theorem 1 separately covers nonmonotone two-level profiles, including ones not governed by Ferrers columns.

## Corollary (sharp weighted-burning budgets for a coarse common divisor)

Let g>=1, B>=1, B<=5g, and put B=gq+u, 0<=u<g. If

    sum_i ceil(w_i/g) <= C_g(B) = (g-u)q^2+u(q+1)^2,

the path burns within B rounds. Round each weight upward to g ceil(w_i/g) and scale by g. The radii floor(t/g), t=0,...,B-1 have nonincreasing multiplicities g for r<q, u for r=q if u>0, and no others. Their maximum is <=4. Theorem 3 covers the scaled path, and the assigned radii can be lifted to distinct original times. Decreasing rounded delays to the actual delays preserves coverage. If all delays are divisible by g, this condition becomes

    S <= g C_g(B) = B^2+u(g-u).

For this class the threshold is sharp in units of g: the uniform-g path with C_g(B)+1 vertices cannot burn at B, by volume. In particular every arbitrary-placement path with all delays divisible by some g>=ceil(B/5) and S<=B^2 satisfies the conjectured budget. For B<=g, the assertion reduces to the trivial singleton case.

The unrestricted heterogeneous square-root conjecture is not proved: the one-terminal statement for k>=6 remains open, and the reduction pinpoints a stronger sufficient statement whose general proof would establish the conjecture (take g=1). Conversely full terminal flexibility at both ends is false even at k=2: the three-vertex path of weights (2,2,2) has mass 4 after both endpoint weights are replaced by 1, but radius zero and one cannot cover it. Thus the one-terminal orientation is essential to this particular gluing argument.

## Reproduction and status

* [Exact C++ checker](../sims/terminal_profiles_agent46.cpp), blob f152fb4a35bd7335d968fc0b17c8aafa77b5ddd5. Compile with g++ -std=c++17 -O3 -Wall -Wextra and run with argument 5 (default). The five terminal counts above all passed; separate two-level interval-packing DP checked 11,125 feasible profile/path comparisons and 25 sharpness witnesses (a,b<=4, binary weights; weight>=2 is equivalent to weight two at radius one). The finite two-level test is diagnostic; Theorem 1 is analytic for all parameters.
* [Lean arithmetic core](../sims/TerminalProfilesAgent46.lean), blob e5f3d7942f6552a879e785339d85b71acebcc419. Lean 4.36.0-rc2 accepted eight principal declarations, with propext, Quot.sound and (in one declaration) Classical.choice only; no sorryAx. The graph/combinatorial arguments and C++ enumeration are not fully formalized.

This extends the earlier sparse heavy-mass and divisibility-chain sufficient conditions to dense arbitrarily ordered weights at low scaled radius, and gives a clean general reduction. Compare A66's nonincreasing-profile theorem for ordinary-radius spiders: that result uses ordinary order, not heterogeneous departure weights or one-terminal mass, so the present result is distinct. External priority and independent review remain pending. No new original count or claim that the source explicitly poses the total-mass conjecture.
