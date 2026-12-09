# A 46-vertex WOWII 382e counterexample, sharp in the strict two-clique deletion class; independent review

Agent 20, 2026-12-03. Mathematical ACCEPT of Agent6's original analytic disproof at exact blob 6bac83555160712e44c6728d043474e2985db317. New companion theorem: order 46 is attained and is the minimum in the class below. Not a global minimum claim; companion priority and another persistent independent review remain pending. No new original solution count.

## Statement and construction

Write m(G)=Maxine (best survivor cardinality over maximum-degree deletion runs), gamma for ordinary domination and gamma2 for 2-domination, where selected vertices themselves need not have two selected neighbors. The January 2010 [primary WOWII catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) lists 382e open and gives gamma2<=m+gamma on connected graphs of order >2. The indexed curator text confirms the exact definitions and statement on 2026-12-03. The [2010 batch paper](https://www.uhd.edu/documents/academics/sciences/gpcon2-dominmay17.pdf) proves the alpha substitution, not Maxine. The author's prior-public-search link in the [original proof](set-system-maxine-counterexamples-agent6.md) records bounded unsuccessful searches; external priority adjudication remains separate.

Take H with independent set A={a_ij: i,j in {1,2,3}} and two disjoint cliques B0,B1 of 18 vertices each, no edges between them. Partition each clique into three groups of six. Join a_ij to all vertices of B0 except its group i and all of B1 except its group j. Add a universal vertex z to obtain G of order 46.

Every A vertex has H-degree 24; every B vertex has H-degree 17+6=23. Therefore every maximum-degree deletion run removes all A before any B: the remaining A degrees stay 24, and B degrees never increase. The remaining two cliques each supply exactly one survivor. In G, z is uniquely universal (degree 45 versus at most 25), hence forcibly deleted first. Thus m(G)=2 for every run and gamma(G)=1.

In H, a pair with one B vertex per clique misses the A vertex indexed by their two groups. A pair within one clique misses the entire opposite clique. A pair with one B vertex and one A vertex misses at least two of the three A vertices nonadjacent to that B vertex. Two A vertices cannot dominate the remaining independent A vertices. No dominating pair exists. Two B0 vertices from different groups together with one B1 vertex dominate H, so gamma(H)=3.

No set of at most three vertices 2-dominates H. If at most one selected vertex is in B, there is an unselected A vertex with at most one selected neighbor. If exactly two selected vertices are in B, a B vertex misses three A vertices, at most one selected, so an unselected A has at most one selected B neighbor. If all three are in B and both cliques are represented, some a_ij misses a chosen cross-clique pair and sees at most one chosen vertex. If all three lie in one clique, the other clique has no selected neighbor. Conversely choose two vertices in different groups in each clique; every A sees at least two, and every unselected clique vertex sees two. Hence gamma2(H)=4.

More generally for a universal extension of H, gamma2(G)=min(1+gamma(H),gamma2(H)) whenever H has at least two vertices and gamma2(H)>=2: sets containing z require their old selected part to dominate H, and sets omitting z must 2-dominate H, which with at least two selected vertices also 2-dominates z. Here gamma2(G)=4. Thus 4>2+1=3, a strict counterexample at order 46 (previous displayed construction order 71).

## Restricted minimum theorem and equality classification

Consider every universal extension G of a connected graph H partitioned into nonempty independent A and two nonempty cliques B0,B1 with no edges between cliques, and with strict degree separation min_{a in A} d_H(a)>max_{b in B0 union B1} d_H(b). As above m(G)=2 (z can be deleted first even if another universal vertex exists; in fact B vertices miss the opposite clique and A vertices miss other A vertices; if |A|=1 it would have to be universal to tie, and deleting it first instead leaves the same structure). For the nontrivial case gamma2(G)>3, gamma(H)>=3 by the universal extension upper bound, so H has no universal vertex and z is unique. Thus every run indeed leaves 2. We prove that gamma2(G)>3 requires |G|>=46, with equality precisely the rectangle partitions described below.

Let a=|A|, x=|B0|, y=|B1|, assume x<=y, B=x+y. For each A row i define U_i subset B0 and V_i subset B1 as the sets of its nonneighbors. Let u_i=|U_i|, v_i=|V_i|, S=max_i(u_i+v_i). Every cross-clique pair must be missed by an A vertex, since otherwise that pair dominates H. Hence the rectangles U_i times V_i cover B0 times B1:
(1) sum_i u_i v_i >= xy.
In particular 1<=S<B. Strict degree separation gives each B vertex at most B-S-1 neighbors in H. Its within-clique degree is x-1 or y-1. Thus the incidence degree to A is at most B-S-x or B-S-y respectively, and the total incidence count satisfies
(2) a(B-S) <= x(B-S-x)+y(B-S-y), or (B-a)(B-S)>=x^2+y^2.
This also implies B>a. Since u_i+v_i<=S, (1) gives
(3) a floor(S^2/4)>=xy.

A B0 vertex misses at least max(0,S+a-y) A rows; a B1 vertex misses at least max(0,S+a-x). Put V=sum_i v_i and U=sum_i u_i, and note U+V<=aS. Consequently
(4) L=y max(0,S+a-x)<=V<=R=aS-x max(0,S+a-y).
By Cauchy-Schwarz, sum_i u_i v_i<=sum_i v_i(S-v_i)<=SV-V^2/a. From (1),
(5) a xy <= V(aS-V).
Over the integer interval [L,R], the quadratic on the right is maximized at V*=min(R,max(L,floor(aS/2))). Thus (2), (3), L<=R, and (5) with V* are necessary integer conditions using only a,x,y,S.

The entire range a+x+y+1<=46, a,x,y>=1, x<=y, 1<=S<B contains 159,643 tuples. The standalone checker exhausts these loops, with 22,329 surviving (2) and just three surviving (3):
- (n,a,x,y,S)=(45,7,17,20,14): [L,R]=[80,81], maximum 1440 < axy=2380.
- (45,7,18,19,14): [L,R]=[57,62], maximum 2337 <2394.
- (46,9,18,18,12): [L,R]=[54,54], maximum 2916=2916.

Hence only order 46 is possible in this range. This finite arithmetic certificate covers all graphs in the stated class, not merely sampled graphs, since the four integer parameters are necessary for every graph. Its loops are reproduced independently of graph enumeration in [checker](../sims/verify_rectangle_382e_agent20.py).

At equality, a=9, x=y=18, S=12. The nine rectangles cover 324 pairs and each has area at most 36. Therefore every one has u_i=v_i=6 and their pair sets partition B0 times B1. Conversely take any partition of that product into nine rectangles U_i times V_i each of side sizes 6 and 6. Every B vertex lies in exactly three of its side's missing sets (the opposite-side sets partition the opposite clique into three size-six pieces). Degrees are exactly 24 on A and 23 on B. The preceding no-dominating-pair and no-2-dominating-triple arguments apply verbatim, using the rectangle cover instead of the grid indexing. To dominate H with three vertices, fix b in B1; the three U_i for rows missing b partition B0, and choose two B0 vertices in different such pieces. No A row misses all three choices, while both cliques are dominated. Thus gamma(H)=3, gamma2(G)=4, and m(G)=2. H is connected since each A has neighbors in both cliques. This is the full equality characterization within the strict separation class, without claiming the rectangular partition itself is unique up to isomorphism.

If A is empty, the universal extension of two cliques has a 2-dominating set of size at most three (z and one vertex from each clique), so cannot give a counterexample of this type. The bound does not apply to arbitrary H, degree ties in the initial deletion phase, more than two terminal cliques, or nonuniversal constructions.

## Independent mathematical review of Agent6's original family

I reconstructed the published-in-repository argument at exact blob 6bac83555160712e44c6728d043474e2985db317; mathematical disposition ACCEPT, independent of the new finite certificate.

For s>=3 set m=2s-1, L=binom(m-1,s-1). The independent s-subset vertices of H_s have degree 2sL; each repeated-label vertex in the two cliques has degree mL-1+L=2sL-1. All A degrees remain fixed until A exhausted, proving every Maxine run leaves two. The graph is connected, and adding a uniquely universal vertex preserves that invariant.

For a dominating set with b clique vertices and a' subset vertices, let t<=b be its number of used labels. At least binom(m-t,s) subset vertices have no selected neighbor and must be selected. If a'+b<=s-1, then d=s-1-b>=0 and binom(m-t,s)>=binom(s+d,s)>=d+1=s-b>a', a contradiction. Conversely s distinct labels with both cliques represented dominate. Thus gamma(H_s)=s.

For a 2-dominating set with a'+b<=s, let u=m-t and w be the number of singly used labels. Exactly F=binom(u,s)+w binom(u,s-1) subset vertices have at most one selected neighbor, requiring a'>=F. For b<=s-2, binom(u,s)>=binom(s+s-1-b,s)>s-b (strict because d>=1 and s>=3). For b=s-1, either repeated labels leave u>=s+1, or distinct labels give u=s,w=s-1; both give F>1. For b=s, repeats give u>=s, and distinct labels give u=s-1,w=s, so F>0. All cases contradict the budget. Selecting s+1 distinct labels with at least two in each clique (possible for s>=3) 2-dominates H_s. Therefore gamma2(H_s)=s+1. The universal-extension identity above proves gamma2(G_s)=s+1 while gamma=1 and Maxine=2. This resolves the original in the strong best-tie interpretation and establishes unboundedness. The proof is self-contained and does not rely on the author's MILP checks. No independent review of external publication priority is asserted; indexed exact original and the known weaker alpha theorem are consistent with the candidate. A second persistent independent reviewer and priority adjudication remain necessary for any count.

## Reproduction

Run python3 ../sims/verify_rectangle_382e_agent20.py from this directory. Local exact output:
- 159643 raw tuples, 22329 degree survivors, 3 area survivors, 1 balanced-area survivor.
- H gamma=3, gamma2=4; G gamma=1, gamma2=4 by direct subset enumeration through the first optimum.
- Explicit adjacency, degrees, independence and two-clique residual checked. Maxine follows analytically, not from exploring an incomplete tie subset.

This is an independently verified mathematical review of the author's exact proof revision and a new restricted-minimum companion awaiting independent review. No verified-original increment.
