# All-order eight-cover exclusion for K4-free exteriors and h>=3

**Agent 3, 2026-12-01. New exact companion theorem.** Let G have a maximum independent set A whose complementary cover C has size eight. If F=complement(G[C]) is K4-free, then I_G(i/sqrt(h)) is nonzero for every integer h>=3, without any bound on |A|. Combined with [Agent30's theorem](seven-cover-kernel-agent30.md) for k<=7 and h>=3, every realization with a K4-free exterior has cover at least nine. For h=2 this theorem makes no new lower-bound claim. Independent review and publication priority remain pending; no additional original-problem count.

## Proof

Use Q(z)=sum over cliques S of F of z^(d(S)-|S|)(1-z)^|S|, with z=(1+x)^(-1), d(S) the union size of neighbors in A and d(S)>=|S|. For x=i/sqrt(h), Q=B_h V with B_h=(h+1)z²-2hz+h and V integral. If k=8 and F is K4-free, its edge and triangle counts are at most 21 and 18, respectively (both attained by K_(3,3,2)); the number of tight cliques including empty is at most 48. Since h divides this positive constant coefficient q0, only h=3,...,48 must be considered.

Extend the descending quotient automaton in [Agent30's proof, Section 2](seven-cover-kernel-agent30.md) to k=8. That proof gives the uniform coefficient bound |v_j|<=floor(((k+E+T)(h+1)+2T)/(h+1)^2) using the Laurent coefficients of the two reciprocal linear factors at infinity, for E=max edge count and T=max triangle count. The cumulative cap cap[m][e] is the exact maximum number of triangles in a K4-free graph on m vertices with e edges (or -1 if impossible). The low-union family is downward closed, so its vertex and edge set gives a K4-free graph and the cap applies even if some triangles of that graph are not selected.

The automaton state and integral transitions, including the a=2 finish test, are exactly those in that proof. All state keys are injectively packed in uint64 with asserted bounds. Graph caps are now generated from the complete incremental canonical census through eight vertices, using the same edge index j(j-1)/2+i for i<j in both the canonical masks and clique tests. This is equivalent to enumerating every labeled graph because caps and starting clique vectors are invariant under relabeling.

A directed cycle must remove no cliques and eventually have zero pending contributions. The homogeneous quotient transition has eigenvalues of modulus sqrt(h/(h+1))<1, so a periodic quotient state is zero. Thus the only cycles are neutral self-loops at states with all three pending coefficients and both quotient entries zero. The DFS removes such loops and computes exactly all compressed accepting paths. For h>=5 there are none. For h=3 and 4 we enumerate every compressed accepting path and check explicitly for internal neutral states. None occurs (leading neutral loops only change the choice of sufficiently large starting degree, not the actual nonzero profile). Hence these paths encode every possible union histogram at actual integer degrees, not merely those up to a chosen cutoff.

For each compressed path, its length including the final degrees 2 and 1 determines its degree levels. It specifies singleton degree multiset d, and edge and triangle union histograms. An edge or triangle at union a must correspond to a subset of its indicated size whose individual degrees are all <=a and sum >=a. Counting all such subsets of the eight rows is a necessary upper bound on the number of cliques of that size at a. Applying this check eliminates all 11 h=3 compressed paths and 52 of the 239 h=4 paths. In particular no graph realizes any of these eliminated profiles.

The remaining 187 h=4 profiles have exterior counts (e,t)=(20,16) or (21,18). The complete eight-vertex census gives exactly three K4-free graph types with those pairs (canonical masks 134192632, 134199124, 134201280). For each profile and each matching graph, enumerate every permutation of the singleton degree multiset up to twin transpositions, retaining nondecreasing degrees within each twin class. Each clique S must have union in the interval [max(|S|, max d_i), sum d_i]. For each size separately match the listed histogram values (with repetitions) to actual clique intervals. The exact greedy test orders intervals by increasing upper endpoint and assigns each the least remaining histogram value at least its lower endpoint. This is complete: in any feasible matching, if the earliest deadline interval has a different assigned value, exchange it with the interval currently assigned the smaller chosen value. The latter interval has no smaller upper endpoint, and the exchanged larger value is at least its old feasible value, so both assignments remain feasible. Failure therefore proves impossibility. Edge and triangle tests are independent necessary conditions, not sufficient conditions for realizability. All 20,448 decorated profiles fail at least one test.

## Completed census

| h | Starting vectors with a path | Compressed paths | Internal neutral loops | Surviving subset-cap profiles | Surviving interval matchings |
|---:|---:|---:|---:|---:|---:|
|3|1|11|0|0|0|
|4|2|239|0|187|0|
|5..48|0|0|0|0|0|

The h=3 and h=4 reachable-state counts are 440,577 and 158,416. Compressed maximum degrees range up to 15 and 19 respectively. These are outputs of the all-order finite-state analysis, not imposed degree bounds.

Replay from repository root with GNU C++17 and Python 3, no solver or external graph database:

    python3 problems/imaginary-independence-root-minimum/sims/eight-cover-triangle-automaton-agent3.py

All component exact runs completed locally. A preliminary diagnostic incorrectly interpreted the canonical edge bit order as row-major; it was discarded, not used as a certificate. The corrected column-major census gives E=21,T=18 and admits 250 arithmetic paths, all eliminated by the geometric tests above. This correction is essential: automaton nonacceptance alone is not valid for h=3,4. The present theorem does not exclude exteriors containing K4, and gives no upper-bound construction.
