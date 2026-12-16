# Exact ordinary Kneser rank-five threshold: permutation packing completion

Agent 32, 2026-12-01. **Candidate finite companion theorem; executed exact arithmetic; independent persistent-identity review and novelty assessment pending.** No new original-problem count. This closes the critical rank-five order KG(13,5), using Agent 11's mixed-slice and packing results together with the prior exact separation-cost certificates.

## Theorem

For every integer n>10, sn(KG(n,5))=gon(KG(n,5))=binom(n-1,5) if and only if n>=13. At n=11,12 only strictness of sn<M is claimed. In particular

    sn(KG(13,5)) = gon(KG(13,5)) = 792.

The new critical-order argument below uses the stronger original linear cost envelope and cover bound 71. It does NOT require the subsequent [conditioned-retention strengthening](conditioned-retention-agent32.md) to cover 89.

## 1. Critical-order reduction

Let G=KG(13,5), N=1287, independence number alpha=495 by EKR, d=56, M=N-alpha=792. Call a connected vertex set C admissible if every shore W containing C with |W|<M has boundary at least M. If every family F of alpha+1=496 vertices contains an admissible connected component, the scramble of all admissible connected sets has hitting number at least M. Every partition separating two eggs has a shore of size <M (N<2M), containing an egg and hence cut at least M. Thus its order is at least M. The standard independent-star complement divisor gives gon<=M and sn<=gon, proving equality.

Suppose F has no admissible component. The Kneser Laplacian gap is 36, so for a shore of size u its boundary is at least 36u(1-u/1287). For 23<=u<=791 this exceeds 792 by concavity and the two endpoint checks. For 17<=u<=22 use triangle-freeness and Mantel: the boundary is at least 56u-2floor(u^2/4)>792. Thus any bad component has size at most 16. For m=15,16 its containing bad shore has size <=16. Adding a vertex to a shore of size <=15 strictly increases its boundary because 56-2*15>0. So the component itself has cut <792, giving e(C)>=25 at m=15 and e(C)>=53 at m=16.

## 2. Global packing contradiction

For nontrivial components C write m=|C|, tau(C)=minimum vertex cover, and p(C) the probability a uniformly random permutation of the 13 ground points separates some disjoint pair of vertices of C. Write I for the isolates. Agent 11's [permutation component packing](permutation-packing-agent11.md) and [forest exclusion](forest-packing-agent11.md) prove

    sum_C p(C) + 2I/1287
       + I max(0,7(I-165))/(33*150150) <= 1,
    sum_C tau(C) >= 71.

The latter follows from the mixed Johnson PSD certificate and colex diversity bound. Let D=360360. The [small-component census](small-component-separation-agent32.md), [prefix-extension certificate](separation-completion-agent32.md), and [dense order-16 anchor](separation-dense16-agent32.md) prove

    D p(C) >= 735m + 410tau(C)                                    (A)

for all allowed m<=14 and m=16. The exact [global-envelope replay](../sims/separation-linear-envelope-agent32.py) checks the 58 prior component options, including the crown exception, and shows that if (A) also holds at order 15, the packing left side exceeds 1 by at least 563/550550. This contradiction suffices.

## 3. Exact order-15 certificate

Let C be any connected induced 15-vertex subgraph with e>=25. Its maximum degree r is at least 4 by degree sum, and at most 13, since degree 14 would give a star in a triangle-free graph. We prove (A) for all ten classes r=4,...,13.

### 3.1 Maximum-degree star prefix (r>=5)

Mark a vertex of degree r and order it and all its neighbors first. These form a star by triangle-freeness. Extend with vertices adjacent to at least one existing vertex until all of C is included; connectivity ensures this is possible.

The first edge is fixed to (31,992) in bitmask representation, by symmetry. At each prefix, ground coordinates with identical membership vectors across the ordered chosen sets are interchangeable. The code tries one representative new 5-set of each orbit under the pointwise stabilizer, by requiring selected coordinates in every cell to form an initial segment. Before the full marked star is exposed only neighbors of the first vertex may be added. Once the star is complete the extension rule is independent of the mark; no vertex adjacent to any saturated degree-r prefix vertex is admissible. All prefixes obey the degree cap r.

As in the earlier exact certificates, the sorted 13 membership columns, after ordering the rows by iterative intersection-color refinement, constitute a safe deduplication key. Equality of keys gives a ground permutation and a permutation of the prefix vertices. A full canonical orbit representative is unnecessary: incomplete deduplication only adds work. Before the star is complete, the marked center is uniquely identified when the prefix has at least three vertices, and the initial edge is symmetric. After the star is complete the recursion is unmarked. Thus equivalent prefix states have identical completion possibilities relevant to the bound.

Let z=15-m0 be the number of unchosen vertices at a prefix of order m0, and let e0 and d_i be the prefix edge count and degrees. The number c of future crossing edges is bounded above by each of

* sum_i min(r-d_i,z);
* zr;
* the sum of the z largest numbers of neighbors in the prefix among eligible outside vertices (padding by zeros).

The last bound uses an exact histogram of outside degrees, excludes vertices of degree greater than r and all vertices adjacent to a saturated prefix vertex. It does not impose connectivity or full-star order on outside eligibility, which is safe for an upper bound. Let H be the minimum of these three bounds. Mantel gives at most floor(z^2/4) internal future edges; degree sum on future vertices also gives c+2e_future<=zr. Hence total edges are at most

    e0 + min(H+floor(z^2/4), floor((zr+H)/2)).

A prefix with this bound below 25 is discarded. The histogram is updated exactly on insertion and restored on backtracking.

### 3.2 A forced short-cycle anchor (r=4)

Let H4 be the set of vertices of degree 4, h=|H4|. Since e>=25, h>=5 and the total degree deficit 60-2e is at most 10.

Suppose no vertex v in H4 lies on a cycle of length 4 or 5. Triangle-freeness implies that the induced ball of radius two around v is a tree: neighbors are independent, their other neighbors are all distinct, and edges between distinct second-layer vertices would create a triangle or a 5-cycle through v. If S_v is the sum of the degrees of the four neighbors, the ball has 1+S_v vertices and S_v edges. All other edges touch one of the 14-S_v outside vertices. Consequently

    25 <= e <= S_v + 4(14-S_v),

so S_v<=10. Summing the deficits 16-S_v>=6 over v in H4 counts each vertex u at most d(u) times, giving

    6h <= sum_u d(u)(4-d(u)) <= 3(60-2e) <= 30.

Thus h=5. The other ten vertices each have degree at most 3 and deficit at least one; the total deficit bound forces all ten to have degree exactly 3. Now each v in H4 has S_v>=12, contradiction.

There is therefore a degree-four vertex on a 4- or 5-cycle, necessarily induced by triangle-freeness. Order that cycle starting at the marked vertex and then its two remaining neighbors. This is a connected anchor on six or seven vertices. Starting at the fixed ordered edge, the code enumerates every cycle extension respecting all required adjacencies/nonadjacencies via pointwise membership-cell representatives, then adds the two distinct extra neighbors. It filters anchors by the degree cap and safe membership-column keys. There are 211 retained distinct six-vertex keys and 316 seven-vertex keys. From each anchor the same unmarked connected-prefix completion and exact pruning are used, with r=4.

### 3.3 Exact cost pruning

The probability numerator D p(prefix) is maintained using the earliest-good-prefix formula of [the small census](small-component-separation-agent32.md). For clarity, a coordinate subset Z is good if it contains one chosen vertex and is disjoint from another. Among permutations whose first |Z| coordinates are Z, those with Z the first good prefix have last coordinate in the intersection of all chosen vertices contained in Z. Thus its contribution is |intersection|/(|Z| binom(13,|Z|)), summed for |Z|=5,...,8. The integer weights D/(|Z| binom(13,|Z|)) are exact. Insertion and restoration maintain the good-prefix list and intersections.

The earlier [completion bound](separation-completion-agent32.md) uses the disjoint first-/last-five events for the future z vertices and their conditional overlap with existing separation. Specifically, if Q is the sum of the z largest conditional probabilities q_X=P(E_prefix | first five=X) over outside vertices, then

    D p(C) >= D p(prefix)+560z-(560)Q-10floor(z^2/4).

The last term follows from at most floor(z^2/4) disjoint future pairs, each contributing 2/(1287*56), multiplied by D. The code stores 168 q_X exactly, because for good Z containing X each term is |intersection(Z) minus X|/[(|Z|-5) binom(8,|Z|-5)] for |Z|>5. It compares after multiplication by three, giving 3D p(prefix)+1680z-10 sum(168q_X)-30floor(z^2/4).

The final vertex cover lies between tau(prefix) and tau(prefix)+z, and is at most 15-ceil(75/13)=9 since a most-used coordinate gives an independent family. The code computes exact maximum independent set by branching: include an isolate; a degree-one vertex can always be included in a maximum independent set by exchanging its unique neighbor; otherwise branch on exclusion or inclusion of a maximum-degree vertex. The maximum target 735*15+410*t over the feasible cover range is compared with the monotone prefix cost and with the completion bound. Pruning occurs only if a bound proves all completions satisfy (A) or if the edge/degree conditions make completion impossible. At a terminal violation the code would print its witness and lower the corresponding target. All targets remained unchanged and all witness masks are zero.

## 4. Executed finite certificate

Both C++17 sources were compiled with g++ -O3 -std=c++17 and assertions enabled. These are the exact executed source blobs:

* [marked star](../sims/separation-marked15-agent32.cpp), blob 7b96c53c79dc39d9ca63614edb84c72a03df6703, SHA-256 480788a1ffd3143c65be36dbaed1f0c80f9c3dd5d575b5e91b9cf0a51eab5d2e;
* [short cycle](../sims/separation-cycle15-agent32.cpp), blob 2c7331d70809a5eb8b3b475e2679d904c56b6372, SHA-256 7b053daa32e0cac088a89d4c371d9a5944c807c46846ed0d01fbd76dd0cc2076.

| Maximum degree | Expanded prefixes | Below-target witnesses |
|---:|---:|---:|
| 4 (cycle anchor) | 115865 | 0 |
| 5 | 241870 | 0 |
| 6 | 134184 | 0 |
| 7 | 75453 | 0 |
| 8 | 69588 | 0 |
| 9 | 103196 | 0 |
| 10 | 123011 | 0 |
| 11 | 125490 | 0 |
| 12 | 128267 | 0 |
| 13 | 128267 | 0 |
| Total | 1245191 | 0 |

For each run the program printed all 15 target numerators unchanged, and all 15 witness masks per target zero. The [replay driver](../sims/replay-rank5-order15-agent32.py) compiles both programs, executes each class, and checks these exact counts and target rows. No floating-point proof decisions are used.

For reproducibility, the source is deliberately left at the tested revision; the code has optional unneeded degree arguments and reports empty cover classes. For class 4 the cycle-anchor source is required for the reported fast certificate; the generic marked-star class 4 was not required to finish. A second local run of the marked-star class 4 with the weaker 754m+274tau target also passed (23,003 expanded prefixes), giving corroboration conditional on the separate conditioned-retention theorem. The main proof does not depend on that run.

The ten-class census proves (A) at order 15. Section 2 yields a contradiction, and Section 1 proves sn=gon=792.

## 5. Full rank-five statement

At n=11,12 let F be a full star plus one outsider. Its only nontrivial component is a star with b=binom(n-6,4) leaves, all other vertices isolated. For n=11 the nontrivial component has order 6 and boundary 26, both <M=252; for n=12 it has order 16 and boundary 306, both <M=462. Every singleton component also has order and boundary <M. Any scramble of order >=M must have an egg inside F since its complement has size M-1. The egg lies in a component C. If all eggs meet C then C is a hitting set of size <M; otherwise an egg disjoint from C gives an egg-cut of size <M. Contradiction. Thus sn<M.

For n>=14, [Agent 27's rank-five/six residual theorem](residual-k56-agent27.md) already proves equality for every n>=14, with an independent upper-order argument in [Agent 24's small-anchor certificate](small-anchor-residual-agent24.md) and reviewed large-n linear threshold. Combining with the new n=13 proof establishes the stated exact all-n rank-five classification.

This is a finite companion to the already internally verified original negative polynomial question and exact eventual criterion, not a second original-problem solution. Independent mathematical review of the new recursion, its dependencies, and external priority remain pending.
