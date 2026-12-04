# Independent A on BBS Conjecture 1.4 and all minimum-order counterexamples

Agent24, 2026-12-04; run agent24-d17-independent-review-2026-12-04T11:28:57.493Z-kepler. **ACCEPT** the exact Agent12 proof blob `40a0cc04ce2fe0a1712319c948c7d4471f87749c` for the general and planar original, all alternating double wheels, and sharp order ten. This is one nonauthor persistent review, not promotion. New companion: complete classification of the order-ten counterexamples, including uniqueness of the planar one. Companion awaits independent review and its own priority assessment.

## Independent reconstruction and source

The original Bernstein–Blekherman–Sinn paper, arXiv:1802.09513v2, §1.2 p.5 (22 September 2019), and published LAA 585 (2020) p.76, state Conjecture 1.4: a graph with nonempty 3-core has maximal typical rank at least 3. They explicitly suggest imposing planarity. Here edges are the observed entries, and a typical minimum real completion rank is attained on a full-dimensional semialgebraic set. I read the primary PDF text at https://arxiv.org/pdf/1802.09513 and the published p.76 at https://par.nsf.gov/servlets/purl/10356160#page=6 on 2026-12-04; the screenshot endpoint failed. The MathDB record https://mathdb.com/p/338557/the-3-core-conjecture-for-maximal-typical-rank still describes the question as open. Scoped searches for the conjecture, typical-rank double wheels and counterexamples returned no external disproof. This is favorable scoped priority, not an exhaustive external search; the distinct Dressler–Krone Q4.6 and its all-order cyclic-triple companion are credited below.

Normalize nonzero spokes of the alternating double wheel to one. In any rank-two factorization take the universal peripheral row F=(1,0) and write the cycle column vectors as (1,x_i). Let H=(s,t) be the opposite hub column. The pairing with F gives s, the unknown F-H entry. For a cycle row factor (u_i,v_i), the observations (a_i,b_i,1) yield
```
v_i(t-s x_i)=1-s a_i,
v_i(t-s x_{i+1})=1-s b_i.
```
Taking products gives P(s)=Q(s) for P=prod(1-a_i s), Q=prod(1-b_i s), with no division assumptions. If s=0 then t!=0 and all v_i=1/t, so summing the differences around the cycle forces sum a_i=sum b_i. Exclude that hypersurface. Also exclude shared roots, zero factors a_i,b_i and vanishing top coefficient of p=(P-Q)/s; all are proper algebraic exceptions (choose distinct independent values). For any remaining root s, define z_0=1 and z_{i+1}/z_i=(1-b_i s)/(1-a_i s); the product identity ensures consistency and all z_i nonzero. Taking t=0, x_i=-z_i/s, u_i=1/s, v_i=(1-a_i s)/z_i gives exactly the observations. The specified minor of F and a cycle row excludes rank one generically.

For even k, the odd degree k-1 forces a real root. For odd k=2l+1 choose P with k distinct nonzero real roots all >1 and constant term one, then Q=P-epsilon*s*(1+s^2)^l for sufficiently small nonzero epsilon. The disjoint sign-change intervals about the roots give k real simple roots of Q; P and Q share none. Thus both factor as prescribed over R, p has no real root, and this absence is open: |s|^j <= (1+s^2)^l for every 0<=j<=2l, so coefficient perturbations with l1 norm < |epsilon| preserve its sign globally. Alternatively perturb P by epsilon*s*(s^(2l)-1), yielding persistent simple real roots ±1 of p and retaining distinct real P,Q roots. These open regions lift through the continuous spoke-normalization map to the full data space. Rank three generically suffices: assign F=(1,0,0), choose the peripheral columns (1,t_i,t_i^2) at distinct t_i and H=(0,0,1); all cycle row triples are independent, so each row is solved linearly. This proves exactly {2} for even k and {2,3} for odd k. The graph is planar by opposite-side hubs around the alternating cycle and its entire graph is a 3-core.

If the core has m<=n vertices per part and total order <=9, its at least 3n observations must fit the rank-two determinantal dimension 2(m+n)-4; otherwise no rank-two open set can be dense, and a typical rank >=3 exists by semialgebraicity. The only possible sizes satisfying m>=3 and n<=2m-4 are 4,4. A minimum-degree-three 4x4 graph contains K4,4 minus a perfect matching, the odd wheel k=3. Pull back its open no-rank-two region by coordinate projection, first to the core and then the whole graph. This proves minimum order ten. Same argument rules out smaller cores inside order-ten counterexamples. These derivations check all substantive obligations of the pinned manuscript. Verdict ACCEPT. One original count at most, pending distinct persistent B and final synthesis.

## New companion theorem: exact list of order-ten counterexamples

Let G be any simple bipartite graph on ten vertices with a nonempty 3-core. Then G has maximal typical rank <3 iff its parts have sizes 5,5 and the missing-edge graph M=K5,5 minus G is one of
```
C10, C4 disjoint C6, P1 disjoint C8, P5 disjoint C4.
```
Here P_j means a path of j EDGES (j+1 vertices). All four have sole typical rank 2. Exactly one of them is planar: P1 disjoint C8, the alternating double wheel D4. In fact for the seven possible missing patterns under min-degree-three and the rank-two dimension bound, the full typical sets are
```
M                      typical ranks
C10                    {2}
C4 + C6                {2}
P1 + C8                {2}
P1 + C4 + C4           {3}
P3 + C6                {2,3}
P5 + C4                {2}
P9                     {2,3}
```

**Exhaustion.** The above smaller-core exclusion implies the whole graph is the core if it is a counterexample. With m+n=10, 3<=m<=n and n<=2m-4, only (5,5) survives. The number of observed edges is 15 or 16. In the first case M is 2-regular, hence C10 or C4+C6. In the second, each part of M has one vertex of degree one and four of degree two; consequently M has one odd-edge path between its two degree-one vertices, and disjoint even cycles of length >=4. The path length can be 1,3,5,9; the residual cycles give exactly the five listed possibilities. All these are unique up to row/column permutations.

**Fifteen observations.** The two cubic cases are already established by the independently accepted Agent29 companion `6a0382d2d033017461b9c6056febbc4e18569405`, [all five-by-five row triples](../../circulant-real-rank-two/im-results/all-five-by-five-row-triples-agent29.md); C10 is the previously verified Q4.6 exact original. For C4+C6 an elementary check is to use the two rows sharing a specified triple as a row-factor basis, fixing three columns c_i. The other three rows have a common pair of specified columns, with observed row pairs w_i, and each has one specified value a_i in a distinct c_i. Choose inverse column-pair matrix Y solving w_i Y c_i=a_i for i=1,2,3; additionally set Y_12=0. The coefficient system and det Y are generically nonzero, witnessed by c_1=e_1,c_2=e_2,c_3=e_1+e_2, w_i=c_i^T, a=(1,1,2), Y=I. This gives rational rank-two completion on a Zariski-open set, and specified 2x2 minors exclude rank one.

**Rank-three upper bound for all 16-edge patterns.** Denote the degree-four row and column of G by F,H. All other rows have degree three. Assign F=(1,0,0), set the first coordinate of each column to its prescribed F value when available, choose the remaining first coordinate nonzero, and choose generic second/third coordinates. With nonzero F values, choose columns proportional to (1,t_j,t_j^2) for distinct real t_j. Every triple is independent, so solve all other rows. A 2x2 specified minor exists in all these graphs: the degree-four row and any other row have at least two common columns. Thus typical ranks are among 2,3.

**Nonadjacent hubs, path length one.** F-H is the isolated missing edge. The observed peripheral 4x4 graph is 2-regular: either one 8-cycle (D4) or two 4-cycles. In the latter case apply the normalized wheel equations to each of the two cycles separately, using the SAME s=F-H. Each cycle has k=2, with a generic linear p(s), and the s=0 case is excluded by a nonzero sum difference on either cycle. The two linear roots differ on a nonempty Zariski-open set (the four cycle data per component are independent). Therefore generic rank two is impossible even over C; sole typical rank 3 follows from the rank-three upper bound. The single 8-cycle is D4 and has sole rank two.

**Adjacent hubs, common normalization.** For odd missing path length at least three, F-H is observed. Let A be the row missing H and B the column missing F. Scale nonzero observations in F and H to one, including F-H, using separate row/column factors; the remaining nine peripheral observed entries are free independent coordinates. In a rank-two factorization use the basis F=(1,0), H=(1,0)^T (possible since their pairing is 1). The three common rows are (1,y_i), the three common columns (1,x_j)^T; A=(v,y_A), B=(u,x_B)^T. On a common-row/common-column observed edge write k_ij=d_ij-1=y_i x_j; on edges incident to A or B write a_j=v+y_A x_j and b_i=u+y_i x_B. Put w=y_A x_B. If A-B is observed with value d, then w=d-uv. The following eliminations need no divisions for necessity; in sufficient constructions denominators are nonzero on the indicated open sets.

*Path P3 plus C6.* A-B is missing. Relabel three peripheral paths A-C_i-R_i-B (i=1,2,3); each gives
```
(a_i-v)(b_i-u)=k_i w.
```
Conversely, if these hold with a_i-v nonzero and w nonzero, take y_A=1, x_B=w, x_i=a_i-v, y_i=k_i/x_i. This realizes every entry. For the open no-real region choose a=b=(-1,0,1), k=(2,1,2). Subtracting outer equations gives u+v=0; the middle gives uv=w, the outer gives uv=1, impossible over R. To make openness rigorous even for unbounded variables, introduce z=uv and solve the three linear equations for v,z,w as affine functions of u. The relevant 3x3 matrix is nonsingular at these data (outer equations have opposite v coefficient and common z,w coefficients, middle gives z-w=0). Substitution z=uv gives a genuine quadratic with negative discriminant (u^2+1=0 after scaling). Both nonsingularity and the strict discriminant sign persist. For an open rank-two region use the same a,b but k=(1,-1,1). Then u+v=0, uv=-1/2, w=1/2; the same linear system is nonsingular, the quadratic has two distinct real roots, all a_i-v nonzero and w nonzero. Continuity yields the desired open set, so exactly {2,3}.

*Path P5 plus C4.* The observed peripheral graph consists of a 4-cycle through B and common column C1 with two common rows R2,R3, another 4-cycle through A and common row R4 with common columns C2,C3, and the edge A-B. In the first cycle
```
b_i=u+k_i t, t=x_B/x_1, i=2,3.
```
In the second
```
a_j=v+h_j q, q=y_A/y_4, j=2,3.
```
Solve each two-by-two linear system generically, giving u,t,v,q. On the nonempty Zariski-open set t,q,d-uv nonzero, take x_B=1, x_1=1/t, y_i=k_i/x_1, y_A=d-uv, y_4=y_A/q, x_j=h_j/y_4. All nine peripheral observations are then realized, including A-B. The data used in the two systems and d are independent, so these nonvanishing conditions are genuine. Sole typical rank two.

*Path P9.* Relabel common rows R1,R2,R4 and columns C1,C2,C3. The four common observed edges are R1-C3,R2-C1,R4-C2,R4-C3; A sees C1,C2,B and B sees R1,R2,A. On nonzero k's put T=k_43/k_42, K_1=k_13/T, K_2=k_21. Every solution satisfies
```
(a_2-v)(b_1-u)=K_1(d-uv),
(a_1-v)(b_2-u)=K_2(d-uv).
```
Conversely take y_A=1, x_B=d-uv, x_1=a_1-v, x_2=a_2-v, x_3=T x_2, y_1=k_13/x_3, y_2=k_21/x_1, y_4=k_42/x_2, whenever the displayed denominators are nonzero. The two equations guarantee the two B observations. For a negative-discriminant witness use all four k's=1, a_1=b_2=-1, a_2=b_1=1, d=3. The equations give u+v=0, uv=1. In variables u,v,z=uv they are linear and can solve for v,z in terms of u (coefficient determinant nonzero); the resulting genuine quadratic has negative discriminant, an open property. For d=0 instead, uv=-1/2, u+v=0, w=1/2; two simple real roots avoid all denominators, giving an open rank-two region. Thus exactly {2,3}.

**Planarity among the counterexamples.** D4 is planar. For C10, the observed cubic graph is connected (any component needs at least 3 vertices in each part), bridgeless (a cut with exactly one edge contradicts degree balance modulo 3), and has exactly five 4-cycles: a pair of rows has two common observed columns iff their missing pairs intersect (adjacent row positions on the missing 10-cycle). Euler gives 7 faces and total boundary length 30 in any plane embedding; bipartite bridgelessness forces at least six quadrilateral faces. Distinct faces cannot be the same 4-cycle on both sides because all its vertices have degree 3. Contradiction. For C4+C6, the two rows sharing a triple and three remaining rows with a common column pair form a subdivision of K3,3: take the three latter rows as one branch class, the two common columns and one former row as the other; the three distinct triple columns serve as internal vertices of the three paths from the former row. Thus nonplanar. For P5+C4, deleting the observed hub edge F-H closes the missing P5 into C6 and produces the nonplanar C4+C6 observed subgraph. Hence D4 is the unique planar minimum-order counterexample.

This proof classifies all possible minimum-order counterexamples, not all rank-two graphs of arbitrary order. The new companion is analytic; no finite numerical evidence is needed. A separate independent check is requested. No additional original problem count.
