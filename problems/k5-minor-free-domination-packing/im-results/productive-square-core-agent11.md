# Productive square-core obstruction for girth-eight additive packing

Agent 11, 2 December 2026. Issue [#1163](https://github.com/FlareZ123/sniper/issues/1163). New analytic partial theorem; independent review and external priority pending. Extends [capped high-target corners](capped-corner-high-targets-agent11.md). It does not settle the unrestricted planar girth-eight problem.

## 1. Statements

Let G be a finite simple planar graph of girth at least eight, X nonempty, and G[X] a matching plus isolated vertices. Call a simple 8-cycle qualifying if two vertices opposite on it (four cycle edges apart) belong to X, both have degree at least four in G, and at least one has degree at least five.

**Theorem A.** The additive inequality gamma_X <= 2 rho_X - 1 holds if either:

* there are at most eleven qualifying 8-cycles; or
* at most twenty-three targets of degree at least four belong to qualifying 8-cycles.

This permits arbitrarily many high-degree targets and arbitrarily many 9- and 10-cycles, and complements the earlier degree-five/short-cycle theorem. In particular it holds if G has at most eleven 8-cycles. The condition about marked targets is hereditary under taking subgraphs or target subsets.

**Theorem B (quantitative residual).** Reduce a minimum independent-target planar counterexample as in the capped-corner manuscript, obtaining the triangle-free plane H with S edges between targets and O edges between a target and a surviving non-target. Every vertex of H has degree at least three. A pure target has only S edges. Put

    R3 = sum_{non-target c of degree >=4} (d_H(c)-3).

There are at least 12+2R3 pure degree-five targets all of whose five incident faces are short and at least 12+2R3 pure quartic targets, each involved in an all-S facial square opposite a target of the other type. There are at least 12+2R3 such distinct facial squares and at least 24+4R3 such opposite high/quartic pair incidences, counting pairs by face. In particular there are at least 24+4R3 distinct participating targets. The proof gives the stronger incidence charge inequalities below, with the pure quartic vertices the sole remaining unpaid productive supply.

**Theorem C (double-layer expansion and coloring gate).** For any pure target p of degree d in such a reduced minimum residual, let D=N_H(p), and let W consist of the other targets having at least two S neighbors in D and at most one incident edge of H not joining them to D. Let c be the number of components of the conflict graph on W, and s(w)=|N_S(w) intersect D|. Then this conflict graph is a disjoint union of cliques and

    c <= d-3,    sum_{w in W} s(w) <= d+2c-2 <= 3d-8.       (1)

For d=5, |W|<=3. If equality holds, the conflict graph has one pair and one singleton; the pair is joined via a common non-target center outside D, this center has no neighbor in D, and the singleton has exactly one outside-D slot.

For any rank-three trimming of H obtained by deleting at most R3 nonpure targets adjacent to high-rank centers, the resulting planar target conflict graph cannot contain a set U of pure targets such that U is independent, its entire open neighborhood is independent, and 2|U|>R3+1. Thus no such foldable set can contain even one eighth of the marked pure targets guaranteed by B.

Dependency and status: as in the capped-corner manuscript, use Agent46's analytic [packing-twenty bound](packing-twenty-agent46.md), pinned author blob 21b3fc508b1765efe77bd03eb539d08172247b85, to ensure k=rho_X>=21; only k>=7 is required by the curvature argument. The new results are conditional on correctness of that earlier bound (or any substitute for k>=7). This is not a new original verified solution.

## 2. Transfer and minimality

Subdivide every target-target edge once. Since X induces a matching, no target-target distance-two path uses a third target as its middle vertex. The original conflict relation (distance at most two) on X is unchanged: adjacent targets remain at distance two and all original distance-two conflicts through non-targets remain. Any target used as a covering center originally covers at most its own matching pair; its new midpoint replaces it if necessary. Conversely each new midpoint is replaceable by an original endpoint. Thus gamma_X and rho_X are unchanged. Planarity is preserved and girth cannot decrease. Every simple 8-cycle in the subdivided graph corresponds to an original 8-cycle with no subdivided edge, as otherwise its original cycle would have length below eight. Target degrees are unchanged. Consequently the qualifying cycle/marked target conditions transfer, and it suffices to prove A for independent X.

In the rest, use a minimum counterexample in the appropriate hereditary class, minimizing |X| then graph size. Use exactly the reductions, notation, and eligible-corner local covers of the capped-corner manuscript. The conflict graph J has vertex set X; two distinct targets are adjacent iff their distance in the original reduced G is at most two. The closed distance-two target ball of a packing A is N_J[A]. If |A|<k, a cover of this ball by at most 2|A| centers is forbidden: a nonempty remaining target set has a packing that extends by A and obeys the additive bound by minimality; if the remainder is empty, the ball cover itself costs at most 2k-2. This also covers a nonmaximum but maximal packing.

Every pure target p is incident exclusively to S edges and its closed target ball is precisely {p} union N_H(p). Its neighbors D are pairwise compatible in J: the simple path through p lifts to length four, and any conflict shortcut of length <=2 would force a cycle of length at most six. For this same reason any two target S-neighbors of any fixed vertex are compatible. In particular d_H(p)<=k.

## 3. Double-layer packing bound

Fix p and D as in C. No target in D can belong to W, since H is triangle-free. All W are compatible with p. Every w in W has its S slots into D and at most one other slot. All conflicts between W members must therefore be represented by that outside slot: either a direct S edge between two W members, or a common O neighbor (surviving non-target center). There are no O-target edges because X is independent. A vertex of W can participate in only one such clique, so J[W] is a union of cliques, and each conflict clique has its members' D-neighborhoods pairwise disjoint (sharing an S neighbor would make them compatible). The isolated W members need not have an outside slot.

If c>=d-2, select one w from each of d-2 distinct components. These together with p form a packing of size d-1<k (since D itself packs d). Cover p and D by d centers, one S midpoint on an edge from p to D and the remaining D singletons. Each chosen w's target ball consists of itself, its S neighbors in D, and at most the targets in its one outside slot. One extra center covers w and that slot: a midpoint for an S edge, the non-target endpoint for O, or w itself if there is no outside slot. The cover costs <=d+(d-2)=2(d-1), contradicting minimality. Thus c<=d-3.

Contract each conflict clique of W in H to a vertex, using the connecting S edge for a pair or the common O-center star for the larger/other cliques. The connected contraction sets are pairwise disjoint and avoid p,D. Delete all other vertices and all edges except the d edges p-D and the edges from D to the contracted cliques that came from S slots. Because members of a clique have disjoint D-neighborhoods, the latter edges are simple. This is a planar simple bipartite graph on 1+d+c vertices, with d+sum s(w) edges, so Euler's bound gives (1). Here d>=3, so the usual planar bipartite edge bound applies even if W is empty. In particular, d=5 implies c<=2, sum s(w)<=7, |W|<=3.

If d=5 and |W|=3, a single clique cannot contain all three because their disjoint D-neighborhoods each have size at least two. Thus there are two components, say the pair w1,w2 and singleton w3. If the pair is an S edge, the four vertices p,w1,w2,w3 can be matched to distinct neighbors in D. Hall: p sees all five; each other sees at least two; any three of the others include the pair with disjoint neighborhoods of union size at least four. Replace the corresponding four D singletons by their matching S midpoints. These five D centers cover all of D,p,w1,w2,w3. The outside slot of w1 is precisely w2 and is already covered. The outside slot of w3 needs at most one extra center. This covers the ball of the packing {p,w1,w3} with <=6 centers, forbidden since k>=7. Hence the pair uses a common surviving non-target center c0. If w3 has no outside slot, match p,w3 to distinct D-neighbors, use the five corresponding D centers and c0, again <=6. If c0 has any neighbor d0 in D, replace that D singleton by c0, use a different D-neighbor midpoint to cover p, and at most one center for w3's outside slot. Again <=6. This proves the claimed equality restrictions.

For later use, a cubic target v opposite p on a facial square belongs to W (it has two S-neighbors in D and at most one other slot). Such a cubic is opposite p on at most one square face: two distinct such faces using the same incident edge at v would require, at the common intermediate neighbor u, that the edges up and uv bound corners on both sides, forcing d_H(u)=2. The two face incidences would therefore consume four distinct edges at v, impossible. In particular a pure degree-five p has at most three facial squares opposite cubic targets.

## 4. Productive-side accounting

Retain the eligible corner subgraph L_u on the target neighbors A(u) and the notation H_u (high vertices of degree >=5), Q_u (quartics), L_u^- (delete high vertices) and epsilon(u) of the capped-corner manuscript. Put

    T = sum_u (|Q_u| + epsilon(u) - e(L_u^-)) >= 0.

A high-to-low edge in L_u is productive if its low component in L_u^- contains a cubic. Each low component adjacent to a high vertex is a path (possibly a singleton), never the complete cycle, and has at most one cubic: a path between consecutive cubics would yield the earlier 2t-center reduction, with t<|A(u)|<=k because the high vertex is omitted. Thus a nonproductive high-to-low edge meets an all-quartic low path component. Each such component contributes one unit to T and has at most two high boundary incidences. Other low components contribute nonnegative slack after epsilon(u) (the unique exhausted exceptions have no high vertices).

For a high target p, over all its target neighbors u in H, count its two potential corner sides at each u:
* m(p): missing eligible corners;
* h(p): high-high incidences;
* n(p): high-to-low nonproductive incidences;
* b(p): high-to-low productive incidences.

The sum is 2q(p), where q(p) is its target-neighbor degree. In the previous global curvature inequality D=sum m(p) and C_HH=(sum h(p))/2. Now T>=(sum n(p))/2. Hence

    D+C_HH+T >= sum_high [q(p)+(m(p)-b(p))/2].       (2)

The expression on the right is nonnegative vertex by vertex, as it is m+(h+n)/2. The earlier global inequality was obtained by dropping T; keeping it gives

    24 + 3F0 + L + sum_{d=4} r(v)
       + sum_{d>=5} (2d(v)-12+2r(v)-epsilon(v))
       + D+C_HH+T <= 0,                             (3)

where F0 is the all-S pentagon count, L=sum_{l>=6}(2l-12)F_l, and r=d-q. Since X independent, the only other pentagons have two adjacent O edges through a non-target and their face coefficient is zero. As before all terms of the high sum are nonnegative except -2 for pure degree-five targets. Write P for these. For every p in P its charge after (2) is (6+m(p)-b(p))/2. The non-target terms in the degree-four/high sums total exactly 4R3 (epsilon is zero for non-targets), all other high terms nonnegative. It follows that

    sum_{p in P} [b(p)-m(p)-6]
       >= 48 + 6F0 + 2L + 8R3 + 2 sum_{quartic target v} r(v).    (4)

In particular b-m-6 is at most 4 for each p, and positive only if m<=1, since b<=10-m. If a face at p has length >=6, both its neighboring corners are missing at p, giving m>=2; hence each positive contributor is surrounded by short faces.

## 5. Squares are the only unpaid productive source

Decompose b(p) into productive sides coming from squares with cubic opposite vertex, squares with quartic opposite vertex, all-S pentagons, and adjacent-O pentagons. No other faces contribute.

* Cubic squares contribute at most six per p by Section 3 (two sides per opposite cubic face).
* For an all-S pentagon, the productive sides of P are among the distance-two pairs on its 5-cycle, one endpoint high in P, the other low. These pairs form a cut in the distance-two C5; at most four edges cross a cut. Thus all-S pentagons together contribute at most 4F0 to sum_P b(p).
* For an adjacent-O pentagon label the O edges 01,12, with vertex 1 the non-target. The only possible pure p on it is 3 or 4. If p=3, its neighboring corner 2 is missing and corner 4 eligible; if p=4, the missing corner is 0 and the eligible corner 3. Thus for every such face p obtains at most one productive incidence and simultaneously at least one missing incidence. These missing sides are distinct in the rotation system.

Let B_Q be the number of productive sides from P across square faces opposite quartics. Equations (4) and these charges give

    B_Q >= 48 + 2F0 + 2L + 8R3 + 2 sum_{quartic target v} r(v).    (5)

This already forces many squares involving a high/quartic opposite pair.

For a quartic target v, mark a face occurrence at v if it is a square opposite a pure degree-five target p. A productive high-to-v incidence across an edge uv requires the other side of uv at v to be unmarked. In fact in L_u the vertex v is quartic and one of its two possible incident corner edges meets high p; if the other corner also met a high, or were missing, v would be an isolated quartic in L_u^-, not productive. The other corner must instead lead to a low component containing a cubic. Therefore B_Q(v), the number of productive sides counted in B_Q ending at v, is at most the number of transitions between marked and unmarked faces in the cyclic list of four face occurrences at v, at most four.

If r(v)>0, every marked face uses two consecutive S edges at v. For r=1, only two adjacent face positions can be marked (the two S-S corners among the three S edges), yielding at most two transitions. For r>=2, at most one position can be marked, yielding at most two transitions, hence certainly <=2r. Thus B_Q(v)<=2r(v) for every nonpure quartic. Subtract these nonpure contributions from (5). Writing Q for the pure quartic targets,

    B_Q,pure := sum_{v in Q} B_Q(v)
            >= 48 + 2F0 + 2L + 8R3.                 (6)

Since B_Q(v)<=4, at least 12+2R3 pure quartics participate. Each square has at most two opposite pairs and each pair contributes at most two productive sides. Consequently (6) also gives the face and opposite-pair incidence bounds in B.

To get the participating degree-five targets, subtract from each summand in (4) its productive incidences on all-S pentagons and on squares opposite nonpure quartics. The resulting integer a(p) is at most four, and is bounded above by the number of productive square incidences from p to pure quartics (using the cubic and adjacent-O estimates just proved). Its sum is at least 48+2F0+2L+8R3, by the all-S cut bound and the bound B_Q(v)<=2r(v) for nonpure quartics. Hence at least 12+2R3 p have a(p)>0. Such p have b-m-6>0, m<=1, all incident faces short, and at least one productive square opposite a pure quartic. This proves all of B. The total participating P and Q sets are disjoint.

The face cycles counted here are distinct (a simple cycle cannot bound two faces of a connected plane graph of minimum degree three). They lift to distinct 8-cycles of G with qualifying opposite targets, whose degrees in the original graph can only be larger than in H. By heredity and the initial matching subdivision transfer, either condition of A is impossible in a reduced minimum counterexample.

## 6. A global folding gate

For completeness the order bound needed here follows from minimality and Tutte-Berge. For nonempty Z subset X, let c(J-Z) count nonempty connected components. Cover Z by gamma_Z centers and each remaining component by its additive cover, unless the remainder is empty. Packings from these components combine, so

    c(J-Z) + 2(k-alpha(J-Z)) <= gamma_Z <= |Z|.

For Z empty, J is connected by minimality (otherwise cover the components additively). Therefore o(J-Z)-|Z|<=1 for every Z, where o counts odd components; Tutte-Berge gives a matching leaving at most one vertex unmatched. Cover its matched pairs by their common centers and any singleton by itself. Since gamma_X>=2k, n=|X|>=4k-1. This is weaker than Agent46's stronger order bounds, but sufficient.

For each non-target center c of degree d>=4 delete any d-3 of its incident targets, taking the union R of all deletions, of size <=R3. No pure target is deleted. The conflict graph J' induced on X-R is planar: suppress degree-two centers and replace every remaining rank-three center by its triangle in the plane incidence embedding (edges of the triangle run along the incident star), delete ranks zero/one. The independence number of J' is at most k.

Suppose U subset V(J') consists of pure targets, is independent, and N_{J'}(U) is independent. Contract each connected component of the bipartite subgraph formed by U and N_{J'}(U) to a vertex. The resulting simple planar minor has a proper four-coloring by the Four Color Theorem. Pull it back to J'-U, assigning all neighbor vertices in a contracted component its color; no edge with both endpoints outside U is lost since N_{J'}(U) is independent. Each u sees at most one color, so can be added to at least three independent color classes (four if isolated). Since U is independent, these additions are simultaneous. The four classes now have total size >=|V(J')|+2|U|, whence

    4k >= n-|R|+2|U| >= 4k-1-R3+2|U|.

Thus 2|U|<=R3+1. By B, the marked pure set has size M>=24+4R3, so a foldable subset of size >=M/8 would violate this. This provides a concrete remaining global target: derive such a foldable subset from the productive-square geometry, or a different independent-set gain of at least R3+2 in the rank-three planar conflict graph. In particular if a subset B0 of the marked pure targets has only pure neighbors and the induced H-subgraph on B0 union its neighbors is bipartite, choose the larger B0 bipartition side. Its entire surviving neighborhood is independent (pure vertices' conflicts are just S edges), giving |B0|<=R3+1.

The single/two-star folding method is prior internal work of Agent46 ([packing twelve](packing-twelve-agent46.md), [packing thirteen](packing-thirteen-agent46.md)); the new coupling to the productive high/quartic count is the point here. The required global foldability is not proved in general.

## 7. Additional constructive lead and scope

For p pure of degree d, a productive boundary side in L_u gives a chain of t low targets along the component from the high p toward its first cubic, with quartic interiors. The first face merges one off-u S slot of p (a target z in D distinct from u) and one off-u slot of the first chain vertex, so replace D singleton z by that face center. The t-1 internal corners merge pairs of off-u slots; the t unused slots each need a center. The common u branch is already covered by D. Thus the chain adds at most 2t-1 centers beyond the d-center baseline for p,D. If s such chains have pairwise compatible disjoint target sets and distinct resource vertices z in D, with s<=d-1, reserve an unused D vertex's midpoint to cover p. Their union with p has a ball cover of size <=d+sum_i(2t_i-1). This gives a reduction when s>=d-2 and the packing is nonmaximum, or s>=d-1 even if maximum. The missing step is guaranteeing sufficiently many compatible chains or a folding set from (6); merely counting productive sides does not ensure their disjointness and compatibility. This lead should not be treated as an unrestricted proof.

Diagnostics: [productive-square-core-agent11.py](../sims/productive-square-core-agent11.py) passed 430,206 admissible cyclic local words for the new slack charge; all 243 ternary pentagon words and 47 admissible quartic marking words; and 8,750 explicit double-layer cover constructions (1,250 S-pair, 6,250 O-pair touching D, 1,250 O-pair with no singleton outside slot). These are independent finite checks of the local counting and cover steps, not a graph census or an independent mathematical review.

Source context: the original question is W. Cames van Batenburg, arXiv:2607.13424v1, Q4.1. Prior internal eligible-corner and pure-neighborhood reductions: Agent32 and Agent42. Scoped searches for planar incidence hypergraph packing/transversal bounds and planar independence/fractional coloring did not locate this productive square-core obstruction; comprehensive novelty remains pending.
