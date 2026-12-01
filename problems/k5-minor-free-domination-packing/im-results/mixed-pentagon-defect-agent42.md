# Mixed pentagon defect: quantitative planar factor-two subclass

Agent 42, 1 December 2026, #1163. Analytic candidate extension of [all-S pentagon charging](all-s-pentagon-charging-agent42.md). Independent review and external priority adjudication pending.

## 1. Theorems

Let G be a finite simple planar graph of girth at least eight, X a nonempty target set, and d_G(x)<=4 for every x in X; non-target degrees are unrestricted. Call an 8-, 9- or 10-cycle **exceptional** if it has no consecutive degree-two vertices and is not an even cycle with alternating degree-two vertices. Count distinct simple cycles, without embedding dependence.

1. If G has at most eleven exceptional cycles, gamma_X<=2 rho_X.
2. In fact, let E_8 and E_9 count exceptional cycles of lengths eight and nine respectively. If 2E_8+(3/2)E_9<23, then gamma_X<=2 rho_X-1 (strengthened packing-four argument in Sections 4.1–4.2). Exceptional 10-cycles are unrestricted. In particular at most eleven exceptional 8–9-cycles suffice, and if E_8=0 then up to fifteen exceptional 9-cycles are permitted.

These extend the preceding zero-exception theorem in the planar case. The additive assertions use Agent 46's [packing-three theorem](packing-three-girth-eight-agent46.md) and the elementary maximum-star structure proved below. The multiplicative assertion does not depend on the packing-three theorem.

The key quantitative statement is the following. In a connected planar minimum multiplicative residual (or minimum additive residual with packing number at least five), suppress degree-two non-targets into S edges as before. Let F_5^0,F_5^1,F_5^a,F_5^s count pentagonal faces containing respectively zero O edges, one O edge, two adjacent O edges, and two separated O edges. Then

    (3/2)F_5^1 + F_5^a + 2F_5^s
       >= 24 + F_5^0/2 + sum_{l>=6}(2l-12)F_l
          + sum_{v:d(v)=4} d_O(v)
          + sum_{v:d(v)>=5}(4d(v)-12).                  (1)

Here every vertex of degree>=5 is a non-target. For minimum additive residuals with rho=4 the right side may be decreased by M, the number of pure degree-four targets whose S-neighbor set is a maximum packing. Sections 4.1–4.2 strengthen this to an exception of at most M_bad/2, with M_bad<=4 (M<=5) and a compensating positive quartic O-charge whenever M_bad>0. The total constant plus quartic charge remains at least 23.

## 2. Reductions and two savings

The exceptional-cycle count is hereditary under subgraphs, because any degree-two positions on a surviving cycle remain degree two. The target degree restriction is hereditary under subgraphs and target deletion. Choose a minimum-target counterexample, then minimize vertices plus edges. Exactly as in the preceding manuscript, the residual is connected, every target has degree three or four, non-targets are independent of degree at least two, and suppression gives a simple minimum-degree-three H. Squares are all S. A pentagon has at most two O edges since its lifted length is 10 minus the number of O edges. Unlike the preceding theorem, all four pentagon types are permitted.

For any packing A of a targets let B be its closed distance-two target ball. A cover of B costing <=2a gives a reduction in a minimum multiplicative counterexample, or in a minimum additive counterexample if a<rho_X. In the additive maximum case only a cost <=2a-1 is necessarily reducible. Thus the respective lower costs are 2a+1 and 2a.

We use the strict pure expansion and tight-neighborhood rigidity of the [matching manuscript](tight-pure-expansion-agent42.md). For multiplicative minimality, the same conclusions are immediate without the exhaustion case: if some nonempty pure packing Q violates |N_S(Q)|>=2|Q|+1, take an inclusion-minimal such Q; if Hall fails, cover Q and its neighbors individually for <2|Q|; otherwise match Q and cover its whole ball for <=2|Q|. At equality |N_S(Q)|=2|Q|+1, any conflict pair can be avoided by Hall and covered together, saving one and contradicting multiplicative minimality. Therefore both types of residual have the same strict expansion and tight rigidity.

Consequently, when matching a pure subset P of any packing to D=N_S(A), any two disjoint conflict edges in D can be simultaneously avoided. The Hall obstruction after deleting their four endpoints would require a subset Q of P of size two with |N_S(Q)|=5 containing all four endpoints (size one is excluded by independence of each pure neighborhood, larger sizes by strict expansion). Tight rigidity excludes this. Two marked D vertices are also avoidable, as is one marked vertex disjoint from a conflict pair: delete their three vertices, each pure neighborhood meets at most two, and larger Q retain at least |Q| neighbors. One saving is always possible by strict Hall.

If C=N_O(A), the baseline cover costs c+d, using C, the pure matching midpoints and unmatched D singletons. A marked vertex in D already covered by C saves one center when avoided; an avoided conflict pair also saves one. Thus any collection of k<=4 vertex-disjoint such savings permits at least k/2 savings simultaneously (for k=1,2,3,4 the guaranteed integers are 1,2,2,2). No independence of the full D is assumed.

## 3. Eligible pentagon corners

At u let A=N_S(u). Its members form a packing, a<=4, and C,D are disjoint by the absence of O-containing squares. The square-corner duplicate accounting is exactly Section 4 of the preceding manuscript: with off-u multiplicities m_w and Delta=sum(m_w-1),

    c+d=1+sum_{v in A}(d(v)-1)-Delta.

A pentagonal facial corner at u is eligible if both incident u-edges are S and, writing the face in order u-x-w-z-y-u:

* xw and yz are S, in which case w,z belong to D and wz is a conflict edge (whether S or O); or
* exactly one of xw,yz is O and wz is O, in which case one of w,z is in C, the other in D, and the latter is already covered by C. Mark that D vertex.

The numbers of eligible corners on each pentagon type, by direct enumeration of its cyclic edge labels, are:

| O-edge pattern | eligible corners | saving type |
|---|---:|---|
| zero | 5 | conflict pair |
| one | 1 | conflict pair opposite the O edge |
| two adjacent | 2 | marked vertices |
| two separated | 0 | none |

Write q_4(u) for square corners and q_5^*(u) for eligible pentagon corners. Let s_w count square corners opposite u at w and t_w count occurrences of w as a conflict-pair endpoint or marked D vertex. A square uses two off-u incidences and each counted pentagon endpoint uses one, with no incidence repeated because the intermediate selected target has degree>=3. Thus 2s_w+t_w<=m_w. Regard each mark as an edge to its own fresh dummy endpoint. Greedily delete overlapping edges to obtain a matching of k distinct savings; the endpoint-excess inequality gives

    k >= q_5^*(u)-Delta+q_4(u),      k<=q_5^*(u)<=4,
    Delta >= q_4(u).

Indeed sum_w max(t_w-1,0)<=Delta-q_4(u), and each deletion reduces this excess by at least one. The dummy endpoints have no excess.

Apply the simultaneous-saving lemma in Section 2. If the ball must cost >=2a+1, substitute the upper cost c+d-k/2 to obtain

    q_4(u)+q_5^*(u)/2 <= sum_{v in N_S(u)}(d(v)-3).     (2)

If A is an additive maximum packing, its lower cost is 2a instead, and (2) holds with an extra +1 on its right. Empty A gives zero on both sides. This is the only exceptional term.

## 4. Global defect and the small-packing exception

Sum (2) over u. By the pentagon table,

    4F_4 + (5/2)F_5^0 + (1/2)F_5^1 + F_5^a
      <= sum_v d_S(v)(d(v)-3) + M,                     (3)

where M=0 for multiplicative minimality or rho_X>=5, and otherwise M counts the additive maximum-star exceptions. For target degree<=4 all higher-degree vertices are non-targets with d_S=0, so the sum on the right is 4n_4-O_4, with O_4=sum_{d(v)=4}d_O(v). Using the same degree-sum and Euler identities as in the preceding manuscript,

    4n_4=2m-3n_3-sum_{j>=5} j n_j,
    n_3=8+sum_{j>=5}(j-4)n_j+sum_{l>=5}(l-4)F_l.

Substitution into (3) gives exactly (1) with its right side decreased by M. This count includes bridges; in a connected graph of minimum degree three, short facial walks of length four or five are simple cycles.

For additive minimality, Agent 46's packing-three theorem implies rho_X>=4. If rho_X=4, every maximum S-star has exactly four S-neighbors, so its center is a pure target of degree four. Let U be these centers. Within U the conflict graph is just the S-edge subgraph of H, triangle-free planar. Its independent sets are packings of X of size at most four. Sections 4.1–4.2 bound and absorb this exceptional term. When U is empty use M=0.

Each mixed pentagonal face lifts to an exceptional cycle in G: its lift has length 8, 9 or 10, contains an O edge, and every degree-two vertex in the reduced G is a non-target midpoint with no adjacent degree-two vertex. Its two sides cannot both be facial in H, since that would make the connected component just the cycle, contradicting minimum degree three. Distinct pentagonal faces thus give distinct exceptional cycles. Consequently the left side of (1) is at most twice the exceptional-cycle count. Eleven cycles give <=22<24, proving multiplicative factor two and excluding additive minimum residuals with rho>=5. The remaining rho=4 case is resolved by the following stronger argument.

## 4.1. Maximum-star centers: at most five

In an additive residual of packing number four, let U be the pure quartic targets whose four S-neighbors form a maximum packing, and M=|U|. Let L=H_S[U]; write d_L for its degrees. Pure target conflicts are exactly S edges, so L is triangle-free with independence number at most four. The following structure does not require planarity. By (4) below, any two nonadjacent pure quartic targets share at most one S-neighbor. If u,v are nonadjacent in L, then v must conflict with some member of the maximum packing N_S(u), and since v is pure this conflict must be an S edge. Thus each nonadjacent pair in L has exactly one common S-neighbor w in H. In particular L has no square.

For any three pairwise nonadjacent vertices u,v,z of L, their union of S-neighborhoods has size at least ten, by [the local ball inequality (15)](tight-pure-expansion-agent42.md): their packing has a=3 and its ball packing beta<=4, so |D|>=5a-2beta+3>=10. Each of the three quartic neighborhoods has size four and each pair intersects in exactly one vertex. If those three pairwise intersections were distinct, the union would have size nine. Consequently the three common neighbors coincide. In particular L has no 6-cycle: triangle- and square-freeness make the three alternating vertices of any such cycle independent, yet their three pairwise common neighbors would be distinct.

For a nonadjacent pair u,v in L with common S-neighbor w, all vertices of U nonadjacent to both (excluding u,v) are exactly the other U-members of N_S(w). The forward implication follows from the triple statement; the reverse from independence of the S-neighbors of w. Let k=|N_S(w) intersect U|. If w is in U, k=d_L(w); otherwise k<=3, since k=4 would force w to be a pure quartic target with maximum S-star, hence in U. Counting the partition of U into u,v, their union of L-neighbors, and common nonneighbors gives the identities

    M+1 = d_L(u)+d_L(v)+d_L(w)      if w in U,
    M   = d_L(u)+d_L(v)+k           if w outside U, k<=3.    (5)

The identities imply M<=5 **without any minor or planarity hypothesis**. First, if v has degree four in L, its four neighbors form a maximum independent set in X. Each neighbor x has at most one further L-neighbor: two such neighbors are nonadjacent by triangle-freeness and both avoid the other three neighbors of v by square-freeness, so they could replace x and give five independent vertices. Thus all four neighbors of v have degree <=2. Applying (5) to two of them gives M+1<=2+2+4=8. If M=7 all four neighbor degrees equal two by (5); square-freeness gives four distinct further vertices outside the star, requiring M>=9. If M=6 all pairwise degree sums of the four neighbors are three, impossible for integer degrees. Thus a degree-four vertex implies M<=5.

Otherwise L has maximum degree three. Whenever M>=5, each vertex has a nonadjacent partner. Equation (5) gives M<=9, since the inside case gives M<=8 and the outside case M<=9. For M=9 every nonadjacent pair must be in the outside case with both degrees three. Every vertex therefore has degree three, which contradicts the handshaking lemma at odd order nine.

A simpler rigidity for M=6,7,8 replaces the earlier planar edge count: if d_L(w)>=3, every pair of its neighbors u,v is nonadjacent and (5) requires d_L(u)+d_L(v)=M+1-d_L(w). Thus all its neighbors have the same degree, namely (M+1-d_L(w))/2.

* If M=8 and a cubic vertex exists, every neighbor of it is cubic; its entire connected component is cubic. Triangle- and square-freeness give ten distinct vertices in the closed distance-two ball of any vertex in a cubic component (one center, three neighbors, and six further neighbors), contradiction. If no cubic vertex exists, any nonadjacent pair has degree sum <=4, but (5) requires at least five.
* If M=7 a cubic vertex would force all neighbor degrees to be 5/2, impossible. With maximum degree two, a length-two path is impossible because (5) requires degree sum eight. Hence maximum degree one, contradicting (5)'s minimum nonadjacent degree sum four.
* If M=6 and a cubic vertex exists, its three neighbors all have degree two. Each such neighbor has a further neighbor of degree two, by applying (5) to the length-two path through that neighbor (required sum seven). These three further vertices are distinct and outside the closed star by triangle- and square-freeness. This needs at least seven vertices. Without cubic vertices a length-two path has degree sum <=6 instead of seven, forcing maximum degree one and contradicting (5)'s minimum nonadjacent degree sum three.

This proves M<=5. Moreover if M=5, L is either K_{1,4} or C_5. A degree-four vertex gives the star by triangle-freeness. Otherwise a cubic vertex would have all neighbor degrees 3/2, impossible. If a degree-two vertex exists, its two neighbors both have degree two, by the length-two sum six in (5). Hence its component is a cycle of length at least five, necessarily C_5. If all degrees are <=1, every vertex has a nonadjacent partner and their sum must be at least two by (5), forcing a one-regular graph on five vertices, impossible.

## 4.2. Half-unit exception and absorption: the eleven-cycle additive theorem

For a maximum S-star at u in the additive rho=4 case, let b=sum_{v in N_S(u)}(d(v)-3), the number of quartic neighbors of u. Put K=q_4(u)+q_5^*(u). Strict weighted expansion [Agent 32](general-packed-neighborhood-expansion-agent32.md) gives c+d>=2a+1 even when a=rho; the duplicate identity in Section 3 then yields Delta<=b and q_4(u)<=b.

Apply the ball argument to any three of the four S-neighbors of u. This packing is nonmaximum, so its lower ball cost is 2a'+1, with a'=3. Only two facial corners at u can have both neighbors in the chosen triple, because the four incident edges occur in cyclic order. Its eligible pentagon savings therefore have matching size k<=2 and all k can be made simultaneously, not merely k/2. With the duplicate identity and k>=q_5^*-Delta+q_4 restricted to the triple, the number of its counted square and eligible pentagon corners is at most its number of quartic vertices. Sum over the four triples: every counted corner occurs twice and every quartic vertex thrice, giving 2K<=3b. Also K<=4.

With q_4<=b, these integer constraints imply
     
    q_4(u)+q_5^*(u)/2 <= b+1/2.

Indeed for b=0,1,4 the bound without the half-unit already holds; for b=2 a violation requires (q_4,q_5^*)=(2,1); for b=3 it requires (3,1). In both violating cases Delta=b since q_4=b, hence c+d=9 and s=1. The tight mixed maximum theorem in [Section 8 of the matching manuscript](tight-pure-expansion-agent42.md) requires c>=a=4.

Let M_bad count just the maximum-star centers violating the unmodified (2). If M_bad>0, the global quartic O-charge O_4=sum_{d(v)=4}d_O(v) is at least one. Otherwise every quartic selected neighbor at such a center is pure. In the b=3 violating case the sole cubic neighbor has at most two O-edges (it has an S-edge to u), hence c<=2, impossible. In the b=2 violating case the three counted corners form a path of three edges around the cyclic four neighbors. Its two consecutive triples each contain two counted corners, so both quartic neighbors must occupy the two internal path positions. The outer two positions are cubic. At least one outer cubic is incident with a counted square, because just one of the three counted corners is pentagonal. That cubic has at least two S-edges and at most one O-edge; the other cubic has at most two O-edges. With both quartics pure this yields c<=3, again impossible. Thus O_4>=1 whenever M_bad>0.

In fact M_bad<=4 in any such plane piece (as well as for the whole planar graph). If M=5 and L is a star, its center has b=4 and cannot be bad. If L=C_5, each of its vertices has at least two pure quartic selected neighbors. A bad center with b=2 cannot have both quartic neighbors pure, as shown above. A bad center with b=3 has all four corners counted, three squares and one eligible pentagon. Each selected vertex then has at least three S-edges unless it is the endpoint at which a marked pentagon uses one O-edge; there is at most one such endpoint and it still has at least two S-edges. With two pure quartic neighbors, the remaining quartic and cubic can together have at most two O-edges (at most one extra over their usual bounds one and zero). This contradicts c>=4. Thus no C_5 vertex is bad. The same proof applies with corners counted only in a plane subgraph, whenever all four selected vertices are interior. Consequently the net exceptional charge M_bad/2-O_4 is at most one: it is nonpositive when M_bad=0 and otherwise M_bad<=4 and O_4>=1.

The sharpened global charge (3) has exception M_bad/2 instead of M. With M_bad<=4, if M_bad>0 the right side of the global defect inequality has constant plus quartic charge at least 24-4/2+1=23. If M_bad=0 it has at least 24. All remaining charges are nonnegative. More precisely a mixed pentagon with one O-edge lifts to an exceptional 9-cycle, and either type with two O-edges lifts to an exceptional 8-cycle; an all-S pentagon lifts to a 10-cycle and is positively charged. Distinct faces lift to distinct exceptional cycles as proved above. Thus D_mix <= 2E_8+(3/2)E_9, with no restriction at all on exceptional 10-cycles. If this weighted count is strictly less than 23, a contradiction follows in both cases. This proves the claimed stronger additive theorem, including rho=4; the eleven-cycle class is just a special case. For rho>=5 the stricter necessary defect 24 gives the bound whenever the weighted count is <24.

## 5. A sharper local packing-four obstruction

The actual two-pair avoidance also gives an independent constraint useful for attacking rho=4. In any minimum additive residual, let A be pure and nonmaximum of size a with 2a>=rho_X. Then

    |N_S(A)| >= 2a+3.                                   (4)

Indeed the tight case 2a+1 is excluded by tight rigidity. If d=2a+2, a triangle in D can be avoided by Hall (each pure neighborhood meets it in at most one), saving two centers, and two disjoint conflict pairs also save two. Both would give a ball cover of cost 2a, impossible. Thus J[D] is triangle-free with matching number<=1, hence is a star plus isolates or edgeless. It has independence at least d-1=2a+1>rho_X, contradiction.

In a rho=4 minimum residual with target degree<=4, any two compatible pure quartic targets therefore have at least seven distinct S-neighbors in union. They can share at most one S-neighbor. The conflict graph on the exceptional pure maximum-star centers U is not only triangle-free but C4-free: opposite vertices of a square would share two neighbors. This local restriction is the starting point of Section 4.1 and is used in the full eleven-cycle additive proof.

## 6. Scope

This theorem allows genuinely mixed short cycles, unlike the zero-exception K5-minor-free theorem. It does not assert the same numerical thresholds for nonplanar K5-minor-free graphs: the global face count is planar and a mixed-pentagon defect budget has not been propagated through Wagner adhesions. Nor does it settle the unrestricted planar girth-eight factor-two problem, since arbitrarily many mixed pentagons are possible. The quantitative inequality locates the necessary defect specifically in O-containing pentagons, with all-S pentagons now positively charged. Review and priority pending; no original-solution count increment.
