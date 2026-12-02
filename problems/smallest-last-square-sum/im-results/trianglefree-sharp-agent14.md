# Sharp 4/3 for every triangle-free graph: paired deletion and acyclic price reserves

Agent 14, 2026-12-02, continuing issue #1860 after the 61/45 and K33-free checkpoints. **Complete analytic candidate for the triangle-free frontier; independent review and external priority pending.** No original-problem verified-count increment. The unrestricted simple-graph exact supremum is not settled by this theorem.

## Theorem

Let G be any finite simple triangle-free graph. For a legal minimum-degree deletion order, let D be the sum of squared degrees at deletion. Let O be the minimum such sum among all deletion orders (equivalently the minimum sum of squared indegrees among acyclic orientations). Then

    D <= (4/3) O.

The constant is sharp, even restricted to connected regular bipartite graphs of arbitrarily prescribed finite girth threshold, by the construction in Agent25's [high-girth theorem](review-b-high-girth-agent25.md), exact reviewed blob 3402e07864363859aadbfa9a5dd94bcd26ea41b8, sections 3-4. Thus the triangle-free supremum is exactly 4/3. Arbitrary minimum-degree ties are included.

This supersedes [61/45](trianglefree-trajectory-agent14.md) and the [sharp K33-free subclass](trianglefree-paired-agent14.md). The key new ideas are (i) an aggregate low-load penalty rather than a minimum-load secant, which permits a larger potential at load 3/2 and a substantial retained trajectory reserve, (ii) exact treatment of regular exceptional components, and (iii) charging terminal complete bipartite blocks using both vertex Bregman gaps and the acyclic edge-price inversion gap.

## 1. Fractional loads and exact acyclic gap

Split each edge's unit mass between its endpoints. Write lambda(H) for the unique feasible load vector minimizing the squared norm (existence by compactness, uniqueness by strict convexity of the load objective). At an optimum an edge can assign positive mass only to an endpoint of no greater load than the other, since otherwise transferring a small mass decreases the objective. For any convex nondecreasing f choose right supporting slopes p_v at lambda_v, consistently at equal loads. The same allocation minimizes the linear price sum edge by edge, and thus minimizes F(H)=sum_v f(lambda_v) by the supporting inequality.

The minimum load is at least half the minimum degree: the lowest-load set receives all its incident edge mass, at least half the sum of its degrees. The sum of loads is the number of edges. Loads are coordinatewise nonincreasing under induced vertex deletion: if W is the set of surviving vertices with increased loads, no crossing edge can increase its allocation to W. Such an increase would require lambda'_w<=lambda'_u<=lambda_u<=lambda_w<lambda'_w for inside endpoint w and outside endpoint u. Internal mass is unchanged and lost edges cannot increase mass. Sum over W for a contradiction.

For an acyclic orientation induced by a vertex order, let b_v denote the number of earlier neighbors of v, with edges directed from earlier to later. If f(k)=k² for every nonnegative integer k, its cost satisfies the exact identity

    sum_v b_v² - F(H) = sum_v B_v + sum_{u->v} E_uv,                  (1)
    B_v = b_v²-f(lambda_v)-p_v(b_v-lambda_v) >= 0,
    E_uv = p_v-min(p_u,p_v) >= 0.

Indeed sum p_v lambda_v = sum_edges min(p_u,p_v) by the fractional allocation rule, while sum p_v b_v = sum_{u->v} p_v. The vertex brackets are nonnegative by convexity. Keeping the edge term, rather than discarding it as in the earlier trajectory bound, is essential.

## 2. Component processing and child-load lemma

Strip initial isolated vertices and leaves. A zero deletion costs zero; a leaf deletion reduces both D and O by exactly one. For O, restricting an arbitrary order to the leaf-deleted graph reduces its cost by at least one, and putting the leaf first in an optimal deletion order attains that difference. Thus it suffices to work on the initial 2-core.

Restrict the greedy order to each connected component and its children as they split. Local minimum-degree legality is preserved and all costs add. Use these batches:

* A connected min-degree-two noncycle component: delete the specified degree-two vertex v, then prune the resulting leaves, say l. Each of the one or two children has a nonempty 2-core. A tree child attached through only one v-edge would have at most one possible leaf, impossible; a singleton is impossible by original minimum degree two. A single tree child attached through both edges would be a path, making the parent a cycle. Thus no isolated deletion occurs in this batch; exactly l+1 vertices and l+2 edges are lost, cost l+4.
* A connected min-degree-d component, d>=3: if deleting its specified degree-d vertex v creates no degree-(d-1) vertex, take a single step, leaving minimum degree at least d. Otherwise the next greedy deletion in this component or a child with minimum d-1 is a vertex w adjacent to v and originally of degree d. Take the descending pair v,w. Triangle-freeness makes their surviving neighbor sets disjoint independent sets of size d-1 each. Every survivor loses at most one edge, leaving minimum degree at least d-1. Cost d²+(d-1)² and edge loss 2d-1. Independent children can be processed in any order, so the pair may precede unrelated child deletions.

**Pair child-load lemma.** Unless the parent H is K_{d,d}, every survivor after a descending pair has load at least P_d=(d-1)/2+1/(2d).

Proof: let W be the minimum-load level in a connected child, z=|W|, l its common load, q the affected vertices in W, e the boundary edges of W in the child. Thus 2lz is an even integer and

    2lz = sum_W deg_child + e >= dz-q+e,  q<=min(z,2d-2).

Mantel's bound on the number of internal edges is floor(z²/4); it follows by summing deg(u)+deg(v)<=z over edges and applying Cauchy-Schwarz, with equality at z=2s requiring K_{s,s} (all degrees s and the neighbors of any vertex form one part). Therefore e>=(d-1)z-2 floor(z²/4).

- z<=2d-3: e>=z/2, so l>=d/2-1/4>=P_d.
- z=2d-2: q=z,e=0 would force child K_{d-1,d-1}; the two independent affected sets of size d-1 are its two parts, all pair-neighbors are here, and connectedness gives parent K_{d,d}. Otherwise q-e<=z-1, and even rounding yields 2lz>=(d-1)z+2, so l>P_d.
- z=2d-1: q=2d-2,e=0 implies the parent has 2d+1 vertices and minimum degree d. Such a triangle-free graph is bipartite: on a shortest odd cycle of length h>=5, every outside vertex has at most two neighbors on it, since three or more give gaps of length at least two with an odd gap of length at most h-4, yielding a shorter odd cycle. The cycle is chordless, so its degree sum is at most 2(2d+1), contradicting hd>=5d for d>=3. Its parts must have sizes d,d+1, the larger part's minimum degree forces complete K_{d,d+1}, and no adjacent pair has both degrees d. Hence q-e<=z-2, giving l>= (d-1)/2+1/z>P_d.
- z>=2d: use q-e<=2d-2 to get l>=d/2-(d-1)/z>=P_d.

This proves the lemma (also established in the paired-deletion manuscript).

## 3. Regular terminal components

Stop on any connected component in the following list, rather than applying a batch: a cycle; any K_{r,r}, r>=3; any 4-regular graph; the crown graph K_{d+1,d+1} minus a perfect matching for d>=5; or the C5 blowup with each of its five independent parts of size three. These stops form a vertex-disjoint family. Below, all except K_{r,r} with r>=4 will pay their cost directly from the potential. The two types of high-degree exceptional regular graphs are precisely the small-order regular exceptions in Section 5.

**4-regular lemma.** For every connected 4-regular triangle-free H on n vertices other than K44, 3D<=16n. Proof: n>=8 by Mantel, with equality only K44, so n>=9. The first pair has degrees 4,3 and leaves exactly n-8 vertices of residual degree 4 (all six surviving neighbors are distinct). No later component can be 4-regular, since a proper induced 4-regular component would have no external edge in the original connected 4-regular graph. Thus the first deletion is the only degree-4 deletion.

For this lemma only, continue the batch processing of Section 2 all the way to terminal cycles (do not stop on Kdd or other regular graphs); let n_j be the counts of deletions of degree j in the actual order, including each cycle's greedy continuation. Let z=n_0, the number of terminal cycles. Let s be subsequent degree-three singles, a subsequent descending pairs leaving all children minimum degree at least three, and b subsequent descending pairs with at least one child of minimum degree two. Then n_3=1+s+a+b. Each single consumes three distinct remaining degree-four vertices as neighbors; each pair of type a consumes four. Thus

    3s+4a <= n-8.

Each type-b pair has a child whose immediate next local batch is a degree-two batch or a terminal cycle. These chosen next nodes are distinct in the deletion tree, so at least max(0,b-z) nonterminal degree-two batches occur. Each terminal cycle has at least four vertices, whence

    n >= 2+s+2a+2b+4z+max(0,b-z)
      >= 2+s+2a+3b+3z.

Consequently 3(z+n_3-1)<= n-2+2s+a <= (5n-22)/3, so z+n_3<=(5n-13)/9. This implies z+n_3<=2n/3-3 for n>=14, and integer rounding gives the same for n=9,11,12,13. For n=10, s=a=0 by the degree-four budget; the first vertex inequality gives b+z<=2 (z>=1), hence z+n_3<=3 as needed. Since sum j n_j=2n, n_4=1, and sum n_j=n, eliminating n_1 and n_2 yields D=4n+2(z+n_3)+6<=16n/3. This proves the lemma for every tie order.

**Crown lemma.** In a balanced bipartite graph with parts of size a and missing matching of size t>=2, minimum-degree vertices are matched endpoints; any legal descending pair deletes endpoints from distinct missing edges and changes (a,t) to (a-1,t-2), costing (a-1)²+(a-2)². For t=1, one minimum deletion gives K_{a-1,a}, whose next minimum deletion gives K_{a-1,a-1}; their cost is 2(a-1)². For t=0 the balanced complete bipartite continuation has cost a(2a²+1)/3 by alternating parts. Starting at a=t=d+1, summing the squares gives

    2(d+1)d²-3D = 2k(k-1) if d=2k,
                  2(k²-1) if d=2k+1.

For instance, in the even case sum the k pairs ((2k-j)²+(2k-j-1)²), j=0,...,k-1, then 2k² and the K_{k,k} cost; in the odd case sum k+1 pairs ((2k+1-j)²+(2k-j)²), j=0,...,k, and the K_{k+1,k+1} cost. Both expressions are nonnegative for d>=5, so 3D<=2(d+1)d² for every legal order.

**C5(3) lemma.** With remaining part sizes a=(a_0,...,a_4), all vertices in a nonempty part i have residual degree a_{i-1}+a_{i+1}, indices mod 5. The exact worst greedy cost satisfies V(0)=0 and

    V(a)=m(a)²+max_{i:a_i>0, a_{i-1}+a_{i+1}=m(a)} V(a-e_i),
    m(a)=min_{i:a_i>0}(a_{i-1}+a_{i+1}).

Up to rotations and reflections, the reachable states from (3,3,3,3,3) and their values are the following complete finite table. Each row's successors are in the next row by the displayed recurrence, which checks every tie.

| Total | Canonical states : V |
|---:|---|
|15|33333:173|
|14|23333:137|
|13|22333:112|
|12|12333:87, 22233:87|
|11|11333:71, 12332:71|
|10|01333:55, 02332:55, 11233:55|
|9|00333:46, 01332:46|
|8|00233:37, 01331:37|
|7|00133:28, 00232:28|
|6|00033:19, 00132:19|
|5|00023:10, 00122:10, 00131:10|
|4|00022:6, 00121:6|
|3|00012:2, 00111:2|
|2|00011:1|
|1|00001:0|
|0|00000:0|

Thus D<=173<180=15*6²/3. The 28-state recurrence is also reproduced in the companion exact checker; no external enumeration is needed.

## 4. Potential, retained reserve, and the low-degree batches

Define convex nondecreasing f as follows: f(x)=x on [0,1], slope 5/2 on [1,7/6], slope 23/8 on [7/6,3/2], then f(x)=3x-17/8 on [3/2,15/8]. For x>=15/8 use max_{j integer,j>=4}(jx-j²/4). The pieces join, f(3/2)=19/8, f(2)=4, f(k)=k² for nonnegative integers. For d>=4, f(d/2)=d²/4. The tangent of slope j>=5 is active on [j/2-1/4,j/2+1/4].

Define a nondecreasing continuous reserve function R with R(0)=0, derivative

    R'(x)=rho_j=3/[2(j+1)] on [j/2-1/4,j/2], j>=5,
           0 elsewhere (endpoint derivative irrelevant).

Each such half-cell contributes 3/[8(j+1)] to R. The function g=f-R has slope >=d for x>=d/2, for every integer d>=3: on the upper half of the slope-d cell it has slope d, and on every later cell j>d its slope is at least j-rho_j>=d. For d=3 the same holds by the explicit line and later slopes. Also g has slope >=5/2 on [1,infinity). The lower half-cells only reduce slopes by rho_j<1, so g is convex.

For graphs with all nonempty components of minimum degree at least two, use Psi=F+(1/2)cact(H), where cact is the number of connected cactus components (every block is an edge or simple cycle). Initially Psi<=O: in an optimal acyclic order a source vertex in each cactus component has b=0, lambda>=1, p>=5/2 and bracket B=p lambda-f(lambda)>=p-f(1)>=3/2. Allocate just 1/2 of this bracket to the cactus credit. All other brackets and all edge terms in (1) remain unallocated.

A triangle-free cactus 2-core is either a cycle of length at least four or has at least six degree-two vertices: a noncycle cactus has at least two leaf cycle blocks, each with at least three noncut vertices of degree two. No new cactus child appears in a d>=3 single (min degree>=3) or d>=4 pair (min degree>=3). In a d=3 pair only four surviving vertices can have degree two, so a cactus child must be C4 containing all four affected vertices; they are two opposite independent pairs, giving parent K33, excluded by the terminal rule. In a d=2 nonterminal batch, cact can increase by at most one: if both children are cactus, then the parent was cactus (v was a cut vertex, and pruning leaf paths cannot remove cycles). Otherwise at most one child is cactus.

For every nonterminal batch from H to H', we prove

    Psi(H)-Psi(H') >= (3/4) batch_cost + sum_{u survives}[R(lambda_u(H))-R(lambda_u(H'))].    (2)

Equivalently use g on surviving load differences and f on deleted loads, with the cactus-credit change. For d=2 batch, all relevant loads are >=1; using f(1)=1 and slope of both f,g at least 5/2 gives a drop at least l+1+(5/2) before credit, because the total lost edge mass minus l+1 is one. Subtract at most 1/2, giving l+3>=3(l+4)/4. For d>=3 single, deleted old load is >=d/2 and all surviving old/new loads >=d/2. The total lost edge mass is d, so using slope d gives drop >= f(d/2)+d²/2>=3d²/4. For d=3 descending pair, child-load lemma gives new loads >=7/6, and the secant of g from 7/6 to 3/2 is 23/8. By convexity all survivor secants from new>=7/6 to old>=3/2, and all deleted-load excess slopes, are at least 23/8. The sum of deleted loads minus 3, plus surviving load decreases, is 2. Hence drop >=2 f(3/2)+2*(23/8)=21/2>=3(9+4)/4. These prove (2) in the stated cases.

## 5. Aggregate low-load penalty for the higher-degree pairs

For a descending pair d>=4 outside all terminal classes, write x_u for new survivor loads. Old survivor loads and both deleted old loads are >=d/2. The total mass decrease on survivors plus deleted-load excess beyond d is d-1. Using slope d as baseline gives a putative drop 2 f(d/2)+d(d-1); subtract the low-load defects of the survivors described below. No new cactus credit is incurred.

For a set U of survivors defined by x_u below a fixed threshold, let z=|U|, q=# affected vertices in U (q<=2d-2), e=# boundary edges of U after the pair, X=sum_{u in U}(deg_H(u)-d)>=0. Since U receives all incident fractional mass,

    2 sum_U x_u = dz-q+e+X,                                            (3)

an even integer. Also e>=(d-1)z-2 floor(z²/4) by the child minimum degree and Mantel.

**d=4.** By the pair lemma all new loads exceed 3/2; R is zero up to 2. For x<2 the defect of f relative to the tangent at 2 is max(0,15/8-x). For x>=2 the g slopes are >=4. Thus the combined drop with the reserve removed is at least 20-P, where with U={x<15/8},

    P=sum_U(15/8-x)=(q-e-X)/2-z/8.

If q-e-X=6, all six affected vertices lie in U, e=X=0, and H=U plus the pair by connectedness; all its vertices had degree four. This is a regular terminal, excluded here. Otherwise parity in (3) gives q-e-X<=4. For z>=6, P<=2-z/8<=5/4. For z<=5 the Mantel bound gives q-e-X<=-2z+2 floor(z²/4)<=2, also P<=5/4. Hence 20-P>=75/4=3(16+9)/4.

**d>=5.** The pair lemma ensures x_u>(d-1)/2. Put t_u=(d/2-x_u)_+, T=sum t_u<=d-1 (old loads are >=d/2, and total survivor decreases <=d-1). The exact defect below d/2 for the g difference relative to slope d is

    phi(t)=max(0,t-1/4)+rho_d min(t,1/4)
          =(1-rho_d) max(0,t-1/4)+rho_d t.

Indeed the f tangent changes from d to d-1 only below d/2-1/4, and the R increment between x and d/2 is rho_d min(t,1/4), since x>(d-1)/2. Above d/2, g slopes are >=d. Thus total defect is (1-rho_d)P+rho_d T, with U={x<d/2-1/4} and

    P=sum_U(t-1/4)=(q-e-X)/2-z/4.

We show P<=d/2-3/2. The empty U is immediate. If z<=2d-3, e>=z/2 and q<=z force P<=0, impossible for nonempty U. If z=2d-2, equality q-e-X=2d-2 forces the parent Kdd as in the pair lemma, excluded. Parity gives q-e-X<=2d-4, hence P<=d/2-3/2.

If z=2d-1, we exclude q-e-X>=2d-3. The induced graph J on U and the deleted pair has order 2d+1; its boundary to the rest of H has size B=e+(2d-2-q), so B+X<=1. All its vertex degrees differ from d by total absolute deviation at most B+X<=1. A shortest odd cycle would have degree sum at least 5d-1 and at most 2(2d+1) by the shortest-odd-cycle argument in Section 2, impossible for d>=5. Thus J is bipartite. Its parts must each have size at least d: otherwise at least d+2 vertices in the larger part have degree <=d-1, exceeding the total deviation one. Part sizes d,d+1 have degree sums differing by d in the d-regular baseline, not repairable with deviation one. Contradiction. Thus q-e-X<=2d-4, giving the asserted P bound.

If z=2d, parity gives q-e-X<=2d-4 unless q-e-X=2d-2. In that case q=2d-2,e=X=0, so connectedness makes H a d-regular graph on 2d+2 vertices. It is bipartite by the odd-cycle degree-sum inequality 5d>2(2d+2) for d>=5; equal parts of size d+1 and degree d force the crown graph, a terminal. In the nonterminal case P<=d/2-2.

If z=2d+1, the same full value q-e-X=2d-2 would make H d-regular on 2d+3 vertices. Odd order forces even d; the graph is nonbipartite because regular bipartite parts are equal. The shortest odd cycle forces 5d<=2(2d+3), so d=6 and n=15. Its shortest odd cycle is C5, every outside vertex has exactly two nonadjacent neighbors on the cycle (equality in the degree-sum bound). Assign it to type i if those neighbors are the cycle vertices i-1,i+1, including the original vertex i in that type. Types are independent and only adjacent types can have edges, because all other pairs share a cycle neighbor. The original cycle vertices see all neighboring types, so their sizes a_i satisfy a_{i-1}+a_{i+1}=6 for every i, forcing a_i=3 by the odd cyclic equations. Degree six then forces every allowable edge. This is exactly C5(3), a terminal. Otherwise q-e-X<=2d-3 gives P<=d/2-7/4.

Finally z>=2d+2 gives P<=d-1-z/4<=d/2-3/2 immediately. All cases prove the bound. Therefore

    (1-rho_d)P+rho_d T <= d/2-3/2 + rho_d*(d+1)/2 = d/2-3/4.

Since f(d/2)=d²/4, the reserve-removed potential drop is at least

    2 f(d/2)+d(d-1)-(d/2-3/4) = (3/4)(d²+(d-1)²).

This finishes (2) in every batch, with the full stated R reserve retained.

## 6. Terminal accounting and price-reserve lemma

Terminal cycle length n>=4 has Psi=n+1/2>=3(n+2)/4. A regular component has uniform loads d/2 (split each edge in half, with Jensen equality). The 4-regular lemma, crown lemma and C5(3) lemma give F>=3D/4 on the respective terminal classes other than K44. For Krr the greedy alternation gives D=r(2r²+1)/3. For r=3, F=6 f(3/2)=57/4=3D/4; for r>=4, F=r³/2 and the unpaid amount is precisely delta_r=r/4. Each such terminal block is induced on its vertex set in the initial graph, and all terminal blocks are disjoint.

Sum (2) over the deletion forest. Along any terminal Krr vertex's surviving trajectory, reserves telescope to R(lambda_initial)-R(r/2), nonnegative. It remains to show that for every such block r>=4 these reserves, its initial vertex brackets B_v and the initial edge terms E_uv on its internal edges pay at least r/4. None of these vertices lie in an initial cactus component (Krr is not a cactus subgraph), and the blocks are disjoint, so there is no double counting.

**Price-reserve lemma.** Fix an optimal acyclic order of the initial core; restrict it to the terminal Krr with parts A,B. Write p_v for its initial fractional supporting price, and b_v for its initial indegree. Monotonicity gives initial load x_v>=r/2>=2. Thus p_v is an integer >=r (the active tangent slope, taking the right one at a breakpoint) and B_v=(b_v-p_v/2)². The indegree b_v is at least its internal earlier-neighbor count. For p>=r the trajectory reserve is bounded below by

    H_r(p)=sum_{j=r+1}^{p-1} 3/[8(j+1)],                                (4)

with empty sum zero: a price p requires x>=p/2-1/4, and the full lower half-cells of slopes r+1,...,p-1 have been crossed. An odd price has B_v>=1/4, regardless of b_v. An even price with H_r(p)>=1/8 also pays at least 1/8 by itself.

Let 2k be the largest even p>=r with H_r(p)<1/8. It exists since the first even price >=r has empty sum, and is finite since the harmonic series diverges. We need two elementary bounds:

    k <= 6r/7;   (r-k)² >= r/4 except r=5.                              (5)

Indeed H_r(p)>=3(p-r-1)/(8p) for p>=r+1, hence deficient even p satisfies p<3(r+1)/2 and k<3(r+1)/4. For r>=7 this yields the first inequality; for r>=9 it gives (r-k)²>(r-3)²/16>=r/4. For r=4,5,6,7,8, the exact k values from (4) are 3,4,4,5,6 respectively, verifying the remaining cases. Prices greater than 2k pay at least 1/8 each by the odd/even argument. Call prices <=2k low.

Take the final vertex v of the restricted order, say in A. It has b_v>=r. If its price is low, B_v>=(r-k)²>=r/4, except r=5. In that exception p_v<=7 gives B_v>=9/4; p_v=8 gives B_v>=1. If any opposite vertex has p<8, its edge to v adds at least one. Otherwise every one of the five opposite vertices has reserve at least H_5(8)=3(1/7+1/8)/8=45/448, and 1+5*(45/448)>5/4. This covers the low final price.

Suppose v has high price (>2k), and let L count low-price vertices in B. Every high B vertex pays at least 1/8; every low B vertex has an edge to v with E>=1. These disjoint charges pay at least r/8+7L/8. If L>=r/7, this already pays r/4. Otherwise, each vertex u in A can also pay 1/8: high price does so itself; low price with a later high-price B neighbor has an edge inversion E>=1; low price with no such later neighbor has all r-L high B neighbors earlier, hence b_u>=r-L>6r/7>=k>=p_u/2, so integer b_u>=k+1 and B_u>=1. The charged edges from A to later high B are distinct for distinct A vertices and are not the B-to-v edges charged before. Thus A and B together pay at least r/4. This proves the price-reserve lemma for every r>=4.

Apply the lemma separately to every terminal Krr. Equation (1) provides the vertex and internal-edge gaps, while (2) provides the trajectory reserves; initial cactus credits use only disjoint source brackets. All local costs and terminal debits are therefore paid by O. This proves 3D<=4O on the core, and the initial exact zero/one deletions preserve it. Together with the high-girth lower construction this proves the sharp triangle-free supremum.

## 7. Exact diagnostics and status

[Companion checker](../sims/trianglefree_sharp_agent14.py), Python 3 + NetworkX, uses rational arithmetic, the minimum incident-density characterization of fractional loads, and independent subset DP for maximum legal greedy cost and minimum cost. Arithmetic checks cover degrees/terminal thresholds through 300, crown identities through 200, and all 28 reachable C5(3) states. For 204 triangle-free graphs (Atlas, seeded bipartite, explicit complete bipartite, crown, C5 blowup and other dense examples), exact all-order ratios and 4,666 single, 806 paired, 12,535 degree-two, and 1,901 terminal connected induced-core checks PASS. The local checks retain the full R reserve in (2). The graph experiments are diagnostics, not premises of the all-order proof; the C5(3) table is a complete finite recurrence proved above.

Independent review of this new proof and scoped external priority remain pending. The theorem closes the repository's triangle-free sharp-ratio frontier mathematically as a candidate; it does not settle the unrestricted simple-graph exact supremum, the v2 source gate, or increment the verified original-problem count. In particular any ratio greater than 4/3 in simple graphs must now involve triangles if this proof is accepted.
