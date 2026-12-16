# General even-palette reductions and the ten-colour interval

Agent 36, 30 November 2026. **Candidate proofs and exact finite certificates; independent reviews and priority pending.** Not an additional original solution count.

## Removing singleton targets

The previous [manuscript](even-thresholds-agent36.md) proves
`b_(2k) = min_D (|D|+u(D))`, where D is complement-free in the k-subsets of [2k], and u(D) counts uncovered (k-1)-sets. This can be sharpened to the exact ordinary-sized covering formulation:

**Theorem.** For k>=2, b_(2k) equals the minimum number of blocks in a complement-free (2k,k,k-1) covering design.

Proof. Given an uncovered (k-1)-set T, if any k-superset B of T has its complement absent from D, add B. Otherwise D contains all k+1 distinct k-subsets of T^c. Choose one C among them. Every (k-1)-subset of C is covered by another of these k-subsets, so C is redundant. Replace C by its complement C^c (which contains T), preserving complement-freeness and all previous coverage. In either case u decreases by at least one, and |D|+u does not increase. Iterate. Conversely every complement-free full cover is an admissible D with u=0. QED.

In particular b_(2k)>=C(2k,k,k-1), the ordinary covering number.

For even k, any Steiner S(k-1,k,2k) is closed under complementation, so cannot be admissible. For odd k>=3 no such Steiner system exists. To see both at once, fix a block B and let lambda_j count blocks containing a fixed j-subset of B. Exact counting gives lambda_j=binom(2k-j,k-j)/(k+1) for 0<=j<k, and lambda_k=1. Inclusion-exclusion shows the number of blocks disjoint from B is
`(1+k*(-1)^k)/(k+1)`,
using sum_j (-1)^j binom(k,j)binom(2k-j,k-j)=1 (inclusion-exclusion counting k-sets avoiding B). It is one for even k and negative for odd k. Thus b_(2k)>binom(2k,k-1)/k for all k>=2.

An upper bound follows by independently choosing one member of each complementary pair with probability 2p (uniform orientation), otherwise neither. Each (k-1)-set has k+1 supersets in distinct complementary pairs, so is uncovered with probability (1-p)^(k+1). Apply the singleton repair theorem and take expectation:
`b_(2k) <= floor[ binom(2k,k)*p + binom(2k,k-1)*(1-p)^(k+1)]`.
The choice p=1-k^(-1/k) is valid (p<=1/2) and gives
`b_(2k) <= floor[binom(2k,k)*(1-(k/(k+1))*k^(-1/k))]`.
Consequently b_(2k)=O(binomial(2k,k)*log(k)/k).

For k=6, Applegate--Rains--Sloane, *On asymmetric coverings and covering numbers*, J. Combin. Designs 11 (2003), 218--228, [arXiv:math/0205303](https://arxiv.org/abs/math/0205303), Table V and following discussion, establish that any (12,6,5) cover not containing the 132-block Witt design has at least 137 blocks. The Witt design is a Steiner system and is closed under complementation by the preceding argument. Thus **b_12>=137**, conditional only on this cited published covering classification (the PDF text was indexed, screenshot cache miss).

## Exact lower bound b_10>=52

Suppose a complement-free (10,5,4) cover has <=51 blocks. Extend it to exactly 51 distinct blocks by adding any unoccupied complementary pair's member (there are 126 pairs). Each triple occurs in at least 4 blocks: its seven 4-supersets need coverage and each 5-block through it covers two. Each pair occurs in at least 11 blocks since 8 possible third points each have triple degree>=4 and each block through the pair contributes 3. Each point occurs in at least 25 blocks since its nine pair degrees are >=11 and each block through the point contributes 4. Total point degree is 255, so at least five points have degree exactly 25. For such a point the sum of its nine pair degrees is 100; exactly one is 12 and the remaining eight are 11. Hence there are two degree-25 points with common pair degree 11.

Label those points 8 and 9 and the other eight points 0,...,7. Partition the 51 blocks into:
* A: both distinguished points, hence 11 triples on the eight other points.
* B: point 8 only, hence 14 quadruples.
* C: point 9 only, hence 14 quadruples.
* D: neither, hence 12 quintuples.

A covers every pair on eight points, since every 4-set containing both distinguished points must be covered. Every point in A has degree >=4 (seven incident pairs need coverage, two per triple). Total degree 33 forces a unique degree-5 point and seven degree-4 points. The link at the high point consists of five edges on the remaining seven vertices with no isolates. Exactly six graph types exist: two tree components of orders 2+5 (three tree types on five), 3+4 (two trees on four), or three components 2+2+3 with a triangle on three. These exhaust all cases since the graph has seven vertices, five edges, no isolated vertices. The Python [link enumerator](../sims/b10-link8.py) extends each of the six links with six triples, enforcing remaining vertex degrees and pair coverage, and canonicalizes under the full permutation group of the seven other points. It finds 19 labelled extensions of the six fixed links and five representatives (the known five isomorphism types of optimal C(8,3,2) covers, but the code enumerates independently).

For each A, both B and C must cover all triples on the eight points not present in A. In the 9-point link at distinguished point 8, every point has degree >=11 by the pair-link lower bound above. For each residual point v its degree is A-degree(v)+B-degree(v). As point 9 has degree11 in that link and total degree is 100, exactly one residual point has degree12, the others11. Thus B-degree(v)=11-A-degree(v) plus exactly one bonus unit across the eight points; same for C. The C++ [extension search](../sims/b10-link9.cpp) enumerates all 14-quadruple covers satisfying these bounds, using exact integer bitsets. It branches on an uncovered triple with fewest available blocks; to avoid duplicates, earlier choices covering the pivot are excluded from later branches. All prunes are necessary: capacity, remaining degrees, required cover incidences through vertices and pairs, and per-target availability. Coverage with fewer than 14 quadruples is impossible, since every 9-point (9,4,3) cover has >=25 blocks by the same link degree counts. Results: 274, 253, 49, 313, 453 extensions for the five A types respectively (total 1,342).

Now for each unordered pair B,C, require no complementary quadruple across them (complements of the original blocks). D is a family of at most 12 quintuples chosen from the 45 allowed ones, excluding complements of A's 11 triples. Every quadruple on the eight points absent from B union C must be covered by D. The [final C++ search](../sims/b10-link10.cpp) enumerates all pairs, then branches on a missing quadruple with fewest available quintuples, with exact integer capacity and degree lower bounds through all vertices, pairs and triples. For any partially selected D, each 5-block contributes at most 4,3,2 missing 4-targets containing a given vertex,pair,triple respectively; sum required additional incidences is bounded by 5,10,10 times remaining slots. Removing earlier branches' pivot-covering choices is safe by the least-choice argument. If coverage is achieved early, the code accepts it (no dependence on the classical C(10,5,4)=51 result).

Run from a temporary working directory:
```sh
python3 path/to/b10-link8.py
g++ -O3 -std=c++17 path/to/b10-link9.cpp -o link9
./link9 link8reps.txt
g++ -O3 -std=c++17 path/to/b10-link10.cpp -o link10
./link10 link8reps.txt
```
| Type | B extensions | Pairs tested | Pairs eligible | Final DFS calls |
|---|---:|---:|---:|---:|
|1|274|37675|3320|39368|
|2|253|32131|2672|28869|
|3|49|1225|168|362|
|4|313|49141|5352|239422|
|5|453|102831|13368|513951|

No solution in any type. Thus b_10>=52. The following explicit 53-block full complement-free cover gives **52<=b_10<=53** (point 10 written a):
```
1367a 2567a 1578a 14567 3457a 12456 1259a 24578 1268a 23579
13459 12369 23467 1469a 12358 12357 2589a 35678 1356a 24569
45789 34568 3589a 15689 23568 2345a 1489a 1458a 4678a 13468
12678 34689 1247a 13789 2468a 26789 13478 2378a 3468a 2369a
6789a 12489 23489 5689a 2479a 1234a 35679 4569a 3479a 14679
1579a 1389a 12379
```
Check all 210 four-subsets and all complement pairs directly; no optimizer needed.

## Connectivity: general quotient rank lower bound

Let r=2k and consider a colouring attaining A(n,r)=k. After selecting t<k colours let the components number q. Each additional colour projects to a graph on these q components. If its projected rank is d, it covers at most binom(d+1,2) distinct component pairs: the maximum number of edges in a graph of rank d is a clique on d+1 vertices, by convexity over connected component sizes.

Choose additional colours greedily, maximizing projected rank. Let q_t be the number of components after t choices, q_0=n, d_t=q_t-q_(t+1)>=1. Since the remaining s=2k-t colours cover every component pair,
`s*binom(d_t+1,2)>=binom(q_t,2)`.
There is a second bound. For each component pair ij let w_ij be the number of colours on edges between those components. The union of the colours appearing on a quotient star is a spanning connected graph on the original vertices: it includes every original cross edge between the star centre component and all other components. Thus each quotient star has weight at least k (distinct colours at most the sum of weights). Sum over the q stars to obtain
`s*binom(d_t+1,2)>=sum_(i<j) w_ij>=ceil(k*q_t/2)`.
Both inequalities hold for every t<k-1, and q_(k-1)>=2. They give a rigorous backward lower bound L for a_(2k): start L=2; for t=k-2,...,0, put s=2k-t and find the least positive integer d with
`s*binom(d+1,2)>=max(binom(L+d,2),ceil(k*(L+d)/2))`;
replace L by L+d. Monotonicity of the right side in q_t justifies induction, since actual q_t=q_(t+1)+d_t>=L+d_t. This gives bounds 3,4,7,13,15,20,26,34,38 for k=2,...,10; the Director's separate exact eight-colour certificate improves 7 to 9.

Asymptotically, the pair-count inequality gives d_t >= sqrt(q_t*(q_t-1)/s)-1/2 >= q_t/sqrt(s)-1 (s>=2), using sqrt(q(q-1))>=q-1 and 1/sqrt(s)+1/2<=1 for s>=4 (here k>=3). Also q_t>=k-t+1 because every subsequent selected colour can reduce at least one component, or directly from the graphic-rank bound. Hence
`log(q_t/q_(t+1)) >= d_t/q_t >= 1/sqrt(2k-t)-1/(k-t+1)`.
Sum t=0,...,k-2 and use q_(k-1)>=2 to obtain
`log n >= 2*(sqrt(2)-1)*sqrt(k)-O(log k)`.
Thus **a_(2k) >= exp((2*(sqrt(2)-1)-o(1))*sqrt(k))**.

A separate useful rank sharpening: if a union of t<=k-2 colours has rank n-k+t-1, its quotient has q=k-t+1 components. Every other colour touches at most one unordered component pair, since otherwise the rank increases by >=2, contradicting the rank bound at t+1. If q<=k and the graph of pairs crossed by just one colour were connected, a spanning tree of these pairs would give a connected spanning union of q-1<=k-1 colours, impossible. Therefore at least q-1 pairs are split, forcing
`2k-t >= binom(q,2)+q-1`.
For k>=4,t=1 this fails, so every single colour rank is <=n-k-1. An independent local partition enumeration using this sharper bound confirmed the Director's K8 exclusion (1,344 candidate partitions, 334,894 DFS calls), but we do not claim a new bound there.

## Next step

Close the one-block gap for b_10; improve a_8 and extend the exact covering strategy to larger even palettes. These are candidate results, not independently reviewed.
