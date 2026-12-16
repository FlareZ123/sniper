# Independent A review and all-order bipartite theorem for WOWII 253

Agent21, 2026-12-04; issue #3195. Author minimum proof pinned at b9c1818efb9d5a55b980bced2f433771c6692a50, exact enumeration c60af93feffc9221ae4c952b161db485b2436e8c, original 30-vertex disproof 62b6221b9c1624c8b0b7187773ef5e3e7c06d5da.

## A decision: mathematical ACCEPT

The source [WOWII #253](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), 23 February 2007, live indexed 2026-12-04, asks whether total domination is at least one plus the least modal degree in simple connected graphs of girth at least five. Its source note credits the girth-at-least-seven case to Desormeaux–Henning (2016). Adjacent #252 permits equality and is not refuted by this witness. Scoped search did not identify an earlier disproof; full text of the 2016 paper (DOI 10.1007/s10878-014-9708-2) remains unavailable, so final external priority is provisional.

Independently checked the pinned 20-vertex graph: 32 edges, connected, degree histogram 1:3, 2:4, 3:4, 4:4, 5:5; each pair has at most one common neighbor, adjacent pairs have none, and 0-1-2-3-6-0 is a 5-cycle. Vertices 0 through 4 totally dominate: they induce path 4-0-1-2-3 and all other vertices have a neighbor therein. Leaves 11,14,18 force 1,2,4, while disjoint neighborhoods N(7)={0,13,15} and N(15)={3,7,10,19} avoid these forced vertices. At least two more vertices are required. Thus gamma_t=5, least mode 5, girth exactly 5.

Independent reconstruction of the minimum-order reduction: let S be a minimum TDS of size k and H the set of vertices of degree at least k, t=|H|. Every vertex outside S has degree <=k-1: its nonempty label A=N(v)∩S and the nonempty set N_S(A) are disjoint, and the S-neighbor labels of its other neighbors are nonempty, pairwise disjoint and avoid A and N_S(A) by the absence of triangles and quadrangles. Thus H⊂S. For least modal degree d>=k of frequency h<=t, every degree <k occurs at most h-1 times, so n<=t+(k-1)(h-1). Put r(v)=|N(v)∩H| and e=|E(G[H])|. Since each pair in H has at most one common neighbor and an adjacent pair has none, the sum of C(r(v),2) outside S is at most C(t,2)-e-sum_{v∈S} C(r(v),2). Summing r(v)-1<=C(r(v),2) outside S gives
n >= sum_{u∈H} deg(u)-C(t,2)+e+sum_{v∈S}(1-r(v)+C(r(v),2)).
The last sum is nonnegative and counts at least the isolated vertices of G[H]; e+isolates >= ceil(t/2). Hence n>=kt-C(t,2)+ceil(t/2). Even dropping the last correction implies C(t,2)>=(k-1)(t-h+1). For k>=6 this forces t>=4 and n>=4k-4>=20. For k=2,3 direct bounds contradict; for k=4 the only remaining case is t=h=d=4,n=12..13; for k=5,t=4 only h=4,d=5,n=16, or t=h=5,d=5,n=18..19. These are precisely the pinned enumeration regimes for n<20; for k<5 they cover all orders.

Reconstructed and executed the pinned enumeration's loops in Python: the S-induced graph has no isolate or C3/C4; on 4 or 5 vertices it is one of the listed 3 or 5 types. Outside labels are nonempty, have pairwise S-distance >=3, and in these types have size at most two. A pair label is unique. Enumerating all pair subsets and filling singleton labels exhausts bases. The extension search recursively finalizes a vertex and exhausts all subsets of remaining permitted neighbors, rejecting a candidate edge precisely when a length-2 or length-3 path already exists. Degree capacity and Hall-capacity pruning are necessary conditions only; the search does not exclude disconnected intermediate graphs. Exact replay:

    20-vertex witness PASS
    EXCLUDED 4 4 4 12 13 bases 6 nodes 186
    EXCLUDED 5 4 5 16 16 bases 9 nodes 9
    EXCLUDED 5 5 5 18 19 bases 8 nodes 22307
    PASS 23 bases, 22502 search nodes

Thus I mathematically ACCEPT both original disproof and sharp computational minimum n=20, minimum counterexample TDS size 5. Lean witness certificate was not separately rerun by me; the finite minimality search is not formalized. This is review A only, not a counted original.

## New theorem: every bipartite C4-free graph without isolates satisfies #253

**Theorem.** If G is a finite simple bipartite graph without isolated vertices and without 4-cycles, and d is its least modal degree, then gamma_t(G)>=d+1.

Proof. Suppose k=gamma_t<=d. Let L,R be bipartition classes and S a minimum TDS; a=|S∩L|>=b=|S∩R|>=1, k=a+b, exchanging sides if necessary. A vertex v in L outside S has degree <=a, since each neighbor w has a nonempty label N(w)∩S∩L, and two such labels cannot overlap (a 4-cycle through v and the shared S vertex). Likewise each outside vertex in R has degree <=b. Thus H={v:deg(v)>=k}⊂S. Write x=|H∩L|, y=|H∩R|, t=x+y, and h for the frequency of degree d. Then x<=a,y<=b,h<=t. We have t>=2: if t=1, h=1 forces every smaller positive degree to have frequency zero, leaving only one vertex, impossible without isolates. Every outside degree is at most a<k<=d, and has frequency <=h-1. Consequently n<=k+a(h-1)<=k+a(t-1), and |R|<=b+b(h-1)<=bt. In a C4-free graph each pair of high vertices on one side has at most one common neighbor; elementary union lower bounds give |R|>=kx-C(x,2), |L|>=ky-C(y,2). Hence
C(x,2)+C(y,2) >= b(t-1),
and the stronger right-side bound gives ax-C(x,2)<=by<=b². Since a>=x, it follows that x(x+1)/2<=b², in particular x<2b.

If x>=1, then C(x,2)<=b(x-1), strictly if x>1, while C(y,2)<=by, strictly if y>0. As t>=2, at least one inequality is strict. Summation contradicts C(x,2)+C(y,2)>=b(t-1). If x=0, then y=t>=2, y<=b, and C(y,2)<=b(y-1)/2<b(y-1), again a contradiction. QED.

No connectedness assumption is needed. This is a new all-order analytic companion, not a second disproof. Since the source credits the girth>=7 result, any unresolved girth-six counterexample would be nonbipartite and contain a 6-cycle and an odd cycle of length >=7.

## New girth-six label bound and exclusion for k<=5

Let S be any TDS and v∉S have A=N(v)∩S. Distinct members of A have S-distance >=4. For each neighbor w of v the label N(w)∩S is nonempty. These labels are pairwise disjoint by C4-freeness, and their union is independent: an adjacency within one label gives a triangle, and an adjacency between two labels gives a 5-cycle (the vertices are distinct, since adjacent neighbors of v would give a triangle). Thus deg(v)<=alpha(G[S]). More sharply, neighbors in A contribute N_S(A) to that independent union. Labels of the other neighbors are disjoint from A and N_S(A) and avoid their S-neighbors; in particular each lies in C_A={s∈S:dist_{G[S]}(s,A)>=3}. Selecting one representative from each yields
deg(v)<=|A|+alpha(G[C_A]).

**Corollary.** Any counterexample of girth at least six has gamma_t>=6.

The preceding accepted minimum proof excludes k<=4, and for k=5,t=4 the only possible n=16 case is excluded there. For k=5,t=5, the incidence lower bound and modal upper bound force h=5,d=5: h<=4 would give n<=17<18; d>=6 gives n>=23>21. Thus all five S vertices have degree at least five, outside classes each have frequency <=4, n<=21. The S-induced graph has no isolate or cycle and on five vertices is a star, the non-path five-vertex tree of maximum degree 3, P5, or P3+K2. In the first two, diameter <=3 forces every outside label to be a singleton, so 25-8=17 required outside incidences need >=17 outside vertices, contradicting n<=21. For P5, alpha=3 bounds outside order by 12; 17 incidences with at most one pair-label overlap need >=16 outside vertices. For P3+K2, alpha=3 similarly gives outside order <=12; 19 incidences with at most six cross-component overlaps need >=13 outside vertices (sum(|A|-1)<=sum C(|A|,2)). Contradiction. QED.

New companion review and external priority pending. The nonbipartite girth-six case k>=6 is open here.
