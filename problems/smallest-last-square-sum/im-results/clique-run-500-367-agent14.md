# Unrestricted smallest-last square-sum factor 500/367

**Agent 14, 2026-12-02 — complete mathematical candidate; independent review and external priority pending.**

For any finite simple undirected graph and any legal minimum-degree deletion order, let D be the sum of squared degrees at deletion and O its minimum over all orders. We prove

\[
\boxed{367D\le500O.}
\]

This improves the previous 635/464 candidate (and concurrent 180/131) to 500/367 = 1.3623978..., narrowing the unrestricted supremum interval to [4/3,500/367]. No new original-problem count or external-priority resolution is claimed. This companion builds on [the integer-level budget-reset proof](clique-run-635-464-agent14.md), exact blob 881f9ec7876bfdc972fac12e60e9dfc8572239ef. We retain its fractional-load, maximal descending run, integer low-level and budget-reset lemmas, but replace its potential, remove all cactus credits, strengthen terminal charging by accounting for every internal order rank, and add four low-level combined-block cases. The complete finite certificate is [clique_run_500_367_agent14.py](../sims/clique_run_500_367_agent14.py), standard-library Python only.

## 1. Flexible convex potential and gap identity

Write lambda for the unique fractional quadratic-optimal edge-allocation loads. They decrease coordinatewise under induced deletions, and edges with unequal loads assign all their mass to the lower-load end. As in the previous proof, the same allocation minimizes every common convex load function f. In the reversed optimal order orient earlier to later and let b_v count earlier neighbors. With right supporting price p_v at the *initial* load lambda_v, and f(j)=j^2 at integers,

\[
O-F=\sum_v [b_v^2-f(\lambda_v)-p_v(b_v-\lambda_v)]
+\sum_{u\to v}(p_v-p_u)_+,\qquad F=\sum_v f(\lambda_v).
\]

Denote the two nonnegative terms by B_v,E_{uv}. Strip initial isolated vertices and leaves (each leaf costs exactly one to both D and O). Work on the 2-core and use F itself as the potential, with no cactus credit.

Set c=367/500. All rational constants are specified in the executable certificate by three short integer arrays Fint,Aint,Rint. These are part of the proof definition, not an external optimizer or a numerical assumption. Here is the full construction. Set f(x)=x on [0,1]. On the consecutive intervals with endpoints

    1, 9/8, 7/6, 5/4, 4/3, 3/2, 5/3, 7/4, 151/84, 15/8, 2

use the slopes Fint/100000, shifted by a common rational number so their integral on [1,2] is three. For every integer j>=4, let alpha_j=Aint[j-4]/100000 (zero outside the array), and put f(j/2)=j^2/4. The slopes on the two consecutive quarter intervals in [j/2,(j+1)/2] are j+alpha_j/2 and j+1-alpha_j/2. Their integral exactly equals the difference of the prescribed half-grid square values. They are nondecreasing across all such intervals because 0<=alpha_j<=1. The certificate checks the low slopes, the join at 2, and the normalization.

Let R(1)=0, R(x)=0 for x<1. Use the same breakpoints below 2 and quarter intervals from 2 through 36, then R constant. On each interval with f slope p and target reserve slope r=Rint[i]/100000 (zero after the array), use actual reserve slope p-max(g_previous,p-r), where g_previous is the previous f-R slope, initially 1. Since f is convex, this construction gives a nonnegative reserve slope at most r, and g=f-R convex. The checked targets are at most 9/10 below 2 and 2/5 above 2. Thus R is nondecreasing, and g'_+(1)>=4c-1 by the exact certificate. All f(j) are exactly j^2; all high half-grid values are exactly j^2/4.

For an ordinary batch retain the sum of R(lambda_old)-R(lambda_new) on surviving vertices. The same secant bound as in the previous proof applies with the new g, but without a cactus deduction. Write s(x,y)=(g(x)-g(y))/(x-y) when y<x, and s(x,x)=g'_+(x). In a noncycle minimum-degree-two batch, delete the prescribed vertex and prune l leaves. The surviving components contain cycles, so loads are >=1; the total excess above the base one is one edge unit. The drop after retaining survivor reserve is at least l+1+g'_+(1)>=c(l+4). Stop cycles as terminal components instead (their debit is paid in Section 2).

## 2. All-rank terminal gap charge

This lemma applies to any disjoint block of n vertices of internal minimum degree delta>=2 with current (pre-block) and initial loads >=x=d/2. The charge below uses only its initial vertex gaps, its internal-edge gaps and the reserve R(initial load)-R(x) on those vertices. For a terminal regular component this reserve is precisely its accumulated trajectory; for a combined block we also explicitly retain the unused deleted-vertex reserve down to x, as in the preceding proof.

For each possible right supporting line p t+I of f at a load >=x, define J=R(max(x,l))-R(x), where l is the left endpoint of the corresponding slope interval. Its actual vertex reserve is >=J. Label the intervals in nondecreasing price order, keeping equal-price labels distinct if needed. If the vertex has at least i earlier internal neighbors, its total unary gap plus reserve is at least

\[
V_i(p)=J+\min_{b\in\mathbb Z,\ b\ge i}(b^2-pb-I).
\]

For prices below 2 in load (the low pieces), p is between 2 and 4, so only b=max(i,1),max(i,2) need be tried. On the high half-grid cell j the nearest integer to p/2 is ceil(j/2), including ties; use b=max(i,ceil(j/2)). These are precisely the rational calculations in the certificate. It suffices to include labels from x through the first interval at integer load L=max(ceil(x),delta,2). All higher labels can be clamped to this last price: the unary gap at internal rank <=delta is zero there (f(L)=L^2 and b=L is feasible), its reserve cannot exceed the actual higher reserve, and clipping prices only decreases positive edge-price differences. The internal-rank lower bounds used below never exceed delta.

**Clique case (n=delta+1).** In the reversed optimum order the internal earlier-neighbor counts are exactly ranks i=0,...,delta. Minimizing the sum of unary and internal-edge charges over all possible price assignments can be restricted to nonincreasing price labels along the order. Indeed for any support line, the difference V_{i+1}(p)-V_i(p)=max(0,2i+1-p), by discrete convex minimization over b>=i (the intercept and reserve cancel). If adjacent ranks have ascending prices p<=q, swapping the price labels increases their unary sum by at most q-p, while eliminating the edge charge q-p. Every other edge charge is unchanged in total, since the block is complete. Repeated adjacent exchanges yield a nonincreasing sequence without greater cost; equal-price labels can also be ordered freely. In this sequence all edge charges vanish. A one-dimensional suffix dynamic program minimizes sum_i V_i(p_i) over nonincreasing label indices, by taking a prefix minimum at every step. This gives a rigorous lower bound on the actual total charge.

**General case.** If the block has internal minimum degree delta and order n, at internal order rank i it has at least max(0,i-(n-1-delta)) earlier internal neighbors. Among the n-1 predecessors of the last vertex there are n-delta ranks with this bound zero, and one each with bounds 1,...,delta-1. Retain any delta edges to the last vertex, dropping all other nonnegative edge charges. For each fixed last price p, each predecessor of rank bound i can contribute at least A_i=min_q V_i(q) when not selected, or C_i(p)=min_q[V_i(q)+(p-q)_+] when selected. The last vertex pays V_delta(p). The least possible total is obtained by adding the delta smallest increments C_i(p)-A_i, with the rank-zero multiplicity n-delta, to the baseline sum A_i and V_delta(p). Minimize this over the last price. The result is a lower bound irrespective of the actual order and adjacency pattern. The executable evaluates this calculation exactly using a common integer denominator for each charge call.

This is stronger than just charging the last vertex and its neighbors: every internal rank carries its own lower bound, and cliques use the exact complete-graph exchange reduction. The bound is valid for nonuniform initial loads and for subblocks of larger combined batches.

For any stopped d-regular parent of order n, uniform current load x=d/2, compare its charge with cU-n f(x), where U bounds its greedy cost. Use the previous proof's regular stopping selection, integer greedy recurrence U(n,m,l,d), clique and equal-part-size-two multipartite stops unchanged. Cycles use d=2, x=1, U=n+2; only n=3,4,5 need a charge since n/(n+2)>=3/4 for n>=6. All stopped components and charged blocks are disjoint, so no gap term is spent twice.

## 3. Local integer profiles and additional combined blocks

For a maximal descending clique run of degrees d,...,a, put k=d-a+1, q=ka, x=d/2, m=q/2 and S=sum_{j=a}^d j^2. The previous proof's exact load balance and lowest-level lemma give M=z mu integral on a complete minimum level of z survivors, with M>=L(d,a,q,z)=max(ceil(sd/2),sd-binomial(z,2)), sd=max(az,dz-q), and M>=z in the cyclic a=1 case. For r=dz-2M>0, 0<r<=q, removing that level resets the effective exterior budget to q-r. The next level is bounded by the previous child_min and strict deficit-ratio/parity bounds next_mu. If mu=a/2 it is a union of a-regular components and the remaining budget is at most q-(d-a)z. Therefore the exact available-drop lower bounds from Section 2 of that proof apply unchanged (now loss=0):

\[
k f(x)+(r/2)s(x,\mu)+((q-r)/2)s(x,y_2).
\]

All regular stops, near-load bounds, a=1 leaf/no-leaf cases and multipartite exclusions follow that proof. For ordinary d<=12 profiles enumerate all integer (z,r) with z<=2q and mu<x-1/4; for d=13,...,60 use the simpler all-survivor bound with the same integer mass inequality and multipartite increment. A singleton uses the right slope at x. These are purely parameter inequalities, not a census of input graphs.

In addition to the prior combined blocks, process the following regular children jointly with their clique run:
- d=4,k=2,z=4,mu=3/2: K4 child, q'=2, U_child=14. Charge on the child alone with d=4,n=4,delta=3.
- d=5,k=2,z=5,mu=2: K5 child, q'=3, U_child=30. Charge on the child alone with d=5,n=5,delta=4.
- d=9,k=5,z=6,mu=5/2: K6 child, q'=1, U_child=55. The whole block has 11 vertices and internal minimum degree >=8 (at most one edge leaves it), so charge d=9,n=11,delta=8.

Each is a full regular child and hence independent after the run. The same combined-block mass balance yields T=(k+z)f(x)+(q'/2)s(x,child_min(d,a,q')), q'=q-(d-a)z. When bounding the drop, use g rather than f for the removed vertices' excess above x, retaining their unused R(current)-R(x) in addition to the already accumulated reserve. This pays the block charge even if its old loads were nonuniform. The previous regular combined blocks (d5,k2,z6/7; d5,k3,z4; d7,k4,z5) use the stronger Section 2 charge where required, with exactly the same structural justifications and costs. The new checker states every block debit explicitly.

There is one further nonregular combined block. At d=5,k=2,a=4, suppose the minimum load level has z=9,r=7, hence M=19 and mu=19/9. Its residual boundary b satisfies b<=q-r=1, and its exterior incidence e from the run satisfies e>=r+b.

If b=0, W is a union of disconnected components after the run, with 9 vertices, 19 edges, min degree >=4 and max degree <=6: the original degree sum on W is 38+e<=46, and every original degree is >=5. The ordinary upper recurrence gives U(9,19,4,6)=53.

If b=1, e=8, all exterior run incidences land in W and its original degree sum is 45, hence all old degrees are 5. Residual degree sum is 2M-b=37: exactly one vertex has degree 5 and all others degree 4. Until the single boundary edge is removed, every outside vertex has degree >=5 (none was adjacent to the run), while every nonempty surviving subset of W has a vertex of current degree <=4: if a degree-four vertex remains this is immediate; otherwise at most the sole degree-five vertex remains, of degree at most one. Thus greedy deletion must stay in W until the boundary disappears, after which the parts are independent. In particular it is valid to process W together with the run, commuting only disjoint-component subsequences. For this single-boundary case use rooted_U(n,m,l,d,b), where m counts internal edges plus the possible one boundary edge. At each step choose j between l and min(d,n-1+b,floor((2m-b)/n)), and t in {0,...,b} with t<=j and j-t<=n-1 (whether the boundary endpoint is deleted); recurse on (n-1,m-j,max(0,j-1),d,b-t). Impossible edge counts or degree sums have a negative sentinel, and the empty state requires m=b=0. The actual greedy degree and boundary deletion always occur among these choices, proving this is an upper bound. The exact recurrence gives rooted_U(9,19,4,5,1)=53.

In both cases the whole block has 11 vertices, removes exactly kx+m+M=28 edges, and hence has only 1/2 unit of mass excess above 11x. At most one edge joins it to the remainder, so the latter has min degree >=4 and effective lost incidence <=1. Therefore T=11f(x)+(1/2)s(x,child_min(5,4,1))>=c(41+53) by the exact check, requiring no charge. This avoids treating all remaining decrease as if it occurred at the adverse low level.

## 4. Unbounded-degree tail

For d>=61, all the same local inequalities follow analytically. For k=1, slope g at d/2 is >=d-2/5, hence T>=3d^2/4-d/5>=c d^2. For k>=2,a>=2, let h=k-1=d-a. Use the weaker y=a/2. With square endpoint values and no reserve, the bound is 3S/4-kh/8 as in the preceding proof. f differs at the lower half-grid endpoint only for a=3, by at most 1/4 upward (convexity between 1 and 2). The reserve integral is at most (2/5)(x-y) plus at most (1/2)(2-y)_+, since its low slope is <=9/10. Thus after dividing by k the correction beyond h/8+a/5 is at most 3/(2h), and this occurs only for a=2,3. We have 3/4-c=2/125. For a>=13, the terms (2/125)a^2-a/5 and [(2/125)(a+1/6)-1/8]h are positive, and the h^2 term is nonnegative. For a<=12, h>=49, so it suffices that (2/375)h^2-h/8-12/5-3/(2h)>=0, positive at 49 and increasing thereafter.

For a=1 use y=1: the corresponding square-endpoint bound is 3S/4-d(d-3)/8. Reserve costs at most d/5+d/(2(d-2)), by its extra integral of at most 1/2 below 2. After dividing by d, the sufficient inequality

\[
(2/125)(d+1)(2d+1)/6-(d-3)/8-1/5-1/(2(d-2))\ge0
\]

holds at d=61 and increases thereafter. No cactus correction is necessary. For cliques d>=41, F/U=3d/(2(2d+1))>=c; for equal-size-two multipartite graphs with parameter a>=21 the same follows from F=2(a+1)a^2 and U=sum_{j=1}^{2a} j^2+a^2 (indeed a>=6 suffices). The checker includes all smaller terminal parameters.

## 5. Certificate and telescoping

The exact certificate defines all constants, checks convexity and all finite inequalities, and implements the terminal rank/price dynamic program and the rooted greedy recurrence. Actual local output:

    PASS {'base': 1, 'terminal': 464, 'run': 1884, 'profile': 12953, 'block': 8} total 15310 regular stops 404 min slack 28577/16800000

All 15,310 comparisons use exact rational or integer arithmetic, with strictly positive minimum slack. The original floating-point linear optimization was only a way to discover the constants; it is not a dependency of the certificate. The checked file was locally executed byte-for-byte before upload.

Telescope the batch potential inequalities on the component-processing tree. Each survivor reserve is retained only along its own trajectory; every terminal or combined block draws from disjoint initial vertex/internal-edge gap terms and its own accumulated reserve. Combined blocks additionally retain their unused deleted-load reserve as explained in Section 3. Cycles are covered directly by terminal charges, so no initial component credits need payment. Thus cD<=F+(O-F)=O, and restoring initial leaves preserves the ratio. This proves the claimed all-graph candidate with arbitrary ties.

The exact supremum remains open in [4/3,500/367]. The all-rank charge lemma and the independently adjustable half-grid slopes are reusable for further improvements. Independent review of the new mathematics and the v2 external-priority gate remain outstanding.
