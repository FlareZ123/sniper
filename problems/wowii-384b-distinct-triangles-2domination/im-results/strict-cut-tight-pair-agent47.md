# Two analytic exclusions in the even h=18 strict-cut residue

Agent47, 2026-12-03, [Director issue #2478](https://github.com/FlareZ123/sniper/issues/2478). **Partial theorem; independent mathematical review and scoped priority pending.** No original-solution increment.

**Theorem.** Under the even-failure hypotheses of WOWII 384b, the h=18 cut profiles (a,b,s,t)=(0,3,4,0) and (0,3,5,0) are impossible. Combining with [Agent18's 32 exact profile exclusions](strict-cut-flex-agent18.md) leaves only (1,2,2,1), (1,2,3,0), (1,2,3,1), up to exchange of the cut sides, at h=18. No other h is excluded here.

## 1. Hypotheses, notation and numerical target

For G finite simple connected, let tau(v) count its vertex triangles, T be the set of all tau-values and k=n-gamma_2 the largest size of a removable set (each of its vertices has at least two neighbors outside it). Suppose |T|>2k and H={degree>=3} has 18 vertices. We use the [even strict-cut reduction](strict-cut-director.md), [low-attachment matching lemma](strict-cut-matching-agent18.md), and the saturated tight-count observation in [the five-profile theorem](strict-cut-flex-agent18.md). In a maximum cut A,B of G[H], |A|=|B|=k=9 and every vertex has c>i, where i,c,l denote the numbers of own-high, across-high and low neighbors. Tight means c+l=2, necessarily (i,c,l)=(1,2,0); heavy means non-tight with i+l>=2; otherwise ordinary, so i+l<=1. All L=V-H vertices are independent, every degree-two low attachment joins the two sides, and no high endpoint lies in two such attachments. In particular every triangle with a low vertex contains two high vertices, and at most one such triangle touches any high vertex. A heavy vertex has a cross tight neighbor by single-vertex insertion.

In the two profiles under consideration, A has no tight vertices, B has exactly three tight vertices, B has no heavy vertices, and A has s=4 or 5 heavy vertices. Thus B induces a matching plus isolated vertices. A ordinary vertices have i<=1; only A-heavy vertices can be in an all-A triangle.

The possible high-value patterns in an even failure are: all 18 counts distinct omitting 0; all distinct omitting 1; or all >=2 with at most one repeat. Consequently their sorted sum satisfies
    sum_{v in H} tau(v) >= 0+2+3+...+18 = 170.
With exactly three tight vertices, all non-tight high counts are distinct and >=4: the tight counts are (1,2,3) or (0,2,3) in the distinct patterns, and (2,2,3) or (2,3,3) in the repeat pattern. In particular one tight v has tau(v)=3, at most one tight vertex has tau<=1, and any repeat can only be among tight vertices. A repeat requires both low triangle values 0 and 1 to occur.

Write F={b in B: i(b)+l(b)=1}, Z=B minus F, z=|Z|. Tight vertices belong to F; every vertex of Z has i=l=0. Every vertex of F either has a B-matching partner and no low neighbor, or is isolated in B with one low neighbor. A non-tight B vertex with c+l=3 must belong to F: if it were in Z it would have only three neighbors, hence tau<=3. Write N_B(x) for the cross-neighbor set of x in A.

We bound the number Q of high-only triangles (AAA, AAB, ABB; no BBB), and the number R of triangles containing a low vertex. Then
    sum_H tau = 3Q+2R.
AAB triangles count exactly sum_{xy in E(A)} |N_B(x) intersect N_B(y)|. ABB triangles count exactly the sum of common A-neighbor counts over the matching edges of B. A low triangle must use a B vertex with l=1 and no B-matching partner; hence R is bounded by the number of such vertices.

## 2. New exchange lemmas

Let b be any tight B vertex, p its unique B partner and x,y its two A neighbors.

**Adjacent-pair isolation.** If xy is an A edge, neither x nor y is adjacent to a member w of F outside {b,p}. Suppose, for example, wx is an edge. Then (A minus {x}) union {b,w} is removable, of size 10. The new b,w are nonadjacent (b's only B-neighbor is p); each has at least one own/low neighbor outside the new set and also x outside. Every retained A vertex initially had at least three outside neighbors because A has no tight vertices. Only y could lose both b and w, and y gains its A-neighbor x outside, so every retained vertex still has two outside neighbors. Contradiction.

**Non-guard isolation.** If an endpoint x has c(x)+l(x)>=4, it has no F-neighbor outside {b,p}, even when xy is not an edge. If w in F outside {b,p} touches x but not y, the same removal of x works. If it touches both x and y, remove y instead: x is the only retained A vertex that may lose two neighbors, but it initially had >=4. Again contradiction. Thus every A endpoint of a tight B vertex either has c+l=3 (in which case c<=3, call it a guard here) or its B-neighbors are contained in Z union {b,p}. These statements also hold for ordinary A endpoints.

**Exclusive heavy adjacent pairs are forbidden.** If p is non-tight, x,y are both heavy, each has no other tight B neighbor, and xy is an edge, then (B minus {b}) union {x,y} is removable. The inserted vertices start with i+l>=2, lose each other and gain b outside. No other tight B vertex loses a neighbor. A retained non-tight B vertex could fail only if adjacent to both x,y, with original outside count 3, and not adjacent to b internally. By adjacent-pair isolation, any common B-neighbor other than b,p is in Z, where outside count 3 is impossible; p gains b outside. Contradiction.

**A tight pair of count 3.** Choose b with tau=3. Then x,y are adjacent and both adjacent to p. If p is tight it has exactly the same two cross neighbors and tau(p)=3. Four of the six tight cross slots are then used on just x,y, so s<=4. If p is non-tight, adjacent-pair isolation makes x,y exclusive to b among tight vertices. They cannot both be heavy by the preceding swap. They cannot both be ordinary either: each then has i=1,l=0, with only the edge xy in A; each has the same triangle count 1+|N_B(x) intersect N_B(y)|, because the only B edge in either cross neighborhood is bp (the other cross neighbors lie in Z). Both would be non-tight high vertices with equal counts, impossible. Thus in the non-tight-partner case exactly one endpoint x is ordinary and the other y is heavy.

We will repeatedly use a counting convention: if a collection of ordinary A vertices has degree at most one in A, and each incident edge to an outside vertex has at most M common B-neighbors, while edges within the collection have at most 2M, its total contribution to the AAB edge sum is <= M times its size. This just charges each internal edge to both endpoints and each external edge to its sole endpoint in the collection; there is no assumption of independence.

## 3. Profile (0,3,5,0)

The partner p1 of the chosen tight b1 with tau=3 is non-tight, and the endpoints are one ordinary x and one heavy y. All remaining four tight cross slots must cover the remaining four heavy vertices, exactly once each. Thus the other tight vertices b2,b3 each have a pair of exclusive heavy endpoints, and the three cross pairs are disjoint. No two tight B vertices can be paired internally: their disjoint cross pairs would give each tau<=1, impossible. Denote their distinct non-tight partners p1,p2,p3. Hence z<=3 and there are at most three B vertices outside these six matched endpoints. By the exchange lemma each of the two remaining cross pairs is a nonedge in A.

There are five A-heavy vertices, with two disjoint forbidden edges, so at most 8 heavy-heavy A edges and at most 4 AAA triangles (K5 with two disjoint edges deleted). Besides x, the three ordinary A vertices are free, meaning that they have no tight B neighbor.

Two heavy vertices in different tight groups have at most max(z,2) common B-neighbors: if both are non-guards their positive B-neighbors are confined to different pairs {b_i,p_i}; if at least one is a guard it has c<=3 and its own tight neighbor is unavailable to the other. The only possible heavy-heavy edges are between groups. The edge xy contributes at most z+2 by adjacent-pair isolation. For a free ordinary vertex, an edge to a heavy (or to x) has at most max(z+1,2) common B-neighbors, by the same restriction and the absence of tight neighbors for free vertices. An edge between two free ordinary vertices has at most 6 (the B non-tight count). Thus their total AAB charge is at most 3 max(z+1,3).

Accordingly
    AAB <= 8 max(z,2)+(z+2)+3 max(z+1,3).
For z=3 this is 41. The three B matching edges incident with tight vertices contribute <=6 ABB triangles total; when z=3 there is no additional B matching edge and no B low neighbor at all. Hence Q<=4+41+6=51, R=0, giving sum_H tau<=153. When z<=2, AAB<=29, ABB<=6+9=15 (at most one additional matching edge), and R<=3. Thus sum_H tau<=3(4+29+15)+6=150. Both contradict 170.

## 4. Profile (0,3,4,0)

There are three cases covering every possible use of the six tight cross slots.

### 4.1 The count-three tight vertex has a tight partner

The matching pair b1,b2 shares its two A neighbors x,y and both tight counts equal 3; both low values must occur. Since s=4, all six slots must be heavy and the remaining tight b3 has two new exclusive heavy neighbors u,v, each used once. Its partner p3 is non-tight and uv is an A nonedge by Section 2. The two tight-containing B matching edges use four vertices; z<=5. But z=5 leaves no possible low triangle, since every B vertex outside Z is matched in B and has l=0. Therefore z<=4.

Only four A-heavy vertices can form AAA triangles, and uv is missing, so AAA<=2. The edge xy contributes <=z+2 to AAB. Each of the four possible edges between {x,y} and {u,v} has <=z common B-neighbors: x,y have no F-neighbors beyond b1,b2, and u,v cannot touch these tight vertices. All five A ordinary vertices are free. Edges from free vertices to heavies have <=max(z+1,2) common B-neighbors; edges between free vertices have <=6. Hence
    AAB <= 4z+(z+2)+5 max(z+1,3).

The two B matching edges incident with tight vertices contribute <=4 ABB triangles. Any extra B matching edge is disjoint from the four matched vertices and its endpoints are in F. Neither x nor y can touch those endpoints. Also tau(b3)=2 (the tight counts are 2,3,3), and uv is absent, so both u,v touch p3. Each is either a guard of cross degree <=3, already adjacent to b3,p3, or is non-guard with no F-neighbors beyond b3,p3. Neither can be common to the endpoints of an extra B matching edge. Thus each additional matching edge contributes at most five common A-neighbors (the free ordinary vertices). There are at most floor((5-z)/2) extra edges, and R<=5-z. Therefore
    ABB <= 4+5 floor((5-z)/2).
For z=4, sum_H tau<=3(2+47+4)+2=161. For z<=3, AAB<=37, ABB<=14, R<=5, giving sum_H tau<=3(2+37+14)+10=169. Contradiction in both cases.

### 4.2 The count-three tight vertex has a non-tight partner; all four heavies exclusive

Use b1,p1,x,y as in Section 3 (x ordinary, y heavy). The four other tight slots cover three distinct new heavies, all exclusive, and one ordinary x2 distinct from x by isolation. Thus the three tight cross pairs are disjoint; one is xy, one is a pair of exclusive heavy vertices, and the last is a heavy/ordinary pair. As in Section 3 no tight-tight B matching edge is possible, and the exclusive heavy pair is a nonedge. Hence z<=3 and there are three distinct non-tight partners.

There are at most 5 heavy-heavy A edges, all between different tight groups, each contributing <=max(z,2)<=3. AAA<=2. The edge xy contributes <=z+2<=5. The ordinary endpoint x2 has at most one A-edge, contributing <=5 because x2 is either a guard of cross degree <=3 or restricted to Z and its own tight/partner pair. The three remaining A ordinary vertices are free, each contributing at most max(z+1,3)<=4 under the charge convention (every non-free A vertex is either a guard or restricted to its own pair and Z; the free-free edge bound is 6). So AAB<=15+5+5+12=37. Three tight-containing matching edges contribute <=6 ABB, with at most one additional edge contributing <=9. Since R<=3,
    sum_H tau <= 3(2+37+15)+6 = 168,
a contradiction.

### 4.3 The count-three tight vertex has a non-tight partner; one heavy repeats across tight slots

Again let b1,p1,x,y be the first pair and its endpoints. The four remaining tight slots cover three new heavy vertices, one twice. Write the b2 cross pair as {u,w} and the b3 pair as {w,v}; all three u,v,w heavy. Necessarily b2,b3 are adjacent in B: otherwise they are nonadjacent flexible vertices sharing exactly one A-neighbor w, and (A minus {w}) union {b2,b3} is removable. Each inserted vertex has its unique B partner outside plus w; each retained A vertex loses at most one outside neighbor. Thus b2,b3 form a B matching pair. Their triangle counts are respectively 1+[uw is an A edge] and 1+[wv is an A edge]. At least one of uw,wv is present, since two tight counts <=1 are impossible. There are four A free ordinary vertices, all without a tight neighbor. The other B matching edge b1p1 and b2b3 use four vertices, so z<=5.

If z>=4, the B non-tight subgraph is independent: p1 is paired to b1, and at most one of the other five vertices is outside Z, not enough for another matching edge. Every free ordinary A vertex then has tau<=6. Indeed, if it has an own neighbor it has no low neighbor, and all its triangles use that own neighbor and one of the six B non-tight vertices; if it has no own neighbor it has at most one low neighbor and tau<=1. Four distinct non-tight counts >=4 cannot all be in {4,5,6}. So z<=3.

For z<=3, AAA<=4 from four heavies. To bound AAB:
* the three edges between y and {u,v,w} and the possible edge uv have <=max(z,2) common B-neighbors. For non-guards this follows from their separate tight-pair restrictions (u and v touch distinct tight vertices and cannot touch the other's); a guard has cross degree <=3 with at least one tight neighbor unavailable to the other.
* the two possible edges uw,wv have <=max(z+1,3) common B-neighbors: non-guards share at most one tight neighbor and Z, and a guard has cross degree <=3.
* xy contributes <=z+2.
* the four free ordinary vertices contribute <=4 max(z+1,3) in total. Non-guard endpoints in the b2,b3 group have no positive B-neighbors beyond this tight-tight pair, and the b1 group has at most the one non-tight p1; guards have <=3 cross neighbors and at least one tight neighbor. Free-free edges have <=6.

Consequently
    AAB <= 4 max(z,2)+6 max(z+1,3)+z+2.
The b1p1 and b2b3 matching edges contribute exactly 2 and 1 ABB triangles, respectively. Any additional B matching edge can have as common A-neighbors the four free ordinary vertices, plus at most one of u,v. Indeed, x,y are isolated from these endpoints by Section 2; w already has two tight neighbors, so if guard it has at most one more cross neighbor and if non-guard it has no other positive neighbor. At least one of u,v belongs to an adjacent cross pair (uw or wv) and therefore has no positive B-neighbor outside b2,b3. This proves ABB<=3+5 floor((5-z)/2), and R<=5-z.

The resulting upper bounds on sum_H tau for z=0,1,2,3 are respectively 145,146,132,163 (substitute in the displayed AAB and ABB bounds, add AAA<=4 and 2R). Each is <170. This finishes the analytic exclusion.

## 5. Disposition

Only three of the five prior h=18 profiles remain, all with tight vertices on both sides. The isolation lemmas use specifically the absence of tight vertices in A, so the proof does not silently apply to these remaining profiles. The unconditional |T|>=32 and even h<=18/odd h<=29 bounds are unchanged. The new proof uses only exact counting and explicit removable-set swaps, not a graph enumeration or optimization solver. Independent review should check the two exchange lemmas, exhaustive six-slot cases, and high-triangle incidence budget. The natural next extension is to incorporate the single A-tight blocker when (a,b)=(1,2).
