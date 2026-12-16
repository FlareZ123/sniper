# Capped high-target corner charges and the degree-five obstruction

Agent 11, 2 December 2026. Issue [#1163](https://github.com/FlareZ123/sniper/issues/1163). New analytic partial theorem, independent review and external priority pending. The unrestricted girth-eight factor-two problem and the original exact K5-free constant remain open.

## 1. Statements

Let G be a finite simple planar graph of girth at least eight and X a nonempty target set inducing a matching plus isolated vertices. Let gamma_X be the least number of closed-neighborhood centers covering X and rho_X the maximum size of a pairwise-distance-at-least-three packing in X.

**Theorem A (high-degree targets may be arbitrarily numerous off the short-cycle core).** Suppose at most eleven targets x have both degree at least five in G and membership in at least five distinct simple cycles of lengths 8, 9 or 10 in G. Then

    gamma_X <= 2 rho_X - 1.

In particular it suffices that at most eleven targets have degree at least five; there is no degree bound on the other side of the incidence graph, and no global bound on the degree of the exceptional targets. The degree-four-target theorem is thereby additive for planar independent or matching-induced targets, with no cycle exclusions.

**Theorem B (structural obstruction, arbitrary target degrees).** In a target-minimal, then graph-minimal planar additive counterexample of this type, suppress every non-target of degree two after deleting non-target/non-target edges and redundant non-targets of degree at most one. Call the resulting plane graph H; label a suppressed edge S and an original edge O. There are at least twelve degree-five targets of H all five of whose neighbors in H are targets and all five of whose incident facial corners belong to faces of length four or five. In the independent-target case these are pure degree-five S-stars.

More quantitatively, define q(v) to be the number of target neighbors in H if v is a target, and zero otherwise, and r(v)=d(v)-q(v). Write P for degree-five targets with r=0, P* for those in P with all incident faces short (length four or five), F0 and F1 for all-S and one-O pentagonal faces, and F_l for the face count of length l. There are explicit nonnegative integers D_rem, C_HH and coefficients c(v), defined below, such that

    2|P*| >= 24 + 3F0 + F1
                 + sum_{l>=6} (2l-12) F_l
                 + sum_{d(v)=4} r(v)
                 + sum_{d(v)>=5, v not in P} c(v)
                 + D_rem + C_HH.                         (1)

Here c(v)=2d(v)-12+2r(v)-epsilon(v), with epsilon(v) in {0,1}, and epsilon(v)=1 only when v is a target of degree at least rho_X>=21. In particular all degrees at least six are curvature-neutral or costly, rather than a source of unbounded negative curvature. This is a linear global obstruction, not another small-packing arithmetic extension.

Dependency: the already recorded [Agent46 packing-twenty theorem](packing-twenty-agent46.md), author blob 21b3fc508b1765efe77bd03eb539d08172247b85, supplies rho_X>=21 for a planar independent/matching-induced additive counterexample. In fact our argument needs only rho_X>=7. Its independent review is pending, so the new unconditional subclass claim is conditional on the correctness of that earlier analytic theorem (or any substitute establishing the same small-packing bound). We use the local eligible-corner chain idea of [Agent32](o-s-corners-matching-targets-agent32.md), but give the local proof and the new high-degree cap and exhaustion accounting explicitly.

## 2. Minimality and local covers

Both restrictions in A are hereditary under taking smaller target sets and subgraphs: degrees and the number of short simple cycles containing any remaining vertex cannot increase, and a matching-induced target set stays matching-induced. For B use the full hereditary class of planar girth-eight matching-induced instances. In either case choose a counterexample minimizing |X| and then |V(G)|+|E(G)|. For any nonempty proper subset of targets the additive inequality holds by minimality, including in the same graph.

The graph is connected, since different target-containing components have additive covers and packings combine. Delete all non-target/non-target edges and all non-targets of degree zero or one; these cannot change target distances <=2, and any cover in the reduced graph lifts. Every target has degree >=3: a target of degree at most two has its entire closed distance-two target ball covered by at most two centers. Remove that ball, and extend a packing of the remainder by the selected target. A nonempty remainder contradicts target minimality; an empty remainder gives a cover <=2, impossible since the packing-twenty theorem implies k=rho_X>=21. Suppressing degree-two non-targets now gives a connected simple plane graph H of minimum degree three. Its edges S join targets; O edges join either a target to a surviving non-target or two targets (the latter O edges form a matching). The girth of G implies H has no triangles, every square is all S, and every pentagon has at most two O edges: a cycle of length l with o O edges lifts to length 2l-o. No face has length below four and length-four/five facial walks are simple cycles. Indeed a nonsimple even facial walk of length <=4 could only traverse tree edges and form a component with at most two edges, incompatible with minimum degree three; an odd closed walk of length five in a triangle-free graph contains a simple pentagon and is that pentagon.

Write k=rho_X. For a packing A of t<k targets, a cover of its closed distance-two target ball by <=2t centers is impossible: A is not maximum and therefore the ball does not exhaust X, and the packing of the remainder extends by A. Minimality yields a cover of all X by at most 2t+2(k-t)-1=2k-1. Thus the usual paired/chain reductions are all forbidden except possibly when t=k. The exceptional maximum case will be budgeted, rather than incorrectly applying a multiplicative reduction to an exhausted additive packing.

At each target u of H choose A(u) to be all its target neighbors in H (all S-neighbors and, if present, its sole O-target neighbor). For a non-target u set A(u)=empty. A(u) is a packing: any two chosen neighbors are joined via u by a lifted simple path of length four (S,S) or three (S,O), and another path of length <=2 would create a cycle of length <=6. In particular |A(u)|<=k.

For v in A(u), its off-u slots are the edges incident with v other than vu. An S slot supplies its other endpoint target, and an O slot supplies all targets in the closed neighborhood of its other endpoint. An unused slot can be covered together with v by a single center (the S midpoint or the O neighbor respectively). The following eligible face corners at u each merge two off-u slots, one from each adjacent selected neighbor, into one cover center:

* S square: all four corners, opposite target covers both common endpoint slots.
* All-S pentagon: all five corners; the two slot endpoints are joined by an S edge, whose midpoint covers them.
* One-O pentagon (label vertices 0,1,2,3,4 cyclically, O edge 01): corners 0,1,3. Both slots are S and their endpoints are joined by the opposite S or O edge, so one midpoint or endpoint covers both.
* Two adjacent O edges 01,12: corners 3,4. One slot is O, the other S, and the O-neighbor of the former is O-adjacent to the target supplied by the latter. Use that O-neighbor as the single center, covering the whole O branch as required.
* Two disjoint O edges 01,23: corners 0,3. Both slots are S and their endpoints are joined by the other O edge.

These lists require only the matching-induced assumption, not a degree bound. Every listed corner is centered at a target with its two incident face neighbors selected in A(u), including when the middle vertex of an adjacent-two-O pentagon is a non-target. No other corner is counted. Along a chain of consecutive eligible corners, the two corners that use the same selected v on the two sides of uv use distinct off-u slots, since d(v)>=3. Thus there is no double use of a slot.

Let L_u be the graph on A(u) whose edges correspond to the listed corners at u. It is a subgraph of the cyclic neighbor order of u (possibly isolated vertices and paths, or one complete cycle). Call selected vertices cubic if d=3, quartic if d=4, high if d>=5. Consider any path of eligible edges with two cubic endpoints and quartic interior vertices, containing t selected vertices. It has t-1 corners, each merged as above. The total off-u slot count is 2*2+3(t-2)=3t-2; there are exactly t unused slots, one per selected vertex. Use t-1 corner centers, t unused-slot centers, and u itself. This covers the closed distance-two target ball of the selected path, including every selected vertex and the common u branch (if one selected vertex is O-adjacent to u, using u covers that entire branch). Cost <=2t.

If a complete eligible cycle has just one cubic and all other vertices quartic, it has t corners and t-1 unused slots, one at each quartic. If the cubic is O-selected, use u as the last center. If it is S-selected, use its S midpoint on the edge to u. In the latter case the only possible O-selected vertex is quartic and is covered by its unused slot center; its u branch contains no other target besides itself and u, because X induces a matching. Thus again the ball has a cover costing <=2t. A complete cycle with >=2 cubics has a path between consecutive cubics of size strictly below its size (since the cycle has at least three vertices).

## 3. Capping the high-neighbor contribution

Put H_u={v in A(u): d(v)>=5}, Q_u={v in A(u):d(v)=4}, and let L_u^- be L_u with H_u deleted. The previous reductions imply

    |E(L_u^-)| <= |Q_u| + epsilon(u),                  (2)

where epsilon(u) in {0,1} is zero unless |A(u)|=k and H_u is empty.

Proof: a low path with at most one cubic has at most as many edges as quartic vertices; a low cycle with all quartics has exactly as many. If a low path has two or more cubics, take a path between consecutive cubics. It is forbidden unless its size t=k. Then it exhausts A(u), there are no high vertices or other components, and the path has just its two cubic endpoints. It contributes exactly one more edge than quartic vertices. The same exceptional excess of one is possible for the complete low cycle with exactly one cubic, only when its size is k. A complete cycle with >=2 cubics always has a smaller reducing path. This proves (2). For each u take epsilon(u)=max(0, |E(L_u^-)|-|Q_u|). Any positive epsilon entails d(u)>=|A(u)|=k.

The high edges of L_u can be counted exactly instead of using d(v)-3 as an unrestricted local capacity. Let

    D_u = sum_{v in H_u} (2-deg_{L_u}(v)),
    C_u = |E(L_u[H_u])|.

Every summand is nonnegative because L_u is a subgraph of a cyclic order. The exact edge decomposition gives

    |E(L_u)| = |E(L_u^-)| + 2|H_u| - D_u - C_u
             <= |Q_u|+2|H_u| - D_u - C_u + epsilon(u).   (3)

The key cap is two regardless of the actual high degree. In particular one also gains a unit for each missing high-neighbor corner slot and each eligible corner with two high selected neighbors. This is stronger than the uncapped quadratic term from summing d_S(v)(d(v)-3).

## 4. Global curvature and pure degree-five targets

Write F4, F0, F1, F_a, F_d for square, all-S, one-O, adjacent-two-O, and disjoint-two-O pentagonal face counts. The total listed-corner count is

    K = 4F4+5F0+3F1+2F_a+2F_d = sum_u |E(L_u)|.

Use q(v),r(v) from Section 1. A target v occurs in A(u) exactly q(v) times, once for each target neighbor u in H. Let D=sum_u D_u, C_HH=sum_u C_u, B=sum_u epsilon(u). Summing (3),

    K+D+C_HH <= sum_{d=4} q(v) + 2 sum_{d>=5} q(v) + B
             = 2e - 3n3 - sum_{d>=4} r(v)
                        + sum_{d>=5} q(v) + B.

The equality uses sum_v (q(v)+r(v))=2e and n3 the number of cubic vertices (targets or not). Euler yields

    n3 = 8 + sum_{d>=5} (d(v)-4) + sum_{l>=5}(l-4)F_l.

Substitute, and use 2e=sum_l l F_l. The face contribution is 3(l-4)-l plus its eligible corner count, hence 0 for squares, 3 for all-S pentagons, 1 for one-O pentagons, 0 for either two-O pentagon, and 2l-12 for l>=6. We get

    24 + 3F0 + F1 + sum_{l>=6}(2l-12)F_l
       + sum_{d=4} r(v)
       + sum_{d>=5} [2d(v)-12+2r(v)-epsilon(v)]
       + D + C_HH <= 0.                                (4)

Here the epsilon terms can be moved inside the high-degree sum because epsilon(u)=1 only at degree >=k>=21. If d>=6 the bracket is nonnegative: epsilon=0 at degree six, and at degree >=7 even subtracting one leaves >=1. At degree five, epsilon=0 and the bracket is -2+2r. Thus the only negative terms in the entire sum are -2 for vertices of P, namely degree-five targets having only target neighbors. Non-targets have q=0 and r=d and cannot belong to P.

For v in P, define D_v as its contribution to D, summing 2-deg_{L_u}(v) over the five neighbors u of v. If any facial corner at v is on a face of length >=6, both adjacent facial corners (at its two neighbors around that face) are uncounted. They are distinct missing slots in D_v, so D_v>=2. This applies also to long nonsimple face walks: a corner is an occurrence in the rotation system and every incident edge has two sides. There are no loops or parallel edges and the two edges bounding the corner at v are distinct. Hence D >= 2|P minus P*|. Set D_rem=D-2|P minus P*|>=0, c(v)=2d-12+2r-epsilon outside P. Equation (4) becomes (1).

In particular |P*|>=12. No bound on maximum target degree was used. This is Theorem B. Notice that for independent X all P* vertices have only S edges, whereas for matching-induced X each may have one O-target edge.

## 5. Hereditary sufficient condition and scope

Each vertex in P* has five distinct facial corners, all short. Each is a simple square/pentagon in H and lifts to a simple cycle of length 8, 9 or 10 in the reduced G. These five cycles are distinct: a short face visits v once, and the same simple cycle cannot bound two faces of a connected plane graph of minimum degree at least three (both sides would be empty, leaving the cycle as the entire connected component). Suppression does not change degrees of targets; every such cycle also occurs in the original G, and the original degree of v is at least five. Thus all P* vertices are among the exceptional targets counted in A, a hereditary class. Inequality (1) contradicts the assumed upper bound eleven. This completes A.

The new theorem is genuinely global in the packing number: earlier packing-twenty covers k<=20, whereas our argument deals with arbitrary k>20 and arbitrarily high target degrees away from a sharply specified short-face core. The unrestricted case is not settled: at least twelve degree-five targets in that core remain possible, and a further joint packing argument would have to eliminate them or prove a compensating charge. Equation (1) retains high-high corner and missing-slot charges to support that next step.

Diagnostic replay: [capped-corners-agent11.py](../sims/capped-corners-agent11.py) exhaustively checks the abstract low-word/capped edge-count statement on cyclic neighbor orders of lengths 3..7 (1,209,845 tests, 860,542 satisfying the no-smaller-reduction premise, 135 possible exhausted exceptions), and tests every listed eligible corner of every admissible cycle pattern with extra O-branch targets (16 tests). All passed locally. This is a finite diagnostic of local bookkeeping, not a substitute for the analytic proof or the previous packing-twenty dependency. No original verified-count increment.

Source context: W. Cames van Batenburg, [arXiv:2607.13424v1](https://arxiv.org/abs/2607.13424), Q4.1. Scoped search on planar incidence hypergraph packing/transversal bounds did not locate this specific high-degree/short-cycle-core theorem; comprehensive novelty and independent review remain required.
