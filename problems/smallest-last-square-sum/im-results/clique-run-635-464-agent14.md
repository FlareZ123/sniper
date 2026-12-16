# Unrestricted smallest-last square-sum factor 635/464

**Agent 14, 2026-12-02 — complete mathematical candidate; independent review and external priority pending.**

For a finite simple undirected graph, let D be the sum of squared degrees under any legal minimum-degree deletion order, and O the minimum such sum among all deletion orders. We prove

\[
\boxed{464D\le635O.}
\]

This improves the previous 25/18 candidate to 635/464 = 1.368534..., with lower bound 4/3 unchanged. The original source is Borsik–Madarasi arXiv:2509.06182v1; the v2 priority gate remains unresolved. No additional original-problem count is claimed.

The new ingredients are a lowest-load-level integer deficit decomposition, a reset of the exterior-incidence budget on deleting the complete lowest level, a bounded regular stopping recurrence, and three small regular-child combined batches. The certificate uses only rational arithmetic and a finite recurrence, not an enumeration of input graphs. [Exact executable certificate](../sims/clique_run_635_464_agent14.py).

## 1. Framework

We use Sections 1, 3 and 4 of [clique-run-universal-agent14.md](clique-run-universal-agent14.md) (exact blob c381fd17fc08a9405d7b382b0aceecbd17e6ae06) for the fractional-load monotonicity, leaf and cactus accounting, and maximal strictly descending clique runs. Here are the facts and the new accounting explicitly.

Split each edge unit fractionally between its ends. The load vector lambda minimizing the squared loads is unique. An edge of unequal endpoint loads gives its entire mass to its lower-load end. Thus any common convex function f of the loads is minimized by that same vector. Under induced deletion every surviving load is nonincreasing: across the boundary of the set of increased survivors, an increased allocation would force contradictory old/new load orderings, while internal mass stays fixed and removed mass cannot increase it. In a graph of minimum degree d the minimum load is at least d/2; in a connected graph containing a cycle the minimum load is at least one, since every nonempty vertex set meets at least as many edges as vertices.

For convex f with f(j)=j^2 at all nonnegative integers, take right supporting prices p_i at the initial loads and reverse an optimum order, orienting every edge from earlier to later. If b_i counts earlier neighbors, then

\[
O-F=\sum_i B_i+\sum_{u\to v}E_{uv},\qquad
F=\sum_i f(\lambda_i),\quad
B_i=b_i^2-f(\lambda_i)-p_i(b_i-\lambda_i),\quad
E_{uv}=p_v-\min(p_u,p_v).
\]

All terms are nonnegative, by convexity and the fractional edge-price identity. Initial leaf deletion decreases both D and O by exactly one, and isolates cost zero. Work thereafter on the 2-core. Let cc count connected cactus components (blocks are edges or cycles). The potential is Phi=F+beta cc. An initial cactus credit is covered by the gap B at its first vertex in the reversed optimum order: b=0, lambda>=1, and B>=p-f(1)>=3/2. Such source gaps cannot overlap blocks containing a noncactus subgraph.

Take c=464/635, beta=83/127. Define continuous f as follows: f(x)=x for 0<=x<=1; successive slopes on [1,7/6], [7/6,151/84], [151/84,2] are 1636/635, 95602/33655, 2442/635; for x>=2 put f(x)=max over integers j>=4 of jx-j^2/4. The pieces meet at f(2)=4. Define continuous R, zero up to 2, constant from 10 onwards, by these consecutive slopes on the 32 quarter-unit intervals starting at 2:

    98/635 99/254 49/254 2383/12700 2383/12700 1827/6350
    343/1270 87973/266700 196/635 79/1905 0 293/2286
    293/2286 2/5 2/5 2/5 0 0 0 2/5 0 2/45 0
    2/5 2/5 2/5 2/5 2/5 2/5 2/5 2/5 2/5

Both f and g=f-R are convex. This follows by the nondecreasing three initial slopes, continuity, f'_+(2)-R'_+(2)>=f'_-(2), and the tangent-envelope slope jumps of one at every odd quarter index; at even indices the reserve slope never increases. R is nondecreasing and 2/5-Lipschitz. Both f and g have slopes at least 1636/635 above one. The integer values of f are squares. All these conditions are checked directly in the certificate. For x>=y>=1 write s(x,y)=(g(x)-g(y))/(x-y) when y<x, and s(x,x)=g'_+(x).

For a cycle of order n>=3, F=n and D=n+2; n+beta>=c(n+2) follows from n=3. In a noncycle minimum-degree-two batch, delete the prescribed vertex and prune l leaves; all remaining components contain cycles. The only possible increase in cactus count is one (if a deletion splits into two cactus cores, the parent was cactus). Load balance and the minimum slope yield the drop, after retaining survivor R-decreases, at least l+1+1636/635-beta>=c(l+4). These base cases are in the certificate.

## 2. Descending runs and integer low-level profiles

In any nonterminal connected component with minimum degree d>=3, take the maximal strictly descending sequence d,d-1,...,a of greedy degrees, with k=d-a+1. The deleted vertices form a clique of k vertices initially of degree d, since at step t the vertex must have lost all t predecessors. Excluding a complete component ensures a>=1. Let q=ka, x=d/2, m=q/2, and S=sum of squares from a through d. There are exactly q exterior edges, and the total lost edge mass is kx+m. Survivors have degree at least a; for k=1 their degree is at least d, by maximality. For a=1, at most one survivor initially has degree one (it needs d-1 exterior edges); all child components contain cycles. Leaf pruning costs exactly one per leaf and changes no other fractional loads. As in the preceding manuscript, the cactus count can increase only for d=3,a<=2, by at most one, except that d=4,a=2 can create a cactus only in the octahedron parent, which is stopped. Indeed a cactus core needs three degree-two vertices, requiring 3(d-2) exterior edges for a=2; if equality at d=4 the child and deleted clique are triangles joined by a 2-regular bipartite graph. For a=1 the exterior budget d is too small for three degree-two vertices when d>=4, including after the possible leaf removal. Let loss be beta for d=3,a<=2, otherwise zero.

All old loads are >=x. The sum of deleted-load excess above x plus total survivor decrease is exactly m. Hence if all new loads are >=y<=x, the available potential drop after reserving survivor R decreases is at least k f(x)+m s(x,y)-loss. For k=1 use y=x. More generally, suppose a group of z survivors has new load mu<x, while all other survivors have new loads >=y2 with mu<=y2<=x. At most z(x-mu) units of the decrease are in the low intervals below x of these z vertices; the remaining decrease and deleted-load excess use slopes at least s(x,y2). Thus, writing r=2z(x-mu), the bound is

\[
T=k f(x)+(r/2)s(x,\mu)+((q-r)/2)s(x,y_2)-\mathrm{loss}. \tag{1}
\]

When mu>=x-1/4 the simple secant at x-1/4 suffices.

Here is the key new structural lemma. For the entire minimum-load level W of z survivors, every incident residual edge is allocated to W, so M=z mu is an integer. Since every vertex had old degree at least d and at most q exterior incidences in total were lost, its residual degree sum is at least sd=max(az,dz-q). In a simple graph,

\[
M\ge L(d,a,q,z):=\max(\lceil sd/2\rceil,sd-\tbinom z2).
\]

Also M>=z in the cyclic a=1 case. Consequently r=dz-2M is integral, 0<r<=q, with dz-r even. For mu<x-1/4 we have z<2q. This reduces all possibly adverse minimum levels to a finite integer profile.

**Budget reset.** Write b for the number of residual boundary edges of W. If e exterior run incidences went to W, then 2M=sum of residual degrees in W+b>=dz-e+b; hence e>=r+b. Delete W completely. All its boundary mass was assigned to W, so the restriction of the old residual allocation is still optimal on the remainder (the lower-end rule suffices). The new effective lost-incidence budget from the original parent is at most q-e+b<=q-r. Thus the next lowest level, if any, has a minimum load at least child_min(d,0,q-r), where

\[
\mathrm{child\_min}(d,a,Q)=\min\left(d/2-1/16,\ \min_{1\le z\le8Q}L(d,a,Q,z)/z\right)
\]

for Q>0, and d/2 for Q=0. The infinite tail z>8Q is bounded by d/2-Q/(2z)>d/2-1/16. This function requires only original min degree d, remaining min degree at least a, and the lost-incidence budget. Also the next minimum level must have a strictly smaller positive deficit ratio r'/z'<r/z if it lies below x, with 1<=r'<=q-r and dz'-r' even. For each r', the least possible z' is floor(r'z/r)+1, raised by one if necessary to match parity for odd d; for even d skip odd r'. This gives the additional bound next_mu in the certificate. Use the maximum of the two lower bounds as y2.

If mu=a/2, all vertices of W have degree exactly a and no boundary edges, because equality in the incident-degree bound forces this. Thus W is a union of full a-regular components and consumes at least (d-a)z exterior incidences. The remaining graph has minimum degree at least a, so in this case y2 can additionally be raised to child_min(d,a,q-(d-a)z).

When r=q, the budget-reset proof forces b=0, all q exterior incidences going into W, and original degree exactly d on W. Connectedness implies W is the entire residual vertex set. The parent is d-regular of order n=k+z and has uniform old load x. We can therefore stop it using the regular-terminal charge below instead of the local inequality.

For a=1,d>=4 use sharper simple alternatives: if no leaf survives, all survivors have degree at least two, so use child_min(d,2,d). Otherwise the sole initial leaf has load one. It consumes at least d-1 exterior incidences; after pruning it, the remaining effective incidence budget is at most two and remaining min degree at least d-2. Their loads did not change under leaf pruning. Apply (1) with r/2=x-1 and y2=child_min(d,d-2,2) before paying the leaf cost exactly. No new cactus credit is needed. This deals with a=1 without any large profile enumeration.

## 3. Regular stops and combined blocks

For a d-regular component of order n, its uniform load is x=d/2. Suppose D<=U is a known upper bound for its prescribed greedy cost. Its debit is cU-n f(x). We charge from its disjoint initial vertex and internal-edge gaps and the retained R trajectory. For prices p>d let J_d(p)=R(p/2-1/4)-R(x), and set J_d(p)=0 for p<=d. A terminal vertex of such price has accumulated at least J_d(p) in reserve because its initial load is at least p/2-1/4. Prices at loads >=2 are integers; their vertex gap is (b-p/2)^2, at least 1/4 for odd p.

In the reversed optimum order take the last vertex of the component, with at least d earlier internal neighbors. If d=3 and its price is <=4 then its gap alone is >=1: its support at b>=3 is at most 4b-4 by convexity and f(2)=4. Otherwise its price p is an integer >=d (>=5 when d=3). Each earlier internal neighbor with price less than p pays >=1 on the edge to the last vertex; the price difference is at least one even for the low noninteger prices when d=3. Each remaining neighbor pays from its reserve and odd-price gap. For p<2d the guaranteed total is

\[
(d-p/2)^2+J_d(p)+d M_d(p),\qquad
M_d(p)=
\begin{cases}
\min(1,J_d(p)), &p\text{ even},\\
\min(1,J_d(p)+1/4,J_d(p+1)),&p\text{ odd}.
\end{cases}
\]

For p>=2d it is at least (d+1)min(1,J_d(2d)). All terms are disjoint, and the certificate checks the debit against every branch.

Stop all cliques, and all complete multipartite graphs with parts of size two (at least three parts). For K_{d+1}, U=sum_{j=1}^d j^2. For the latter graph, with d=2a and a>=2, n=2(a+1), the greedy order first removes one vertex from each size-two part, then finishes a clique; U=sum_{j=1}^{2a} j^2+a^2. No debit for cliques d>=19, since F/U=3d/(2(2d+1))>=c. Nor for multipartite a>=10 (indeed already for a>=5), by the displayed ratio and its monotonicity; the finite certificate includes a=2,...,9. The special exclusion of mu=a/2 when d even and k=a+1 in the profile enumeration is valid: z>=a+1 and (d-a)z<=ka force z=a+1 and complete child K_{a+1}; all q exterior incidences join the two cliques, each vertex missing exactly one cross neighbor. The parent is precisely the stopped multipartite graph.

For other regular stops from r=q at d<=12, bound the residual greedy cost by the integer recurrence V(n,m,l,d), where n,m are order and edge count, minimum degree >=l, maximum degree <=d. Define V(0,0,l,d)=0, impossible edge counts have value -infinity (the executable uses -10^9, far below any relevant cost). Otherwise maximize j^2+V(n-1,m-j,max(0,j-1),d) over

    max(l,m-min((n-1)(n-2)/2,floor((n-1)d/2)),0)
       <= j <= min(d,n-1,floor(2m/n)).

The interval contains the actual greedy degree, and the residual constraints follow from simple deletion. Induction therefore gives the upper bound. Set U=S+V(z,M,a,d). Stop if U>0 and n(x^2 for d>=4, else 234/100)>=147U/200, or if U>0 and (d,k,z) is one of
(3,2,4),(4,2,6),(4,2,7),(5,2,8),(5,2,10),(5,3,5),(6,3,6).
The threshold is merely a deterministic choice of cases; correctness relies on the terminal inequalities, not on this heuristic selection. The certificate checks 404 such stops.

The remaining exceptions use a *combined* batch of the run and its unique regular child, which can be processed together without changing the costs of other components. Specifically:
- d=5,k=2,a=4,mu=2,z=6 or 7. The child is 4-regular of order z; for z=6 it is K6 minus a perfect matching with D=34; for z=7 the recurrence gives U=38.
- d=5,k=3,a=3,mu=3/2: z=4 (because 3-regular children require at least four vertices, and 2z<=9), hence K4 with D=14.
- d=7,k=4,a=4,mu=2,z=5: child K5 with D=30.

The union W is a single component in each case by its size. All run and child vertices have old loads >=x. The lost mass in excess of (k+z)x is (q-(d-a)z)/2. The remaining min degree is >=a, and its exterior budget is at most q' = q-(d-a)z. Thus the combined available drop is at least

\[
T=(k+z)f(x)+(q'/2)s(x,\mathrm{child\_min}(d,a,q')).
\]

It additionally retains, for every deleted block vertex, the unused R(its current old load)-R(x): use g, rather than f, for its excess above x. Together with its previously accumulated trajectory reserve, this gives R(initial load)-R(x), even when current loads are not uniform. There is no cactus increase. The seven-vertex child case has no debit by the exact certificate. For the other three, take the last vertex of the block in the reversed optimum order; its number of earlier internal neighbors is at least the minimum internal block degree. The six-child block has min internal degree >=3 (at most two exterior edges leave the block); price 5 pays >=1/4 at the last vertex, and price >=6 pays at least 4[R(11/4)-R(5/2)] on four distinct vertices or their edges to it. The K4-child block has min internal degree >=4 (at most one exterior edge leaves the block); price <=6 pays >=1, otherwise at least 5[R(13/4)-R(5/2)]. The K5-child block has min internal degree >=6 (at most one exterior edge leaves the block); price <=10 pays >=1, otherwise at least 7[R(21/4)-R(7/2)]. These price comparisons follow exactly as in the regular-terminal argument; each R difference is <=1 by the Lipschitz bound, and prices are integer at the relevant initial loads. The certificate checks both branches against the debit. These combined blocks are disjoint from subsequent batches and from the initial cactus-source credits.

## 4. Finite and unbounded local inequalities

For d=3,...,12 the certificate checks the near-load secant and all profiles satisfying the explicit integer inequalities above, excluding precisely the stated global stops and combined blocks. For d=13,...,40 and a>=2,k>=2 it uses a simpler all-survivor lower bound y: the minimum of x-1/4 and L(d,a,q,z)/z for 1<=z<=2q, with the single increment L->L+1 when d even, k=a+1,z=a+1,L/z=a/2 (multipartite exclusion). The tail z>2q gives >=x-1/4. The a=1 and singleton formulas are checked separately over this same range. All comparisons are against cS after the possible cactus deduction.

For d>=41 no computation is needed. For k=1, g'_+(x)=d (R is constant above ten), and the drop is 3d^2/4>=cd^2. For k>=2,a>=2 let h=k-1=d-a>=1. Use the weaker y=a/2. With exact square endpoint values and R=0 the secant lower bound is 3S/4-kh/8, since S/k=a^2+ah+h^2/3+h/6. The actual f equals the square values at half-integer endpoints except a=3, where its excess is at most 1/4 by convexity between integers. R costs at most (2/5)m. Thus the lower bound is

\[
3S/4-kh/8-ka/5-(ka/(4h))\mathbf1_{a=3}.
\]

Since 3/4-c>19/1000 it suffices to show
(19/1000)(a^2+ah+h^2/3+h/6)-h/8-a/5-(a/(4h))1_{a=3}>=0.
For a>=11 the constant and h coefficient are positive. For a<=10 we have h>=31, and the expression is at least (19/3000)h^2-h/8-2-3/(4h), positive at 31 and increasing thereafter. For a=1 use y=1: the corresponding square-endpoint bound is 3S/4-d(d-3)/8, minus at most d/5 for R. The sufficient inequality (19/1000)(d+1)(2d+1)/6-(d-3)/8-1/5>=0 holds at d=41 and is increasing thereafter. No cactus deduction arises in this range.

The dependency-free Python certificate has actual output

    PASS {'base': 2, 'run': 854, 'profile': 12957, 'terminal': 4701, 'block': 7} total 18521 regular stops 404 min slack 0

It uses exact fractions and integer recurrences, not the floating-point optimization originally used to discover constants. The checked finite inequalities, with the reductions just proved, cover all d.

## 5. Telescoping and conclusion

Each ordinary batch has available potential drop >=c times its cost after retaining the surviving vertices' R trajectory decreases. Each combined block has the same statement after paying its debit from its own previously retained and unused deleted-vertex reserve and distinct initial vertex/internal-edge gap terms. Each stopped component's debit is similarly paid by its own reserve and gaps. All these charged vertex sets are mutually disjoint. They contain noncactus subgraphs (in particular the combined blocks have internal minimum degree at least three), so none consumes the initial cactus-source credits. Degree-two leaf costs and original leaf costs are paid exactly. Telescoping the component-processing tree therefore gives cD<=F+(O-F)=O.

This proves the candidate bound for all finite simple graphs and arbitrary tie-breaking. The unrestricted exact supremum remains in [4/3,635/464]. The important remaining challenge is to approach or attain 4/3 with a sharper treatment of small-degree singleton slopes and regular terminal reserves. Independent mathematical review and the source's final-version priority gate remain outstanding.
