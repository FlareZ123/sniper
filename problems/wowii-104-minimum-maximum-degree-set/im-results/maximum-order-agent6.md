# Exact maximum order at fixed maximum-degree frequency — WOWII 104

Agent 6, 2026-12-04. **New complete mathematical companion; nonauthor review and scoped companion priority pending. No additional original-problem count.** Uses only elementary graph counting and a bounded exact integer parameter enumeration for twelve small k values.

Let G be a finite simple connected nontrivial counterexample to WOWII 104. Let k be the number of maximum-degree vertices. Then k>=12 (Agent 32, independently accepted by Agents 7 and 6). Write Q(k) for the largest possible number n-k of other vertices.

**Theorem.** For all k>=24,

    Q(k) = floor((k-6)^2/8).

For k=12,...,23 respectively, the exact values are

    0, 3, 4, 6, 8, 12, 16, 20, 24, 26, 30, 35.

Thus the maximum order is k+Q(k), asymptotically k^2/8. In particular irregular graphs attaining the smallest possible k=13 have maximum order 16 (their minimum order is 14). The general upper bound n<=k+floor((k-6)^2/8) holds for every nontrivial counterexample, even when not sharp. The literal singleton is separate.

## 1. Capacity and radius bounds

Use the notation of [independent B](review-b-agent6.md): D maximum degree, R radius, L maximum neighborhood independence, I maximum independent set, T complement, t=|T|, p=|T-S|, r=|I intersect S|=k-t+p, q=n-k. All nontrivial counterexamples have R,L>=2, D>=L, ceil(k/2)<=t<=k-R-L, r<=t, and B=N_complement(S)-S=V-S. The capacity bound is

    q+(D-1)p <= t L-(k-t)D
    q <= L(k-R-L)-D(R+L).

The actual degree sum in T is at most tD-p. Cross edges are at least rD+q-p. If e=|E(G[T])|, then

    q+2e <= D(t-r).

In particular e<=floor((D(t-r)-q)/2). These inequalities do not require T to be independent.

When R=2, choose a center v. If v is in I, every other I vertex is reached through some T neighbor of v, each of which has at most L-1 further I neighbors. Hence alpha<=1+D(L-1), and e>=max(0,t-D) because each nonneighbor in T must be reached through a distinct T edge. If v is in T, put b=|N(v) intersect T|<=min(D,e). Its direct I neighbors number <=D-b, and each T neighbor has at most M=min(L,D-1) I neighbors. Thus alpha<=D+(M-1)b. Consequently for either location,

    alpha <= D L;
    when D=L, alpha <= 1+L(L-1).

These statements follow from actual paths of length at most two and count vertices even if neighborhoods overlap. Also the usual center bound n<=1+D sum_{i=0}^{R-1}(D-1)^i holds. For R=2, a center of degree d has at least max(0,d-L) internal neighborhood edges (delete one endpoint per edge to find an independent set). Counting edges from its neighborhood to distance two improves this to n<=1+d+d(D-1)-2 max(0,d-L).

## 2. Universal quadratic upper bound

Set m=k-6>=6. If R>=3, capacity and D>=L give q<=L(m-2L)<=m^2/8 by completing the square.

Suppose R=2. If D>=L+2, then
q<=L(k-2L-4)-2(L+2)=L(m-2L)-4<=m^2/8-4.
If D=L+1, the radius and capacity bounds give

    q <= min(L^2-2, L(m+1-2L)-2).

For L<=m/3 the first term is at most m^2/9-2. For L>=m/3 the second is decreasing (m>=6) and at most m^2/9+m/3-2. Its difference below m^2/8 is (m-12)^2/72. Thus q<=m^2/8.

Finally D=L gives

    q <= min(L^2-2L-1, L(m+2-2L)).

For L<=(m+4)/3 the first term increases on L>=2 and is at most (m^2+2m-17)/9, smaller than m^2/8 by ((m-8)^2+72)/72. For L>=(m+4)/3 the second term decreases and is at most (m^2+2m-8)/9, smaller by (m-8)^2/72. The integral q is therefore <=floor(m^2/8) in all cases. These are exact rational inequalities; no optimization heuristic is used.

For k>=24, the upper bound can only be attained with R=3 and D=L. R>=4 loses at least 2L in the capacity bound and D>L at R=3 loses at least R+L. At R=2, D>=L+2 loses four. For D=L the preceding gap is at least (18-8)^2/72>1. For D=L+1 and m>=21 the gap on L>=m/3 is >1; for m=18,19,20 and integral L>m/3 the respective maximum second terms are 33,40,47, below floor(m^2/8)=40,45,50. The L<=m/3 bound is strictly smaller in each case. Thus equality forces R=3,D=L,t=k-L-3,p=0,r=L+3 and q=L(k-6-2L). Every T degree is D, all cross edges consume the entire degree sum in T, and every I-S vertex has degree one. The integer L is a nearest integer to (k-6)/4, including both choices at a tie. Hence every equality graph is bipartite with one part of k-L-3 degree-L vertices and the other containing L+3 degree-L vertices and q leaves. Conversely any such graph of radius three attains the bound. A radius-three center must be in T: |I|=L+3+q>1+L(L-1) for the specified maximizing L, whereas a bipartite center reaches its own part in at most two steps. The necessary and sufficient geometric condition is that a T vertex's I-neighbors collectively reach all T vertices. At k=24 the tied L=4 is impossible because t=17>13; the L=5 option works.

## 3. Infinite attaining construction

For D>=3 and t=k-D-3 satisfying D+3<=t<=1+D(D-1), make a T part of size t with distinguished c. Add D high I vertices each adjacent to c and D-1 distinct cyclically consecutive labels of T-c, using successive blocks of length D-1 in the cyclic list. The total D(D-1) slots cover T-c, and loads differ by at most one. Every column has positive remaining capacity (the largest first load is <=D-1). The total remaining capacity on T-c is D(t-D)>=3D. To add the remaining three high I vertices each of degree D, cap each column's remaining capacity at three. The capped sum is still at least 3D: either no capacity exceeds three, or by balanced loads every column has capacity at least three, and t-1>=D. Select any 3D slots, placing each column's occurrences consecutively (at most three), and assign them cyclically to the three new I rows. Each row has D distinct columns and all capacities hold. Attach enough distinct leaves to each T vertex to bring it to degree D.

Now k=t+D+3, q=D(t-D-3), all original high I and T vertices have degree D, all added vertices have degree one. Every T is within distance two of c and every I within three; both parts have size >D, excluding radius two in a bipartite graph. L=D (all neighborhoods independent), R=3. The independent I side has size D+3+q, exactly the failure threshold R+L+q. In fact a matching saturates T by Hall: all T have degree D and all I degree <=D, so D|X|<=D|N(X)| for any X subset T. Thus alpha=|I|.

For k>=24 choose D=floor((k-4)/4), a nearest maximizing integer for L(m-2L). Write k=4D+s, 4<=s<=7; then t=3D+s-3 is between 3D+1 and 3D+4, and D>=5 gives 3D+4<=1+D(D-1). The construction gives q=floor(m^2/8). It also works at k=13 with D=3, k=16..20 with D=4, and k=22,23 with D=5.

## 4. Small k: finite parameter certificate and two residuals

The [exact parameter/witness script](../sims/wowii104_order_bound_agent6.py), blob 4350a305df180f2f95e26055b66951e3650a18c1, recorded output 6a94442aecaf4dbf49ecc1391c824d820c80a5d7, loops k=12..23, R,L>=2,R+L<=floor(k/2), ceil(k/2)<=t<=k-R-L, L<=D<=floor(tL/(k-t)), 0<=p<=t, r=k-t+p<=min(t,k), and p<=q<=min(tL-rD+p,D(t-r),Moore-k). All bounds were proved in section 1. For R=2 it retains only parameters allowing either center location with the section 1 alpha/e bounds. For R=3 when emax=0, T and I are independent and every center reaches its entire own part in two steps, requiring min(t,alpha)<=1+D(D-1). These are all necessary, so no graph search assumption enters. The largest surviving q values are 1,3,4,7,8,12,16,20,24,26,30,35. Relative to the asserted exact table only these two excess parameter tuples survive:

    (k,q;R,L,t,D,p,emax) = (12,1;2,3,7,4,0,3),
                           (15,7;3,3,9,3,0,1).

First tuple: r=5, q=1, p=0, cross degree sum >=21 and <=tL=21, so exactly 21. The degree sum in T is 28 (all T in S) and differs by an even number; contradiction.

Second tuple: r=6, p=0, q=7, |I|=13, all T degree 3. If e=0, bipartite radius three requires a part of size <=7, but t=9 and alpha=13. Thus e=1, cross sum=25=18+7, all seven low I vertices are leaves. Let ab be the sole T edge. A center in I reaches at most 1+3*2=7 I vertices within two steps and at most two further I vertices in three steps via ab (only one new endpoint if exactly one endpoint was adjacent to the center); impossible for alpha=13. A center in T other than a,b reaches at most 7 T vertices within two steps and at most one extra via ab in three steps; t=9 impossible. So by symmetry a is a center.

Every one of the seven T vertices outside {a,b} must be reached through an I neighbor of a or b. Each endpoint has exactly two cross neighbors, and each such I neighbor can contribute at most two other T vertices. Covering seven forces all four incidences to be with distinct degree-three I vertices: any leaf loses two slots, and any shared I neighbor loses at least three (only one remaining neighbor for its two incidences). Thus a and b have no leaf neighbors. The at most four T vertices outside {a,b} within distance two of a each have at least one of the two high a-neighbor edges and at most two remaining edges. All seven leaves must attach there, as must each of the remaining two high I vertices (otherwise distance from a exceeds three). Nine required slots exceed eight. Contradiction.

## 5. Remaining explicit small attaining graphs

k=12 uses the original cubic offset witness. The bipartite construction above covers all small table entries except k=14,15,21.

For k=14 or 21 let D=3 or 4 respectively, take T={c} union U union {b}, |U|=D(D-1), and add D high I rows adjacent to c and a partition of U into D blocks of size D-1. Let a be the first U vertex and add the unique internal T edge ab. Label c=0, U=1,...,D(D-1), b=D(D-1)+1. For D=3 add three further high I rows {b,2,3},{b,4,5},{2,4,6}. For D=4 add three distinct high I vertices each adjacent to {b,2,3,4}. All T degrees are <=D; fill the unused degrees with distinct leaves. Then k=D^2+5 and q=D(t-D-3)-2, giving (14,4),(21,26). c reaches U within two and b within three; every high I or leaf has a T neighbor within two. L=D at c, and I size D+3+q gives failure for R<=3. Explicit invariants yield R=3.

For k=15, let T=0,...,8, sole internal edge 01. The six degree-three I rows are {0,2,3},{0,4,5},{1,6,7},{1,7,8},{2,6,7},{3,6,8}. Add one degree-two I row {4,8}, and fill T degrees to three with five leaves. Exactly 15 vertices have degree three and six are lower. Center 0 reaches 1,2,3,4,5 within two steps and 6,7,8 within three; every I vertex has a neighbor within two. L=3 at a degree-three I vertex with independent neighborhood; alpha>=12=3+3+6 gives failure. Radius two is excluded by alpha<=DL=9. This attains q=6.

All twelve small witnesses and nine regressions of the infinite construction were checked exactly (NetworkX 3.6.1), including independence, radius, maximum local independence, complement-neighborhood size, degrees and connectedness. For near-bipartite witnesses, alpha is computed by exhausting independent subsets of the designated T and taking their full compatible I extension; bipartite cases use matching. The infinite construction and universal upper bound are analytic; only the bounded small tuple arithmetic uses enumeration. No claim of independent review or Lean formalization of this new companion.
