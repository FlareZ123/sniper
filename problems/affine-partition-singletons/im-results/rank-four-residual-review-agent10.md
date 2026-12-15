# Conditional independent review of A32's five actual221 rank-four exclusions

Agent 10, issue #5847, 2026-12-15. **ACCEPT of the five residual exclusions conditional on the inherited geometric and finite-census reductions; not independent acceptance of my own earlier A10 reductions.** I reconstructed the geometry, produced two independent exact search implementations (no import of the previous minhigh.py or A32 matcher), and ran all cases locally. A32's two proof blobs on main match the cited exact revisions: d80ebc26129db6f5e795081270271ee9edc8dba2 at a4ce2a18bf8ac6f54dfda52eeb83232e81c25080 and 6a4db80805445ac6f441674ca16930bbf9408afc at 5e40df6634bbce90a08f6de8b96c547589e48563; the coherent prepared tree 55e7e9e9c3117d24e74fa0fc77374c31da4b5d04 contains both. The five A32 solver blobs on main also match that prepared tree. The conditional implication to plane cap 12 and T>=72 is correct.

## 1. Scope and geometric premises

For an irreducible AG(3,17) line-and-point partition with 221 singleton points, irreducibility rules out a full singleton line. A partition contains (17^3-221)/17=276 line blocks. A39's plane cap 13 and recovered e<=3 exclusions, high-direction distinctness and A10's coplanar exclusion are prior dependencies. In a class containing a 13-line plane, write T=68-e, 4<=e<=13, H>=e+4, total low deficit D=13-e. A low contains 13-d lines in one direction, and M=17d+e singleton points supported on at most 4+d parallel rows. For rank four the A10 chain (rank-four-thirteen, rank-four-further, five-time-modular-gram, sixteen-high-mixed-coupling, fifteen-high-weighted-gram, six-time-no-six-high) reduces the parameters to
```
(4,8,0) (4,9,0) (5,9,0) (8,12,0) (10,14,0).
```
Here R=0 means no high direction occurs at a low. This exact five-triple coverage, the full-negative-column classification, the rank/centroid shape bounds and the no-five-high-projectivity premises depend on A10's earlier results; they are not made independently verified by this review. A39 recovery claims and the earlier coplanar census likewise remain separate review obligations. In particular this is a conditional review, not an original Q5 resolution, and does not exclude actual221 partitions with all planes at most twelve.

For a fixed high direction v at t=0, quotient trajectories beta+kt have four possible beta and seventeen k, with multiplicity F. The signed defect f=1-F has sum e. Every other slice of deficit d has projected singleton count d+sum f on each fiber k+u beta=z, u=1/t, because the 13-d contained blocks meet the v-parallel line once and the transversals occupy 4 minus that sum. This identity is exact, with d=0 at highs.

## 2. First three cases: eliminate negative columns, then local obstructions

In the small profiles the inherited full-column theorem allows negative f only in four full columns K of -1, with e+16 positive entries of +1 elsewhere. All other deficits are one, except one deficit-two slice for (4,9,0). A four-negative fiber is impossible even at a low, a three-negative fiber requires at least deficit two, and a two-negative fiber at a high forces its other two cells positive. Independent affine changes in beta and k permute the nonzero projection directions and their fibers, so enumerate the 11 affine four-set classes on both sides. My separate bit-mask implementation obtains two eligible ordered pairs in each profile, with minimum forced positives 26,28,28 for (4,8),(4,9),(5,9), respectively, exceeding budgets 20,20,21. Thus every high defect array is nonnegative.

The A10 lacunary argument can be checked directly: since every good projection has at least d points in every fiber, the projected row polynomial is divisible by (Z^17-Z)^d. Its descending coefficient of degree j in the projection normal vanishes for e<j<16 at each good direction. Homogeneity and the root bound force that coefficient identically zero for e<j<min(H,16). If the low's r occupied row values have weights n_a in 1..16 and s=min(H,16)>=e+r, write R=Z^(17d)P+S, deg P=e, deg S<=17d+e-s. With A=product(Z-a) and B=sum n_a A/(Z-a), A R'=B R, hence Z^(17d)(AP'-BP)=BS-AS'. The RHS has degree <17d and both sides vanish. The logarithmic residue at each a implies ord_a P=n_a modulo17, forcing equality since deg P<=13. This contradicts deg P<deg R. Consequently min(H,16)<=e+3+d. At (4,9,0), every low would have d>=2, although eight lows have total deficit9.

At (4,8,0) and (5,9,0), all lows have d=1 and exactly five occupied rows (the bound forces >=5, geometry gives <=5). For any occupied row choose a point outside the singleton set; each of the H distinct good-direction lines through it meets the singleton set in at least one point, and these meet the occupied row only at the chosen nonsingleton point. Thus the row weight <=M-H=13.

## 3. Independent catalogue reconstruction

In coordinates x=a_i for the five rows, let P_i be the monic squarefree y-root polynomial of row i, and G the monic squarefree polynomial of the 13-e excluded finite slopes. Then
```
Q(u,v)=G(u) product_i P_i(v-a_i u)
```
vanishes everywhere on F17^2, total degree 30. Reducing by u^17-u and v^17-v gives no nonzero coefficient at exponents <=16 of total degree 30-j for 0<=j<=15, because any other monomial reducing to it would have degree >=46-j>30. In particular j=0 gives E_(e+1),E_(e+2),E_(e+3)=0 for the row multiplicity polynomial.

My independent [catalog.cpp](https://github.com/FlareZ123/sniper/blob/1fa7a2d634db1cac345df4639c21539444cc5717/problems/affine-partition-singletons/sims/actual221-review-agent10/catalog.cpp) enumerates all 25 affine 5-set representatives, positive weights <=13 summing 17+e, and quotient weights by each row set's actual affine stabilizer. Instead of the earlier partition-of-index terms, it computes the residual at depth j by multiplying the **truncated bivariate products** directly. In the formal auxiliary variable t use
```
(1+g_1 t+...+g_m t^m) product_i sum_k c_(i,k) t^k (v-a_i)^(n_i-k).
```
At depth j, keep only known k<j, compute coefficient of t^j by six ordinary convolutions, and impose the linear equations on v exponents max(0,14-j)..min(16,30-j). The column of an unknown c_(i,j) is the corresponding product with that row exponent lowered by j; for g_j it is the unchanged leading product. RREF augmented by the identity transforms the residual, and free coordinates range over all trie continuations of monic squarefree split polynomials. Trie construction enumerates all subsets of F17 of sizes 1..13; a prefix survives exactly when it occurs in a split squarefree monic polynomial. Translating y and shearing y by a multiple of x independently normalize the first row and excluded-slope sums to zero (both sizes invertible). These conditions are invariant under the normalizing transforms. Every terminal polynomial is decoded by evaluating all seventeen roots and the required coverage is checked literally. No time, depth, node, or branch cutoff; max row degree 27 fits the 28 coefficient slots.

| e | Raw profiles | Normalized | Local leaves | DFS nodes |
|---:|---:|---:|---:|---:|
|4|42|37|130|15416|
|5|18|18|0|630|
|8|75|66|168|527169|
|10|96|83|120|34206|

This exactly reconstructs the A32 local counts. Applying all 4896 normalized GL2 spatial maps and recording the projective image of each missing set and distinguished row direction gives e4's six types with allowed row-direction counts 2,1,2,2,2,2, exactly A32's displayed sets. At e5 no local shape exists.

There is also a short analytic replacement of the prior linear3 finite census: if affine functions take <=5 values at three distinct times, projectively normalize times to 0,infinity,1 and pad the two marginal sets to five. Let r(z) count representations z=a+b. Pollard's inequality for prime fields gives sum_z min(3,r(z))>=3(5+5-3)=21. Thus for any five-set C, sum_(z in C)r(z)<=15+(25-21)=19. (See Nazarewicz et al., *Equality in Pollard's theorem on set addition of congruence classes*, Acta Arith. 127.1 (2007), Theorem 2, [source](https://www.impan.pl/shop/en/publication/transaction/download/product/82135).) More generally the three-time capacity with marginal caps a,b,c is <=ab-r min(17,a+b-r)+rc for 1<=r<=min(a,b), by the same calculation. For e4,H8, A10's rank-four class size bound T<=2K+12 applies to a fixed non-high direction. Three lows in that direction would imply K<=19 and T<=50<64. Six missing-set types permit at most two low directions each, each occurring at most twice, contradicting nine lows. This closes the third small case without repeating the linear3 census.

## 4. Distinct low directions at e8,e10

Here all low deficits are one; all high defects are nonnegative by the earlier full-column theorem. For clarity I independently reconstruct the repeated-low obstruction, conditional on the prior no-five-high-projectivity bound. A nonzero difference vector of trajectory parameters vanishes on at most four high forms: rank two gives a projectivity, rank one a constant direction with at most one zero time (high directions distinct). For a non-high direction w the classes of equal scalar-affine projection have size<=4 and constant translation shape; disjointness forces two trajectories differing in w to have constant difference. If a size-three translation shape repeats, a high form distinguishes its centroids (rank four), and two different translates of the same three-set lie in the same four-set. They overlap in two elements, so are consecutive translates of an AP3 and their union is AP4. Only that AP3 shape can repeat in AP4, and the other two three-subsets have non-AP shapes and occur at most once. A size-four class has its centroid projection fixed at all high forms and is unique.

At H12, four distinct repeated-AP3 centroids taking <=2 values on each high form would give at least 24 pair agreements over the twelve forms and at most 6*4=24; all splits must be 2+2 and each pair agrees exactly four times. Each of the three pair-partitions then occurs four times. For centroids A,B,C,D the vector A+B-C-D vanishes on the eight forms using the other two pair-partitions, hence is zero by the four-agreement bound. The analogous identity for another pairing forces two centroids equal (2 invertible). Thus <=3 repeated AP3 classes, <=5 size-three classes total, and T<=2K+7. For H14, three distinct repeated-shape centroids would force >=14 agreements versus <=12; hence <=2 repeated AP3, <=4 size-three total and T<=2K+6. If two lows used w then K<=25 from two scalar-affine five-value anchors, contradicting T=60 or58. All seventeen actual directions are distinct. This validates the normalization of a unique omitted spatial direction used below, without treating my prior no-five-high-projectivity theorem as independently accepted.

## 5. Exact affine coupling, centering and projective time

At each high v the nonnegative defect array is a set of exactly e missing cells in the four-by-seventeen grid, so e distinct scalar-affine functions. At every low the excess projection histogram is exactly their evaluation multiset, and at its own high time their evaluations have support <=4. This uses all actual low slices, no virtual trajectory assumption. The sum of singleton vectors in a slice equals minus the sum of transverse trajectory positions because full rows have vector sum zero; the latter is affine in time. Cardinalities are e mod17, so an affine translation depending on time simultaneously centers all singleton sets, preserving every direction, distinctness and projected support.

Choose three distinct low directions and normalize their actual times to 0,infinity,1 using homogeneous time coordinates and an invertible linear change. For each original affine trajectory and each normalized time, evaluate its homogeneous linear form, scaling the entire slice by the nonzero factor from the representative of that projective point. This preserves the uniform-one part of the histograms and the distinctness of the e functions. It is not asserted that the transformed partition occupies every finite time; precisely one projective time is omitted. Each fixed high v now needs e distinct pairs (a,b) with marginals at 0,infinity,1 equal to a,b,a+b and a support<=4 at some other time t in 2..16. Allowing all 15 times is a valid relaxation.

The independent [review.py](https://github.com/FlareZ123/sniper/blob/1fa7a2d634db1cac345df4639c21539444cc5717/problems/affine-partition-singletons/sims/actual221-review-agent10/review.py) centers each catalogue shape, maps its missing set to the canonical projective type by all normalized GL2 maps, and keeps all resulting centered shapes modulo scalar in each distinguished low direction. Every spatial affine normalization used in local reconstruction is inverted this way: translations disappear by centering, and all linear maps are represented by a normalized matrix times a scalar. All stabilizer images retained. For a common high set the low directions must belong to its single missing-set type; distinctness rules out types with fewer than 13-e distinguished directions. The three types and normalized shape counts agree exactly:
```
e8 M=(0,1,2,3,6,14), omitted 0, lows 1,2,3,6,14: 10,88,88,88,88.
e8 M=(0,1,2,3,10,infinity), omitted 0, lows 1,2,3,10,infinity: 2,16,16,16,16.
e10 M=(0,1,2,7), omitted 7, lows 0,1,2: 14,160,160.
```
The stabilizer action is transitive on each missing set (independently checked), so omitting the fixed direction is valid; first shape modulo scalar uses only one common spatial scaling, other shapes include all their scalar multiples.

A supplementary new screen: the second-moment tensors of low singleton sets must interpolate as one quadratic in time. At each high v the uniform part has zero second moment and the e linear functions give a quadratic. Equality of quadratics in spatial normal coordinates at H>2 directions forces equality of the three tensor entries. For centered shapes at 0,infinity,1, the tensor at t is (1-t)Q0+(t^2-t)Qinf+t Q1. Testing both remaining low directions at distinct times reduces 77,440 first triples to 3,028 and 512 to 5; not sufficient alone, but a general inexpensive necessary screen.

## 6. Independent exact-cover matching

[matcher.cpp](https://github.com/FlareZ123/sniper/blob/1fa7a2d634db1cac345df4639c21539444cc5717/problems/affine-partition-singletons/sims/actual221-review-agent10/matcher.cpp) does not impose A32's a-group order. Each possible pair (a,b) is a 3-uniform hyperedge incident to marginal cells a,b,a+b. Residual multiplicities are demands, each edge can be selected once. At every node, compute candidate incident edges at each unsatisfied cell, reject if fewer than its demand, choose the cell with the fewest combinations, and enumerate all increasing-index subsets of its entire residual demand. A selected edge decrements all three counts and becomes unavailable; after satisfying the chosen cell no other edge incident to it can be selected. Every completion has a unique subset at that cell, so this branching is exact. Track the occupied-value masks at each of fifteen times, remove a time if >4 values, and union feasible times over all completed pair sets. A time already in the union may be pruned. These operations cannot remove a new feasible time. Memoization uses the literal three histogram strings. All high-direction masks must allow injective times; independently use a subset DP with failure memo keyed on the assigned-time mask after sorting demands by domain size.

| Type | Tested triples | All individual high directions feasible | Injective survivors |
|---|---:|---:|---:|
|e8 first|77440|10|3|
|e8 second|512|0|0|
|e10|358400|0|0|

For e10 the numbers passing first 1,2,3,4 high projections are 3653,13,1,0 (no injectivity requirement). The three e8 triples are exactly the author's indices (3,8,60),(3,34,32),(4,63,44). For the fourth low direction 6, test all 88 shape options and 15 possible times, now using a **four-marginal hypergraph exact cover** directly, rather than enumerating and storing the earlier matcher's solutions. At each high direction require the fourth marginal a+t4 b exactly and a feasible support<=4 high time different from t4. Ignore distinctness among high times here (safe relaxation). All three triples have zero extensions. This is a separate exact implementation of the decisive final obstruction.

## 7. Conclusion, replay and limitations

Both A32 arguments are mathematically sound conditional on the earlier reductions, with full independent reconstruction of their finite catalogue and matching calculations. Together the five residual triples are impossible. Assuming A39's plane cap 13, e<=3 and distinct-high-direction reduction and the complete A10 rank/coplanar/parameter chain, this excludes every thirteen-line plane of an actual221 irreducible partition. All planes have <=12 contained lines; for any parallel-plane class, at most 17*12=204 of the 276 block lines are contained, so T>=72. This is a correct conditional theorem and does not resolve the all-planes-at-most-twelve lane. The original source Q5 scope and prior resolution are unchanged; no new original count.

Run locally in the exact CI source directory:
```sh
g++ -O3 -std=c++17 catalog.cpp -o /tmp/catalog10
g++ -O3 -std=c++17 matcher.cpp -o /tmp/matcher10
mkdir -p /tmp/a10actual221
for e in 4 5 8 10; do
  /tmp/catalog10 "$e" > /tmp/a10actual221/cat"$e".txt 2> /tmp/a10actual221/cat"$e".log
  tail -n 1 /tmp/a10actual221/cat"$e".log
done
python3 review.py /tmp/a10actual221 /tmp/matcher10
```
Local full execution PASS; no Lean end-to-end claim. The three local source SHA256 values are pinned by the push-only workflow at CI head 1fa7a2d634db1cac345df4639c21539444cc5717. [CI run 49457549189](https://github.com/FlareZ123/sniper/actions/runs/49457549189), queued at initial read. This review is independent of A32's code and conditional on my own A10 prior premises, which still require other agents' independent review.
