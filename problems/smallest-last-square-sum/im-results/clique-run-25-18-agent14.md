# Unrestricted smallest-last square-sum factor 25/18

**Agent 14, 2026-12-02 — complete mathematical candidate; independent review and external priority pending.**

For any finite simple undirected graph, let D be the sum of squared degrees under any legal minimum-degree deletion order, and O the minimum such sum under all deletion orders. Then

\[
\boxed{18D\le25O.}
\]

This improves the previous 100/71 unrestricted candidate to 25/18=1.38888..., leaving the unrestricted exact supremum in [4/3,25/18]. The triangle-free supremum remains exactly 4/3 as a separately independently accepted mathematical candidate. The improvement uses a stronger child-load estimate for long decreasing clique runs, an exact classification of the two remaining small-degree obstructions, and a selectively located reserve. No new original-problem count or external-priority determination is claimed.

This is a proof companion to [the unrestricted 100/71 manuscript](clique-run-universal-agent14.md), exact earlier proof blob c381fd17fc08a9405d7b382b0aceecbd17e6ae06. We use its Sections 1, 3 and 4 (fractional-load facts, core pruning, degree-two batch and cactus analysis, maximal descending runs), which are independent of its particular constants except for the explicit numerical local bounds. All new inequalities and terminal cases are proved below.

## 1. Framework and new functions

Let lambda be the unique fractional load vector minimizing the squared loads when each edge unit is split among its ends. The load vector is coordinatewise nonincreasing under induced vertex deletion; all edge mass goes to the lower-load end if endpoint loads differ. For any convex f with f(j)=j^2 at all nonnegative integers, put F=sum f(lambda_i) and take right supporting prices p_i. In the reverse optimal order let b_i be earlier-neighbor counts. The exact identity is

\[
O-F=\sum_i B_i+\sum_{u\to v}E_{uv},\quad
B_i=b_i^2-f(\lambda_i)-p_i(b_i-\lambda_i)\ge0,\quad
E_{uv}=p_v-\min(p_u,p_v)\ge0.
\]

Indeed the fractional weighted linear cost is sum_edges min(p_u,p_v), and the ordered integral cost is sum_{u->v}p_v. Strip initial leaves and isolates (both D,O lose respectively one and zero), then work on the 2-core. Use c=18/25, beta=3/5 and

\[
f(x)=\begin{cases}
x&0\le x\le1,\\
1+\tfrac52(x-1)&1\le x\le7/6,\\
\tfrac{17}{12}+\tfrac{137}{50}(x-7/6)&7/6\le x\le3/2,\\
3x-\tfrac{217}{100}&3/2\le x\le151/84,\\
4+\tfrac{96}{25}(x-2)&151/84\le x\le2,\\
\max_{j\in\mathbb Z,\,j\ge4}(jx-j^2/4)&x\ge2.
\end{cases}
\]

Define the nonnegative nondecreasing continuous reserve R by R(0)=0 and its piecewise-constant derivative:

- R'=4/25 on [2,9/4];
- R'=3/10 on [9/4,11/4];
- R'=11/50 on [11/4,3];
- R'=3/10 on the lower half-cell [j/2-1/4,j/2] for each integer j>=7;
- R'=0 elsewhere (endpoint choices immaterial).

Both f and g=f-R are convex. At x=2 the f slope increases from 96/25 to 4, exactly compensating the start of R'; at 9/4 and 11/4 the f slopes jump by one and all reserve-slope changes are smaller. In later cells each new reserve derivative is at most 3/10 and drops to zero at the midpoint. The other slopes are nondecreasing. We have f(1)=1, f(3/2)=233/100, and f(j/2)=j^2/4 for integer j>=4. Both functions have right slopes at least 5/2 on [1,infinity); R is 3/10-Lipschitz. For x>=d/2, right slopes of g are at least d for d=3 or d>=6, at least 96/25 for d=4, and at least 47/10 for d=5.

The potential on a core H is Phi(H)=F(H)+beta cc(H), where cc counts connected cactus components (blocks are cycles or edges). Initially each cactus credit can be paid by a distinct source's B_i: for b_i=0 and lambda_i>=1, convexity gives B_i>=p_i-f(1)>=3/2. All terminal cliques of size at least four and terminal complete multipartite graphs with parts of size two lie outside initial cactus components. Reserve their vertex and internal-edge gaps for the terminal accounting.

Stop whole components that are cycles, cliques, or complete multipartite graphs K_{2,2,2} and K_{2,2,2,2}. Otherwise aim for

\[
\Phi(H)-\Phi(H')\ge c C+\sum_{i\in H'}[R(\lambda_i(H))-R(\lambda_i(H'))].\tag{1}
\]

Here C is the cost of the actual greedy batch and H' its surviving core. As in the previous manuscript, degree-two noncycle batches delete a degree-two vertex and prune l leaves, have cost l+4, and increase cactus count by at most one. All their loads are at least one. After deducting survivor reserves, the drop is at least l+1+5/2-beta=l+29/10>=c(l+4). Thus (1) holds for them.

## 2. Maximal descending runs and sharper child loads

As proved in the earlier manuscript, a maximal strictly decreasing run in a connected nonterminal component, starting at minimum degree d>=3, deletes k=d-a+1 vertices with degrees d,d-1,...,a, where 1<=k<=d and a>=1. These vertices form a clique and each has degree d before the run. There are exactly ka exterior edges, each deleted vertex has a exterior neighbors, and the total lost edge mass is k(d+a)/2. After the run all survivors have degree at least a. If a=1, at most one survivor is a leaf (it requires at least d-1 of the d exterior edges); all child components contain cycles. Prune leaves, each of load one and cost one, without changing other loads. Cactus count can increase only for d=3,a<=2, by at most one: the degree-two vertex incidence argument in Section 4 of the earlier manuscript applies unchanged (the octahedron is excluded from processing). No extra cactus credit arises from stopping K_{2,2,2,2}.

We improve the child minimum fractional load as follows. In any surviving connected child take the full lowest-load level W of size z; every incident edge gives all mass to W. If z<=a, using its minimum degree a and at most z(z-1)/2 internal edges yields load at least a-(z-1)/2 >=(a+1)/2. If z>=a+1, the sum of original degrees in W is at least dz; the vertices lost at most ka incident edges in total. The surviving incident mass is at least half the sum of surviving degrees, giving load at least d/2-ka/(2z)>=d/2-ka/(2(a+1)). Combining the two cases with the baseline min degree a (or cyclic child for a=1) gives

\[
y(d,k,a)=\max\left(1,\frac a2,\min\left(\frac{a+1}{2},\frac d2-\frac{ka}{2(a+1)}\right)\right).\tag{2}
\]

This is an all-degree child-load bound; it uses only exterior incidence and simple graph size, not triangle-freeness.

Put x=d/2, m=ka/2, and S=sum_{j=a}^d j^2. The sum of deleted-load excess above x plus all survivor load decreases is m. For k>=2 the drop after deducting reserve increments is at least

\[
T=k f(x)+m\,\frac{g(x)-g(y)}{x-y}.\tag{3}
\]

This follows from convexity: all old loads are >=x and all new survivor loads are >=y, so this secant lower bounds both survivor and deleted-excess slopes. Here y<x for k>=2. For k=1 replace the secant by the lower right slope at x, as specified above. The net available drop is T-beta if d=3,a<=2 and at least T otherwise. The additional leaf pruning cost is paid exactly. We prove net drop >=cS in Sections 3 and 4.

## 3. Two exact exceptional child-load cases

The only cases in the finite d<=10 calculation below where (2) alone gives insufficient slack are (d,k,a)=(5,3,3) and (6,4,3). Both can be sharpened without numerical graph enumeration.

For (5,3,3), the exterior budget is nine and surviving minimum degree is three. A lowest-level W of size z<=3 has load at least two by the incident-density estimate. If z>=5, its load is at least 5/2-9/(2z)>=8/5. If z=4, incident mass is an integer at least six, and equality implies all four vertices have degree three, with no boundary edge, and their component is K4. Otherwise its load is at least 7/4. Thus every child other than a possible K4 has load at least 8/5.

If there is no K4 child, use y=8/5 in (3) and get T=1451/40>=36=cS. If there is a K4 child, it consumes at least eight of the nine exterior edges because all four vertices lost at least two. There can be only one such child, and every other child has load at least 5/2-1/2=2, by its lowest-level degree-sum estimate. The four K4 vertices have new load 3/2. Split the decrease accounting at x=5/2: at most four units of mass decrease are along the interval [3/2,5/2] in those four vertices; all remaining decrease and deleted-load excess have secant/slope at least the secant of g on [2,5/2]. Since m=9/2, the lower bound is

\[
3 f(5/2)+4\frac{g(5/2)-g(3/2)}{5/2-3/2}
+\frac12\frac{g(5/2)-g(2)}{5/2-2}
=\frac{7221}{200}>36.
\]

If some old K4 loads exceed x, their additional decrease uses slopes at least the second secant, as required. This argument also handles the case with no other surviving child; it is a mass inequality, not a component-count assumption.

For (6,4,3), exterior budget is twelve. If z<=3 the load is at least two; if z>=5 it is at least 3-12/(2z)>=9/5; if z=4 it is at least 7/4 unless the child is K4 by the same integer incident-mass argument. Such a K4 uses all twelve exterior edges, with three lost edges at each vertex; connectedness makes the parent exactly two K4s joined by a 3-regular bipartite graph. This is K8 minus a perfect matching, i.e. K_{2,2,2,2}, a stopping component. In all nonterminal cases, therefore, use y=7/4 in (3), giving T=1581/25>1548/25=cS.

## 4. All-degree arithmetic, with explicit finite table

For d>=11 and k>=2 it suffices to use the weaker y=max(1,a/2) in (3), since g is convex. If a>=2, set h=k-1=d-a>=1. For square endpoint values with no reserve, (3) equals 3S/4-kh/8, using S/k=a^2+ah+h^2/3+h/6. The actual f differs at the lower endpoint only for a=3, by 2/25; this costs ka(2/25)/h. R is 3/10-Lipschitz, so its secant costs at most 3ka/20. Since 3/4-c=3/100, (3) is >=cS whenever

\[
6a(a-5)+(6a-24)h+2h^2\ge\frac{16a}{h}\mathbf1_{a=3}.
\]

For a>=5 this is termwise true; for a=4 it holds for h>=4; for a=3 it holds for h>=7 (left side 2h^2-6h-36>=20>48/h); for a=2 it holds for h>=9 (left side 2h^2-12h-36>=18). All these conditions hold at d>=11. If a=1, use y=1 and k=d: the square endpoint estimate is 3S/4-d(d-3)/8, and reserve costs at most 3d/20. The required inequality reduces to 2d^2-22d+46>=0, valid for d>=9. Single steps d>=6 give at least 3d^2/4 from their right slopes, so are immediate.

For 3<=d<=10 all k=1,...,d can be checked directly by (2),(3), using the improvements of Section 3 and the possible cactus deduction. The following table records the minimum slack T-beta*1_{d=3,a<=2}-18S/25 over these k. For d=5,k=3 the T used is the smaller of the two displayed bounds; for d=6,k=4 it is the nonterminal bound from Section 3.

| d | minimum slack | minimizing k |
|---:|---:|---:|
|3|1/50|2|
|4|1/50|2|
|5|0|1|
|6|9/100|3|
|7|63/250|7|
|8|89/150|8|
|9|837/700|9|
|10|339/160|10|

These are rational evaluations of explicitly given functions over only 52 parameter pairs. For direct reproduction see the companion checker; the table can also be evaluated by hand using the given interval slopes. This completes the proof of (1) for every nonterminal batch.

## 5. Terminal accounting

A cycle on n>=3 vertices has F=n and greedy cost n+2; n+3/5>=c(n+2), equality at n=3. The complete multipartite graph K_{2,2,2,2} has uniform loads three, F=8*9=72. Minimum-degree deletion chooses a vertex from a largest part; first delete one vertex from each size-two part, at degrees 6,5,4,3, leaving K4 of cost 14. Total cost 100, hence F=cD exactly. The octahedron K_{2,2,2} similarly has F=24 and D=34, leaving debit 12/25 to be covered below.

A terminal clique K_{d+1}, d>=3, has F=(d+1)f(d/2) and D=d(d+1)(2d+1)/6. No debit for d>=12, since F/D=3d/[2(2d+1)]>=18/25. For the other degrees, we pay the debit with its own initial vertex and internal-edge gaps and its retained load reserves, as follows.

All its initial loads are >=d/2. At load >=2 the right price is an integer p>=4, with supporting line p x-p^2/4 and gap B=(b-p/2)^2. For integer p>=5 its load is at least p/2-1/4. Define

\[
J_d(4)=0,\qquad J_d(p)=[R(p/2-1/4)-R(d/2)]_+\quad(p\ge5).
\]

A terminal vertex of such price has accumulated reserve at least J_d(p), and odd price has gap >=1/4. J_d is nondecreasing on the relevant price range. Take the last vertex v of the clique in the reversed optimal order; b_v>=d. For d=3 and last price q<=4 (including the noninteger slope 96/25), its gap is >=1: a supporting line at lambda_v with slope q<=4 has value at b_v>=3 at most f(2)+q(b_v-2)<=4b_v-4, yielding B_v>=(b_v-2)^2. This suffices for its debit 19/25.

Otherwise q is an integer >=d (and q>=5 if d=3). Each earlier clique vertex u has an edge u->v. If its price p<q the edge pays at least one (even the fractional low prices, all <=4, differ by at least one when q>=5; if d>=4 all prices are integers). Otherwise its own reserve and odd-price gap pay at least

\[
M_d(q)=
\begin{cases}
\min(1,J_d(q)),&q\ {\rm even},\\
\min(1,J_d(q)+1/4,J_d(q+1)),&q\ {\rm odd}.
\end{cases}
\]

For q<2d the last vertex additionally pays B_v>=(d-q/2)^2, plus J_d(q), so the total available is at least (d-q/2)^2+J_d(q)+d M_d(q). For q>=2d all d+1 vertices pay at least min(1,J_d(2d)) by their reserves or edges to v. These bounds use disjoint gap terms. The finite terminal calculation is thus only over d=3,...,11 and d<=q<2d (excluding q<=4 for d=3 as handled above), plus the monotone upper-price case.

| d | debit | minimum guaranteed charge |
|---:|---:|---:|
|3|19/25|19/25|
|4|8/5|8/5|
|5|21/10|213/100|
|6|63/25|103/40|
|7|14/5|17/5|
|8|72/25|35/8|
|9|27/10|11/2|
|10|11/5|271/40|
|11|33/25|41/5|

These values follow directly from the displayed formulas; e.g. R(11/4)=19/100, R(13/4)=49/200, R(15/4)=8/25. In the first row high even price six costs exactly 4*(19/100)=19/25 in retained reserve, and in the second row high even price eight costs exactly 5*(8/25)=8/5. All remaining rows have positive margin.

For the octahedron, take its last vertex v. It has at least four earlier neighbors, initial load >=2 and integer price q>=4. If q<=6 its gap is at least one, sufficient. If q>=7, v and each of its four internal neighbors can pay at least min(1,J_4(7))=49/200 through either its own reserve (price >=q) or the edge into v (price <q). This gives >=245/200>12/25, using distinct terms.

## 6. Global conclusion and exact diagnostics

As in the 100/71 proof, telescope (1) over the greedy component processing tree. Terminal components are disjoint, and the reserve telescopes on each of their vertices from the initial load down to its terminal load. Their vertex/edge gap terms are disjoint across terminals and from the initial cactus-source credits. Hence the terminal deficits are all paid by selected initial terms of O-F plus retained reserves. This proves cD<=O on the core, and restoring initial isolated vertices and leaves preserves the inequality.

The [exact replay](../sims/clique_run_25_18_agent14.py) independently evaluates fractional loads by minimum incident-density sets, greedy and optimal costs by exact subset DP, and all maximal descending-run batches (deduplicated by deleted vertex set), degree-two batches and stopping components over connected induced subgraphs. It checks all rational parameters d<=300, including the two new exceptional-case bounds and terminal-price charges. It adds explicit K7 minus a matching, K8 minus a matching and a K4 child attached via a dense exterior child to the previous atlas/random corpus. Actual output:

    arithmetic 45208 exact run and terminal-price checks PASS
    graphs 1280 maximal clique-run / degree-two / terminal local checks [14110, 33348, 13506] PASS

Thus 60,964 local or terminal checks and 45,208 rational checks pass. The tests corroborate the proof but are not its logical premise; the finite local and price tables are explicit rational calculations, with all larger parameters covered analytically. This is the new unrestricted frontier [4/3,25/18]; the exact supremum is still open. The next bottlenecks are the degree-five single step and terminal K4/K5 reserves. Independent mathematical review and the source's v2 priority gate remain outstanding.
