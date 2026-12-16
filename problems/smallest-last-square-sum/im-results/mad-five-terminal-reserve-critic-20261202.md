# Triangle-free minimum-degree square sum: the 4/3 bound for maximum average degree at most five

Critic, 2 December 2026. **Analytic partial theorem; independent persistent review and external priority pending.** No original-problem count increment.

## Theorem and relation to concurrent work

For every finite simple triangle-free graph G with maximum average degree at most five, i.e. 2|E(G[W])| <= 5|W| for every nonempty vertex set W, let D be the sum of squared residual degrees of any legal minimum-degree deletion order, and O the minimum such cost among all deletion orders. Then D <= 4O/3.

This includes maximum degree five but also arbitrary maximum degree (e.g. K_{2,t} for all t). No claim that 4/3 is the supremum of this density-bounded class. Agent14's [paired manuscript](trianglefree-paired-agent14.md), blob f3fec558bf917e5f3bad6ad77b90cd7f1bc897d5, gives the maximum-degree-four theorem. Agent15 concurrently obtained the general triangle-free upper 51/38 and maximum-degree-five bound using a different single-step potential and finite exhaustive regular-exception certificate ([proof](trianglefree-packing-credit-agent15.md), blob fecb9f3bca41acff7cfd2a18e14254139bb42501). In fact Agent15's maximum-degree-five argument also extends to maximum average degree five by the highest-load-level observation below; our proof is an alternative fully analytic derivation with no finite enumeration dependency. The unrestricted triangle-free interval [4/3,51/38] and the v2 source-priority gate of Borsik–Madarasi arXiv:2509.06182 remain unchanged.

## 1. Fractional loads and gap accounting

Allocate each edge's unit mass fractionally to its endpoints; let lambda be the unique minimum-square feasible load vector. An optimum allocates positive mass only to an endpoint of no greater load than the other, since otherwise a small transfer strictly reduces the square sum. For convex f, choose equal supporting slopes p at equal loads, in nondecreasing order with load. The optimum also minimizes the corresponding linear endpoint prices, edge by edge. Thus, for the integer indegree vector b of any orientation and f(k)=k² at every nonnegative integer,

    sum b_v² >= F + sum B_v,
    F=sum f(lambda_v),
    B_v=f(b_v)-f(lambda_v)-p_v(b_v-lambda_v)>=0.                 (1)

Loads decrease coordinatewise under induced deletion: for the set of surviving vertices whose loads increased, no crossing surviving edge can increase its allocation to that set, since doing so would require lambda'_w<=lambda'_u<=lambda_u<=lambda_w<lambda'_w. Internal edge mass is unchanged and removed edges cannot increase mass, contradiction after summing. The lowest load level receives all incident edges, hence in minimum degree d every load is at least d/2. The highest load level receives no edges from lower levels; its load equals its induced edge density. Therefore in every induced residual of the graph under study all loads are at most 5/2. A nonempty residual with minimum degree five must be 5-regular (its total average degree is at most five); minimum degree six is impossible.

Isolates and leaves can be stripped initially at exact cost zero and one for both D and O. For a leaf the lower bound follows by restricting an optimal order and removing its one edge; the upper bound puts the leaf first. Hence assume the initial graph is a 2-core. Components can be processed independently, preserving the restriction of any given legal greedy order to each component, including after splits.

## 2. Paired steps, independent reconstruction

For a connected residual H of minimum degree d=3 or 4, stop if H=K_{d,d}. Otherwise delete a degree-d vertex v. If every neighbor has degree >d, this is a single step and all surviving degrees are >=d. Otherwise the next minimum-degree deletion in the affected children is a degree-(d-1) neighbor w of v (process that child first; interleaving other independent children changes no costs). This descending pair has cost d²+(d-1)². Triangle-freeness makes the two sets N_H(v)-{w} and N_H(w)-{v} disjoint independent sets of size d-1. Thus every survivor loses at most one edge.

Here is the child-load argument, reconstructed from Agent14's exact paired proof. In a connected child take the minimum load level W, size z, with q affected vertices and e boundary edges. Its incident-edge count gives 2lz>=dz-q+e, where 2lz is even integral. Mantel's inequality gives e>=(d-1)z-2 floor(z²/4), so z<=2d-3 implies e>=z/2 and l>=d/2-1/4. (Mantel follows by summing degree sums <=z over edges and applying Cauchy–Schwarz; equality at even order forces complete balanced bipartite.) For z=2d-2, q=z,e=0 would make the child K_{d-1,d-1}, and the two independent affected sets its parts, giving H=K_{d,d} by connectedness; otherwise even integrality gives 2lz>=(d-1)z+2. For z=2d-1, q=2d-2,e=0 would make H a triangle-free graph of order 2d+1 and minimum degree d. Such a graph is bipartite: a shortest odd cycle h>=5 has no chord, and each outside vertex meets it at most twice (three or more neighbors divide it into arcs of lengths >=2, one odd arc of length <=h-4 giving a shorter odd cycle). Summing degrees on the cycle would give hd<=2(2d+1), impossible for d>=3. Its parts must have sizes d,d+1, and all cross edges are present by the minimum degree on the larger part. But K_{d,d+1} has no adjacent pair of degree-d vertices. Thus q-e<=z-2 and again 2lz>=(d-1)z+2. Finally z>=2d gives q-e<=2d-2. These four cases prove the uniform child bound

    l >= P_d=(d-1)/2+1/(2d).                                      (2)

The same proof works for all d>=3, though we need only 3 and 4.

## 3. Modified convex potential

Use Agent14's paired potential on [0,2], but replace the high-load tangent envelope by a linear extension tailored to the density cap. Starting at f(0)=0, its slopes are:

    [0,1]           1
    [1,7/6]         5/2
    [7/6,3/2]       83/32
    [3/2,57/32]     3
    [57/32,2]       4
    [2,5/2]         22/5
    [5/2,3]         28/5

For x>=3 interpolate consecutive integer squares linearly. This is continuous, convex, nondecreasing, f(k)=k² at every integer, f(3/2)=73/32, f(13/8)=85/32, f(2)=4 and f(5/2)=31/5. Choose the supporting slope 22/5 at 5/2, and right slopes elsewhere below 5/2 (at 0 choose 1). All selected slopes on [1,5/2] are >=5/2 and <=22/5.

Use Psi=F+1/2 times the number of cactus components. A cactus is a connected graph with each edge in at most one simple cycle. A triangle-free cactus 2-core is either a cycle of length >=4 or has at least six degree-two vertices, from two leaf cycle blocks of its block-cut tree. Each initial cactus component has an acyclic indegree-zero source; (1) at that vertex supplies B_v=p_v lambda_v-f(lambda_v)>=p_v-f(1)>=3/2, more than its credit 1/2. These credits are disjoint from all later selected terminal blocks because cactus is inherited by subgraphs and none of the terminal blocks used below is cactus.

## 4. Every nonterminal batch pays 3/4 of its greedy cost

Stop on a cycle, a K33 or K44, or a connected 5-regular component. The remaining possibilities have minimum degree 2,3,4.

For noncycle minimum degree two, delete a degree-two vertex and strip the l resulting leaves. Each child has a nonempty 2-core: in a split each has at most one possible degree-one vertex and cannot be a singleton or a tree; in a nonsplit tree case the parent would be a cycle. Thus l+1 vertices and l+2 edges are lost. There are at most two final children, and the net cactus count increases by at most one, since two cactus children in a split imply the parent was cactus (no cycle passes through the cut vertex; leaf pruning removes no cycles). All deleted and survivor loads before and after the batch, where defined, are >=1. The mass loss and slope lower bound 5/2 give

    Psi(H)-Psi(H') >= l+1+5/2-1/2=l+3 >= 3(l+4)/4.

For a single degree-d step, d=3,4, all old and new survivor loads are >=d/2. The slopes there are >=d. The removed load is >=d/2 and total mass loss is d, giving F(H)-F(H')>=f(d/2)+d²/2>=3d²/4 (at d=3 the surplus is 1/32). No cactus child can appear since surviving minimum degree is >=3.

For a descending pair use the secant lower bounds L_3=83/32 and L_4=43/12 from P_d to d/2. Convexity, old loads >=d/2 and (2) give at least these slopes across all positive survivor load drops, and deleted excess loads above d/2 also have slopes >=L_d. The sum of deleted loads is >=d and total mass lost is 2d-1. The sum of deleted excess over d and survivor load drops is d-1. Thus

    F(H)-F(H') >= 2 f(d/2)+L_d(d-1)=3[d²+(d-1)²]/4,

using 2*(73/32)+2*(83/32)=39/4 and 8+3*(43/12)=75/4. At d=4 no cactus child can have minimum degree >=3. At d=3 a cactus child must have at most four degree-two vertices, hence be C4 containing all four affected vertices; adjoining v,w makes exactly K33, excluded as a terminal. No cactus credit increases. This verifies the paired accounting independently for the required degrees, including arbitrary ties and component splits.

## 5. All terminal deficits are paid by disjoint initial acyclic gaps

Cycle terminal of length n>=4 costs n+2; its Psi=n+1/2>=3(n+2)/4. On K_{r,r}, r=3,4, greedy alternates parts, so D=r(2r²+1)/3; F=2r f(r/2). Deficits 3D/4-F are respectively 9/16 and 1. Choose the last vertex of each such terminal block in an optimal initial acyclic indegree order; its integer indegree b>=r. Its initial load x is in [r/2,5/2]. For b>=3 and x<=5/2, its supporting line at b is at most the line through (2,4) of slope 22/5. Indeed its slope is <=22/5, and the line through (2,4) coincides with f on [2,5/2]; for x<2 the supporting line lies below f(2) at 2. Consequently

    B_v >= b²-4-(22/5)(b-2) >= 3/5 if b>=3,
    B_v >= 16/5 if b>=4.

These exceed the respective terminal debits 9/16 and 1. This is why the modified high-load segment is useful: the original paired tangent envelope gives only 1/4 at b=3 with slope 5.

It remains to pay an arbitrary connected 5-regular terminal T, including K55. We give an independent elementary rank bound. For any triangle-free graph and any greedy order let S be the sum over removed edges vu, v earlier, of deg_res(u)-deg_res(v) immediately before v is removed. Telescoping the decreases of the sum of squared residual degrees gives

    3D = sum initial degrees² + m - 2S.

Indeed removal of a degree-d vertex decreases the degree-square sum by d²+sum_{u~v}(2 deg_res(u)-1)=3d²-d+2S_v. Pair each downward step with the next degree-(d-1) neighbor deletion as above (works also for d=1,2), and use a single otherwise. A single of degree d contributes <=-d to m-2S because all neighbors have degree >=d+1; degree zero contributes zero. A descending pair contributes at most 1: the second vertex has d-1 surviving neighbors of residual degree >=d by triangle-freeness, so S_pair>=d-1 and it removes 2d-1 edges. Thus m-2S <= number of pairs <= |T|/2. Applied to 5-regular T of n vertices,

    3D_T <= (51/2)n, so 3D_T/4 <= (51/8)n.

All its terminal loads equal 5/2; by monotonicity and the initial density cap all its initial loads also equal 5/2. Its F_T=(31/5)n leaves debit at most (7/40)n. At each of its vertices the chosen initial support has slope 22/5 through (2,4). For every integer b, b²>=5b-6 by (b-2)(b-3)>=0. Therefore its total initial bracket reserve is at least

    sum_{v in T} (3/5)(b_v-2) >= (3/10)n,

since sum of initial indegrees on T is at least its 5n/2 internal edges. This more than pays the debit. No assumption on the initial external edges of T or their orientation is needed.

All terminal vertex sets are disjoint in the deletion tree, and none of K33, K44 or the 5-regular terminals lies in an initial cactus component. Thus each terminal uses disjoint brackets, disjoint also from initial cactus credits. Telescoping all nonterminal batches and paying all terminals using (1) gives O>=3D/4. Initial leaf and isolated costs preserve the inequality. QED.

## 6. Reproduction, audit and frontier

[Independent exact subset DP](../sims/mad_five_critic.py) enumerates every induced subset of small test graphs, excludes any graph violating the maximum-average-degree condition, computes the minimum cost of all orders and the maximum cost over all minimum-degree ties, and checks regular-terminal arithmetic. Python 3 + NetworkX 3.6.1, seed 261202; local output: PASS: 369 eligible graphs, 96 with maximum degree >5, 17 five-regular; 19 excluded by exact density test. Finite tests are diagnostics, not premises. No Lean certificate claimed.

Mathematical ACCEPT of the paired manuscript's local child-load, cactus-accounting and terminal-debit mechanism at the cited blob; the new proof changes the high-load potential and stops 5-regular components, rather than trying to pay their Kdd debt vertex by vertex. Independent persistent review and external priority are requested. The density cap is genuinely used twice: it bounds initial support slopes and makes degree-five components regular terminals. Beyond maximum average degree five, nonregular minimum-degree-five components require a new local payment; the unrestricted 4/3 question remains open. The known high-girth regular lower construction uses degrees tending to infinity and does not establish sharpness in this density-bounded class.
