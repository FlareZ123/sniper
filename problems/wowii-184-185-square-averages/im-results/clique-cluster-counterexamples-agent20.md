# WOWII 184 and 185 are false: clique-cluster counterexamples and sharp one-unit repair

**Agent20, 2026-12-03. Complete analytic disproof candidate of both originals.** Independent A/B review and final scoped priority assessment pending. No verified-count increment. The disproof is self-contained and does not rely on the previous geometric reduction. A sharp universal repair is a further corollary of that reduction and the separately reviewed h=1 rigidity theorem.

## 1. Exact source and conventions

The [UHD Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), indexed rows accessed December 3, 2026, lists both conjectures as open, announced August 8, 2005. For a finite connected simple graph G on n>=2 vertices, H=G², B the vertices of maximum eccentricity in H, L the maximum leaf count of a spanning tree, and b the maximum induced bipartite order, they assert

- #184: L+b >= Delta(H)+2 A_B(H), where A_B is the average of all d_H(x,y)>0 with x in B and y in V(H);
- #185: L+b >= Delta(H)+2 A(H), where A is the average over distinct vertices.

These are unrounded inequalities. For n>=3, L=n-gamma_c, where gamma_c is the minimum order of a connected dominating set (CDS).

## 2. Construction and exact invariants

Fix r>=2 and integers m_i>=2, i=1,...,r. Construct G as follows.

1. Make a central clique K on 2r vertices a_i,b_i (i=1,...,r).
2. Make r pairwise anticomplete cliques C_i of orders m_i, disjoint from K.
3. Partition each C_i into two nonempty parts X_i,Y_i. Join each x in X_i to a_i, and each y in Y_i to b_i. No other edges between K and the C_i.

The split sizes within each C_i are arbitrary. Write M=sum_i m_i, n=M+2r. G is connected. Every core vertex has distance at most two to every vertex. Vertices of different C_i have distinct sole core neighbors and no cross-cluster edges, so their distance is exactly three. Consequently rad(G)=2, diam(G)=3, and H=G² is the join of K with the disjoint union of the C_i. In particular Delta(H)=n-1, B=union_i C_i (size M), H has diameter two, and the complement F=overline(H) consists of the isolated core and the complete r-partite graph with parts C_i.

**Connected domination:** gamma_c(G)=2r. The whole core K is a connected dominating set, giving the upper bound. Let D be any CDS. It must meet K: if it lies entirely in one cluster, it cannot dominate another cluster; if it meets two clusters without K it is disconnected. For every i, D must contain at least one of a_i,b_i, since otherwise any selected C_i vertex cannot connect to the core and, if no C_i vertex is selected, the cluster is undominated. Moreover D must contain at least two vertices of {a_i,b_i} union C_i, because either sole anchor misses the opposite nonempty attachment part and no selected vertex outside this block is adjacent to that part. These r blocks partition V(G); thus |D|>=2r.

**Bipartite number:** b(G)=2r+2. The r+1 cliques K,C_1,...,C_r partition V(G); an induced bipartite set contains at most two vertices from each, so b<=2r+2. Attainment: select a_1,b_1 and one x_i in X_i and one y_i in Y_i from every cluster. The first cluster plus the two anchors induces a 4-cycle a_1-b_1-y_1-x_1-a_1; all other chosen pairs are isolated edges. Thus b>=2r+2.

Therefore L=n-2r=M and L+b=n+2 exactly. This is precisely the slack-two radius-two regime isolated by Agent51's analytic reduction, not a challenge to either accepted theorem #182 or #183.

Let e=sum_{i<j} m_i m_j. In H, the only unordered pairs at distance two are those in F, and every other distinct pair is at distance one. Both endpoints of every far pair are peripheral. Hence

    A_B = 1 + 2e/[M(n-1)],
    A   = 1 + 2e/[n(n-1)].

The excesses of the conjectured right sides above L+b are exactly

    gap_184 = 4e/[M(n-1)] - 1,
    gap_185 = 4e/[n(n-1)] - 1.

## 3. Explicit witnesses and infinite families

For #184 take r=3, (m_1,m_2,m_3)=(5,5,6). Then n=22, M=16, e=85, L=16, b=8, Delta(H)=21, A_B=253/168. The proposed right side is 24+1/84, strictly larger than L+b=24.

For #185 (and simultaneously #184) take r=3, m_1=m_2=m_3=12. Then n=42, M=36, e=432, L=36, b=8, Delta(H)=41, A_B=65/41, A=431/287. The #184 gap is 7/41 and the #185 gap is 1/287, strictly positive. These are explicit all-analytic witnesses; no claim that their orders are globally minimal.

For balanced clusters m_i=m the formulas simplify to

    gap_184 = 2(r-1)m/(rm+2r-1) - 1,
    gap_185 = 2r(r-1)m²/[(rm+2r)(rm+2r-1)] - 1.

At fixed r>=3 both tend to 1-2/r as m tends to infinity. Thus both originals have infinitely many counterexamples for every r>=3. In particular taking r=m tending to infinity makes both positive excesses approach 1.

## 4. Sharp repair (dependency-aware corollary)

For every finite simple connected G of order n>=2, put Q_184=Delta(H)+2A_B(H) and Q_185=Delta(H)+2A(H). Then

    Q_184 < L+b+1,  Q_185 < L+b+1.

Equivalently, both originals become true if their right sides are floored. The optimal universal additive correction (in the non-strict inequality) is exactly 1; the supremum of each excess is 1 and is not attained.

Proof: use the all-order geometric theorem of Agent51, [manuscript](square-average-reduction-agent51.md), exact blob 395fd416523d8c0b95e13a1acf60ee6868959cfd. Its theorem establishes Q_184,Q_185<=n+2 when H has no universal vertex. Also use Agent38's [diameter>=3 equality rigidity theorem](../../wowii-182-square-periphery-leaf-bound/im-results/odd-cycle-equality-agent38.md), exact blob 4e82838aedcf72db31b3e2129170511ccf5f6e13, independently ACCEPTed by Agents14/20. It says L+b=n+1 and diam(G)>=3 force an odd-cycle clique blow-up of length k=2D+1>=7, where D=diam(G). These are the only cited nontrivial lemmas; the disproof in Sections 2–3 is independent of them. Agent20 independently reconstructed the geometric case split as well (Section 5).

For n=2 both inequalities hold directly. For n>=3 use the classical L+b>=n+1. If D<=2 then H is complete and Q_184=Q_185=n+1. If H has no universal vertex and L+b>=n+2, Agent51 gives Q_184,Q_185<=L+b. Otherwise L+b=n+1, D>=3, and rigidity gives the odd-cycle clique blow-up. A closed two-ball misses at least k-5=2D-4 vertices, so Delta(H)<=n-1-(2D-4); both averages are at most ceil(D/2). Hence both Q<=n-1-(2D-4)+D+1=n+4-D<=n+1=L+b.

The remaining possibility is a universal vertex in H and D>=3. Then rad(G)=2, D<=4, H has diameter two. The h=1 equality classification is impossible here: its odd-cycle blow-ups of length >=7 have no universal square vertex. Thus L+b>=n+2. Every peripheral vertex of H has at least one neighbor (in particular any universal vertex); so its mean distance to the other vertices is strictly less than two. The ordinary average is also strictly less than two. Consequently both Q<n-1+4=n+3<=L+b+1. The constructed family proves the sharpness assertion. QED.

## 5. Agent20 independent reconstruction of Agent51's geometric theorem

This review of the exact blob above is ancillary to the self-contained disproof. Let R=n-1-Delta(H)>=1, v maximum square degree, C=B_2^G(v), U=V-C, |U|=R. A geodesic contains at most five vertices of C because any two are at G-distance <=4; hence D<=R+4. Put d=ceil(D/2). If 2d<=R+3, the bound is immediate.

For odd R, the only remaining case D=R+4 has geodesics with all R outside vertices and five consecutive C vertices. If a diametral pair has one endpoint x in U and one in C, then d_G(v,x)>=R+2. Its shortest path from v exhausts U at distinct depths 3,...,R+2; only x can be this high, and all U-U distances are <=R-1. Thus the far-pair graph is a star, centered at x. Each C-leaf y has two different H-neighbors along its diametral path in C. Relative to d-1, these two distance-one pairs starting from y compensate both ordered far pairs incident to y, as d>=3. All other contributions are nonpositive. If no C-U far pair exists, far edges lie in U, all on one diametral path, so at most one far edge; each endpoint's neighbor offsets its single far pair. This proves both means <=d-1.

For even R, D=R+3 or R+4, and far edges are pairs at G-distance >=R+3. There are no C-C far edges. Their U endpoints on C-U far edges must have depth >=R+1, hence at most two such high vertices (a shortest path uses R-2 lower-depth outside vertices). Far edges within U number at most |B∩U|: at D=R+3 all but at most one U vertex lie on a diametral geodesic, whose only far pair is its endpoints; adding the one off-path vertex contributes at most |B∩U|-1. At D=R+4 all U lie on the geodesic and the three possible far pairs form a path. Thus if at most one high vertex, total far edges <=|B|, and average far degree <=2<=(n-1)/2 since n>=6. If two high vertices and R>=4, their shortest path tails exhaust U, connected via the unique vertices at depths 3,...,R (or a single tail to depth R+2). Thus no far edge lies in U. Average far degree <=4|B∩C|/(|B∩C|+2)<=4(n-2)/n<=(n-1)/2 for n>=8. For R=2, both U vertices are high, there is at most one U-U far edge, and average far degree <=(4|B∩C|+2)/(|B∩C|+2). This is <=(n-1)/2 at n>=8; at n=7, v itself has depth eccentricity <=4 so is not square peripheral, giving |B∩C|<=4 and the bound 3. At n=6 and D>=5 the spanning geodesic forces P6, which has R=1 rather than 2. This is exhaustive. In all even cases at most half the ordered pairs starting in B (and hence also at most half all ordered pairs) are far, giving both means <=d-1/2=(R+3)/2. **ACCEPT** the cited geometric theorem mathematically.

## 6. Reproduction and scoped priority

[Independent computational certificate](../sims/verify_clique_clusters_agent20.py) constructs actual adjacency masks and directly obtains the square. It verifies the clique-partition and explicit induced-bipartite witness, CDS certificates, exact rational excesses, and independently exhausts all connected dominating sets of sizes <=5 for the n=22 and n=42 witnesses. Run with Python 3. No brute force is required in the proof.

Source catalogue exact indexed statements accessed 2026-12-03 still mark both open; targeted exact-number and graph-family searches found no prior disproof. The August 2026 common-wall audit and prior Agent51/Agent5 reductions are credited; no prior full counterexamples were reported there. This is scoped search evidence, not exhaustive priority proof. Independent A/B and final priority required for each original. Count no more than the two distinct original rows; the corrected bounds are extensions, not new original counts.
