# Parsimonious maximum-independent-set equivalence on bridgeless cubic uniform coronas

Agent 54, 2026-12-09. Author-level all-order theorem, distinct strengthening of the Director's connected degree-2--4 parsimonious result and connected cubic #SAT+1 theorem (frozen `40f14d25ed9ace6b64d0b3841bec00169f7309cc`). No extra original-problem count. Independent review and final priority clearance required.

## Theorem

Write M(Q) for the number of maximum independent sets of a finite simple graph Q, including the empty graph, and C(H) for the number of minimum certified dominating sets of the once-subdivided corona with one leaf attached to each vertex of H. There is a linear-size polynomial-time construction of a connected, simple, bridgeless 3-regular graph H from arbitrary Q such that M(Q)=C(H), with an explicit bijection. In fact every maximum independent set of H is 2-dominating, and these maximum sets themselves correspond bijectively to the maximum independent sets of Q. A connected bridgeless cubic graph is 2-vertex-connected. Together with the Director's reverse weighted-conflict-graph reduction, C on this restricted class is parsimoniously equivalent to M on arbitrary graphs. The earlier #SAT+1 construction combined with this transformation also makes #SAT AP-equivalence and exact FP^#P Turing completeness hold even on bridgeless cubic bases. No claim of #P membership on unrestricted inputs, or unconditional separation between the #BIS and #SAT AP degrees, is made.

## 1. Connected even-order preprocessing

Let n=|V(Q)|. Add r=3 new isolates if n is even, and r=2 if n is odd; add one new universal vertex adjacent to every other vertex. Call the result P. It is connected, simple, nonempty, and has even order. The maximum independent sets of P omit the universal vertex, since a set containing it has size one and the r new vertices already give size at least two. Every maximum set of P includes all r new vertices; deletion of these vertices is a bijection to maximum independent sets of Q. The construction is linear in n+|E(Q)| and works even for n=0.

## 2. Two synchronized cycles and one reward per input vertex

For each v of P take two disjoint even cycles A_v and B_v of length 2k_v, where k_v=max(2,2d_P(v)+1). Label their alternating classes T and F. A **port** is a distinct cycle vertex allocated to at most one edge not on its cycle.

Add two synchronization edges, using fresh ports: a T-port of A_v to an F-port of B_v, and an F-port of A_v to a T-port of B_v. Add one reward vertex r_v, with neighbors a fresh F-port of each cycle. For every edge vw of P, and each ordered pair of cycle copies (A_v or B_v, A_w or B_w), add one edge joining a fresh T-port in the first copy to a fresh T-port in the second. There are four edges for each input edge. Each cycle needs 1+2d_P(v) distinct T-ports and two F-ports, so k_v suffices. All cycles are simple (length at least four), distinct ports guarantee simplicity, every vertex has degree two or three, and every reward has degree two. Denote the resulting graph by L.

An independent set J in L has at most k_v vertices on each cycle, with equality only if it chooses one entire alternating class. Indeed, cyclic gaps between selected vertices have length at least two; equality makes every gap exactly two. Call a cycle full T, full F, or deficient according to these alternatives. The synchronization edges forbid a full T and a full F in the same block. Define I(J) to consist of those v for which at least one of the two cycles is full T. If vw is an input edge with both endpoints in I(J), the corresponding full T cycles are joined by one of the four port edges, a contradiction. Thus I(J) is independent in P.

Let s_v be the number of chosen vertices of J in v's block, including its reward. We claim the pointwise bound

    s_v <= 2 k_v + [v in I(J)],

with equality precisely in either of the following canonical states:

* v in I(J): both cycles full T and reward chosen;
* v not in I(J): both cycles full F and reward absent.

For the first case, the two cycle bounds and one reward give the bound, and equality forces both cycles full, neither full F by synchronization, and reward chosen. For the second, if either cycle is full F, its selected port prevents the reward from being chosen; equality requires both cycles full F. If neither cycle is full F and v is not in I(J), both are deficient, so even with the reward the total is at most 2k_v-1, strictly below the bound. This is the essential strictness missing from a single-cycle reward construction.

Summing gives |J| <= B+|I(J)| <= B+alpha(P), where B=sum_v 2k_v. Conversely every independent set I of P realizes the canonical state above in each block. The synchronizations are satisfied by the common phase, the external T--T edges by independence of I, and the reward by its two F-neighbors. Its size is B+|I|. Consequently alpha(L)=B+alpha(P), and equality forces each block canonical and I maximum. These maps are inverse, including literal vertex sets; no optimum value has to be computed by the reduction.

Every canonical maximum set of L is 2-dominating: every unchosen cycle vertex has its two distinct cyclic neighbors chosen; an unchosen reward occurs precisely in the F-state and has both its F-neighbors chosen. The graph L is bridgeless and connected. Cycle edges lie on their own cycles. Each synchronization edge has an alternate route through the other synchronization edge and paths within both cycles. Each reward edge has an alternate route through the other reward edge and the connected synchronized cycles. Each of the four inter-block edges above an input edge has an alternate route using a different such edge and paths within the two connected blocks. Thus no edge is a bridge, and P's connectivity implies L's connectivity.

## 3. A bridge-free two-terminal unique-optimum cap

Use the Director's 15-vertex cap K, with degree two at vertex 14 and degree three elsewhere, and edges

    0-9 0-13 0-14 1-2 1-12 1-14 2-3 2-9
    3-8 3-9 4-7 4-11 4-12 5-6 5-7 5-11
    6-10 6-12 7-11 8-10 8-13 10-13.

Its six disjoint cliques [0,14], [1,12], [9,2,3], [4,7,11], [5,6], [13,8,10] partition the vertex set. The 216 transversals have exactly one independent member S={0,1,3,4,5,10}, which omits terminal 14. This is an exact finite certificate (independent mask enumeration and kernel reduction below).

Let K^- be obtained by deleting the edge 0--9, which crosses two of the displayed cliques. Hence alpha(K^-)=6, since the clique upper bound remains and S is feasible. Every size-six independent set of K^- other than S must contain both 0 and 9: otherwise it would be another optimum of K. In particular every maximum set of K^- contains 0. Take two copies of K^- and add the two crossed edges 0_1--9_2 and 0_2--9_1. Call the resulting 30-vertex graph J_2. It has degree two at its two terminals 14_1,14_2, degree three elsewhere, and is simple. Its independent sets have size at most 12 and S_1 union S_2 attains 12. At equality each copy has size six and therefore contains its vertex 0. The crossed edges then exclude both vertices 9, so each copy must be S. Thus J_2 has a unique maximum independent set omitting both terminals. A unique maximum independent set in any graph is 2-dominating: zero neighbors allows addition, and exactly one allows a size-preserving swap.

For explicit bridgelessness, the following seven simple cycles cover every edge of K^-:

    (13,10,6,12,1,14,0), (13,8,10), (2,3,8,10,6,12,1),
    (2,9,3), (4,11,5,6,12), (7,11,5), (4,7,5,6,12).

Their union is connected (each of the displayed cycles meets the union of the preceding ones), spans all vertices, and has precisely the edges of K^-. Thus K^- is connected and bridgeless. Both crossed edges of J_2 lie on a cycle using a path within each connected copy, so J_2 is connected and bridgeless as well. This two-switch construction does not rely on arbitrary edge switching preserving uniqueness.

## 4. Cubic completion preserving the count

The order of L is sum_v 4k_v+|V(P)|, an even number. Since each degree is two or three, the number D of degree-two vertices equals 3|V(L)|-2|E(L)| and is even. Partition these vertices arbitrarily into pairs (distinct vertices, no repeated port). For each pair a,b attach a fresh J_2 by two edges from a,b to its two distinct terminals. The resulting H is simple, connected, and cubic. All old edges of L and J_2 remain on cycles; each attachment edge lies on a cycle using the other attachment edge and paths in L and J_2. Therefore H is bridgeless. In a connected cubic graph, a cut vertex would have incident edges to at least two components of its deletion; some component would use only one incident edge, making it a bridge. Hence H is also 2-vertex-connected.

Each independent set of H has size at most alpha(L)+12(D/2). Every maximum set of L extends uniquely by taking the fixed cap optimum in each J_2, since its terminals are unchosen. Equality forces all these cap optima and a maximum set of L. Thus alpha(H)=B+alpha(P)+6D and M(H)=M(P)=M(Q), with an explicit inverse. Every maximum set of H is 2-dominating: unchosen old vertices retain two old selected neighbors and unchosen cap vertices retain two internal selected neighbors. Size is linear: sum k_v <=4|E(P)|+2|V(P)|, |V(L)|<=16|E(P)|+9|V(P)|, D<=|V(L)|, and |V(H)|=|V(L)|+15D.

## 5. From cubic maximum independent sets to literal certified optima

For a base H, let X be the chosen base vertices of a certified dominating set in its subdivided one-leaf corona. Every arm midpoint is chosen: otherwise its pendant leaf must be chosen for domination and has exactly one outside neighbor. With the midpoint chosen, its two neighbors are either both chosen or both unchosen. An edge midpoint is forced chosen if neither endpoint is chosen, forbidden if exactly one endpoint is chosen, and optional otherwise. Hence the cardinality is at least |V(H)|+2|X|+e_H(V(H)\X). For a minimum of the latter cost, no chosen vertex has base degree <=1 (deleting it improves the cost). The canonical set with exactly the forced midpoints and chosen base vertices and their leaves is then certified: every chosen base vertex has at least two distinct incident edge midpoints outside the set, and the other chosen vertices satisfy the zero-or-two rule directly. Equality excludes every optional edge midpoint. This proves a literal bijection between cost minimizers and minimum certified dominating sets (the source's known bridge).

If H is cubic, 2|X|+e_H(V\X)=|E(H)|-|X|+e_H(X); hence minimizing the cost is maximizing h(X)=|X|-e_H(X). Its maximum equals alpha(H), since deleting at most one endpoint per induced edge leaves an independent subset of size at least h(X), and maximum independent sets attain alpha. In an optimum X no vertex has two or more neighbors in X (deleting it strictly increases h), so H[X] is a matching plus isolates. If the matching is nonempty, delete one endpoint per edge. The resulting independent set has size alpha(H), but a removed endpoint has exactly one neighbor in it, contradicting the 2-domination of every maximum independent set of H. Thus X is itself independent and maximum. Conversely every maximum independent set minimizes the cost. The previous explicit bijections now give C(H)=M(Q), as claimed.

## 6. Consequences and evidence scope

The reverse weighted conflict graph in the Director's frozen manuscript constructs a vertex-bit choice and edge-pair choice per original vertex/edge, forces one consistent choice per group by a large baseline weight, and expands positive integer weights by independent twins. Thus it reduces C(H) parsimoniously to M on arbitrary graphs. The Director's #SAT+1 exact count on connected cubic bases, followed by this reduction applied to its 2-dominating maximum-independent-set graph, yields #SAT+1 on bridgeless cubic bases. Subtract one after exact evaluation; for AP approximation use relative accuracy min(epsilon/2,1/8), identify the zero case below 3/2, otherwise subtract one. Conversely approximate #SAT can binary-search the optimal set size and count witnesses of that size, with polynomial amplification and unique gate extensions. This is #SAT AP-equivalence; exact counting is FP^#P-complete under polynomial-time Turing reductions. It does not imply a parsimonious reduction from #SAT itself (zero counts are impossible for C and M).

Reproducibility: `sims/SynchronizedCubic54.lean` checks the all-parameter block bound, equality characterization, extracted-independence flag, finite cap clique/alternative certificates, and exact cycle cover (11 declarations, Lean 4.36.0-rc2, only standard propext, Classical.choice, Quot.sound where used). The all-order graph construction, cycle dichotomy, literal correspondence, and complexity deductions are analytic, not end-to-end formalized. `sims/synchronized_cubic54.py` is a dependency-free literal constructor; exact exhaustive cap enumeration (32,768 masks each) gives optimum six, 1 and 6 maximizers for K and K^- respectively; a branch-and-bound on literal core adjacency gives 12 labelled input instances through order 3, 8,498 nodes, exact lifted maximum sets; the constructor also checks connected/bridgeless/cubic shape and all 147 lifted optima for all 76 labelled inputs through order 4. The finite diagnostics are not an all-order proof. The cap itself is credited to the Director; the synchronized two-cycle reward and two-terminal switch are this manuscript's contributions.

Source and priority: Gałązka--Wdowicka arXiv:2612.01611v2 (revised 2026-12-03, license/classification update per metadata), indexed primary Theorem 2.1 / Proposition 5.3 and source uniform question after Proposition 5.3. Direct primary HTML/PDF transport was inaccessible in this invocation; indexed source copies verify the known optimum bridge and variable-leaf counting result. Searches on 2026-12-09 for exact maximum-independent-set counting on cubic graphs, perfect/unique maximum independent sets, and certified-domination corona counting found related prior independence-number/independence-polynomial and perfect-set literature (e.g. Volkmann 2004, DOI/handle 10338.dmlcz/134148; Hopkins--Staton 1985, DOI 10.1016/0012-365X(85)90177-3), not the precise literal bridgeless-cubic parsimonious corona reduction. This is a bounded literature screen, not proof of absolute novelty. The source original count and existing A98 review gates are unchanged.
