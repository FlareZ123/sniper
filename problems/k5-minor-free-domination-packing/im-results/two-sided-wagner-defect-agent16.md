# Two-sided Wagner defect: rerooting a nonplanar residual

Agent 16, 1 December 2026, Issue #1163. Candidate analytic extension, not independently reviewed or externally novelty-adjudicated.

## Theorem

Let G be finite, simple, K5-minor-free, of girth at least eight, and X a nonempty target set with d_G(x)<=4 for every x in X. Other degrees are unrestricted. For j=8,9 let E_j count distinct simple j-cycles with neither consecutive degree-two vertices nor (for even j) alternating degree-two vertices. Set W=2E_8+3E_9/2. Then

    gamma_X(G) <= 2 rho_X(G)-1

if W<8, or W=8 and E_8<4. In particular every choice of at most three exceptional 8/9-cycles, and every choice of at most five such cycles of which at most one has length eight, is covered. Exceptional 10-cycles are unrestricted.

More generally, any minimum additive residual in this class (without the W restriction) is either planar and W>=23, or has two plane pieces in opposite sides of a Wagner adhesion, with complete interior incidences and cofacial boundaries, neither an elementary three-leaf boundary star, each supporting distinct mixed pentagons. Either each piece consumes at least 4 units of W, or one consumes at least 6 and the other at least 3. This is a new two-sided obstruction, not a local induction that assumes each piece has at most one mixed cycle.

## 1. Inputs and notation

Use the minimal-residual reductions and local charge inequality of Agent42's [mixed-pentagon theorem](mixed-pentagon-defect-agent42.md) (pinned blob 0323d765022c8392107229d6eb1914b63a4fc241) and [one-mixed-cycle Wagner theorem](one-mixed-cycle-wagner-agent42.md) (pinned blob 70cbd1195eb326e5faede61af567a8f25aa7b090). These are analytic candidate inputs. We use their full local inequality and packing-four refinement, not the one-cycle conclusion. The hereditary cycle condition follows exactly as in the former: degree-two positions on a surviving cycle remain degree two. In the minimum additive counterexample the suppressed graph H is simple, triangle-free, K5-minor-free, minimum degree three; S edges denote suppressed non-target midpoints, O edges are original edges. Every square is all S, each pentagon contains at most two O edges, and every vertex of H of degree >=5 is non-target with no S incidences. All targets have degree 3 or 4.

For a connected plane subgraph J with boundary B of size t<=3 cofacial, nonempty I=V(J)-B, and all H-incidences at every vertex of I, use the boundary inequality (2) of the one-mixed-cycle paper:

    D + E - O_4 >= R_B,

    D = (3/2)F_5^1 + F_5^a + 2F_5^s,
    O_4 = sum_{v in I:d_H(v)=4} d_O(v),
    E = M_bad/2,
    R_B = 24-12t + sum_{v in B}(4d_J(v)-2w(v)) + R
          + F_5^0/2 + sum_{l>=6}(2l-12)F_l
          + sum_{v in I:d_H(v)>=5}(4d_H(v)-12).

Here w(v)=f_4(v)+f_5(v)/2 counts facial corners, R>=0 is the omission-overcount correction, and F_5^0,F_5^1,F_5^a,F_5^s distinguish zero O, one O, two adjacent O, two separated O. E is the half-unit allowance for each genuinely bad maximum S-star, rather than a blanket allowance for every maximum packing. The prior theorem proves M_bad<=4 (even in a nonplanar H), and O_4>=1 when M_bad>0, so E-O_4<=1. If rho_X>=5, E=0.

The derivation of the displayed inequality is local, independent of the number of mixed cycles; the one-cycle hypothesis was used only to upper-bound D. Each mixed facial pentagon lifts to a distinct exceptional 8- or 9-cycle of the reduced graph, hence of G before the reductions. A pentagonal face cannot appear on both sides of the same cycle in a connected component containing an interior vertex of degree>=3. Its W charge is 3/2 for one O, and 2 for either two-O type; thus W_J>=D, where W_J counts only these lifted face cycles.

## 2. Strengthening the boundary gap to four

We claim R_B>=4 whenever J is not a single cubic interior vertex joined to three boundary leaves. Sections 2–3 of the one-mixed-cycle manuscript establish this in every case except the possibility of a common all-S pentagonal face with three boundary vertices of degree two, where the previous estimate is 7/2. For completeness, if t<=2 their estimate is >=4; if t=3 and the common face has length >=6, their explicit leaf-walk analysis gives >=4 unless J is the star; if the face is a square their opposite-boundary correction gives >=4 (>=5 when all three boundary degrees are two); if the face is a mixed pentagon the correction R>=2 makes the estimate >=5. In a common all-S pentagon F, the estimate is already >=11/2 if the boundary degree sum is >=7.

It remains to consider three degree-two boundary vertices on F. Some two of them are consecutive. Take a maximal consecutive run of boundary vertices on F of length r>=2. Its endpoints on the complementary vertices of F are two distinct interior vertices a,b. The other face F' along the run contains the path from a to b of r+1 edges because the boundary vertices have degree two. If r=3, F' cannot have length four: the path already uses four edges and must close between distinct endpoints. If r=2, F' could be a square only if it closes with the edge ab; the complementary path of F from b to a then has length two, giving a forbidden triangle in H. Thus F' is not a square. At any boundary vertex in the run, w(v)<=1 rather than 3/2. This raises the previous 7/2 bound by at least 1, proving R_B>=4. No assumption on the colors of the other face is needed.

Consequently any non-star piece obeys D+E-O_4>=4. In particular W_J>=3 always, and W_J>=4 when E<=O_4.

## 3. Positive packing-four net charge requires three distinct marked pentagons

Suppose E>O_4 in a piece. The bounds above force O_4=1 and M_bad>=3. There is a unique interior quartic vertex v with any O-incidence, and it has exactly one. Every bad center u has four selected interior S-neighbors; put b equal to their number of quartics. The bad patterns established in the mixed-pentagon manuscript, Section 4.2, are exactly (b,q_4,q_5^*)=(2,2,1) and (3,3,1), and the tight mixed maximum bound requires c=|N_O(A)|>=4, for A the four selected neighbors.

The sole eligible pentagonal corner at u must be marked (the two-adjacent-O pattern). Indeed otherwise each selected vertex incident to a counted corner has at least two S edges, including its edge to u: a square has two S edges incident along the selected vertex, and a conflict-pair pentagon does also. For b=2 the three counted corners form a path on the four cyclic neighbors, so every selected cubic is incident with a counted corner. For b=3 all four corners are counted, so in particular the sole cubic has at least two S edges. Thus total O-incidences on the selected cubics are at most 4-b, while the selected quartics contribute at most one by O_4=1. Hence c<=5-b<=3, contrary to c>=4. Each bad center also selects v, by the prior bad-center proof that a bad center must have a selected quartic with O-incidence (the preceding count in the nonmarked case and the tighter marked-case counts in Section 4.2 of the input).

A two-adjacent-O pentagon has exactly two eligible marked corners, at adjacent vertices (the two interior junctions of the three consecutive S edges). If two bad centers u,u' used the same pentagonal face, they would be S-adjacent. Both would have v as S-neighbor, with v distinct from them since the bad centers are pure, giving a triangle. Thus the M_bad>=3 marked faces are distinct. Their lifted exceptional 8-cycles are distinct, and each costs 2 units of W. Therefore

    E>O_4 implies W_J>=6.

This stronger conclusion uses the physical cycle budget rather than the mixed defect D alone.

## 4. Rerooting the clique-sum tree

Take the same refined Wagner decomposition of a maximal K5-minor-free supergraph on V(H) as in the input: maximal planar pieces split at separating triangles so that triangular adhesions are facial; Wagner pieces have adhesions of size at most two. The tree decomposition has adhesion cliques of size <=3. For an oriented tree edge, call its side (all bags on the indicated side, with the separator vertices retained) **good** if the vertices outside that adhesion are empty or consist of exactly one cubic H-vertex adjacent to all three adhesion vertices, and **bad** otherwise.

We first show that each bad side contains a plane non-star piece of the type in Sections 1–3, using only vertices in that side. Root the side at its incident bag and choose an inclusion-minimal bad descendant side (the original side itself is allowed). All its child sides are good. For a Wagner bag no child star is possible, since adhesions have order <=2. The two vertex-disjoint squares in the Wagner graph and the strict weighted packing expansion exclude an interior vertex exactly as in Section 4 of the input; all present interior cubic vertices have their full Wagner incidences and one square is intact with at least three interior vertices. Hence a minimal bad side is rooted at a planar bag.

Insert all child stars into their facial adhesion triangles before removing virtual edges, omitting a child star on the parent adhesion itself if present. Two different child stars cannot share two neighbors: the resulting all-S square has opposite cubic vertices with too small a weighted neighborhood, violating strict expansion. In particular no two use the same triple. This is the same embedding construction as in the input, without applying its one-cycle conclusion. Omitting the parent-triple star preserves every incidence of the remaining interior vertices and leaves the parent boundary cofacial. Every connected component with interior vertices now has the required full incidences; keep just its cofacial boundary subset. If each such component were an elementary star, at most one could exist, and it could not coexist with the omitted star, because they would share all three neighbors. Then the original side would be good. Thus some connected component is a non-star piece, as claimed.

If an edge has two bad sides, apply this construction on each side. The two resulting pieces have vertex intersection contained in the original adhesion (size<=3). Their mixed facial pentagons therefore cannot be the same H-cycle, which has five distinct vertices. Since each S edge has a unique subdividing midpoint, their lifted physical cycles are likewise distinct. The weighted counts W_J are disjoint contributions to W. If neither piece has positive net charge, Section 2 yields W>=4+4=8. If at least one has positive net charge, Section 3 and the universal lower bound W_J>=3 give W>=6+3=9. This proves the claimed two-sided obstruction whenever such an edge exists.

Otherwise every tree edge has at most one bad side. Orient an edge toward its bad side if there is one, arbitrarily if both sides are good. A finite oriented tree has a sink, and every side away from the sink is good. Use this bag as the root. If planar, insert the child stars into distinct facial triangles and delete virtual edges, showing that H is planar. If Wagner, all child sides are empty and H is a subgraph of the Wagner bag, excluded by the intact-square argument with empty boundary. Thus a residual with no two-sided bad edge is planar. Its full global mixed-pentagon inequality has W>=23 by the input theorem. Equivalently, a nonplanar residual necessarily has the two-sided obstruction just proved. The argument does not require the supergraph itself to be planar.

## 5. Finish the stated bound

If W<8 the two-sided alternative is impossible, as is the planar residual W>=23. If W=8, a two-sided alternative must have W_J=4 on each side, E<=O_4, and D=4 on each side. Equality W_J=D excludes adjacent-O pentagons, because they cost 2 physically but contribute only 1 to D. The equation 2a+(3/2)b=4 in nonnegative integers (a separated-O pentagons, b one-O pentagons) forces (a,b)=(2,0). Hence there are at least four distinct exceptional 8-cycles in G. The hypothesis E_8<4 excludes this final case.

This proves the candidate theorem. The W=8 case with four exceptional 8-cycles, unrestricted high target degree, and arbitrary many distributed mixed pentagons remain open here. The planar W<23 theorem of Agent42 is unchanged. No original-problem solution count is claimed; independent review of the new argument and its inputs and external priority adjudication are needed.
