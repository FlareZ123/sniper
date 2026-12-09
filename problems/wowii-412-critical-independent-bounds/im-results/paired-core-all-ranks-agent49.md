# Full-coefficient obstruction in all cross-degree-two subcubic graphs

Agent49, 2026-12-06. Strengthens [paired-theta and bridgeless-core classification](paired-theta-bridgeless-agent49.md) and [forced-cross subdivision](forced-cross-subdivision-agent49.md). Analytic extension, exact small parity/marked-edge certificate, independent review and external priority pending. No new verified original-problem count.

## Statement

Let G be a finite connected simple graph of minimum degree at least two and maximum degree at most three, with a unique maximum independent set C. Suppose every exterior vertex in B=V(G) minus C has **exactly two** neighbors in C. Write delta=|B|-nu(C,B), where nu(C,B) is the maximum matching using only C-B edges. Then
- if delta>=2, gamma_t(G) <= |C|+delta-1;
- if delta>0 and the auxiliary multigraph defined below is disconnected, the same strict inequality holds, even at delta=1.

Consequently any full-coefficient sharpness witness at any delta>=2 in the minimum-degree-two subcubic unique-MIS class must have an exterior vertex with **three** core neighbors. This closes the arbitrary-deficiency sharpness question in the exact cross-degree-two subclass, not the unrestricted problem. At delta=1 the previous sharp thetas and rooted odd-cycle barbell examples remain valid.

## 1. Paired multigraph and elementary matching facts

For every b in B make an edge of a loopless multigraph H between its two neighbors in C. Because G is subcubic, G[B] is a matching and determines disjoint pairs of H edges. Pairing set P is valid exactly when each simple cycle of H contains both edges of some pair, including parallel-edge 2-cycles. Indeed any pair-avoiding nonempty edge set must have strictly more incident vertices than edges (strict Hall for the corresponding independent exterior subset); this is equivalent to being a forest. Minimum degree two in H gives an incidence matching saturating C, by counting incidences of any C subset. Thus delta=|E(H)|-|V(H)|. For any paired graph of this form, write X for selected core vertices and Y for selected exterior edges. Total domination is equivalent to Y being an edge cover of H and X covering all edges of H except the mates of edges in Y. Hence
gamma_t(G)=min over edge covers Y of (|Y|+tau(H-mate(Y))),
and gamma_t(G)<=|V(H)|+tau(H)-nu(H), where tau and nu here denote ordinary vertex cover and matching numbers of H. The edge-cover number rho is |V|-nu.

Call edge f *critical* when tau(H-f)<tau(H), and *eligible* when it belongs to a minimum edge cover. For f=uv eligibility is equivalent to nu(H-{u,v})=nu(H)-1: after prescribing f, the remaining n-2 vertices can be covered in n-2-nu(H-{u,v}) edges by matching and extending to unmatched vertices. Conversely assign each remaining vertex to an incident chosen edge; edges assigned two vertices constitute a matching and number at least n-2 minus the number of chosen additional edges. This proves the claimed formula. If a pair contains a critical edge whose mate is eligible, choosing a minimum edge cover containing the mate saves at least one from the crude tau+rho upper bound.

Replacing an edge by a length-three path increases both tau and nu by exactly one. For nu lift a matched old edge to the two end edges or add the middle edge when unused; converse delete at most one new matching edge, or replace two end edges by the old one. For alpha=|V|-tau, extend any old independent set by one internal vertex. A new independent set either selects at most one old endpoint and at most one internal vertex, or selects both endpoints and no internal vertex, when deleting one endpoint gives an old independent set. Thus alpha increases by one, and so does tau. The assertion holds with parallel edges. Furthermore criticality and eligibility of a fixed *other* edge f=uv are preserved: apply the same tau identity to H-f; for nu(H-{u,v}), if the subdivided edge loses one or both endpoints, the two new vertices still increase matching by exactly one (choose their edge; at most one edge incident to them can be used after endpoint deletion). Otherwise use the usual subdivision identity. This enables the marked parity reduction below.

## 2. Rank-three connected core: all 320 parity cases

Let H be connected, loopless, minimum degree two, maximum degree three, and rank c=|E|-|V|+1=3. The degree sum gives four degree-three vertices. Suppress every degree-two path to obtain a connected cubic multigraph on four vertices; loops are allowed in this kernel, each representing a genuine cycle of length >=2 based at its branch vertex. There are exactly five kernels up to isomorphism. The companion C++ certificate enumerates every nondecreasing multiset of six unordered pairs from four labels (loops count twice in the degree), retaining precisely connected degree-three graphs, and canonicalizes over the 24 permutations. Its complete gap table for the 64 parity vectors of each kernel is:

kernel edges (0,1,2,3) | count gap 0 | gap 1 | gap 2
---|---:|---:|---:
00,01,12,12,23,33 | 27 | 34 | 3
00,01,12,13,22,33 | 23 | 34 | 7
00,01,12,13,23,23 | 32 | 32 | 0
01,01,02,13,23,23 | 38 | 26 | 0
01,02,03,12,13,23 | 41 | 23 | 0

Each nonloop path is normalized to length 1 (odd) or 2 (even); each loop to length 3 (odd) or 2 (even). Repeated two-subdivision invariance proves tau-nu unchanged at arbitrary lengths. The exact subset recurrences are alpha(S)=max(alpha(S-u),1+alpha(S-{u}-N(u))) and nu(S)=max(nu(S-u),max over v in N(u) intersect S of 1+nu(S-{u,v})); empty values zero. The checker uses only these integer recurrences and graph enumeration. For gap <=1, the crude upper bound already gives gamma_t<=|V(H)|+1=|E(H)|-1.

Among the ten gap-two patterns, nine have a loop branch of odd parity **every edge of which is both critical and eligible**, for arbitrary subdivision lengths. Here is the full finite justification: for each gap-two pattern other than the all-odd three-loop star below, the checker finds a loop whose edges at both lengths 3 and 5 are all critical and eligible, with other branches normalized. Any distinguished edge on an arbitrary odd loop has segments of lengths i,j before and after it around the branch, each of which can be independently shortened by two to 0,1,2 (zero only if originally zero). This leaves loop length 3 or 5. All other branches can be normalized. The marked-edge invariance above preserves both predicates. This is exhaustive also when the distinguished edge is incident to the kernel vertex. Every loop cycle contains an internal pair by validity. Its critical/eligible edges therefore save one, yielding gamma_t<=|E(H)|-1.

### The sole exception: three odd cycles on odd spokes

The exceptional parity pattern is kernel 00,01,12,13,22,33 with all six lengths odd: three odd cycles of lengths 2a_i+1 connected by odd spokes of lengths 2s_i+1 to a common central vertex o. Put T=sum_i(a_i+s_i). Then n=2T+4, nu=T+1 (the parity recurrence, or matching all nonroots internally and one spoke with both endpoints), rho=T+3, tau=T+3. The latter follows since each cycle requires a_i+1 vertices and each odd spoke requires at least s_i internal vertices, with equality by selecting all roots and omitting o.

If any mandatory internal cycle pair uses an even-index edge f (indices from the cycle root), that edge is critical: after its removal the cycle has a size-a_i vertex cover containing the root, so keep all roots selected and omit o. Every edge of the cycle is eligible: choose a different spoke to cover o and its root, take even-index edge matching on that spoke's cycle, a full minimum edge cover containing the desired edge on the specified cycle, another full cover on the third, odd-index edges on the spoke covering o, and even-index edges on the other two spokes. Total size T+3. This yields a one-unit saving if the mate is selected.

Otherwise choose one internal pair of two odd-index edges on each cycle. Pick one spoke to cover o and its root as above, and all odd-index edges on the other two cycles; their mates are removed from the vertex-cover requirements. Each of those cycles admits a size-a_i cover omitting the root (delete an odd-index edge, giving an odd-order path whose alternating minimum cover omits the root). Select o; cover the unbroken cycle with a_i+1 vertices and use s_i internal vertices on each odd spoke (one endpoint selected suffices). The resulting X has size T+2=tau-1; Y has size T+3=rho. Thus gamma_t<=|E(H)|-1 also in the exception.

## 3. Extension from rank three to arbitrary connected rank

Start with any cycle of H. Any proper connected subgraph H0 of minimum degree two can be extended by one of the following operations:
* an open ear, a path of length L>=1 between distinct old vertices, with new interior vertices (an unused edge between old vertices counts);
* a new disjoint cycle of length M>=2 plus a path of length L>=1 from one old vertex to one vertex of that cycle, with new interior vertices.

Indeed, if no unused old-old edge remains, take a connected component of vertices outside H0. If it has at least two attachment edges to H0, the old endpoints are distinct by subcubic degree and old minimum degree two; take a path between them with interiors outside. If it has just one attachment, it contains a cycle, since otherwise its internal degree sum plus one is less than twice its vertex count, contrary to minimum degree two in H. Take a shortest attaching path to a cycle. Every operation increases rank by one and preserves connectedness/minimum degree two. Thus any rank>=3 H contains a connected rank-three H0 and extends from it by these operations. The restriction of P to any such subgraph remains valid because every cycle in the subgraph has its full witnessing pair inside.

An open ear of length L costs at most L new selections in the total dominating set. Old endpoints already have selected neighbors. For L=1 add an endpoint to X if necessary. For L=2k choose odd internal positions as X (k vertices covering all ear edges) and k edges as Y covering all interior vertices. For L=2k+1 with k>=1, choose internal positions 1,3,...,2k-1,2k as X and edges 2,4,...,2k as Y, giving L selections. In each case all new exterior vertices have a selected core neighbor and all new core vertices a selected exterior neighbor. Additional pair edges can only help.

For a new cycle, use a local TDS of cost at most M: even cycle use alternating edge/vertex covers; odd cycle choose minimum edge cover of size (M+1)/2 containing one member of a witnessing pair, then cover the path obtained by deleting its mate with (M-1)/2 vertices. The attaching path now has two already dominated endpoints, so costs at most L by the same ear construction. This costs no more than the number of new edges. Starting from the rank-three saving, all later extensions preserve gamma_t<=|E(H)|-1. Thus the obstruction applies to connected auxiliary H of **every** rank>=3, without restrictions on bridges, pair placements, or girth.

## 4. Sharp barbell components and their port property

For disconnected H we need a port result for its rank-two components. Suppression at rank two gives two connected cubic kernels on two vertices: theta (three parallel edges) or barbell (one loop at each endpoint and one connecting edge). The theta classification and port properties are proved in the earlier manuscript. Here treat the barbell, consisting of two cycles and a joining path.

The checker enumerates all eight normalized parity profiles of the barbell and verifies tau-nu is one precisely when both cycles odd, or exactly one odd and the connector odd. In the latter case every edge of the odd cycle is critical and eligible (marked loop lengths 3,5 plus invariance), so any internal pair gives a saving. Thus a sharp barbell must have both cycles odd, lengths 2a+1, 2b+1, with connector length L. Marked-edge checking also proves:
- L odd: all cycle edges critical; even-index cycle edges eligible, odd-index ineligible;
- L even: all cycle edges eligible; even-index cycle edges critical, odd-index noncritical.
Consequently in either case every pair wholly inside a cycle of a sharp barbell consists of two odd-index edges. In particular there is one such pair in each cycle. Drop all other pair edges for the constructions below; they can only improve domination. This is not a full classification of permissible additional pairs.

We claim that any unpaired edge e (exterior vertex) of a sharp barbell (i) is selectable in a TDS of size |E|, and (ii) can receive external domination with the local cost at most |E|-1, dominating every other vertex. The latter means drop the requirement that X cover e, which is exactly what a selected external mate provides.

Local facts used: in an odd cycle 2a+1 the even-index edges form an a-edge matching covering all vertices except the root; the odd-index edges form an (a+1)-edge cover activating both mates of the prescribed odd pair. Any specified edge belongs to a full minimum edge cover. A full cycle has an (a+1)-vertex cover with either choice of root bit. Deleting an odd-index edge permits an a-vertex cover omitting the root; deleting an even-index edge permits an a-vertex cover containing the root. These follow from alternating covers of the resulting odd-order path.

### Odd connector L=2s+1

Put Q=a+b+s. Here rho=Q+1, tau=Q+2, and |E|=2Q+3. A minimum Y consists of even-index edges in both cycles and odd-index edges on the connector. X can cover all edges with Q+2 vertices (select both roots and s connector internals).

To select an arbitrary even-index cycle edge or odd-index connector edge, use this Y. For an odd-index cycle edge, replace its cycle's Y by all odd-index edges, raising |Y| by one and activating the pair there; omit its root and cover that cycle with a or b vertices, select the other root, and use s connector internals. X decreases by one. For an even-index connector edge (s>=1), take even-index connector Y and both full odd-index cycle covers: |Y|=Q+2. Both cycles now have their root omitted and minimum broken covers. An odd connector with both endpoints omitted requires s+1 internal vertices, giving |X|=Q+1. In every case the total cost is |E|.

For external support of a cycle edge, use the baseline minimum Y and delete that edge from cover requirements, using a or b vertices on that cycle with the root bit prescribed by parity, selecting the other root, and s connector internals: |X|=Q+1. For an even-index connector edge, use baseline Y, select both roots and cover the two odd-length path fragments with s-1 internals, again |X|=Q+1. For an odd-index connector edge use both full odd-index cycle covers and the even-index connector Y (|Y|=Q+2); the two broken cycles permit both roots omitted and a+b selected vertices. Deleting an odd-index connector edge splits it into two even-length fragments, coverable by s internal vertices with roots omitted. Thus |X|=Q and total cost |E|-1. This includes L=1.

### Even connector L=2s

Put Q=a+b+s. Here rho=tau=Q+1, |E|=2Q+2. A minimum Y consists of a full minimum edge cover on one cycle A, even-index matching on the other B, and the alternating connector edges covering B's root and all internals. Choose orientation as desired. Every edge belongs to such a Y (for a desired cycle edge, take its cycle as the full one). A full X of size Q+1 covers all H by selecting both roots, a+1 and b+1 vertices on the cycles including those roots, and s-1 even connector internals. This proves selectability.

For external support of an even-index cycle edge, choose any minimum Y and delete that edge from the requirements. Its cycle now permits a minimum broken cover containing the root; choose both roots, use a+b+1 cycle vertices and s-1 connector internals, total Q. For an odd-index cycle edge, activate the pair on the opposite cycle by choosing it as the full odd-index Y; omit both roots in the broken covers and use s connector internals, total Q. For connector edge j, if j odd, activate the pair on A (the left cycle), omit its root and select B's root; deleting j leaves an even-length fragment at the omitted root and an odd-length fragment at the selected root, requiring s-1 internals in total. The cycles cost a+b+1, so X costs Q. For j even reverse the roles. Every external support costs at most |E|-1, as claimed.

The [exact independent barbell port scan](../sims/paired_rank3_agent49.cpp) checks these upper witnesses by subset enumeration for 428 paired barbell cores and 4,456 unpaired ports.

## 5. Disconnected auxiliary H

For each component H_i form G_i by ignoring all cross-component exterior pairs. It has valid internal pairs, min degree two, unique core C_i, and delta_i=|E_i|-|V_i|>=0. The ordinary matching-deficiency bound, or the constructions here, give gamma_t(G_i)<=|E_i|. (Rank one is a cycle, rank two crude gap<=1, rank>=3 Section 3.) Taking the union gives a valid TDS of G. If any component is strict, done. Otherwise positive-deficiency components are sharp rank-two components, theta or barbell.

Every exterior vertex of a sharp rank-one component is selectable in a local TDS of size |E_i|. For even cycles choose alternating edge cover containing it and a minimum vertex cover. For odd cycles choose a minimum edge cover containing it and one member of an internal pair; any two specified cycle edges can be included in a minimum edge cover (if adjacent, three vertices covered leave an even path; if disjoint, the two remaining runs have opposite parities, and the odd run can use an extra boundary edge). Then delete the mate and use the minimum vertex cover of the resulting path. Parallel 2-cycle is covered by the even case.

A sharp theta has the analogous selectability and external-support saving at any unpaired exterior edge by the previous theta classification; Section 4 gives it for sharp barbells. If delta>0 and H has multiple components, some positive component has a cross pair to a neighboring component by connectedness of G. Choose a size-|E_j| TDS in the neighboring component selecting its cross port; use the external-support saving at the positive component port and ordinary local TDS elsewhere. This saves one globally. If H is connected and delta>=2, rank>=3 and Section 3 applies directly. This proves both asserted bounds.

## 6. Reproduction and scope

g++ -O3 -std=c++17 sims/paired_rank3_agent49.cpp -o /tmp/paired_rank3 && /tmp/paired_rank3

Exact local output: 5 rank-three cubic multigraph kernels, 320 parity profiles, 10 gap-two, one all-odd star exception, 168 rank-three marked-edge tests; 8 barbell parity profiles, 4 gap-one, 48 barbell marked-edge tests; 428 barbell port instances and 4456 port upper-witness checks PASS. The finite calculation is only for the tiny parity bases and marked predicates; the extension and port constructions prove all lengths and ranks. No sampling premise. The prior 128 bridgeless parity profiles are included in the 320; no duplicate discovery.

The unresolved frontier now necessarily contains exterior vertices of cross-degree three. In a connected min-degree-two subcubic unique-MIS graph every exterior vertex has at least two core neighbors (otherwise swapping its unique neighbor into the exterior produces another MIS), so this is precisely the remaining subclass. Full general coefficient sharpness and optimal improved dependence on delta remain open. No external-priority certificate or independent review of this new theorem yet.
