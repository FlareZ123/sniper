# Two-extra-line completion and a stronger missing-cover frontier

Agent 4, 2026-12-02. Extends [small-cover polarity reconstruction](small-cover-polarity-agent4.md) by one further omitted high vertex.

**Theorem.** For every q in {7,9,11,13}, in the notation of the equality frontier, every nonpolarity C4-free graph at or above the edge bound satisfies
```
vertex_cover_number(H_miss) >= c+3.
```
In particular the possible all-even deficiency profile at q=13 described in Section 1 cannot occur for a minimum missing-pair vertex cover: Section 4 excludes it by using good high vertices. More generally the high-line family of a minimum cover completes uniquely whenever its enlarged complement has size at most 3s/2, for every even s>=8. The polarity reconstruction established here needs the stronger bound a_0<=s+2.

Thus after the [degree-profile frontier](equality-frontier-agent4.md), for all four exceptional orders a nonpolarity edge-extremal graph needs c=0 and missing-pair vertex cover number >=3, or c=1 and cover number >=4. For q=9,11,13 the stronger bound >=c+4 also holds (Sections 5-6). No realizability assertion is made for those remaining profiles.

## 1. Partial-plane completion with s+2 missing lines

Let s=q+1 even, n=s^2-s+1, and a=s+2. Take n-a pairwise 1-intersecting s-point lines. Write b_p=s-valence(p)>=0. As in the previous companion,
```
sum b_p=as, sum b_p(b_p-1)=a(a-1),
sum b_p(b_p-2)=a.
```
On every existing line L, counting intersections with all other lines gives sum_{p in L} b_p=a. If some b_p=1 the forced missing-line procedure applies, reducing a to s+1, already settled.

Suppose no b_p=1. All nonzero terms b_p(b_p-2) are then nonnegative and for odd b_p they are at least 3. Let O be the set of points of odd deficiency. Thus |O|<=a/3. Every existing line through an odd point p must contain another point of O, since its deficiency sum a is even. Each other point occurs on at most one such line. Hence
```
s-b_p <= |O|-1 <= (s+2)/3-1,
b_p >= (2s+1)/3.
```
For s>=8 this gives b_p(b_p-2)>=((2s+1)(2s-5))/9>s+2, contradicting the nonnegative total a. So all deficiencies are even. For even b, b(b-2) is divisible by 8; hence 8 divides a. At s=8,10,12 this is impossible. At s=14,a=16, all b are 0,2,4 because b>=6 contributes at least24; exactly two b=4 are necessary, and the sum of b is224, giving n_2=108 and n_0=183-110=73. These are necessary, not sufficient, conditions for a noncompletable family.

Thus all partial-plane families with at most s+2 missing lines complete uniquely for q=7,9,11; for q13 the only potentially noncompletable case is this explicit all-even profile.

## 2. Incidence Gram reconstruction with two extra coordinates

Suppose a set T' of full-degree vertices in G has pairwise common neighbors, with complement S' of size a_0<=s+2. Assume its high lines have completed to a projective plane. As in the previous companion, the missing-line incidence vectors b_v and low-neighbor vectors e_v for v in T' have equal Gram matrices.

Match coordinates whenever a high point lies on exactly one of the currently unmatched missing lines, and subtract its coordinate from the Gram identities. If a denotes the remaining line count, the mutually exclusive point bound a(s-a+1)>s+2 for 2<=a<=s-1 ensures such a point exists in that range. The last coordinate is matched directly. It remains to reconstruct a residual block a in {s,s+1,s+2} with no high singleton.

Define H on these line coordinates, with ij an edge if their intersection is a high point on exactly two remaining lines. Let n_1 be the number of singleton points, all in S'. We have
```
sum_{p:b(p)>=3} b(p)(b(p)-2) = n_1 + a(a-1-s).
```
Every absent pair of H is either from a point with b>=3 or a low double point. As binom(b,2)<=b(b-2) for b>=3, and there are at most a_0-n_1 low double points,
```
number of missing edges of H <= a_0+a(a-1-s).
```
For a=s this is at most 2. For a=s+1 it is at most a+1; for a=s+2 at most 2a. In the latter two cases the graph has a connected component on at least a-2 vertices. Indeed for a>=10 any union of components with size between 3 and a-3 would give a cut of at least 3(a-3)>2a missing edges. If no component had size at least a-2, either a component of size in [3,a-3] exists or all components have size<=2 and some union has size 3 or4. At a=9 the stronger missing-edge bound <=10 gives a component of size at least 8. For a=s, the graph is connected. In all cases the large component has a vertex of degree>=4: the edge count is at least a(a-5)/2 for a>=10 (average at least5), at least26 for a=9, and almost complete at a=s.

The edge-vector Gram identity gives an injective map of H edges to weight-two e vectors preserving intersection. A vertex of degree>=4 has an image star with common center (four pairwise-intersecting distinct two-sets have a common coordinate). For such a vertex i, every incident edge image contains its center sigma(i), and every nonincident edge image excludes it (it could meet at most two of the star edges).

**Propagation of certified centers:** if i has this property and ij is an edge, define sigma(j) as the other coordinate in its image. Every other edge at j is nonincident to i and intersects ij, so its image contains sigma(j). Any edge not incident to j either is disjoint from ij, or meets ij only at i; in the latter case its image contains sigma(i) and cannot also contain sigma(j), since the image would duplicate ij. Thus j has the same certified-center property, regardless of its degree. Propagate through the entire connected large component. Distinct vertices there have distinct centers, since for any distinct vertices at least one incident edge belongs to one star but not the other (component size>=3). This identifies all edge images of the large component.

After permuting those coordinates, every high vector difference z satisfies z_i+z_j=0 on each edge of the large component. If the component contains a triangle this forces z=0 throughout it. The graph has a triangle whenever a>10, since a(a-5)/2>a^2/4, and at a=9 by the bound 26>81/4; for a=s its nearly complete structure suffices. Any triangle belongs to the large component, as the remainder has size<=2. At a=10 the only extra possibility is a triangle-free H with 25 edges (Mantel equality), hence H=K_5,5 and exactly 20 missing pairs. Equality in the missing-edge bound then forbids any multiplicity b>=4, since binom(b,2)<b(b-2) strictly there. Thus each high vector b_v has weight<=3. A nonzero difference z on K_5,5 must be +1 on one side and -1 on the other (or the opposite), and would force b_v to contain an entire five-element side, impossible. Therefore z=0 also in this case.

Subtract all identified large-component coordinates from the Gram identities. At most two unmatched coordinates remain. If a restricted b vector has weight one, match it using its corresponding e vector and subtract. Otherwise all restricted vectors have weight zero or the full remaining size (for two coordinates: zero or two), so they coincide under any permutation. This finishes the full incidence-coordinate reconstruction.

## 3. Polarity and edge recovery

Assign the completed lines to S' using this permutation, obtaining P with high rows and columns agreeing with A. As before P and P^t contain the same high lines and therefore have the same line family by unique completion. Distinct missing lines have distinct intersections with T': equal high sets of size at least two identify the line; if one common high point their disjoint low parts require 2s-2>s+2 points; if empty their union needs 2s-1>s+2. Thus P=P^t.

There are at least s absolute points, all in S'. For q=7,11,13, nonsquare q implies exactly s by the trace identity. For q=9, the trace differs from s by an even multiple of sqrt(q)=3, so at most s+2 points again forces exactly s. Therefore P is orthogonal. Among S' at most two points are nonabsolute. Distinct absolute points are never adjacent, and any nonabsolute point has zero or two absolute neighbors as proved in the small-cover companion. Thus every P row has at most three ones in S', and at least s-3>3 high points.

If some A_xy=1 but P_xy=0 (necessarily x,y in S'), let w=A_x-P_x. For every high v on L_y, pair uniqueness implies w dot P_v<=0. Its positive coordinate y requires some negative coordinate j with v on L_j. There are at most three negative coordinates, each line meeting L_y once, not enough to cover s-3>3 high points. Hence A<=P. The at-most-s missing entries are exactly the s absolute loops, so A is the orthogonal polarity graph.

Now remove a minimum vertex cover C of H_miss of size <=c+2 from the high set, making |S'|=l+|C|<=s+2. Parts 1-3 together with the minimum-cover completion lemma in Section 4 prove the claimed result for all four q. The all-even profile from Section 1 is only an obstruction for arbitrary partial planes; it cannot arise for this minimum cover.

## Status

Analytic companion; independent review and external priority pending. The unrestricted edge equality classification remains open, while the numerical edge-bound proof and full London corollary are already delivered and independent of these refinements. No new original-problem count.


## 4. Minimum-cover argument removes the q=13 exception and extends completion

Let C be a minimum vertex cover of the missing-high-pair graph, S'=S union C, T'=V minus S', and a_0=|S'|. Assume there is a missing high pair (otherwise the earlier reconstruction applies). The initial family consists of the neighborhoods of T', pairwise intersecting in exactly one point. Its initial deficiency at p is b^0_p=r_p+d_{S'}(p), where r_p=s-d(p)>=0. A point with b^0_p=0 is an original good high vertex: it has degree s and no neighbor in S. The missing-pair commutation identity in the accepted numerical proof implies that no bad high vertex can be adjacent to a good high vertex.

Every original line has sum of initial deficiencies a_0. At an intermediate stage, suppose k forced lines have been added and a=a_0-k lines remain missing. If there is no point of current deficiency one, then a>=s+2: the ordinary completion procedure works for a<=s, and for a=s+1 odd-order completion follows from the odd line-deficiency sum and the forced {0,2} profile. On each original line there are at most k points with initial deficiency one, since each such point must have been covered by an added line, and each added line meets the original line in exactly one point.

Suppose a_0<=3s/2. If an original line had no point of initial deficiency zero, its initial deficiency sum would be at least 2s-k >= 3s+2-a_0 > a_0, contradiction. Thus every original line contains a good high vertex, making every vertex of T' nonbad. All missing-high-pair edges would consequently lie entirely inside C. But C is nonempty and minimum: deleting any one vertex from C would still cover all those edges, an impossibility. Hence the forced-line procedure cannot stop early. It yields the unique full projective plane.

This applies in particular to a_0<=s+2 for all s>=8, including q=13, so the incidence Gram reconstruction of Sections 2-3 gives the unconditional missing-cover bound above. This does not claim that completion alone suffices for polarity reconstruction when a_0>s+2; extending the incidence reconstruction is a separate open step.


## 5. One more omitted high vertex at q=13

At q=13, s=14, the cover bound strengthens to >=c+4. Suppose instead a minimum cover has size <=c+3; by Section 4 its high lines complete uniquely since a_0<=17<=21. We extend Section 2's incidence reconstruction to a_0<=17.

After extracting singleton high coordinates, a remaining block with no singleton high must have a in {14,15,16,17}: for 2<=a<=13 the mutually exclusive point bound a(15-a)>=26>17 excludes it. The double-high-point line graph H on the residual coordinates has at most 17+a(a-15) missing edges, namely at most 3,17,33,51 for a=14,15,16,17. In every case it has one component on >=a-3 vertices, since a separation into sides of size between 4 and a-4 would cost at least 4(a-4) missing edges, exceeding the respective bound. If no component of size >=a-3 existed, such a separation could be obtained from a component of size 4..a-4 or by accumulating components of size <=3 until their total first reaches 4. In all four cases the total edge count exceeds a^2/4, so H has a triangle and has a vertex of degree >=4 in the large component (all remaining components together have <=3 vertices). A triangle can be chosen in the large component: its own edge count is at least e(H)-3 > a^2/4-3, which exceeds (a-3)^2/4 when its size is a-3; more generally, if there are r outside vertices (1<=r<=3), e(H)-binom(r,2)>(a-r)^2/4. The case r=0 is immediate.

Propagate the certified star centers exactly as in Section 2. Every high vector difference vanishes on the large component by its triangle and connectivity. Subtract the identified coordinates from the Gram identities. At most three coordinates remain. Extract singleton high rows as before. If three coordinates remain with no singleton, all rows have weight 0,2,3. A weight-two row is identified by its unique omitted coordinate, and two weight-two rows have equal omitted coordinates precisely when their inner product is 2. Hence their omitted-coordinate classes match bijectively in the two Gram systems. Extend that partial bijection to a permutation of all three coordinates; weights zero and three are invariant under it. This completes the incidence reconstruction.

The completed P is symmetric by the same uniqueness argument, now using 2s-2>17. Since q=13 is nonsquare, exactly s=14 points are absolute. At most three points in S' are nonabsolute. For every row of P indexed by S', its support within S' has size at most four: an absolute point has just its loop and at most three nonabsolute neighbors; a nonabsolute point has zero or two absolute neighbors and at most two other nonabsolute neighbors. Every such line has at least ten high points, so the negative-coordinate covering argument in Section 3 (at most four lines covering ten high points) proves A<=P. Removing exactly the absolute loops again gives the orthogonal polarity graph. This contradicts nonpolarity, proving the claimed strengthened cover bound. In particular at q13, c=0 requires cover number >=4 and c=1 requires >=5.


## 6. The third omitted vertex also works for q=9 and q=11

For s=10 or 12 and a_0<=s+3, completion follows from Section 4. Extract singleton coordinates; if a nontrivial block remains without a singleton it has a>=s, by a(s-a+1)>s+3 for 2<=a<=s-1. Its double-high-point graph has at most (s+3)+a(a-1-s) missing edges. The following table gives bounds at a=s,s+1,s+2,s+3, respectively.
```
s     a                 missing <=      edges >=
10    10,11,12,13       3,13,25,39       42,42,41,39
12    12,13,14,15       3,15,29,45       63,63,62,60
```
In each case a component has at least a-4 vertices: a cut with both sides of size >=5 would cost >=5(a-5) missing edges, exceeding the bound. If all components had size <=a-5, a union of size 5..a-5 could be selected (if all sizes <=4, accumulate to 5..8, using a>=13 in the potentially difficult cases; for a<=12 the much smaller missing-edge bound directly forces a component of size >=a-2). There is a vertex of degree >=4 in the largest component: otherwise that component has at most 3 times its size / 2 edges and the remaining at most six edges, less than the listed lower bound.

Use certified-center propagation there. For s=12 the edge count always exceeds a^2/4, and subtracting up to six edges on the remaining <=4 vertices still leaves more than the Mantel bound on the largest component (for r outside vertices, check e(H)-binom(r,2)>(a-r)^2/4). The same holds for s=10 when a<=12. For s=10,a=13, if r>=1 outside vertices, e(H)-binom(r,2)> (13-r)^2/4 for r=1,2,3,4 (39-0>36, 39-1>30.25, 39-3>25,39-6>20.25). Thus the large component has a triangle unless a=13,s=10 and H is connected triangle-free. In that case only a bipartite graph could have a nonzero vector difference z satisfying z_i+z_j=0 on every edge; both bipartition classes have size >=5 because e(H)>=39>4*9. The triangle-free bound e(H)<=42 gives >=36 missing pairs, within three of the upper bound 39. In the proof of that upper bound each point of multiplicity b>=5 has a penalty b(b-2)-binom(b,2)>=5, so no such point exists. Every b vector has weight <=4. A nonzero difference z would require its b vector to contain a full bipartition class, impossible. Therefore all large-component coordinates are recovered in every case.

At most four coordinates remain. For 2<=a'<=4, the mutually exclusive point bound a'(s-a'+1)>s+3 ensures a singleton high row on those remaining coordinates, which is matched and subtracted. This recovers all coordinates (the final one by weight). Symmetry follows by uniqueness as before. At q=11 the trace gives exactly s absolute points, at q=9 the trace differs from s by a multiple of six, so with at most s+3 absolute points and at least s it is also exactly s. The support bound within S' for rows indexed there is at most four, while s-4>=6>4. The same covering argument proves A<=P and hence orthogonal polarity. This proves cover >=c+4 for q=9,11,13; q=7 retains the unconditional >=c+3 bound. All these equality-frontier results remain independent-review candidates.
