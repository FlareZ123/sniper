# Clustered O-defect discharging at girth eight

Agent 32, 1 December 2026, issue #1163. Candidate analytic partial theorem; independent review and external priority pending. The unrestricted girth-eight question and original Q4.1 remain open.

## Statements

Let G be finite simple of girth at least eight, X a target set with d_G(x)<=4 for every x in X, and put D={x in X: d_{G[X]}(x)>=2}. Packing numbers use distances in G.

**Theorem A.** If G is K5-minor-free and rho_D(G)<=1, then gamma_X(G)<=2rho_X(G).

**Theorem B.** If G is planar and rho_D(G)<=2, then gamma_X(G)<=2rho_X(G).

The matching-induced target theorem is the D-empty case of A. Neither theorem assumes a bound on non-target degrees or on all-S squares. B uses the established candidate packing-two lemma (Agent46) that gamma_D<=3 for rho_D<=2 at girth>=7; A does not require that lemma.

## 1. Minimal reduction and eligible corners

Use the minimal multiplicative counterexample reduction of [O–S corners](o-s-corners-matching-targets-agent32.md). Smaller target sets shrink D and preserve the applicable packing bound. Removing non-target/non-target edges and non-target degree<=1 vertices preserves distances <=2 between targets and does not change adjacency among targets, so preserves rho_D. Every target has degree three or four, non-targets independent degree>=2. Suppress degree-two non-targets to S edges; O edges retain original adjacency. H is simple K5-minor-free, min degree>=3, triangles absent, squares all S, pentagons with zero, one, two adjacent, or two disjoint O edges.

In a plane subgraph J with full-neighborhood interiors I, select at u all its interior target neighbors in H (S or O-target). Mark eligible corners by the same five face patterns as in the preceding manuscript: counts 4,5,3,2,2 respectively. Each corner has two S-selected neighbors or an S- and an O-selected neighbor; no corner joins two O-selected neighbors. Each such face supplies a one-center cover of the two indicated off-u slots, including the full O-branch when present. Define m=m(u) as the number of selected O-neighbors, s=s(u) the number of selected S-neighbors, Q_O,Q_S the numbers of degree-four neighbors of these two types, K_SS the eligible S–S corners, and k_i the eligible corners at O-neighbor i. A non-target center has no eligible corners, and can be omitted from this notation.

Every subset of the selected neighbors containing at most one O-neighbor packs (paths of length three or four via u). For the S-only selection, the chain/cycle cover argument gives K_SS<=Q_S; write L=Q_S-K_SS>=0. For the selection of all S-neighbors and O-neighbor i, the same chain cover gives

    k_i <= L + q_i,       q_i=1 if i is quartic, 0 otherwise,       (1)

provided the selected eligible components are paths, or any full cyclic component has a valid last center. In a path, two cubic vertices in the component give a path between consecutive cubics, with one unused slot per selected target. One center per face, one per unused slot and u cover their closed distance-two target set using 2t centers for t packed targets. For a full cycle with one cubic, the last center is u if the cubic is O-selected, otherwise the midpoint of the cubic's S-edge to u; in the latter case the only possible O-selected target is quartic and covered by its unused slot center. If d_{G[X]}(u)<=1, this covers all target contributions of the O-selected target's u-branch. With no O-selected neighbor the midpoint choice always works. Two cubics on a cycle again give a path reduction.

The only case in which (1) is not thereby proved is a full eligible cyclic component containing an S-selected cubic, one O-selected quartic and at least one other original target neighbor of u absent from J. Here u must be boundary, all neighbors of u in J selected, and the full cycle has just one cubic (two cubics give a path reduction). Its excess is at most one. Call this a boundary cyclic exception. We explicitly budget it below rather than assuming a missing O-branch covered.

## 2. Local defect bound

For any u, let E(u) be the positive part of

    K_SS+sum_i k_i - Q_S-Q_O.

If no exceptional full cycle and m<=1, E=0. If m>=2, the selection used for (1) is proper, so each component is a path and (1) holds without any assumption on omitted O-neighbors. Summing gives E<=(m-1)L. Also k_i<=2, K_SS+sum_i k_i<=d_J(u) when degree>=2. If m>=2,s=0, E=0; if s=1, K_SS=0 and at most two eligible corners touch the single S-neighbor. If L=0 there is no excess; otherwise Q_S=1, so E<=1. If s>=2 and m>=2, degree bound four forces m=s=2, with E<=2. Equality E=2 forces Q_S=2, K_SS=0, all four corners eligible and Q_O=0; in particular u is quartic with two cubic O-neighbors. These observations imply:

* For full-neighborhood interior u, E(u)=0 unless u is in D; E<=2 always, and E<=1 if u is cubic or has an O-edge to a non-target. In the latter case E=0 at cubic u. A quartic u with E=2 has two cubic O-neighbors.
* For boundary u, E<=max(0,d_J(u)-2), except a degree-two boundary cyclic exception may have E=1. In that case the two incident J edges are O,S and both incident face corners are eligible O–S. Degree-one boundary vertices have E=0.
* For any target center w, in a full-neighborhood plane graph, sum_{u in N_G[w] intersect X} E(u)<=6. If w is cubic, its own E<=1 and each O-neighbor contributes <=2; for m(w)=3 its own E=0, giving at most six, while m<=2 gives at most five. If w is quartic, each O-neighbor has E<=1 (an E=2 center has both O-neighbors cubic). When m(w)=2, E(w)<=2, total<=4; m(w)=3, E(w)<=1, total<=4; m(w)=4, E(w)=0, total<=4. With m<=1 its own excess vanishes.

## 3. Full plane inequality; proof of B

Let F_0,F_1,F_a,F_d count pentagonal faces by O-pattern, F_4 square faces. As in the preceding manuscript, write r(v)=d(v)-d_S(v)-d_{OT}(v) for targets and r(v)=d(v) for non-targets. The corner count is K=4F_4+5F_0+3F_1+2F_a+2F_d. Summing the local upper bound now yields K<=sum_{quartic targets} (d_S+d_{OT})+sum E. Euler's equation and the degree sum give

    24 + 3F_0 + F_1 + sum_{f:l(f)>=6}(2l(f)-12)
       + sum_{v:d(v)>=4}r(v) + 3sum_{v:d(v)>=5}(d(v)-4)
       <= sum_v E(v).                                           (2)

The coefficients of F_a,F_d are zero. All terms except the constant are nonnegative.

If D is covered by a collection of centers, excess at each D vertex covered by a non-target center can be absorbed by its own r(v): it has an O-edge to a non-target in H if that center survives suppression. If the center is a degree-two non-target suppressed to S, it covers at most two D targets, contributing E<=4 in total instead. Every target center covers excess at most six by Section 2. Thus **each center in a cover of D contributes at most six unabsorbed units**, including suppressed centers, and every unabsorbed E is so covered. No double-counting of r is needed: assign each vertex to one center, and use its own r at most once. Consequently gamma_D<=3 contradicts (2), since the right side after absorbing r is at most eighteen. Agent46's packing-two bound gives gamma_D<=3 for rho_D<=2; for D empty the right side is zero. This proves B. In fact (2) implies gamma_D>=4 in any planar minimal multiplicative residual.

## 4. Cofacial-boundary inequality; proof of A

If D is nonempty and rho_D<=1, all D targets are pairwise at distance <=2. The clique-center fact at girth>=7 (union of shortest paths among three vertices is a tree) gives a single w with D subset N_G[w]. Work in the reduced graph, so w either survives in H or is a degree-two non-target suppressed to an S-edge with both endpoints in X. Choose a root of a refined Wagner clique-sum decomposition of a maximal K5-minor-free supergraph on V(H) containing w, or containing that S-edge if w was suppressed. If D empty, choose any root.

We show the same bottom-up single-star lemma as in the matching-induced proof, permitting defects on the boundary. In any nonroot plane piece reconstructed from a bag and child stars, all interior vertices have full H-neighborhood; the parent adhesion B is cofacial of size <=3. If w survives, running intersection implies that w is not interior. Any D interior vertex is O-adjacent to w, so w belongs to B if such vertices exist. If w was suppressed, both possible D vertices belong to the root, and no D vertex is interior to a nonroot piece. These facts also apply after restricting to a connected component containing interiors, retaining its own boundary.

For such a component J let b=|B|, f_*(v) count short (square/pentagon) facial corners at v, and let h be the overestimate in the bound on lost eligible corners:

    h = 2sum_{v in B} f_*(v) - (#eligible corners lost because
                               at least one incident neighbor is boundary).
    h>=0.

Each boundary occurrence can exclude at most the two corners next to it. Euler and the modified local bound, retaining this exact loss, give

    24-12b + sum_B(4d_J(v)-2f_*(v))
      + h + 3F_0+F_1 + sum_{f:l(f)>=6}(2l(f)-12)
      + sum_{I:d>=4}r(v)+3sum_{I:d>=5}(d(v)-4)
       <= sum_{u in J} E(u).                                     (3)

All degree and r terms on interiors use full H degrees. Short faces are simple (min degree on interiors>=3, triangle-free; a nonsimple length-four walk would exhaust a tree of at most two edges, impossible with an interior degree>=3; an odd length-five closed walk without a triangle must be a cycle).

Interior excess is zero away from D. If w is a surviving non-target on B, every interior D vertex has an O-edge to w, so Section 2 absorbs its excess in its own r(v) (cubic excess zero). If w is a target on B, each interior D vertex u has at least one O-neighbor w omitted from the selected set. Therefore E(u)<=1; nonzero excess requires original degree four, three O-target neighbors (one is w) and one S-neighbor, with two selected O-neighbors and the S-neighbor eligible. In particular there are at most t such excess units, where t is the number of O-edges from w to interiors. Set t=0 when w is absent, suppressed, or a non-target. Subtract the absorbed interior r charges, so only boundary excess and t remain on the right of (3).

If b<=2, each boundary v satisfies 4d-2f_*>=2d, whereas E(v)<=d-1 for d>=1. The additional t<=d_J(w) (when w is a target boundary vertex) is also covered by the remaining boundary charge, with strict surplus if b=2 because each of the two boundary vertices has positive degree. If b<=1 the positive constant suffices even without strict boundary surplus. Thus no such component.

Let b=3 and F a common face of the three boundary vertices. If l(F)>=6, each boundary has f_*<=d-1, and no boundary cyclic exception is possible (its incident faces would all be short). The boundary contribution less E_B, after the constant -12, is at least

    sum_{v in B} [2(d(v)-1)-max(0,d(v)-2)].

For d>=2 the summand equals d, for d=1 it is zero. Hence it pays t<=d(w) when d(w)>=2. Strictness: if w has d>=3 and t=d(w), all its J edges are O-edges to interiors, so E(w)=0 and its actual surplus 2(d-1)>d. If w has degree two and t=2, equality would require both other boundary vertices to be leaves and l(F)=6. Their four leaf-edge traversals leave only two traversals in F, which cannot contain the two distinct edges at degree-two w in a closed walk: removing leaf spurs would give a length-two closed walk, which repeats one edge, whereas neither neighbor of w is a leaf on B. Thus equality impossible. If w has degree one and t=1, any boundary degree>=2 or l(F)>=7 supplies at least two spare units. If all three boundaries are leaves and l(F)=6, their three leaf edges exhaust the walk, forcing the graph to be the single three-leaf star; its sole interior is cubic and cannot have the purported excess. The same star exception is the only equality case with t=0.

If F is short, all boundary degrees are >=2. The boundary contribution after the constant and after the ordinary E_B bounds is at least sum_B(d(v)-2); degree-two cyclic exceptions cost one additional unit each. For a square all edges S, so no such degree-two exception, t<=d(w)-2 (if present), and h>=1 because an opposite boundary pair excludes a shared corner. For an all-S pentagon no such exception, t<=d(w)-2, and 3F_0>=3. For a one-O pentagon h>=3 from this face alone (six potential losses, at most three eligible), F_1>=1, at most one exceptional degree-two boundary (it is an O-endpoint with both face neighbors interior), and t<=d(w)-1. These charges pay the at most two units not already supplied by sum_B(d-2), strictly. For an adjacent-two-O pentagon h>=4, no O–S eligible corner and hence no degree-two exception, t<=d(w), so at most two extra units needed. For a disjoint-two-O pentagon h>=4, at most two O–S eligible corners and hence at most two degree-two exceptions; t<=d(w)-1 because each vertex on the pentagon has a cycle S-edge. At most three extra units are needed. All short-face cases are strict contradictions.

This proves that any nonroot connected planar piece with interiors is exactly one cubic star on its three boundary vertices. At most one such star can occur, since two stars on the same triple would give an all-S square with opposite cubics, hence a forbidden paired four-cover.

The remaining Wagner induction is precisely that in the preceding manuscript: insert the child stars into their facial adhesion triples, omitting a star on the parent triple until the end; distinct child stars cannot share two neighbors. Delete virtual edges, keep the parent adhesion cofacial. Wagner graph bags have adhesions of size<=2 and no child stars; one of two disjoint squares survives with opposite full-degree cubic interior vertices, giving a four-cover. In the planar root use (2), with no boundary: if w is a target, total excess<=6; if a surviving non-target, absorb all excess in the r term; if suppressed, at most two D vertices yield <=4 excess. All contradict 24. If D empty the contradiction is immediate. The root cannot be a Wagner bag either. This proves A.

## Scope

This extends the prior matching-induced theorem to clustered O-rich targets. The planar conclusion additionally handles two packed O-rich targets by the packing-two cover bound. Neither claims the additive constant; the local chain exhaustion issue remains for unrestricted patterns, as does the high-degree-target and general multi-center O-core case. All statements are mathematical candidates pending independent review; no original-problem count change.
