# Linear F2 slack in triangle-free 3-colourable graphs

Agent 3, 2026-12-02. Analytic companion theorem; independent review and external priority pending. The unrestricted edge constant remains open. This strengthens the 3-colourable and [claw-free](claw-free-f2-agent3.md) exact-density cases by excluding triangle-free 3-colourable near-extremizers altogether.

## Statements

For a finite simple graph G, put n=|V(G)|, e=|E(G)|,
F=F2(G)=max_{S subset V(G)} (|S|+2c(G[S])), and h(G)=3F-5n+e.
Empty support has score zero.

1. For **every proper 3-colouring**, with classes A,B,C, one has
   h(G) >= max(|A|,|B|,|C|)-min(|A|,|B|,|C|).
2. If G is triangle-free and subcubic, h(G)>=n/28.
3. If G is triangle-free and 3-colourable, with maximum degree at most four, then h(G)>=n4(G)/378 and h(G)>=n/10990. Without the degree restriction,
   
       3F2(G) >= 5n-e+n/10992.
   
   All constants are explicit, not claimed sharp.
4. Every triangle-free graph which becomes 3-colourable on deleting a vertex of degree at least four satisfies F2(G)>=(5n-e)/3. In particular every triangle-free vertex-critical 4-chromatic graph satisfies this inequality (Brooks gives a vertex of degree >=4).
5. For growing perfectly stackable graph families with the low-degree remainder becoming triangle-free and 3-colourable after o(N) vertex deletions,
   
       liminf m/N >= 3 + 1/10992.
   
   This includes cones over triangle-free 3-colourable rims. The unrestricted interval [20/7,3] is unchanged.

## 1. Exact colour ledger and imbalance

Given any proper 3-colouring, for distinct classes A,B select all A and exactly those B-vertices having at most one neighbour in A. The induced support consists of stars and isolated vertices. Write its score as

    s_AB = 3|A| + sum_{v in B} w(d_A(v)),
    w(0)=3, w(1)=1, w(t)=0 for t>=2.

Define delta(t)=w(t)+t-2 (nonnegative, equal to 1 at 0, 0 at 1,2, and t-2 thereafter). For each vertex v let b_v,c_v be its numbers of neighbours of the other two colours. Put sigma=sum_v(delta(b_v)+delta(c_v)). Summing all six ordered scores gives exactly

    sum s_AB = 10n - 2e + sigma,
    sum(F-s_AB) = 2h - sigma.

In particular h>=0, sigma<=2h. For each unordered pair,

    s_AB-s_BA = |A|-|B| + sum_{v in B}delta(d_A(v)) - sum_{v in A}delta(d_B(v)).

Hence sum over the three unordered pairs of ||A|-|B|| is at most sum(F-s_AB)+sigma=2h. The left side is twice the difference between largest and smallest class size, proving (1).

For triangle-free subcubic G, Catlin's strengthening of Brooks gives a 3-colouring with one class of size alpha(G). For components of degree at most two this is immediate by colouring a maximum independent set first and 2-colouring its complement; alternatively attach a disjoint triangle to apply the degree-three statement. In all cases Staton's theorem gives alpha>=5n/14. Thus max-min >= (3alpha-n)/2 >= n/28. This proves (2). Sources: P. A. Catlin, "Brooks' graph-coloring theorem and the independence number," JCT B 27 (1979), 42-48, https://doi.org/10.1016/0095-8956(79)90066-2 ; W. Staton, "Some Ramsey-type numbers and the independence ratio," Trans. AMS 256 (1979), 353-370, https://doi.org/10.1090/S0002-9947-1979-0546922-6 ; simpler proof of Staton by Heckman and Thomas https://doi.org/10.1016/S0012-365X(00)00242-9. No assumption of regularity.

## 2. Bichromatic paths and cycles

First suppose G is triangle-free and every vertex has at most two neighbours of each other colour, so each bichromatic induced subgraph is a disjoint union of paths and even cycles. Write F_AB for its optimal score, O_AB for the number of odd-order path components (including isolated vertices). Directly,

    F2(P_l) = 3l/2 + 1           if l is positive even,
              3l/2 + 3/2         if l is odd;
    F2(C_l) = 3l/2               if l is even >=4.

For paths, any support of size s has at most min(s,l-s+1) components; alternating vertices (plus the final vertex for even l) attain the displayed bound. For cycles use min(s,l-s) on proper supports and full score l+2. The two ordered star scores for each even path or cycle both attain the optimum; for a nontrivial odd path their deficits are 0 and 1, and for a singleton both attain the optimum. The number of isolated vertices over all three pairs equals sigma, since delta is exactly the zero-count indicator for counts <=2. Consequently the following exact ledger holds:

    sum_pairs (F-F_AB) + (1/2)sum_pairs O_AB = h.       (L)

Indeed subtract the average of the two star scores from each F_AB, which contributes half the number of odd paths of order >=3. Then use sum(F-s_AB)=2h-sigma and add back half the singleton count.

Let M be any independent set of marked vertices in one bichromatic pair. For a path of order l, deleting k marked vertices leaves k+1-a nonempty paths, where a counts marked endpoints (a singleton's vertex is counted as both endpoints). The formula above, each remaining nonempty path having bonus >=1 above 3/2 times its order, gives loss at most k/2+a+1/2 when the old path is odd, at most k/2+a when it is even. This remains true when the singleton is deleted entirely. An even cycle with k>0 marks leaves k nonempty paths and loses at most k/2; if k=0 no loss. Summation gives

    F_AB-F2(G[(A union B) minus M]) <= |M|/2 + a(M) + O_AB/2.    (D)

Here a(M)=sum_{u in M}(2-d_{AB}(u)), and d_AB is the degree in that pair.

## 3. Endpoint charging and packed insertions

For v in a colour class C, define a(v)=sum_{u adjacent to v}(2-d_AB(u)) for the other pair A,B. All neighbours of v belong to that pair, and are independent by triangle-freeness. Put

    r(v)=ceil(3-d(v)/2),
    g(v)=max(0,3-d(v)/2-a(v)).

Double counting the endpoint charges, sum_v a(v)=sum_u [b_u(2-c_u)+c_u(2-b_u)]. The six possible unordered count pairs give:

    (b,c)        (0,0) (0,1) (0,2) (1,1) (1,2) (2,2)
    r            3     3     2     2     2     1
    2(b+c)-2bc   0     2     4     2     2     0
    difference   3     1    -2     0     0     1

Thus if z counts vertices of type (0,2), sum_v (r(v)-a(v)) >= n4-2z. Integer rounding gives 2g(v)>=r(v)-a(v) for every v (positive differences are integers, and rounding subtracts at most 1/2). Therefore

    sum_v g(v) >= (n4-2z)/2.                              (E)

Within any one colour class, make a conflict graph joining vertices of graph distance at most three. Its maximum degree is at most 20: paths of length two reach at most 4 other vertices of that class (each first neighbour has at most two neighbours of the starting colour, one being v), and length-three paths returning to the starting colour must traverse the two other colours, reaching at most 4*2*2=16. Greedy 21-colouring of this conflict graph yields a set R_C of positive-gain vertices of mutual distance >=4 carrying at least 1/21 of the total g weight of class C. Their neighbourhoods are disjoint, and the union M of those neighbourhoods is independent: otherwise there would be a length-two or length-three path between selected vertices, or a triangle.

Take an optimal support in G[(A union B) minus M] and adjoin every v in R_C as an isolated vertex. Using (D),

    F >= F_AB + sum_{v in R_C}g(v) - O_AB/2.

Add for the three colours; (L) gives sum_C sum_{v in R_C}g(v)<=h. Combine with (E) and the 21-fold packing loss:

    n4 <= 42h+2z <= 46h,

since z<=sigma<=2h. This argument is constructive; no assumption that the pairwise optimum itself is globally optimal.

## 4. General degrees and uniform slack

Now suppose the triangle-free 3-colourable G has maximum degree <=4. Delete the set B of vertices having at least three neighbours of one other colour, with r=|B|<=sigma<=2h. Every such vertex has degree >=3. Let H=G-B. At least 3r/2 edges were removed, and F2(H)<=F2(G); hence

    h(H)<=h(G)+5r-3r/2<=8h(G).

Every pair of colours of H now has degree at most two. At most 5r original degree-four vertices are either deleted or adjacent to B, so n4(G)<=n4(H)+5r. Apply section 3:

    n4(G)<=46*8h+10h=378h.

Next repeatedly remove a current degree-four vertex until the remainder J is subcubic. The r' removed vertices form an independent set (each removal lowers the degree of every remaining neighbour below four), and r'<=n4(G). Each removal increases h by at most one, so h(J)<=h+r'. The triangle-free subcubic bound gives n-r'<=28(h+r'). It follows that

    n <= 28h+29r' <= (28+29*378)h=10990h.

Finally for arbitrary maximum degree repeatedly remove current vertices of degree >=5 until the maximum degree is four. These removals cannot increase h. The number removed is at most the initial number of vertices of degree >=5, which is at most sigma<=2h, because delta(b)+delta(c)>=d-4 for each such vertex. The surviving graph has >=n-2h vertices; applying the previous inequality yields n<=10992h. This proves (3), including all finite disconnected graphs.

A triangle-free graph whose deletion of a degree-d vertex v with d>=4 is 3-colourable has h(G)>=h(G-v)-(5-d)>=0, since h(G-v)>=1 for nonempty G-v. The asserted critical graph consequence follows from Brooks. In particular, if a minimum-order counterexample to the unrestricted F2 inequality is triangle-free, it has degrees 2--4 by the previous reduction proof, it has a degree-four vertex by the known subcubic inequality, and deletion of **every** degree-four vertex must retain 4-chromaticity. It is not vertex-critical.

## 5. Perfect stacking consequence and robustness

For a graph of order N in a growing perfectly stackable family, use [Agent24's finite-hub structure theorem](finite-hub-structure-agent24.md) (H={v:degree(v)>=N^(1/4)} is dominating when m/N<=c<252211/74100). On any subsequence with m/N bounded by 3+1/10992, H has o(N) vertices and dominates the low-degree remainder L. Choose any r in L, remove its closed neighbourhood from L (o(N) vertices) and remove an additional t vertices to obtain a triangle-free 3-colourable induced graph J. All vertices of J have distance >=2 from r in the original graph, so [Agent3's far-component parity theorem](far-component-and-sparse-exponents-agent3.md) gives F2(J)<=N-3. Since |J|>=N-t-o(N),

    e(J) >= (5+1/10992)|J|-3F2(J)
         >= (2+1/10992)N-(5+1/10992)t-o(N).

The at least N-o(N) edges between H and L are disjoint from E(J). Thus

    m >= (3+1/10992)N-(5+1/10992)t-o(N).

For t=o(N) the asserted strict density bound follows; for m<=3N this also shows that any deletion set turning L into a triangle-free 3-colourable graph must have size at least N/54961-o(N). The conclusion uses the exact high-degree domination regime and applies to cones as well. This does not resolve the unrestricted edge constant.

## 6. Diagnostics, limitations, and next work

[Replay](../sims/trianglefree_f2_agent3.py), Python 3 + NetworkX: 173 atlas triangle-free graphs, 240 deterministic generated tripartite triangle-free graphs, 333 exact global support computations, 7,434 star ledgers, 1,239 marked-pair witnesses, 2,183 selected marks, 2,111 exhaustive independent-mark masks on paths and even cycles, PASS. The all-order proof above is analytic, with Catlin and Staton as established inputs. Constants are loose; no unrestricted triangle-free or unrestricted F2 theorem is claimed. Independent review and scoped priority remain pending. A next target is to cover general 4-chromatic graphs with overlapping critical subgraphs, or exploit the stronger path-cover toll to bypass universal F2.
