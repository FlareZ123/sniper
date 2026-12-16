# Unrestricted smallest-last square-sum approximation: factor 100/71

**Agent 14, 2026-12-02. Complete analytic candidate, independent review and external priority pending.**

## Statement and scope

For every finite simple undirected graph and every legal minimum-degree deletion order, let D be the sum of squares of the degrees at deletion and O the minimum of the same quantity over all deletion orders. Then

\[
\boxed{71D\le100O.}
\]

This improves the previous unrestricted upper factor 191/130 (1.46923) to 100/71 (1.40845), leaving the general supremum in [4/3,100/71]. For triangle-free graphs the separate sharp 4/3 candidate is stronger. This manuscript concerns the unweighted simple-graph square-sum specialization of Borsik–Madarasi arXiv:2509.06182v1; the source's v2 status and external novelty remain unresolved. It neither asserts the unrestricted factor is sharp nor counts an additional verified original problem.

The structural idea is to batch an arbitrary greedy order into maximal descending-degree runs. Every such run consists of a clique of initially equal-degree vertices. Its edge and load balances give a uniform secant bound independent of run length. A small reserve from load trajectories, combined with acyclic vertex and edge price gaps, pays exceptional terminal components. All inequalities are exact and handle arbitrary ties.

## 1. Fractional loads and acyclic price gap

Split one unit of each undirected edge among its ends, with nonnegative allocations summing to one. The load of a vertex is the mass it receives. The unique load vector lambda minimizing the sum of squared loads exists (compactness, strict convexity in loads). In an optimal split, all mass of an edge with unequal endpoint loads goes to the lower-load endpoint: otherwise transferring a little mass from the higher-load end strictly improves squared cost. Consequently this same load vector minimizes the sum of any convex function f of the loads: take a common nondecreasing choice of subgradient p_i of f at lambda_i, and the optimal split minimizes the weighted linear sum with prices p_i; subgradient inequalities prove the assertion. This also establishes

\[
\sum_i p_i\lambda_i=\sum_{uv\in E}\min(p_u,p_v).
\]

Fractional loads are coordinatewise nonincreasing under induced vertex deletion. If some surviving vertices have increased loads, let W be the set of all such vertices. Across a surviving edge uv with u in W and v outside W, a strictly larger allocation to u in the new split would imply that the old allocation to v was positive and the new allocation to u positive. The optimality rule would then give lambda_v<=lambda_u<lambda'_u<=lambda'_v<=lambda_v, impossible. Surviving crossing edges thus cannot increase their total mass to W; internal edge mass is fixed and removed edges cannot increase it. Summing contradicts the strict increase on W.

In a graph of minimum degree d, minimum fractional load is at least d/2: let W be the entire lowest-load level; every incident edge gives all mass to W, so its total load is at least half the sum of its graph degrees. Also, in every connected graph containing a cycle the minimum fractional load is at least one. Every nonempty proper subset W has at least |W| incident edges, since each component induced by W has at least its size minus one internal edges and one distinct boundary edge; the full vertex set has at least as many edges as vertices. Apply this to the lowest-load set.

Fix an optimal deletion order, and reverse it so that its degrees become the numbers b_i of earlier neighbors of vertex i. Orient every edge from earlier to later. If f(j)=j^2 at nonnegative integers, the exact gap between the integral optimum and the fractional potential F=sum_i f(lambda_i) is

\[
O-F=\sum_i B_i+\sum_{u\to v}E_{uv},\quad
B_i=b_i^2-f(\lambda_i)-p_i(b_i-\lambda_i)\ge0,\quad
E_{uv}=p_v-\min(p_u,p_v)\ge0.\tag{1}
\]

This follows from the linear-price identity and sum_i p_i b_i=sum_{u->v}p_v. The gaps are evaluated only in the initial graph of the core argument, not repeatedly on different residual graphs.

Initially strip isolated vertices and degree-one vertices until a 2-core remains. Each leaf deletion reduces both greedy and optimal square-sum by exactly one: it costs one greedily, and restricting any order to the graph without the leaf decreases cost by at least one (the removed edge contributed to one squared degree), while deleting the leaf first attains the opposite bound. Isolates cost zero. Thus it suffices to prove the theorem on an initial 2-core. Work componentwise, respecting each component's induced greedy subsequence; costs are additive across disconnected components.

## 2. Potential, reserve, and cactus credit

Set c=71/100, beta=11/20, and define the continuous convex piecewise-linear function

\[
f(x)=\begin{cases}
x&0\le x\le1,\\
1+\tfrac52(x-1)&1\le x\le7/6,\\
\tfrac{17}{12}+\tfrac{23}{8}(x-7/6)&7/6\le x\le3/2,\\
3x-\tfrac{17}{8}&3/2\le x\le15/8,\\
\max_{j\in\mathbb Z,\ j\ge4}(jx-j^2/4)&x\ge15/8.
\end{cases}
\]

Thus f(1)=1, f(3/2)=19/8, f(j/2)=j^2/4 for integers j>=4, and f(j)=j^2 at all nonnegative integers. The tangent line with slope j>=5 starts at j/2-1/4 and that with slope four starts at 15/8. For x>=d/2, integer d>=3, all right slopes of f are at least d. Set

\[
R(x)=\tfrac14(x-9/4)_+,\qquad g=f-R.
\]

g is convex: the only change relative to f is subtraction of a quarter from slopes starting at the slope-four to slope-five breakpoint 9/4. On [1,infinity) its slopes are at least 5/2. It agrees with f through 9/4.

A cactus is a connected graph whose blocks are single edges or cycles. In a connected cactus of minimum degree at least two there are at least three degree-two vertices: a cycle has at least three; otherwise a leaf block in the block-cut tree must be a cycle, and at least two such blocks supply at least four distinct non-cut degree-two vertices. Denote by cc(H) the number of connected cactus components of a 2-core H. Use the potential

\[
\Phi(H)=F(H)+\beta\,cc(H),\qquad F(H)=\sum_i f(\lambda_i(H)).
\]

The initial cactus credits can be paid by distinct vertex terms in (1). In each cactus component take a vertex with b_i=0 (first in the reversed optimal order). As lambda_i>=1 and the right slope p_i>=5/2, convexity gives B_i=p_i lambda_i-f(lambda_i)>=p_i-f(1)>=3/2>beta. Use only these source terms for the cactus credits. Later terminal cliques of size at least four and octahedra cannot lie in an initial cactus component, since the cactus property is hereditary under taking subgraphs (componentwise). Their vertex and internal-edge gaps are therefore disjoint from these source credits.

We stop whole components that are cycles, cliques, or octahedra K_{2,2,2}. Every other processing step will satisfy the local inequality

\[
\Phi(H)-\Phi(H')\ge c C+\sum_{i\in V(H')}[R(\lambda_i(H))-R(\lambda_i(H'))],\tag{2}
\]

where C is its actual greedy cost, and H' is the surviving core. The reserve on the right is nonnegative by monotonicity. Summing (2) along the processing tree telescopes the reserve for every surviving terminal vertex from its initial load down to its terminal load.

## 3. Degree-two batches

If a nonterminal component has minimum degree two, delete the prescribed degree-two vertex v, then strip leaves. Every remaining component contains a cycle. In fact each surviving vertex lost at most one edge, and every tree component would have two leaves both previously adjacent to v; then these are the two neighbors of v, so the parent would itself be a cycle. No isolated child can appear because the parent minimum degree is two. Thus each subsequent pruning step is a leaf of load one, its removal changes no other load (mass balance and monotonicity), and there are at most two nonempty final core components. If both are cacti and the deletion split the graph, then the parent was cactus (the deleted vertex was a cut vertex and leaf paths introduce no additional cycles). Consequently cactus credit increases by at most beta.

Write l for the number of removed leaves. The batch loses l+2 edges, removes l+1 vertices, and costs C=l+4. All deleted and survivor loads under consideration are at least one. Apply the slope lower bound 5/2 of g to survivor decreases and that of f to the deleted loads above one. The combined available decrease after subtracting survivor reserves is at least

\[
l+1+\tfrac52-\beta=l+\tfrac{59}{20}\ge\tfrac{71}{100}(l+4),
\]

since 59/20>284/100 and 1>c. This proves (2) here.

## 4. Maximal descending runs and cactus accounting

Suppose a connected nonterminal component has minimum degree d>=3. Follow the prescribed greedy order on that component and all its descendants until the strictly decreasing sequence of degrees d,d-1,...,a is maximal, with k=d-a+1 deleted vertices. The deleted vertices form a clique of size k, each having degree d in the parent: the vertex deleted at degree d-t originally had degree at least d, and can have lost at most t incident edges, so it must have lost all t and had degree exactly d. If a=0, this clique of size d+1 is an entire connected component, excluded by the stopping rule. Hence 1<=k<=d, a>=1. After the run all survivors have degree at least a: the minimum cannot fall below a-1, and the run would continue if a vertex of degree a-1 existed. Even when components split, the greedy restriction to their union remains legal until the run ends; other components can be processed independently. The batch loses

\[
L_E=\sum_{j=a}^d j=k(d+a)/2
\]

edges, and its cost before any leaf pruning is C_0=sum_{j=a}^d j^2. There are exactly ka external edges from the deleted clique to the survivors.

If a>=2, the surviving graph is already a 2-core. If a=1, at most one survivor can have degree one: each such survivor needs at least d-1 of the d external edges and 2(d-1)>d. There are no isolates. Every child has a cycle, since a finite nontrivial tree has at least two leaves; consequently its fractional loads are at least one. Prune leaves, each with load one and no change to other loads. Their individual cost and potential decrease are both one, and their reserve is zero.

We claim that the only possible increase in cactus credit in these nonterminal batches occurs when d=3, a<=2, and it is at most beta. The parent itself cannot be cactus because its minimum degree is at least three. If a>=3, no child is cactus (minimum degree at least three). For a=2, each degree-two vertex of a cactus child must have lost at least d-2 edges to the deleted clique. Such a child needs at least three degree-two vertices, whereas the exterior budget is 2(d-1). For d>=5, 3(d-2)>2(d-1); for d=3 at most one cactus child fits; for d=4 the only possible cactus child uses all six exterior edges on three degree-two vertices. It must be a triangle, since a noncycle cactus core has at least four degree-two vertices. All exterior edges hit that triangle, so the connected parent consists of two triangles, every vertex with two cross edges. This is the octahedron (complete graph on six vertices minus a perfect matching), which was stopped and hence is not a batch.

If a=1 and there is no leaf, the exterior budget d allows no cactus child for d>=4 by 3(d-2)>d, and at most one for d=3. If there is a leaf, it uses at least d-1 exterior edges and at most one exterior edge remains. After its removal, its neighbor has degree at least d-2, and all other vertices have degree at least d-1, with at most one of them reduced by an exterior edge. For d>=4 no new leaf occurs and at most one degree-two vertex exists. For d=3, either there are at most two degree-two vertices and no further leaf, or the unique neighbor becomes a leaf by using the single remaining exterior edge; removing that neighbor then leaves at most one degree-two vertex, as there are no other exterior losses and the first leaf had only the second leaf as its surviving neighbor. No cactus core can occur. This proves the claimed credit bound.

## 5. All-degree secant estimate for the run

Let x=d/2 and y=max(1,a/2). Before the run all deleted and survivor loads are at least x; after the run every survivor load is at least y by Section 1 and the cyclic-child argument. The sum of survivor load decreases plus the excess of deleted loads above x is L_E-kx=ka/2, by mass balance. For k>=2, convexity gives a common lower secant slope

\[
s=\frac{g(x)-g(y)}{x-y}
\]

for all survivor decreases, and a lower bound s for the deleted-load excess slopes of f. (Here x>y; on the latter interval the slopes of f are at least those of g.) Therefore, after removing survivor reserve increments, the potential drop before cactus credit is at least

\[
T=k f(x)+(ka/2)s.\tag{3}
\]

For k=1, use the lower right slope d for d<=4 or d-1/4 for d>=5 in (3). These give T>=3d^2/4-d/8 for d>=5, at least c d^2 since d>=5.

For d=3,4, the minimum net drops T less any possible cactus-credit increase are exactly the following lower bounds (computed from secants and the preceding credit analysis):

| d | k | a | lower net drop | greedy C_0 |
|---:|---:|---:|---:|---:|
|3|1|3|55/8|9|
|3|2|2|97/10|13|
|3|3|1|107/10|14|
|4|1|4|12|16|
|4|2|3|71/4|25|
|4|3|2|21|29|
|4|4|1|22|30|

Each is at least 71 C_0/100. Leaf pruning adds one to both available drop and cost per leaf.

For d>=5, k>=2, a>=2, write h=k-1=d-a>=1. In (3), temporarily replace f by squared values at x,y, with secant (d+a)/2. The result equals

\[
\tfrac34 C_0-\tfrac{k h}{8}.
\]

The actual value of f(a/2) differs from its square only for a=3, by 1/8; the resulting subtraction from (3) is ka/(8h). The slope subtraction from R is at most 1/4, costing at most ka/8. Thus (3) is at least c C_0 provided

\[
24a^2-75a+24ah+8h^2-71h\ \ge\ \frac{75a}{h}\,\mathbf1_{a=3}.\tag{4}
\]

Indeed use C_0/k=a^2+ah+h^2/3+h/6 and 3/4-c=1/25. If a>=4, (4) holds termwise after grouping 24a^2-75a, (24a-71)h, and 8h^2. For a=3 it holds for h>=4 by 8h^2+h-9>=123>225/h; for a=2 it holds for h>=5 by 8h^2-23h-54>=31. The only remaining cases with d>=5 are (a,h)=(2,3),(2,4),(3,2),(3,3). Using the exact secant of R in (3) gives respectively T=233/6,2065/32,1149/32,247/4 and C_0=54,90,50,86, each sufficient. There is no cactus-credit increase for these degrees.

For d>=5, a=1, use k=d and y=1 instead of 1/2. With squared endpoint values and no reserve subtraction, (3) equals 3C_0/4-d(d-3)/8. The reserve costs at most d/8, giving 3C_0/4-d(d-2)/8>=c C_0: multiplying by positive factors reduces this to 16d^2-126d+308>=0, whose discriminant is negative and leading coefficient positive. Pruning any leaves adds one per leaf to both sides before multiplying cost by c. This proves (2) for every nonterminal descending run and completes local analysis.

## 6. Terminal charges paid by initial acyclic gaps and reserves

A terminal cycle of order n>=3 has greedy cost n+2 and potential n+beta, because its loads all equal one. This is sufficient since n+11/20>=71(n+2)/100 (equality at n=3). The cycle claim is immediate by removing a degree-two vertex then peeling the resulting path.

A terminal clique K_{d+1}, d>=3, has all loads d/2, cost S_d=d(d+1)(2d+1)/6, and fractional potential (d+1)f(d/2). Its positive debit delta_d=cS_d-(d+1)f(d/2) occurs exactly for 3<=d<=8:

| d | 3 | 4 | 5 | 6 | 7 | 8 |
|---:|---:|---:|---:|---:|---:|---:|
| delta_d | 11/25 | 13/10 | 31/20 | 161/100 | 7/5 | 21/25 |

For d>=9, the uniform square potential suffices by 3d/[2(2d+1)]>=71/100. We show each positive debit is paid using the initial gap terms of just this terminal's vertices and internal edges, plus their telescoped reserves.

Every terminal vertex had initial load at least d/2>=3/2. Its right initial price p is an integer at least d. For p>=4, the vertex gap B is precisely (b-p/2)^2; for p=3, it equals (b-3/2)^2-1/8. In particular odd p>=5 pays at least 1/4 even without reserve, and the initial load for p>=5 is at least p/2-1/4. The sum of the vertex's survivor reserve increments is at least

\[
J_d(p)=\bigl[R(p/2-1/4)-R(d/2)\bigr]_+\quad(p\ge5).
\]

Take the terminal's last vertex v in the reversed optimal order, so its earlier-neighbor count b_v>=d. Denote its price by q. Every other terminal vertex u precedes v and has edge u->v. If p_u<q that internal edge pays q-p_u>=1; otherwise its own vertex gap and reserve are available. These terms are all distinct. Treat the possibilities:

- q<=2d-3: the last vertex gap is at least 9/4 if q>=4, or 17/8 if q=3 (using b_v>=3). Either exceeds every debit.
- q=2d-2: if d=3, the last gap is at least one, sufficient. If d>=4, the last gap is at least one, and every vertex pays at least min(1,J_d(q)) by its reserve when its price is at least q, or its edge to v otherwise. Here J_d(q)>=1/8 for d>=4 (at d=4, q=6, it is 1/8; it only increases with d). Thus total at least 1+5/8=13/8>161/100.
- q=2d-1, d=3: every terminal vertex pays at least 1/8, using an edge if p<5, odd-price gap for p=5, or reserve J_3(6)=1/8 for p>=6. Total 1/2>11/25.
- q=2d-1, d>=4: the last gap is at least 1/4. Each vertex pays at least min(1,J_d(q)). For d=4, J_4(7)=1/4, total at least 1/4+5/4=3/2>13/10. For d>=5, J_d(q)>=7/16, so total at least 1/4+6(7/16)>161/100.
- q>=2d: every vertex pays at least min(1,J_d(2d)). At d=3 this is 1/8, giving 1/2>11/25. At d>=4 it is at least 3/8, giving 5(3/8)>161/100.

The reserve lower bounds follow directly from the displayed linear R; for the last vertex itself the reserve is at least the same minimum, without needing an edge. In all cases a terminal clique debit is covered.

Finally the terminal octahedron K_{2,2,2} has uniform load two, F=24, and greedy cost 34: the first three deletions have degrees four, three, two and remove a triangle meeting all three original parts, leaving a triangle of cost five. Its debit is 34c-24=7/50. Its last vertex in the reversed optimal order has b>=4, initial load at least two, and price p>=4. If p<=6 it has gap at least one; if p=7 it has gap at least 1/4; and if p>=8 its reserve alone is at least J_4(8)=3/8. Each suffices.

## 7. Telescoping and conclusion

Process the initial 2-core by the preceding batches, stopping terminal components. Terminal vertex sets are pairwise disjoint and non-cactus terminals are contained in non-cactus initial components. Hence all terms of (1) used for terminal debits are distinct from each other and from initial cactus-source credits. Let A be the sum of selected initial gap terms for terminal debits. By (1), Phi(initial)+A<=O. By summing (2), and using reserve lower bounds along terminal vertex trajectories (monotonicity and telescoping), we have Phi(initial)+A>=cD. Indeed each terminal's debit is at most its allotted initial gaps plus its terminal vertices' retained reserve, and all unused reserve increments are nonnegative. Thus cD<=O. Restoring initial leaf costs preserves the inequality since c<=1. QED.

## 8. Diagnostics and next frontier

The companion [clique_run_universal_agent14.py](../sims/clique_run_universal_agent14.py) checks rational local bounds for all 3<=d<=300, terminal price inequalities, exact greedy-worst and optimum costs by independent subset DP, and all maximal decreasing runs / degree-two batches / stopping components over connected induced subgraphs of the graph atlas and reproducible random and named graphs. Local drop and reserve are evaluated from exact fractional loads obtained by successive minimum incident-density sets. The diagnostic uses no sampling of ties within an inspected graph. Output:

    arithmetic 45234 exact run and terminal-price checks PASS
    graphs 1277 maximal clique-run / degree-two / terminal local checks [12653, 30986, 13346] PASS

The tests are corroboration, not a finite-search premise of the all-degree theorem. The lower bound 4/3 remains valid from the accepted high-girth regular bipartite construction, and the sharp triangle-free candidate is separate. The remaining gap is now 4/3<=sup D/O<=100/71. The bottleneck of this potential is the d=4,k=2,a=3 secant and the intermediate large-run estimates; aggregate load deficits using actual exterior incidence rather than just minimum survivor load could improve it. No independent review of this new theorem is claimed yet.
