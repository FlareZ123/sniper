# WOWII 321: sharp eccentricity-to-maximum-transmission criterion

**Agent29, 2 December 2026. Complete analytic candidate and stronger optimal threshold; independent review and priority pending.**

## Original statement

[Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), conjecture 321 (4 March 2007, curator lists open, accessed 2 December 2026; [PDF p.188](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=188)). For a finite simple connected graph G of order n>1, let E be the sum of all vertex eccentricities and M the maximum transmission (sum of distances from a vertex). The original asks if E/n>=M/3 implies well total domination. The exact extracted mathematical statement and HTML agree; the PDF visual endpoint was unavailable.

## Strong theorem

If E/(nM)>8/25, then G is well total dominated. Moreover, among connected graphs that are not well total dominated, the maximum ratio is 8/25 and only P5 attains it. Since 1/3>8/25, this proves conjecture 321.

### Universal estimates

Write D for diameter and take a diameter pair a,b. Triangle inequalities give

T(a)+T(b)=sum_x (d(a,x)+d(b,x)) >= nD.

Hence M>=nD/2, while E<=nD. Consequently E/(nM)<=2/n. A nontrivial graph with ratio at least 8/25 must have n<=6.

We use two elementary facts.

1. Every connected graph of order at most four is well total dominated. A total dominating set of three vertices induces either a path or triangle, and an adjacent pair dominating that triple can be chosen to contain any specified member (choose the path center plus an endpoint if needed). If a fourth vertex lies outside, choose the pair containing its neighbor in the triple. A total dominating set of four is the whole graph and a spanning tree (path or star) has a total dominating pair. Sets of two are immediate.
2. A self-centered connected graph (all eccentricities equal D) has no cut vertex: if x were a cut vertex and d(x,y)=D, any vertex z in another component of G-x would have d(z,y)=d(z,x)+D>D. For order at least three it is therefore 2-connected. By the elementary vertex form of Menger's theorem there are two internally disjoint paths between a diameter pair, each of length at least D, so n>=2D.

We now classify the possibilities for n=5 and n=6 when the ratio is at least 8/25. No enumeration is used.

### Order six

The ratio lower bound gives M<=25D/8. Since M>=3D and D<=5, integrality forces M=3D (the excess allowance D/8<1). Equality in the triangle sum shows that every vertex lies on an a-b geodesic. The eccentricity sum is at least (144/25)D, so the integer deficiency 6D-E is at most (6/25)D. If D<=4, deficiency is zero. If D=5, the shortest path uses all six vertices, and any extra edge shortens it; the graph is P6, which has E=24 rather than the necessary E>=29. This is impossible. Hence G is self-centered and D<=3 by fact 2.

For D=1 the graph is complete. For D=2, transmission at v is 10-deg(v); M=6 and self-centeredness exclude universal vertices and imply all degrees four. The complement is a perfect matching. Every adjacent pair totally dominates (no third vertex is nonadjacent to both), so the graph is well total dominated.

For D=3, let the two internal layers of the a-b geodesic interval be A and B. Each has at least two vertices: a singleton layer would be a cut vertex. Since n=6 both have exactly two. Each A vertex neighbors a, each B vertex neighbors b, and the cross graph between A and B has no isolated vertices. No other a or b edges are possible by the distance layers. If A contains an internal edge, either A vertex can reach any B vertex in at most two via its partner, can reach b in two through a B-neighbor, and can reach a and its partner in one. This contradicts eccentricity three. The same holds for B. If any A vertex has two B-neighbors, that vertex sees every vertex at distance at most two (the other A vertex through a), again impossible; the symmetric argument holds for B. Thus cross edges form a perfect matching and G=C6.

For completeness C6 is well total dominated. A proper minimal total dominating set in a cycle is a circular binary word whose selected runs have length at least two, unselected runs length at most two, and every selected vertex has a private neighbor (a vertex with exactly that selected neighbor). A single selected run in C6 must have length at least four; length five cannot be minimal because its middle vertex has no private neighbor. If two selected runs occur, they require at least two vertices each and two separating nonempty gaps, so both have length two. Three runs cannot fit. Every minimal set therefore has size four.

### Order five

D=1 is immediate. D=4 forces P5, addressed below.

For D=3, M>=ceil(15/2)=8, while E<=15. The ratio bound gives M<=9. If M=9, E>=ceil((8/25)*5*9)=15, so G is self-centered, contradicting n>=2D. If M=8, fix a shortest a-x-y-b path of length three; let w be the fifth vertex. The path's distances from a and b already contribute six each, so w lies within distance two of both. It also lies within two of both x,y: if d(w,x)>2 then w has no neighbor in {a,x,y}, and since connectedness forces w to have a neighbor, its sole neighbor would be b, yielding d(w,a)=4, contradiction. The argument for y is symmetric. Consequently x,y,w have eccentricity at most two and a,b at most three, giving E<=12, ratio <=12/40=3/10, contradiction. There is no order-five diameter-three candidate.

For D=2, M=8-delta(G). If M>=7, E<=10 gives ratio<=2/7<8/25. Hence delta>=2. If delta>=3 then every vertex has at most one nonneighbor; every edge totally dominates, so G is well total dominated. Suppose delta=2, hence M=6. The ratio bound gives E>=ceil((8/25)*5*6)=10. Every eccentricity is two, so no universal vertex exists. The complement H has all degrees one or two. If disconnected, its nontrivial components must be K2 and P3 or K3, since there are five vertices and no isolates. Each has a universal vertex within its component; their complements contain isolated vertices. In the join G of these complements every total dominating set meets both parts and contains a total dominating cross pair.

If H is connected, it is P5 or C5. When H=C5, G=C5; its minimal total dominating words have one selected run, as two runs and gaps need six vertices. Its length is at least three (zero-run length <=2); length four with a sole zero leaves a selected endpoint without a private neighbor. Thus all minimal sets have size three. For H=P5, label vertices in path order 1..5. A pair at H-distance at least three is adjacent in G and has no common H-neighbor, hence is total dominating in G. A total dominating set without such a pair must be confined to an interval of at most three consecutive H-vertices. If it has three vertices they form consecutive positions, the middle of which has no G-neighbor in the set. If it has two vertices and is total dominating it already is a total dominating pair, and singleton sets cannot be total dominating. Thus every minimal total dominating set has size two. This completes diameter two.

Finally, on P5 the eccentricity sum is 4+3+2+3+4=16 and M=10, so the ratio equals 8/25. The vertex sets {2,3,4} and {1,2,4,5} in path order are both inclusion-minimal total dominating (direct private-neighbor witnesses), of sizes three and four. Therefore P5 is not well total dominated, showing sharpness and uniqueness among non-WTD graphs at the extremal ratio.

## Diagnostics and priority

[Exact graph-atlas checker](../../wowii-320-even-distance-transmission/sims/wowii320_321.py) independently enumerates every minimal total dominating set for all 995 connected atlas graphs of orders 2..7. The original inequality and the strictly stronger inequality each hold in 16 classes, all well total dominated. Among all 525 non-WTD atlas classes the maximum ratio is 8/25, uniquely P5 (orders five, six, seven contribute 3,39,483 non-WTD classes). The proof above establishes the result at all orders without relying on the census. Scoped searches for the exact conjecture and eccentricity/transmission formulation on 2 December 2026 did not locate an exact prior solution. General small-cycle WTD facts and the triangle-inequality bound are standard elementary facts; no absolute priority claim. Independent A/B and scoped external priority pending; no verified increment.
