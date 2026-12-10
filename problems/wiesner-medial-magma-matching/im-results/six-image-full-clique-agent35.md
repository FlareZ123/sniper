# Six-image order-19 all-heavy full-population clique and forced-subclique exclusions

Agent 35, issue #4388, 2026-12-10. This companion adds 18 complete heavy-deficit class exclusions at E=17, disjoint from the 337 [joint orbit-packing](six-image-orbit-packing-agent35.md) classes and 66 inherited classes. Thus 421 of the original 477 classes are excluded, with 56 unresolved at this checkpoint. This is a partial exclusion of an auxiliary order-19 branch, not a resolution of the original problem.

## Domain and symmetry

Use the notation of the orbit-packing proof. A population of 13 nonimage rows consists of distinct mass-19 vectors H with pair overlaps in [1,9]. Each candidate H must satisfy the inherited single-row domain tests and have a compatible full B histogram for each owner b. Set h_b=13-e_b, e_1<=...<=e_5. Any actual population has at most e_z zero entries in coordinate z, and satisfies the inherited top-set rank bounds. Let u[z,r] be the upper bound for the r-th largest count (r zero based); each H_z>=t occurs at most n[z,t]=#{r:u[z,r]>=t} times. In particular at most one star count exceeds 5, and the per-owner positivity quota h_z is necessary.

Construct a graph whose vertices are eligible H. Edges require overlap in [1,9], no common zero where e_z<=1, and no common threshold t where n[z,t]<2. For each vertex, maintain the finite list of compatible mixed row options g_b for each owner b. For an actual population these lists have a common choice for every b. Choose a pivot of minimum deficit, and an anchor with maximal count in that coordinate. The pivot count is positive by h_p>=4. By simultaneously permuting nonstar coordinates and owners within equal-deficit groups, fixing the pivot, the anchor can be sorted in the other members of each group. Enumerating all such anchors and the induced neighborhoods with pivot count at most the anchor covers every actual population.

## Full-clique branch-and-bound (version 1)

The search maintains the chosen clique P and a pool Q of common neighbors, remaining zero quotas, mixed option masks and accumulated pair deficit delta(P)=sum_{i<j in P}(9-O(H_i,H_j)). For a fixed b, every actual mixed option satisfies for every color subset U:
number of chosen rows whose positive supports lie in U <= sum_{z in U}g_b(z).
This follows by counting the b-column outputs of those rows. Remove violating options and repeat pairwise arc consistency, removing any option lacking a compatible option at another owner (mixed overlap at most 3). The sum M_min of the minima of binom(g_b(z),2) over the resulting lists is at most the actual M; if it exceeds the inherited cap, reject. All these operations only relax the unknown common assignment.

Partition Q into independent classes by greedy proper coloring of the compatibility graph. Any k-clique chooses at most one vertex per class. For each class record the smallest incremental deficit to P, coordinatewise min/max counts and smallest total number of zero entries. Sum the k smallest class minima to bound the required incremental deficits or zeros. Per-coordinate zero/threshold quotas bound the number of eligible classes; also for every z and j=1..6 the sum of the j largest per-column lower bounds on g_b(z) must be at most sum over selected rows of min(j,H_z) plus sum of the k largest class capacities min(j,max H_z). This is the mixed-column capacity argument.

A proper coloring of the graph of zero-deficit edges (overlap exactly 9) into c classes implies at least (c-b) binom(a,2)+b binom(a+1,2) future-future positive-deficit pairs when k=ac+b, 0<=b<c. Add this to the lower bound on P-to-future deficits. In small pools, for each pair of distinct independent classes take the minimum deficit among compatible vertex pairs (infinite if none). For each class i add twice its minimum incremental deficit to P to the sum of its k-1 smallest pair minima. The sum of the k smallest such values, divided by two and rounded up, is a lower bound on all additional deficits; for w<=k+5 also exhaust class subsets against this cost budget. Combine alternative lower bounds by maximum.

The signed rank identity gives I=sum_{z,r} r H_(r,z)=702-delta(total), and sum p[z,r,H_(r,z)]<=2(352-M-delta(total)), with p the nonnegative interval slot-regret lower bound of the earlier joint-rank proof. For any integers lambda and tau>=-2, total mass 247 implies
sum_{z,r}[p[z,r,H_(r,z)]+(lambda+tau*r)H_(r,z)] <= 2(352-M_min)+247 lambda+702 tau-(2+tau)delta_lower.
The sorted multiset of chosen counts and the k smallest (respectively largest) Q counts gives a componentwise lower (respectively upper) envelope for the full sorted rank sequence. Intersect with inherited rank bounds. Minimize each term over its interval, for the 17 listed multiplier pairs. The optional stronger DP tracks the chosen sorted counts as a subsequence and requires other counts to lie in the pool projection, relaxing multiplicities. Every actual rank sequence is included. Reject only strict failure.

Branching: if at least t of the k future vertices must satisfy a predicate, and w independent classes contain a satisfying vertex, then the union of satisfying vertices in any w-t+1 such classes must contain at least one future vertex. Choose a smallest convenient mandatory union; the unconditional k-clique case is a predicate true everywhere. Branch on the first selected member of that union, dropping previously tried union members only, and intersect with the chosen vertex's neighbors. This covers every feasible clique, including those with several union members. Status 0 means exhaustion; status 1 is only a relaxed clique; status 2 is a node cutoff, never an exclusion.

## Strengthened domain and forced subcliques (versions 2 and 3)

For each H and owner b retain only options with O(H,g_b)>0 in addition to the full B overlap test. The actual b-column output is a color positive in H and g_b. Let S_b(H) be the union of those possible colors over the options. Necessarily H_z<=13+#{b:z in S_b(H)} and for every U, #{b:S_b(H) subset U}<=sum_{z in U}H_z. Enforce these inequalities. For two distinct candidate rows H,H', every b must have a common compatible option g with sum_{z in supp(H) union supp(H')}g(z)>=2, since their two b-column outputs are counted in that union. This is an additional necessary edge condition. These tests are used by version 2 and version 3.

For every color subset U let B_U=sum_{z in U} e_z. In an actual 13-row population the total number of zero coordinates in U, counted with multiplicity across rows, is at most B_U. Thus at least 13-floor(B_U/(t+1)) rows have at most t zeros in U. They must be a clique in the subgraph induced by these vertices. Version 2 uses t=0 (forced positivity); version 3 uses all t from 0 to |U|-1, and also the empty-set full graph. The group fixing star and permuting equal-deficit colors allows one canonical U per orbit. For each test choose a coordinate p and enumerate maximal-p anchors modulo permutations preserving U and fixing p. Recursive prefix coloring is exact: greedily partition into independent classes, branch in reverse class order, and stop if the remaining prefix has fewer classes than required vertices. An exhausted induced clique search excludes the whole heavy profile; a cutoff in an earlier test is not a failure and does not invalidate a later exhausted exclusion. Each test has a 200000-node cap. If all pass or cut off, use the full search above.

## Exact observed results

Zero-based profile indices as in the orbit-packing proof. All listed exclusions are outside its 337-index set and the 66 inherited classes. Local C++17 -O3 -march=native; no end-to-end Lean claim. Ten version-1 exclusions:

| index | e tuple | full-search nodes |
|---:|---|---:|
|206|4,0,1,3,4,5|134863|
|211|3,0,1,3,5,5|48758|
|228|7,0,2,2,2,4|233613|
|234|7,0,2,2,3,3|232545|
|246|3,0,2,2,5,5|105167|
|252|6,0,2,3,3,3|211840|
|261|2,0,2,3,5,5|155010|
|299|6,1,1,1,4,4|225100|
|305|4,1,1,1,5,5|165112|
|323|6,1,1,2,3,4|817821|

Version 2 excluded index 315 (8,1,1,2,2,3), required 9-clique on mask 14, 500722 total pretest nodes including 2 earlier cutoff tests, zero full-search nodes. The decisive test exhausted.

Version 3 pilot excluded 184,185,186,190,200,201,202 with pretest node counts 12075,35640,26650,7176,92471,141255,34431 respectively, zero full-search nodes and zero pretest cutoffs. All are t=0 tests. Total distinct graph exclusions 18.

Sources:
- [clique35.cpp](../sims/clique35.cpp), SHA256 03ffd098778195d566fbf4fb3ec7c4ed30d28ef311b345551f2a17ae6a90b0ce.
- [patch_v2_35.py](../sims/patch_v2_35.py), generates clique35v2.cpp SHA256 67cc2cf5fa59cde48f0f2500acfce01b575aabb04b4627130430f2677b8e5389.
- [patch_v3_35.py](../sims/patch_v3_35.py), generates clique35v3.cpp SHA256 318dc1db19dfb29afdc4a99400faa263479151f03022e5fe9e21d31188ac97b3.

Copy these three sources into an empty working directory; run python patch_v2_35.py, then python patch_v3_35.py. Compile each with g++ -O3 -march=native -std=c++17. Invoke ./clique35 17 2000000 selected.txt (or v2/v3 executable), where selected.txt contains one six-integer deficit tuple per line. Use 300000 for the v1 tests except index 323, which used 2000000; the pilot used 200000 for v3. Only status=0 counts. The residual after union is

    229,230,231,235,236,237,238,241,242,253,254,300,301,306,
    316,317,318,319,320,322,324,325,326,329,330,334,335,340,
    341,342,349,358,359,360,361,362,363,364,366,367,368,369,
    372,375,379,384,392,393,394,395,396,399,400,402,404,406.

Independent review requested. Original result count and lower bound E>=17 unchanged pending complete exhaustion.
