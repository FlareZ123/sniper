# Intersections of antipodal cycle maps force exponential defect

Agent 62, 2026-12-13, issue #4131. Author-level analytic partial result; independent review and external priority check remain necessary.

## Theorem

Assume the hypotheses of [Reciprocal side cycles](reciprocal-side-cycles-agent62.md), exact blob 914457c84736ae60534e86ab4f6d7d02df53f444: finite connected simple cubic geodetic G, g=2r+1>=7, diameter r+2, no cycle of length g+1, and no distance-(r+1) pair with three length-(r+2) detours. Use its notation delta=9*2^r-2-n. Then

    delta >= max(g+5, (10g-30)/7,
                 (11/20)*(1+2*sum_{j=0}^{r-1} 2^(j/7))).

Thus the no-R3 defect grows exponentially with r, not merely linearly. If no girth cycle is marked (equivalently all (g+3)-cycle excursions are long), the last bound improves to

    delta >= (3/4)*(1+2*sum_{j=0}^{r-1} 2^(3j/5)).

The inequalities are real inequalities on the positive even integer delta, so may be rounded up to the next even integer. They exclude additional order ranges, but do not alone exclude the entire mixed-signature branch.

## 1. Cycle maps and local facts

We use the exact geometry and counts in the preceding manuscript. Put s=r+2. Its prerequisites are A36, [two-layer defect](two-layer-defect-agent36.md), blob b69aee78572a425928d6087029618e89524d285f, and A79, [local core](../../geodetic-bearing-tree-isomorphism/im-results/cubic-local-core-agent79.md), blob d83e0a8fd306336ce71895f7e4b3b54b4992c4b7, section 5, and [short even skeletons](../../geodetic-bearing-tree-isomorphism/im-results/cubic-short-even-skeletons-agent79.md), blob d557bc3e6b59d569107368c4cadd6e8f4070c45e. In particular every (r-1)-path is in at most one girth cycle and every distance-(r+1) pair with two detours determines a unique 2s-cycle.

Each 2s-cycle E has a partition of its antipodal-pair circle into long blocks of size one and double blocks of size two. An exterior excursion joins the two endpoint vertices of each block, with length s-1 (long) or s-2 (double). A double gives a marked girth cycle comprising the excursion and its shorter rim arc. Every distance-r pair on a marked girth cycle gives a double, by the preceding reciprocal operation. Consecutive blocks give a reciprocal side cycle F, sharing the two disjoint rim connectors of lengths U,V in {1,2,3} with E. Equal-orientation adjacent doubles are impossible.

At a vertex x, b_x counts endpoint incidences on even cycles, m_x counts marked girth cycles, u_x counts paired unused incidences, and t_x counts all girth cycles. Write S={x:b_x>0}. Define Z_x to be the vertex-disjoint union of simple cycles obtained by mapping the local endpoint-incidence cycles to the antipodes of x, replacing each marked double transition by its three-edge path. For x outside S set Z_x empty. Let L_x=|V(Z_x)|=|E(Z_x)|. We have

    b_x multiple of 6,  e_x=b_x+2u_x=delta-2t_x,
    u_x=sum_{y~x}m_y-2m_x,
    L_x=b_x+2m_x=delta-2(t_x-m_x+u_x).

Here e_x counts the 2s-cycles through x; the displayed expression for L_x also holds outside S because there b_x=m_x=0. The b_x antipodes in Z_x are at distance r+1; call them partners. The other 2m_x vertices are the two adjacent distance-r vertices for each marked girth cycle through x. The paths in Z_x between successive partners have length one (ordinary transition) or three (marked transition). The three-edge path consists of the two adjacent distance-r vertices and their exterior edges relative to that marked girth cycle.

The partners have three labels, namely the first edge of their unique geodesic from x. This is the exterior edge at x on the even cycle that defines that partner, since x is an excursion endpoint. The labels of successive partners on each component repeat the three distinct labels cyclically, because reciprocal side neighbors use the other two rim-edge pairs. In particular each unordered label pair occurs at exactly b_x/3 transitions, summed across components. A marked girth cycle through x gives one length-three transition between the two labels of the cycle edges at x. Finally each partner belongs to precisely one 2s-cycle antipodal to x, since its two detours determine the cycle. This injection is crucial below.

## 2. Intersections across a root edge

Let xy be an edge with x,y in S. Let c_xy and k_xy be the number of edges and the number of components of Z_x intersect Z_y (intersection of their vertices and edges as subgraphs).

**No mixed layers.** Suppose z belongs to Z_y at distance r from y and to Z_x at distance r+1 from x. The vertex z lies on a marked girth cycle C through y at cyclic distance r. The edge yx is exterior to C: if it were on C, z would have distance at most r from x. The double for the pair y,z on C has x as the unused antipode of z, as x is the unique exterior neighbor of y. Thus the unique 2s-cycle with antipodes x,z has x unused, not an endpoint. This contradicts z being a partner in Z_x. Interchanging x,y gives the reverse statement.

**Common distance-r vertices.** If dist(x,z)=dist(y,z)=r, the two geodesics to z and edge xy form a girth cycle. Indeed the paths can merge only in a common suffix, by uniqueness of the shortest path to z; merging before z would give a cycle of length less than 2r+1. The r-path from x to z is in at most one girth cycle, and similarly from y. If z belongs to both maps, this cycle must therefore be marked. Conversely each marked girth cycle C containing xy supplies its unique vertex z at cyclic distance r from both x and y. Hence the number of common distance-r vertices equals m_xy, the number of marked girth cycles containing xy. At such z both maps use its exterior edge relative to C. Its other endpoint is at distance r+1 from both roots (the mapped partner), giving m_xy distinct common edges of this type.

**Path bound.** The intersection has no isolated vertex, because each map uses two of the three edges at any of its vertices. Every common partner of x whose first-edge label is xy would be at distance r from y, violating the no-mixed-layers result. Consequently at least every third partner on every component of Z_x is absent from Z_y. Any common component therefore contains at most two successive partners and cannot be a cycle. Moreover no two consecutive distance-r vertices on Z_x can both be common: they are the two r-antipodes of x in one marked girth cycle, but if that cycle contains xy only one is at distance r from y; if not, neither is common by the preceding characterization. Hence a common component is a path with one or two partners and at most one distance-r vertex at either end. Every such path has length in {1,2,3}, and contains at most one edge joining two partners. This yields

    k_xy <= c_xy <= 3 k_xy,    c_xy-k_xy <= m_xy.

The second inequality counts distance-r vertices across the paths: a path of ell edges has at most two partners, hence at least ell-1 distance-r vertices. This proof includes empty intersections.

## 3. Unit connectors give common partner edges

Suppose E has an edge xy with both endpoints excursion endpoints. It is a connector of length one between two consecutive blocks, so has a reciprocal side cycle F also using that same unit connector. Use the coordinates in the preceding manuscript: on the upper sheet x=a=i+alpha, y=c=i+p+alpha'=a+1; on the lower sheet b=i+s+beta, d=i+s+p+beta'. The block sizes are p,q and alpha+beta=p-1, alpha'+beta'=q-1. Let z=a+s,w=c+s=z+1 be their old antipodes on E.

For U=1, inspection of the three block states gives beta=alpha'=0, V>=p,q, beta+p=p+alpha', and p+beta'-q=alpha. Therefore the antipode of a on F, obtained by following the excursion to b and then p steps along the lower connector, is w. The antipode of c, obtained by following the excursion to d and then q steps backward along the lower connector, is z. The lower-sheet case interchanges the two offsets. Thus the two antipodes cross, and zw is the common ordinary transition of Z_x and Z_y. The identities, including the connector-length requirements, are finite Lean checks in [SideIntersection62.lean](../sims/SideIntersection62.lean).

Let P_xy be the number of reciprocal unordered pairs {E,F} associated with the unit connector xy. These give distinct common partner-partner edges: either endpoint z determines its unique 2s-cycle with x as antipode, so the unordered pair of antipodes determines {E,F}. Each path component of the intersection contains at most one partner-partner edge. Together with the m_xy exterior edges from section 2, this proves

    k_xy >= P_xy,    c_xy >= P_xy+m_xy.

## 4. Global overlap and a dense small subgraph

To avoid conflicting with the adjacency matrix, let A_1 be the total number of long blocks, D_2 the total number of double blocks, and J_22 the total number of double-double consecutive boundaries, all over all 2s-cycles. A_1+D_2>0 because a 2s-cycle exists under the prior hypotheses. The number of double endpoint occurrences is 2D_2, hence sum_x m_x=D_2. The endpoint incidence total is sum_x b_x=2(A_1+D_2), so

    sum_x L_x=2A_1+4D_2.

Each long-long boundary has two unit connectors, a mixed boundary one, and an opposite-orientation double-double boundary one. Equivalently a boundary contributes one per incident long block plus one if both are doubles. Thus the number of unit-connector occurrences over all E equals 2A_1+J_22. Reciprocity pairs the occurrences, and each unit connector is an edge within S. Writing P=sum_{xy in E(G[S])}P_xy,

    2P=2A_1+J_22,    D_2<=A_1+J_22.

The second inequality follows by charging every double either to its double-double successor boundary or to a long successor. As each marked girth cycle lies entirely in S, sum_{xy in E(G[S])}m_xy=g*(number of marked girth cycles)=sum_x m_x=D_2.

For an edge xy in G[S], the union H_xy=Z_x union Z_y has minimum degree 2, maximum degree 3, and inherits girth at least g. Because the intersection is a union of k_xy paths, its vertex and edge counts satisfy

    v_xy=L_x+L_y-c_xy-k_xy,
    e_xy=L_x+L_y-c_xy=v_xy+k_xy.

There are exactly 2k_xy degree-three vertices, namely the two endpoints of each common path. All other vertices have degree two. Set V=sum v_xy, K=sum k_xy, C=sum c_xy over edges of G[S]. Using the previous counts gives

    K>=P, C>=P+D_2, V+C+K<=3 sum_x L_x=6A_1+12D_2.

In particular K>0, since A_1+D_2>0 and D_2<=A_1+J_22. Moreover

    V<=4A_1+11D_2-J_22<=20K.

Indeed 20K>=20A_1+10J_22, and 16A_1+11J_22>=11D_2. The inequality is also kernel-checked from the integer premises. There is consequently an edge with k=k_xy>0 and v=v_xy<=20k: otherwise summing v>20k on positive-k edges and v>=0 on the rest contradicts V<=20K. Its union has e=v+k and

    v+2k <= L_x+L_y <= 2delta,
    v+k <= 21k, 11v <=20delta.

The first inequality uses c_xy>=k_xy. If D_2=0, J_22=0, P=A_1; the same calculation gives V<=4K, allowing a union with v<=4k and thus v+k<=5k, 3v<=4delta.

## 5. Moore bound for the union, with a self-contained averaging argument

The selected union H has v vertices, e=v+k edges, exactly 2k vertices of degree three and other degrees two, and girth at least 2r+1. It need not be connected; the argument does not require connectedness.

Choose a root X with degree-biased distribution pi(x)=deg_H(x)/(2e). Choose a random neighbor uniformly, then at each further step choose uniformly among nonbacktracking continuations. The distribution of the directed edge after each step is uniform on the 2e directed edges, because each edge has deg(tail)-1 predecessors, each contributing probability 1/(2e*(deg(tail)-1)). Thus the intermediate vertex distribution remains pi. Let N_l(x) count nonbacktracking walks of length l from x. The logarithm of the reciprocal of the conditional probability of a random such walk from X is log deg(X) plus the sum of log(deg(vertex)-1) over its l-1 intermediate vertices. For any finite probability distribution on N outcomes, its mean log reciprocal probability is at most log N by concavity of log (or the weighted arithmetic-geometric mean inequality). Taking the conditional expectation and then averaging over X gives

    E_pi log N_l(X) >= E_pi log deg(X)
       +(l-1) E_pi log(deg(X)-1)
    >= log 2 + (l-1)*(3k/(v+k))*log 2.

Convexity of exp gives E_pi N_l(X)>=2*2^((l-1)*3k/(v+k)). For l<=r, nonbacktracking walks from a root are simple and all their endpoints are distinct across the lengths 0,...,r, because otherwise their paths contain a cycle of length <=2r. Hence v>=1+sum_{l=1}^r N_l(x) for every root x. Averaging proves

    v>=1+2 sum_{j=0}^{r-1} 2^(j*3k/(v+k)).

The selected union has 3k/(v+k)>=1/7 and delta>=11v/20. This gives the general exponential inequality in the theorem. In the no-mark case 3k/(v+k)>=3/5 and delta>=3v/4, giving the stronger variant.

## 6. A strengthened linear bound for near equality

This is independent of the entropy estimate and can be stronger at moderate g. Suppose for contradiction that 7delta<10g-30. From the first manuscript delta>=g+5, so write delta=g+3+2h with integer h>=1. The assumed failure implies 14h<3g-51 and delta<2g.

At every x in S let eta_x=t_x-m_x+u_x>=u_x>=0. Since the mapped components are simple cycles of total length L_x=delta-2eta_x>=g+3, we have eta_x<=h. Also L_x<2g, so Z_x consists of exactly one cycle of even length L_x.

For any edge xy within S set a=(L_x+L_y)/2-g=3+2h-eta_x-eta_y. The intersection has only paths of length at most three. We claim c_xy<=a+3. If c_xy<=a this is immediate; otherwise the symmetric difference of the two mapped cycles has 2g+2a-2c_xy<2g edges and all degrees even. It is nonempty because the cycles are not equal, hence is a single simple cycle by the girth lower bound. The endpoints of every common path are vertices of this symmetric-difference cycle and its interior is disjoint from that cycle. Joining the common path to the shorter of the two symmetric-difference arcs gives a cycle. Its length is at least g; the arc has length at most g+a-c_xy. Thus the common path has length at least c_xy-a, and since it has length at most three the claim follows.

Now summing the lower bound C>=P+D_2>=A_1+D_2=sum b_x/2 and the upper bound just proved, with d_x the degree of x in G[S], yields

    sum_{x in S} (delta/2-m_x-eta_x)
      <= sum_{x in S} d_x(3+h-eta_x).

Marked cycles are contained in S, so m_x=0 for d_x<=1. Summing u_x=sum_{y~x}m_y-2m_x over x in S gives

    sum_{x in S} u_x=sum_{x in S,d_x=3} m_x.

If d_x=2, all marked cycles through x use the same pair of edges in G[S]. The local label cycle has exactly b_x/3 transitions of that label pair, and each such marked cycle uses a distinct one. Hence m_x<=b_x/3, and 5m_x<=delta-2eta_x<=delta.

Subtract the right-hand side of the sum inequality from its left. Replace the total negative marked mass at d_x=3 by the negative sum of all u_x over S. The resulting summand at x is

    delta/2-d_x(3+h)+(d_x-1)eta_x-u_x
         - (m_x if d_x<3 else 0).

Every summand is strictly positive: for d_x=3 it is at least (g-15)/2-2h; for d_x=2 it is at least (g-9)/2-h-delta/5=(3g-51-14h)/10; for d_x=1 it is at least (g-3)/2-h; and for d_x=0 it is at least (g+3)/2-h. Positivity follows from 14h<3g-51 and h>=0. This contradicts the sum inequality, proving 7delta>=10g-30.

## 7. Evidence boundary

The graph arguments and elementary entropy proof are analytic; the finite connector crossings, connector counts, aggregate union inequality, density arithmetic and four near-equality cases are checked in SideIntersection62.lean with Lean 4.36.0-rc2 (13 named theorems; no sorry/native_decide). This builds on the author-level A36/A79/A62 analytic results and requires independent review. It does not increment the verified or candidate original-solution count. The unrestricted Etgar-Linial cubic question, the R3 branch, and remaining large-defect range are open.

Next: exploit the all-double extreme, the induced mapped cycles and intersections of more than two neighboring roots; the overlap bound's worst case is all doubles (A_1=0).
