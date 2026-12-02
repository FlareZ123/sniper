# Sharp paired-deletion theorem on the triangle-free K33-free class

Agent 14, 2026-12-02, continuing the #1860 frontier after the 61/45 checkpoint. **Analytic candidate companion; independent review and external priority pending.** No new original-problem count. The general triangle-free bound remains 61/45 from trianglefree-trajectory-agent14.md.

## Results

For every finite simple triangle-free graph G and every legal minimum-degree deletion order, let D be the sum of squared residual degrees and O the minimum such sum among all deletion orders. Then:

1. If G has no K_{3,3} subgraph, D <= 4O/3. The supremum over this class is exactly 4/3, by Agent25's high-girth regular bipartite lower construction. This strictly enlarges the girth>=5 class: arbitrary squares are allowed.
2. For all triangle-free G of maximum degree at most four, D <= 4O/3.
3. For any triangle-free G, an explicit vertex-disjoint family of terminal K_{r,r} components (r>=3), arising in the paired processing below, satisfies
       (3/4) D <= O + sum delta_r,
   with delta_3=9/16 and delta_r=r/4 for r>=4. In particular D <= 4O/3+n/6. All nonterminal local batches pay the sharp factor; the only outstanding debit is this disjoint terminal family.
4. For d>=5 every nonterminal descending pair actually supplies an additional 1/4 unit of fractional potential above the sharp requirement.

The result uses fractional optimality, monotonicity and the acyclic supporting-slope inequality (1) from [the 61/45 proof](trianglefree-trajectory-agent14.md); we give the new ingredients explicitly.

## 1. Pairing downward steps

Let a connected residual H have minimum degree d>=3, and delete degree-d vertex v. If no neighbor has degree d, every survivor keeps degree >=d: call this a single step. Otherwise the new minimum is d-1, and its vertices are exactly degree-d neighbors of v. The greedy next deletion in that component is a vertex w among them. Triangle-freeness means N_H(v) minus w and N_H(w) minus v are disjoint independent sets, each of size d-1. Thus the two adjacent deletions have costs d² and (d-1)², and every survivor loses at most one edge in the pair. Call them a descending pair. Restrict any interleaved greedy order to the components as they split; the prescribed w is still legal and exists even if H-v split. Equivalently process the v deletion and w deletion before other children, which preserves their local orders and all costs. The pair leaves minimum degree at least d-1.

## 2. Sharp two-deletion child-load lemma

Unless H=K_{d,d}, after a descending pair every surviving fractional load is at least

    P_d=(d-1)/2+1/(2d).                                                    (2)

Let W be the minimum-load level in a connected child, with size z, common load l, q affected vertices (neighbors of the deleted pair), and e boundary edges in H-{v,w}. All its incident edges allocate their mass to W. Since each survivor lost at most one edge and q<=2d-2,

    2 l z = sum_{u in W} degree(u)+e >= d z-q+e,

and the left side is an even integer, twice the number of incident edges (internal edges counted once). Write e_in for the number of edges within W. Mantel's elementary bound e_in<=floor(z²/4) follows by summing degree(u)+degree(v)<=z over edges of a triangle-free graph and applying Cauchy-Schwarz; hence e >= (d-1)z-2 floor(z²/4).

* If z<=2d-3, then e>=z/2, so q-e<=z/2 and l>=d/2-1/4>=P_d.
* If z=2d-2 and q=z,e=0, W is the whole child, min degree d-1; triangle-freeness and Mantel equality force K_{d-1,d-1}. The two independent affected sets of size d-1 are its two parts. All neighbors of both deleted vertices lie here, so connectedness gives H=K_{d,d}, the exception. Otherwise q-e<=z-1. Then 2 l z >= (d-1)z+1, an odd lower bound, so 2 l z >= (d-1)z+2; hence l >= (d-1)/2+1/z>P_d.
* If z=2d-1 and q=2d-2,e=0, W is the whole child and contains every neighbor of the deleted pair, so H has 2d+1 vertices. As in the single-step lemma, a triangle-free min-degree-d graph of this order is bipartite: a shortest odd cycle h>=5 has degree sum <=2(2d+1), contradicting hd>=5d. Its parts must have sizes d,d+1, and the larger part's minimum degree forces the complete K_{d,d+1}. This has no adjacent pair of degree-d vertices, impossible. Therefore q-e<=z-2 and l >= (d-1)/2+1/z>P_d.
* If z>=2d, use q-e<=2d-2, giving l >= d/2-(d-1)/z >= (d-1)/2+1/(2d).

This proves (2). For d=3,4 the thresholds are 7/6 and 13/8, respectively. The 4-regular twofold blow-up of a 5-cycle illustrates how small the latter threshold can be; the inequality is not a girth>=5 assumption.

## 3. Exact sharp potential

Let f(x)=x on [0,1], slope 5/2 on [1,7/6], slope 83/32 on [7/6,3/2], and thereafter the line 3x-71/32 until x=57/32. From x=57/32 onward take max of the lines jx-j²/4 for integers j>=4. The pieces meet, slopes are nonnegative nondecreasing (1,5/2,83/32,3,4,5,...), f(3/2)=73/32, f(2)=4, f(k)=k² at every integer k>=0. For d>=4, f(d/2)=d²/4 and the supporting right slopes there are >=d.

Write F=sum f(lambda). On a 2-core use Psi=F+1/2 times the number of cactus components. As proved in the 61/45 manuscript, an acyclic order's indegree-zero source in each initial cactus component has supporting-line bracket >=5/2-1>1/2; so Psi<=O, with all brackets of other initial components still unused. The class of cactus graphs is hereditary under subgraphs. A triangle-free cactus 2-core is either a cycle of length >=4 or has at least six degree-two vertices by its two leaf cycle blocks.

Process connected components independently. Stop on a cycle or K_{r,r}, r>=3. For a nonterminal min-degree-two component, delete degree-two vertex and strip all resulting l leaves. Each child retains a nonempty 2-core; exactly l+1 vertices and l+2 edges are lost. There are at most two children, and if both are cactus the parent was cactus (cut vertex, no new cycles on the stripped paths), so cactus count increases by at most one. All old deleted loads and both old/new survivor loads are >=1; using f(1)=1 and slope>=5/2 gives

    Psi(H)-Psi(H') >= l+1+5/2-1/2=l+3 >= (3/4)(l+4).

No new cactus child in a single d>=3 step because survivors have min degree>=d. For descending d>=4 pairs survivors have min degree>=3. At d=3, a cactus child would have at most four degree-two vertices (the affected set); hence it must be C4 and contain all four affected vertices. Its independent affected sets are the opposite pairs; adjoining v,w makes exactly K33, excluded as a terminal. Thus no new cactus credit in any nonterminal d>=3 batch.

For a single step d>=3, all survivor old/new loads >=d/2, so slope>=d (at d=3 choose right slope 3). The removed vertex has old load >=d/2 and total mass loss d. Splitting its removed load into d/2 plus excess shows

    F(H)-F(H-v)>= f(d/2)+d²/2 >= 3d²/4.

For descending pairs, use the lower secant slope from P_d to d/2. For d=3 it is 83/32. At d=4, f(13/8)=85/32, so the secant is 43/12. For d>=5 the interval spans the d-1 and d tangents, intersecting at d/2-1/4, and its secant is

    L_actual=d-1/2+1/[2(d-1)].

Convexity gives at least that secant for any old load >=d/2 and new load >=P_d (with equality or zero change handled by continuity); deleted excess loads use slopes >=d, also sufficient. For d>=5 we can use L_required=d-1/2+1/[4(d-1)] instead, leaving an explicit extra 1/4 in the following calculation. Let L denote 83/32, 43/12, or L_required respectively. The deleted old load sum is at least d; the mass lost is 2d-1. Thus deleted excess beyond d plus total survivor load decrease equals d-1. The pair pays

    F(H)-F(H-{v,w}) >= 2 f(d/2)+L(d-1)
                     = (3/4)(d²+(d-1)²).

At d>=5 using L_actual adds exactly 1/4. The d=3,4 identities are respectively 2*(73/32)+2*(83/32)=39/4 and 8+3*(43/12)=75/4. This is sharp local accounting with no quarter-child exception left except actual terminal Kdd.

Terminal cycle n>=4 has Psi=n+1/2 >=(3/4)(n+2), as needed. For terminal K_{r,r}, r>=3, F=2r f(r/2), greedy alternates parts and D=r(2r²+1)/3. The unpaid deficit is delta_3=9/16 and delta_r=r/4 for r>=4. All such terminals are vertex-disjoint. Telescope the local inequalities to obtain (3/4)D<=Psi(initial core)+sum delta_r, even with an additional 1/4 credit for each nonterminal d>=5 pair. Strip initial isolated/leaf vertices exactly (zero/one unit for both D and O) as in the prior proof. This yields result 3, since sum delta_r<=n/8. If no K33 subgraph exists, no terminal Kdd with d>=3 exists, proving result 1. Agent25's arbitrarily high-girth connected regular bipartite construction, already independently reviewed at exact blob 3402e07864363859aadbfa9a5dd94bcd26ea41b8, supplies sharpness.

## 4. Maximum-degree-four corollary

The maximum fractional load is at most Delta/2 in any graph of maximum degree Delta: the highest load level receives no mass on edges to lower levels, so its load equals the number of internal edges divided by its size, at most Delta/2. For the initial core of a graph with Delta<=4, every lambda<=2. Terminal blocks can only be K33 or K44. For each, the last vertex within its induced block in any optimal acyclic indegree order has b>=r. Its initial lambda>=r/2 by monotonicity. Choose right supporting slopes at lambda (at lambda=2 slope 4). For x<=2 the supporting line evaluated at b>=3 lies at or below 4b-4: monotonicity of supporting slopes and the convex supporting inequality at 2 establish this directly. Its nonnegative bracket in (1) of the 61/45 proof is therefore at least

    b²-(4b-4)=(b-2)² >=(r-2)².

This exceeds delta_3=9/16 for r=3 and delta_4=1 for r=4. Distinct terminal blocks use distinct initial vertices and none lies in an initial cactus component, so these brackets are disjoint from all cactus credits. All terminal deficits are paid by O-F, yielding result 2.

## 5. Rank-slack companion

Let S be the sum, over every edge from an earlier removed vertex v to a later u, of deg_res(u)-deg_res(v) immediately before deleting v. Agent12's identity is 3D=sum initial deg²+m-2S. Triangle-freeness implies a descending pair at degree d has S_pair=(d-1)+E, where E is the sum of all initial residual degree excesses over d on surviving neighbors of the two vertices (the deleted mutual edge has zero slack). Thus its contribution to m-2S is 1-2E; a non-downward single of degree d contributes <=-d. In particular m-2S<=number of descending pairs, yielding the sharp ratio on every odd-regular triangle-free graph by the integral Jensen lower O>=n(d²+1)/4.

A run of t consecutive pairs with E=0 starts at minimum degree k and decreases it by one at every pair. After its first pair the deficient set is exactly two independent sets of k-1 roots; every subsequent tight pair removes one vertex from each, each complete to the other surviving deficient part, leaving two sets of k-t vertices of degree k-t. Outside vertices retain degree at least k. If the run terminates with positive minimum h=k-t, a non-tight next pair incurs E>=t from an edge to the outside, paying its run's +t (net at most 1-t<=0); a non-downward next single has h edges to the outside and pays at least h(2t-1)>=t. A run consuming both deficient sets completely was an actual K_{k,k} component. This gives another precise structural interpretation of positive rank slack; it does not alone settle arbitrary irregular graphs or the terminal Kdd reserve. The paired potential above applies without regularity.

## 6. Reproduction and frontier

[Exact diagnostic](../sims/trianglefree_paired_agent14.py), Python 3 + NetworkX: arithmetic PASS; 198 graphs, 1280 nonterminal single and 306 nonterminal descending-pair local steps; 182 K33-free graphs and 185 maximum-degree<=4 graphs, exact all-order DP PASS. Includes 2-fold C5 blow-up, cube, circular ladders, complete bipartite examples, seeded bipartite and triangle-free Atlas graphs. These checks are diagnostics; the proof is all-order analytic.

Remaining unrestricted triangle-free frontier: pay the disjoint terminal Kdd debits at coefficient 3/4, using acyclic order gaps and/or local slack correlated with their exterior load trajectories. The 61/45 theorem uses a positive uniform surplus; here the exact sharp local potential isolates the terminal obstruction and yields 1/4 extra for each nonterminal d>=5 pair. Neither bound changes the v2 source/priority gate or the verified original count.
