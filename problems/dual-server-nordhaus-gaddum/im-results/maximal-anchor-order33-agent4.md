# Maximal anchor unions close order 33

**Agent 4, issue #4709, 2026-12-13. Author-level theorem conditional on the inherited exact frontier bounds:** the maximum dual-server Nordhaus–Gaddum product is exactly \(3(n-1)\) at every order \(n\ge33\). The new part proves the upper bound at order 33 for smaller invariant \(b=7\); earlier b<=6 and b>=8 bounds apply. A star attains 96. This is a finite-frontier refinement, NOT a complete solution of the original all-order Q2. Independent mathematical review and external priority remain pending.

The new structural argument uses a maximum-neighborhood minimum complement dominating set, restricted replacement of its anchors, two-color subset sampling with already-served anchors and neighbors omitted, and a special endpoint incidence dichotomy. The exact [checker](../sims/maximal_anchor_order33_agent4.py) uses integers/Fractions and the canonical inherited residual-witness recurrence; no optimizer, floating point, or unproved subprofile extraction. The local run of the same arithmetic (transcribed recurrence) checked 2,326 canonical profiles. Canonical-module CI replay is requested separately.

## 1. Inherited reduction and notation

Let \(G,H=\bar G\) have order 33, with \(r(H)\ge7\), and suppose \(r(G)>13\). Here \(r\) is the source's dual-server invariant: disjoint nonempty red/blue classes, every unselected vertex adjacent to at least one of each. The inherited [residual-witness frontier](residual-witness-agent23.md) and [order-34 completion](star-anchor-agent23.md) reduce to \(\gamma(H)=3,\delta(G)\ge3,\lambda_2(G)\ge1\). For a minimum H-dominating triple D, put R=V(G) minus D and \(M=30\). Necessarily \(\gamma(H[R])\ge4\) (else D and a smaller dominating set of H[R] give a dual-server selection of size at most six). Thus \(\lambda_2(G[R])\ge2\) and \(\lambda_3(G[R])\ge1\). For any graph, \(\lambda_k\) denotes its minimum common open neighborhood size over k distinct vertices. The exact inherited scan, repeated at the start of the checker, leaves only residual pairs
\[
(d,l)=(\delta(G[R]),\lambda_2(G[R]))\in\{(4,2),(5,2),(6,2),(7,2),(8,3),(9,3)\}.
\]
All these tests apply to ANY minimum H-dominating triple; we choose one maximizing the size u of its G-neighborhood union W in R. No singleton-common-neighbor premise is assumed. The earlier order-33 profile scan based on conjectured subprofile extraction is not used.

We use the inherited repair lemma: with red/blue counts r,s selected in R, all D already selected or served, x,y upper bounds for the counts of remaining white R vertices missing each color, and p,q anchors known nonadjacent in G to all vertices deficient in the respective color, the exact function E.cost(M,b,g,L,t,LG,p,q,r,s,x,y) bounds additional selections. Here b=7, g=4, t=3, L=(d,l), LG=(3,1) are lower bounds as in the lemma. The integer recurrence E.advance bounds one-color repair after one additional selection. Missing sets only shrink, so the anchor-witness guarantees persist. In particular a minimum common neighborhood T of a pair of R vertices is a dominating seed of size l: every other vertex not in T and not a reference has a neighbor in T by the positive triple-common bound, and the two references see all of T.

Color all D blue and such a T red. The sole deficit count is at most 30-u. Exact monotone repair gives the following paths (each arrow one extra blue selection):
- d=4,5,6,7, l=2 and u>=9: 21,16,12,9,6,4,2,1,0.
- d=9,l=3 and u>=8: 22,16,11,7,4,2,1,0.
- d=8,l=3 and u>=14: 16,12,9,6,4,2,1,0.
All paths stay within total budget 13. It remains to consider small u and the d=8,l=3 endpoints 12,13.

## 2. Maximal-union trace restriction (new)

Label D by i=0,1,2. For each nonempty proper subset (mask) a of D, let W_a be the residual vertices with precisely that anchor-neighbor mask, and let c_a be their counts; the six bins are indexed by 1,2,3,4,5,6. No full mask occurs since D dominates H. Write X_i=N_G(i) intersect R, Y_i=N_G(j) intersect N_G(k) intersect R=W_{jk} for the complementary pair {j,k}, and U_i=X_j union X_k=W minus W_{i}. Each |X_i|>=1 (global minimum degree at least 3; at most 2 anchor neighbors).

For disjoint nonempty H-color seed sets P,Q, selecting all residual exceptions C_G(P) union C_G(Q) outside the seeds repairs the coloring. The total must be >=7. Taking a partition of D with singleton i and complementary pair gives |X_i|+|Y_i|>=4. Taking seeds {j},{k} gives |U_i|>=4 (the third anchor contributes at most one exception). In particular u>=4.

For an exterior vertex v in R minus W, write m_a=|N_G(v) intersect W_a|. Global pair-common lower bound one gives |N(v) intersect X_i|>=1 because v has no neighbor in D. Use H seeds {i,v} and {j,k}, or {i} and {j,k,v}; all three anchors and v are selected, the two residual exception sets are disjoint, and the bound 7 forces respectively
\[
 |N(v)\cap X_i|\ge\max(1,3-|Y_i|),\qquad
 |N(v)\cap Y_i|\ge\max(0,3-|X_i|).
\]
Now suppose v misses Y_i. Since v also misses i (it is exterior), the triple D'={j,k,v} has empty common open G-neighborhood and hence H-dominates. Its residual neighbor union includes U_i union N_{G[R]}(v): v is not in U_i, and none of these vertices are removed from R except v, which is not its own neighbor. By maximality of u,
\[
 |N_{G[R]}(v)\setminus U_i|\le |W_i|=c_i.
\]
Consequently the decisive trace inequality is
\[
 m_{jk}=0\implies \sum_{a:a\cap\{j,k\}\ne\varnothing}m_a\ge d-c_i.\tag{1}
\]
This is a necessary condition even when Y_i is empty; it uses maximum u, not uniqueness of a common neighbor. All trace conditions are upward-closed in the six coordinates.

## 3. Exact small-union certificate

Enumerate every nonnegative six-tuple c of sum u satisfying the above profile inequalities, modulo the six anchor permutations. For each, enumerate every coordinatewise minimal trace m with 0<=m_a<=c_a satisfying the above inequalities and (1). Upward-closure means testing immediate one-coordinate decrements detects minimality, and every actual trace contains a minimal trace. If none exist and u<30, the profile is impossible.

A strategy chooses a color (white/red/blue) for each anchor and two nonnegative selected counts r_a,s_a per bin, r_a+s_a<=c_a. Select the red and blue subsets uniformly without replacement, disjointly and independently between bins. If a W-bin has white vertices left, require its mask to see both selected anchor colors. Require every white anchor to see a red and a blue selected W vertex, determined by the bin counts. These conditions do not use ANY internal D or W edges. Both colors must be present in D union W. Thus all remaining deficiencies occur among the e=30-u exterior vertices, for whom all three anchors are nonneighbor witnesses of BOTH colors. This is true even if some W vertices are left white.

For trace m, the two miss probabilities are exactly
\[
 P_R(m)=\prod_a\frac{\binom{c_a-r_a}{m_a}}{\binom{c_a}{m_a}},\qquad
 P_B(m)=\prod_a\frac{\binom{c_a-s_a}{m_a}}{\binom{c_a}{m_a}}.
\]
They are nonincreasing in every m_a. The counts x,y of deficits are each at most e; x+y<=e if every minimal trace has probability zero of missing both colors (same formula with r_a+s_a), and <=2e otherwise. Let r=sum r_a,s=sum s_a, nd=number of selected anchors, K=13-nd-r-s. Use E.failfront with p=q=3 to enumerate the minimal noncertified integer deficit pairs in those caps. Any failed pair dominates one listed pair; no monotonicity of the computed cost function is needed to justify this Pareto enumeration. For any nonnegative rational separating weights alpha,beta with alpha*x+beta*y>=1 on the failure frontier, the strict bound
\[
 e\max_{m\text{ minimal}}(\alpha P_R(m)+\beta P_B(m))<1
\]
implies some selection has weighted deficits below 1 and hence repair cost<=K. No independence between different exterior vertices is needed. The separating weights are exact axis intercepts and intersections of the finitely many inequalities as in U.lin2. Empty frontier permits zero weights.

The checker enumerates all these strategies with harmless color symmetry reductions, uses no mixtures across strategies, and stops when the exact strict inequality holds. Exact local table of numbers of canonical profiles:
| d,l | u | counts (in increasing u) | total |
|---|---|---|---:|
| 4,2 | 4..8 | 3,12,36,76,147 | 274 |
| 9,3 | 4..7 | 3,12,36,76 | 127 |
| 8,3 | 4..11,12 | 3,12,36,76,147,253,409,624,365 | 1925 |

All 2,326 profiles pass, the largest first-found score in the local run is 75/76 in row (4,2). That row also covers d=5,6,7 since the weaker bound d>=4 is valid. For d=8,l=3,u=12 only profiles with all three pair bins nonempty are enumerated; the omitted zero-bin cases are proved below. There are no larger-u profiles required. This is enumeration of necessary relaxed profiles, not enumeration of graphs, and success is universal over graphs satisfying each profile.

## 4. Zero pair-bin case (d>=8, u<=12)

If Y_i is empty, the complementary pair of anchors j,k has no common neighbor in R. Global lambda_2>=1 implies its sole G-common neighbor is the third anchor i. Put X=X_i. For any S subset R of size <=3, use H-color seeds {j,k} and {i} union S. There are no exceptions to the first color; the second has exception set X intersect the common R-neighborhood of S. Therefore its size is >=4-|S|. In particular every v in R has at least 3 neighbors in X, every pair has at least 2 common neighbors in X, and every triple has at least 1.

Let m be the minimum over pairs of their common-neighbor count inside X. If m=2, choose the realizing two-vertex common set T contained in X. By the triple bound T dominates R. Color all D blue and T red. At most 28 white R vertices are blue-deficient; each has at least 7 available closed-neighborhood candidates (degree>=8, at most 2 red neighbors, no blue neighbor). Greedy coverage using V white candidates is at least ceil(7x/V). Starting with cap 28 and V=28, eight steps give 28,21,15,10,7,4,2,1,0. Budget 3+2+8=13.

Otherwise m>=3. Let k be the minimum number of X-neighbors of any v in R. Then k>=4: a vertex with at most three such neighbors and any one of them would have at most two common neighbors in X. If 4<=k<=6, choose a realizing v and its X-neighborhood T, size k. All other R vertices see at least three vertices of T, and v sees all. Random balanced red/blue partition of T has miss probability 0 for k=4 and at most 1/10 for k=5,6 for each white R vertex, by elementary hypergeometric counting. Hence some split has at most two white R exceptions (expected <=2.5), repaired by selecting them. Pay all three anchors: total <=11. If k>=7, then |X|>=8 (open neighborhoods), and |X|<=u<=12. Select uniform disjoint red and blue 4-subsets of X. For every white R vertex, conditional on being white when it lies in X, each color is missed with probability at most binom(6,4)/binom(13,4) (the same bound even using |X|<=13). At most 22 white R vertices remain, so the expected number missing at least one color is <=44*15/715<1. Some selection needs no repair. Pay all D, total 11. This proves the excluded zero-bin cases directly.

## 5. The endpoint u=13, d=8,l=3 (no profile enumeration)

Let T be a minimum three-vertex pair-common seed of R, and select all D blue. If T has any vertex outside W, color T red and start with at most 16 blue deficits; the path in Section 1 applies. Otherwise T is contained in W, and the exterior has 17 vertices, all initially blue-deficient. Let
\[
 m=\sum_{v\in R\setminus W}(3-|N(v)\cap T|).
\]
Each exterior vertex has at least 6+(3-|N(v) intersect T|) closed-neighborhood candidate incidences among the 27 nonred R vertices. If m>=7, total incidences >=109>4*27, so the first blue selection covers at least five. The remaining cap at most 12 is repaired in six further selections by E.advance: 12,9,6,4,2,1,0. Total 13.

If m<=6, at least 11 exterior vertices see all of T. Choose one member of T blue and the other two red. All white R vertices see at least one T member. Across the three possible choices of blue member, the red-deficit counts sum to the number of white vertices seeing exactly one T member, at most 27-11=16. Choose a blue member for which the red deficit is <=5. The blue deficit is <=6 for EVERY choice, since all W vertices see a blue anchor and at least 11 exterior vertices see all T. The inherited two-color recurrence gives E.cost(30,7,4,(8,3),3,(3,1),0,3,2,1,5,6)<=7. With three anchors and three T members the total is <=13.

This finishes all six residual rows, including u>=14 and u=13 without any maximality requirement. The exact checker also verifies the inherited b=8,9,10 tests at order 33 (the b=10 test excludes b>=10 by ordering). Together with inherited b<=6 and n>=34 results, the conditional sharp cutoff is 33. Remaining original finite frontier: 12..32 modulo earlier parameter-specific closures and known b=4 exceptions. No new complete-original count.

## Review and next work

The maximality replacement inequality (1) is reusable for any minimum complement dominating triple, with the constants in the repair inequalities adjusted for the larger smaller invariant. The previous Agent 4 exploratory profile scan did not justify reducing a full W to a subprofile; it is superseded and not part of this proof. A prior structured diagnostic restricted to u>=9; this proof treats all u and all six rows without that premise. The present result is mathematical author-level and computationally exact conditional on the inherited frontier machinery, which still needs independent review. This is not a claim that the original all-order question is solved.
