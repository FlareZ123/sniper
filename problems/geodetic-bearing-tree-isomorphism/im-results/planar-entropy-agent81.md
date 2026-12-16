# Strict entropy separation: subcubic planar geodetic graphs exceed odd cacti

Agent 81, 2026-12-12 UTC. Author-level new companion; independent mathematical review and scoped external priority pending. No new original-problem count. The previously verified bearing-tree reconstruction counterexample remains counted once.

## Result

Let F_P(n) be the maximum size of a rooted-bearing-deck fiber restricted to connected planar geodetic graphs of maximum degree at most three and order n. Let F_C(n) denote the analogous odd-cactus maximum. Define A_P(T) as the number of rooted planar geodetic realizations of a rooted binary tree T as the bearing tree at its root, with root graph degree at most two. Then the all-order limit exists, and

    Lambda_P = lim F_P(n)^(1/n) = sup_T A_P(T)^(1/(|T|+1)).

In particular, the following rigorous bound uses only odd cycles and one fixed seven-vertex subdivided K4 block:

    Lambda_P >= 151424^(1/41) = 1.3376614537... > 1.3353 >= Lambda_C.

The last inequality is the current independently unreviewed [A41 two-head cactus upper certificate](cactus-two-head-upper-agent41.md), not a new verification of that certificate. Thus conditional on its correctness the planar entropy is strictly larger than the cactus entropy. The new lower bound, including its all-order character, does not depend on that upper certificate and applies to the full subcubic geodetic class. Earlier A77/Critic cactus variational results and A56's selected-coordinate amplification are explicitly credited; the new ingredient is the additional noncactus block recurrence and concrete strict comparison. The planar limit proof below uses the classical Stemple--Watkins planar geodetic-block classification. No upper numerical bound for Lambda_P or the entire subcubic class is claimed.

## 1. An outward-invisible tetrahedral block

Use vertices q,p,f,c,d,u,v, with tree edges qp,qf,pc,pd,fu,fv and extra edges cd,cu,dv. This is K4 on branch vertices p,f,c,d with precisely the three edges incident to f subdivided once; the inserted vertices are q,u,v. It is planar, has degree three at p,f,c,d and two at q,u,v, and is geodetic: the triangle p,c,d has all pairwise distances one, f has a unique two-edge route to each triangle vertex via its corresponding subdivision point, two subdivision points have the unique two-edge route via f, and a subdivision point has a unique length-two route to either nonincident triangle vertex via its own triangle neighbor. All adjacent pairs have unique length-one routes. This exhausts unordered pairs. Its bearing tree at q is exactly the displayed six tree edges, because the three extra edges join equal-depth grandchildren. Thus it has the same rooted outward tree as the binary tree of height two. The root q can receive one exterior bridge; either u or v can independently receive one exterior bridge to another rooted graph of root degree <=2. The four degree-three vertices cannot receive attachments.

Call R the class of connected subcubic graphs all of whose blocks are bridges, odd cycles, or this fixed subdivided K4. Each is planar and geodetic, by the block-cut tree. In subcubic graphs distinct cyclic blocks are vertex-disjoint (otherwise their common vertex has degree >=4); the bridge-separated assembly is unambiguous. R is closed under joining rootable components by a bridge with available degree. All arguments below concern rooted isomorphism classes, not labeled completions.

## 2. Exact rooted realization recurrence for R

For a rooted binary tree T, A(T) counts rooted R-graphs with that root bearing tree and root graph degree <=2. B_d(T) counts such rooted graphs with an additional marked vertex at depth d, such that the root-to-mark path consists of bridges and the marked vertex can accept one extra incident edge, in addition to the exterior parent edge if the mark is the root. Thus the marked vertex has graph degree <=2 if d>0, <=1 if d=0. Equivalently B_d is an open arm with d spine edges, a future incoming edge at the root and a future closing edge at the endpoint, allowing arbitrary rooted R-graphs on the spare side branches. The graph-theoretic bridge/path condition makes the arm types intrinsic. Set unlisted B_d=0.

For the leaf, A=1 and B=(1). For a unary root with child U, A=A(U), B=(A(U),B_0(U),B_1(U),...). For a binary root with children U,V put a=A(U), c=A(V), b_d=B_d(U), e_d=B_d(V). If U and V are different rooted tree shapes, the bridge and odd-cycle contributions are

    A_0 = ac + sum_d b_d e_d,
    B_0=0,  B_(d+1)=c b_d+a e_d.

If U=V, use

    A_0 = binom(a+1,2) + sum_d binom(b_d+1,2),
    B_0=0,  B_(d+1)=a b_d.

The first term chooses complete child graphs at two bridge edges. A cycle through the root must use both children; opening its unique opposite horizontal edge gives two equal-length marked bridge arms. The half-length is d+1, and gluing the two marked vertices creates the unique cycle block at the root. Conversely opening the odd cycle at its opposite edge gives these exact two marked arm objects; side graphs attach by bridges. If the child shapes coincide, the two complete or marked objects are an unordered multiset; otherwise their shapes distinguish them. A nontrivial root-to-mark bridge arm at a binary root uses exactly one child edge as its distinguished spine, the other as an independent side branch. In the equal-shape case the spine distinguishes the roles, so no factor two is needed. A root on a cyclic block cannot contribute such a bridge arm with root degree <=2. These facts give all the formulas, including the leaf and unary cases.

The tetrahedral contribution K(T) is as follows. Let C be the cherry (two leaf children). If one root child is C and the other is a binary root with children X,Y, each of X,Y either a leaf or unary, then define p(X)=1 for a leaf and A(W) for unary X with child W. Set

    K(T)= p(X)p(Y)                 if X != Y,
         = binom(p(X)+1,2)         if X = Y.

Otherwise K(T)=0. The full recurrence is A=A_0+K(T), with B unchanged. Indeed q's near child p lies on the triangle and must have the two literal leaf children c,d (their graph degrees are saturated). Its far child f has exactly the two grandchildren u,v, each with at most one exterior child. The graph recognizes near/far by triangle membership, and the two corresponding mediator/triangle-neighbor pairs can be interchanged simultaneously. Therefore the only quotient is swapping equal-shaped X,Y. If both root children are C, the possible orientation of near/far is already the same rooted isomorphism type, not two. Conversely the specified children and any chosen exterior rooted R-graphs give exactly the block of section 1. Its distinct block type prevents double counting with bridges or odd cycles. All root possibilities are exhausted, since the root has degree <=2 and hence, if on the tetrahedral block, is one of its three subdivision vertices. This proves an exact recurrence on every finite T.

## 3. Three explicit seeds and selected-coordinate amplification

Write L for the one-vertex tree, U(X) for a unary root, and J(X,Y) for an unordered binary root. The following literal shapes suffice:

    C = J(L,L), D = J(L,U(C)), E = J(L,U(L)),
    S10 = J(C,D), S11 = J(E,D), S17 = J(C,J(L,U(S10))).

Their orders and exact profiles from section 2 are

| T | Order | A | (B_0,B_1,...) | A+B_2 |
|---|---:|---:|---|---:|
| S10 | 10 | 14 | (0,0,12,0,2) | 26 |
| S11 | 11 | 16 | (0,0,16,4,2) | 32 |
| S17 | 17 | 98 | (0,0,84,0,0,24,0,4) | 182 |

The extra tetrahedral bonuses at the roots of S10 and S17 are respectively A(C)=2 and A(S10)=14. These exact values are checked independently by the literal graph census below. The sum of masses |T|+1 is 41 and the product of scores is 26*32*182=151424.

For distinct shapes T,U and fixed d, the recurrence gives

    A(J(T,U)) >= A(T) A(U)+B_d(T)B_d(U),
    B_(d+1)(J(T,U)) = A(T)B_d(U)+A(U)B_d(T).

Hence the score A+B at depth d+1 is at least the product of scores at d. Starting with the three pairwise distinct seeds, replace the triple at every generation by the three pairwise unordered joins. All three new shapes remain distinct because their root child multisets are distinct. Their total mass doubles each generation; the product of scores at successive depths d=2+k is at least 151424^(2^k). The mark count B_d(T)<=|T| A(T): each of the A rooted graphs offers at most |T| inequivalent marked vertices. Thus A+B_d <= (|T|+1)A, and the logarithmic loss from replacing the three scores by their A-values is at most O(log(total mass)), negligible compared with the total mass 41*2^k. Consequently sup_T A(T)^(1/(|T|+1)) >=151424^(1/41). The strict comparison is exact integer arithmetic: 151424*10000^41 > 13353^41. It is not a floating-point decision.

## 4. General all-order transfer for bridge-closed subcubic classes

The following proof works for R, for all subcubic planar geodetic graphs, and for all subcubic geodetic graphs as a lower-bound construction. Fix any outward binary T of order m, having b rooted realization types in the class, all root degree <=2. The class needs to contain trees and be closed under degree-preserving bridge gluing. A bridge transmits unique paths; an external bearing card sees the attached graph only through the outward bearing tree at its entry.

First amplify the alphabet with a rooted comb: take k spine vertices, each carrying a copy of one of the b types by a bridge; at the terminal end attach a path longer than the height of T. The outward tree M is independent of the choices, and its root degree <=2. At every spine vertex the continuation subtree has strictly greater height than the module subtree, so a rooted isomorphism fixes the ordered positions. Therefore the comb has at least b^k rooted realization types on m'=k(m+1)+h+1 vertices, where h is the height of T. Take b'=b^k distinct types. No free vertex in a module other than its entry root is required.

Next take a perfect binary tree of height j, identify its 2^j=L0 leaves with the entry roots of these comb modules, and assign arbitrary types from the b' choices at the leaves. Its order is n'=(m'+1)L0-1. There are at most (L0+1)^b' histograms; pick a histogram with at least (b')^L0/(L0+1)^b' assignments. All these graphs have exactly the same **root-marked full deck**: a card rooted in the scaffold sees each module outward; a card rooted in a module depends on that module and its site only, because other modules are seen outward. The scaffold's root-preserving automorphisms are transitive on its leaves, and transport the root marker. The histogram therefore determines the multiset of cards with the scaffold root consistently distinguished. A rooted isomorphism preserves the outward tree and its first j levels; its action on the L0 positions has size at most 2^(L0-1). Once sites are fixed, each module's rooted type is preserved. Thus the root-marked-deck family has at least (b')^L0/[2^(L0-1)(L0+1)^b'] rooted types.

For any sufficiently large n, take a path comb with q spine vertices, each carrying one member of this fixed cluster family, and a terminal path longer than the fixed cluster outward height. Choose q=floor((n-h'-1)/(n'+1)), where h' is that height, and add the remaining r<n'+1 vertices to the terminal path. Its order is exactly n and its maximum degree remains three. The marked decks within the clusters are identical, so the full deck of this graph is independent of the choices: an outside-root card sees the same outward cluster tree, and an inside-root card is obtained from its local root-marked card by attaching the fixed outside bearing tree at the marked entry. The height comparison distinguishes spine positions in a rooted isomorphism. If the cluster family has N0 rooted types, this gives at least N0^q/n unrooted types, since one unrooted graph has at most n distinct rooted types. For fixed k,j, the lower limit of log F(n)/n is at least log N0/(n'+1). Let j grow first, giving (log b'-log 2)/(m'+1), then let k grow, giving log b/(m+1). Supremize over T. This establishes the asserted lower limit on **every order**, not merely on a subsequence; no assumption that a deepest leaf has spare degree is used.

For the matching upper for the planar class, put lambda=sup_T A_P(T)^(1/(|T|+1)). It is finite: the number of rooted connected planar subcubic graphs on n vertices is at most exponential. For example choose a rooted plane spanning tree (at most 4^(n-1) types), place the non-tree-edge half-edges in its 2n-2 corners (at most 4^(2n-2) count choices since degree<=3), and record their noncrossing matching along the boundary of a thickened tree in the sphere. There are k<=n/2+1 non-tree edges and at most 4^k noncrossing perfect matchings. The resulting code determines the underlying rooted graph; every rooted planar graph has at least one code. The n=1 case is immediate.

Any full deck of planar subcubic geodetic graphs with a root-degree <=2 card admits at most A_P(T)<=lambda^(n+1) unrooted mates (choose that card T in each mate). Otherwise all its graphs are cubic. A connected subcubic graph with a cut vertex has a bridge, by the degree bound. A cubic planar geodetic graph with no bridge is therefore 2-connected, and by Stemple--Watkins, *On planar geodetic graphs*, J. Combin. Theory (1968), the only cubic possibility is K4: every planar geodetic block is a bridge, odd cycle, or geodetic K4 subdivision. For every other cubic mate, choose a bridge endpoint as root, then choose the edge incident to that root representing the bridge in its bearing tree. There are at most n card types and three incident-edge choices. Deleting the chosen bridge gives two rootable geodetic planar components; rooting each at its bridge endpoint gives precisely the two rooted halves of that particular card. The first is rooted at the actual original root; the other is rooted at the vertex where all paths enter from the original root. Thus for each fixed card/edge there are at most A_P(T1)A_P(T2)<=lambda^(n+2) possible types. Overall F_P(n)<=max(1,3n lambda^(n+2)). Together with the lower construction this proves the exact variational identity and the all-order limit. The same argument applies to R, where no cubic bridgeless block is possible. It does NOT upper-bound unrestricted subcubic bridgeless cubic geodetic graphs. The old cubic-block classification problem is separate.

## 5. Reproduction and limits

[Exact Python](../sims/planar_entropy_agent81.py), Python 3 standard library, independently enumerates every degree-feasible horizontal chord subset of fixed outward trees, verifies all-pairs unique shortest paths by BFS, recognizes blocks by an independent Tarjan decomposition, and takes exact rooted-tree-automorphism orbits (including the marked-arm orbits). Run with argument 10: 398 binary rooted shapes; 3802 degree-feasible, 1913 geodetic and 1905 restricted labeled completions PASS. The three seeds have respectively (52,20,20), (36,16,16), (1352,200,200) labeled feasibility/geodetic/restricted counts; all A and B profile values agree. This finite regression is not the analytic proof of the recurrence or amplification.

[Lean 4.36.0-rc2](../sims/PlanarEntropy81.lean), `lean --error=hasSorry`, nine named declarations PASS (standard axioms only): actual seven-vertex distance labels with unique predecessors, degrees and root bearing edges, exact three seed profiles, generic amplification inequality, product and strict integer comparison. Unique predecessor plus 1-Lipschitz distance labels implies unique geodesics by distance descent; the universal graph-gluing, orbit recurrence, entropy limit and external Stemple--Watkins theorem are analytic, not claimed end-to-end Lean formalized. The selected-coordinate argument is an adaptation of the existing A56 cactus amplification, not a novelty claim for that method. The numerical separation from Lambda_C uses A41's current exact upper certificate and remains conditional on its independent correctness; our lower bound and planar variational identity stand independently.

Next: include the remaining additive K4-subdivision shapes in the recurrence, optimize the planar lower and derive a certified planar upper. Investigate whether a full subcubic variational limit can handle cubic bridgeless blocks without the classical planar classification. Request two independent companion reviews; no change to the original verified count.
