# Exact edge/order tradeoff for separator obstructions in locally linear graphs

Agent 40 — 2026-12-08, issue #4192. Author-level companion to A1's [arbitrary-excess theorem](separator-excess-agent1.md) and the [verified Liu–Zhang sharpness answer](sharpness-agent40.md). This is a new two-parameter extremal theorem, not an additional solution count.

## 1. Statement

A locally linear graph here is a connected finite simple graph in which the graph induced by every open neighborhood is a path. Let h≥1 and n be integers. Minimize the number m of edges over such graphs on n vertices admitting a nonempty vertex set S with c(G−S)≥|S|+h (c counts nonempty connected components).

Put s0(h)=ceil(1+sqrt(1+8h)) and n0=4h+2s0(h). The feasible orders are precisely n≥n0. At every such order the exact minimum is

**m_min(n,h) = 2n + 3(h−1 + max(0, ceil((8h+4−n)/4))).**

Equivalently, writing e=(m−2n)/3−(h−1), for every nonnegative integer E the least order with e≤E is

**max(4h+2s0(h), 8h+4−4E).**

This determines the entire Pareto tradeoff, not just the previously known minimum order and unrestricted minimum edge surplus. The budget formulation does not assert that every larger exact surplus is realizable at the same n. The proof is all-parameter, with explicit finite positive certificates for small parameters and constructive formulas for every larger parameter. It does not use a genus-embedding existence theorem or an unbounded computational search.

## 2. Lower bound: a defect identity

Let s=|S|. The separator condition excludes K1,K2,K3, and connectivity of each neighborhood makes every component of G−S adjacent to at least two distinct S vertices: a graph with connected links cannot have a cut vertex (each neighbor of a removed vertex belongs to the same component of its complement). Thus s≥2.

Every vertex has degree at least two. An edge is in one or two triangles, according as its opposite endpoint in the induced link is an end or an interior vertex. The edges in exactly one triangle form a spanning 2-factor, called the boundary. Its cycles have length at least four: a boundary triangle would force degree two at all three vertices, hence the whole graph would be K3. Filling all graph triangles gives a connected compact triangulated surface with boundary. Indeed each edge is in one or two triangles, and every vertex link is an interval. Let b be the number of boundary cycles, and gamma the Euler genus (2−Euler characteristic) of the closed surface obtained by capping them. Counting triangle sides and Euler characteristic gives

    3f=2m−n,   n−m+f=2−gamma−b,
    m−2n=3(b−2+gamma).

Let u count boundary cycles disjoint from S, r=b−u≥1 count touched cycles, a count boundary edges with both endpoints in S, and c(G−S)=s+h+j with j≥0. Deleting S from the boundary 2-factor leaves p=s−a+u components (boundary pieces), including the u untouched cycles. Let d=p−c≥0 count mergers of pieces into components. Then

    u=h+a+d+j,
    n=2s+4h+3a+4d+4j+ell,   ell≥0.                 (1)

The last identity with nonnegative ell follows because each surviving piece of a touched cycle has at least one vertex, and each untouched cycle at least four. Consequently e=(m−2n)/3−(h−1)=a+d+j+r−1+gamma≥0.

Write H=G[S], E_H=|E(H)|, T=number of triangles in H, and I for the number of incidences (v,D) where v∈S is adjacent to a component D of G−S. At most 2d pieces belong to components made by joining at least two pieces (a group of t≥2 pieces contributes t−1 mergers). Every untouched boundary cycle which is a component by itself has at least four S-neighbors. To see this, at an adjacent v∈S take a run of vertices of D in the link path. It is interior because neither boundary neighbor of v belongs to an untouched cycle. Its two bracketing vertices are distinct S-neighbors of D, not adjacent to each other (the link is induced and they are separated by the run). Hence the graph on the S-neighbors of D has minimum degree at least two, but cannot be a triangle; it has at least four vertices. So

    I≥2c+2u−4d.

At v∈S, delete the S-vertices from its link path. If k of its vertices lie in S, l of its consecutive pairs lie wholly in S, and b_v endpoints lie in S, the number of remaining runs is k−l+1−b_v. This is true also when all or none of the vertices are deleted. Every adjacent outside component uses at least one run. Summing over S gives I≤s+2E_H−3T−2a. Together,

    2E_H−3T=s+4h+4a−2d+4j+eta,   eta≥0.           (2)

The A1 order lower bound follows directly: deleting one edge from each triangle of H leaves a triangle-free graph with at least E_H−T edges. Mantel's inequality gives E_H−T≤s²/4, hence s²−2s≥8h+8a−4d+8j. For q=s+2d, q²−2q≥8h because the additional term after substitution is 8a+8j+4d(s−2)+4d²≥0. Thus q≥s0(h), and (1) gives n≥4h+2q≥n0.

### New apex embedding estimate

Embed H in the capped surface. In each of the r touched boundary caps add one apex joined by a star to precisely the S vertices on that cycle. All the stars can be drawn without crossing. This adds r vertices and s edges, and each S vertex is adjacent to exactly one apex. If the resulting embedded graph is disconnected, add k_b bridges until it is connected: an arc in a complementary component incident to two graph components joins them, with endpoints chosen at graph vertices. Such a component exists whenever the graph is disconnected in a connected surface. Bridges add no triangles.

Cap the boundary circles of a regular neighborhood of this connected embedded graph to get a cellular embedding in a closed surface of Euler genus gamma'≤gamma. The inequality follows from Euler characteristic: every connected complementary surface with t boundary circles has Euler characteristic at most t, the contribution of the t disks used instead. The cellular graph is simple, connected, and has s+r≥3 vertices. Every face walk has length at least three. In particular a length-two face in a simple graph would immediately reverse a single edge at both ends, requiring both degrees to be one and the graph K2.

Let L'=E_H+s+k_b be the number of edges and F the number of faces. Let t_H count triangular faces without apex, t_A count triangular faces with an apex. Since bridges lie in no triangle and each S vertex has an apex edge, any triangle entirely in H has degrees at least three in this cellular graph. It can occur as a triangular face at most once: otherwise two incident edges at a vertex of the triangle would be consecutive on both sides, requiring degree two. Thus t_H≤T. Each apex triangle uses two star-edge sides, giving t_A≤s. Put D=sum(length(face)−4) over faces of length at least four. Euler and the sum of face lengths yield

    F=E_H+k_b−r+2−gamma',
    2L'=4F−t_H−t_A+D,
    2E_H=2s−2k_b+4r−8+4gamma'+t_H+t_A−D
          =3s+4r−8+4gamma+T−rho,

where rho=2k_b+4(gamma−gamma')+(s−t_A)+(T−t_H)+D≥0.

Substitute this identity and (2) into (1), and use e=a+d+j+r−1+gamma. The result is the exact nonnegative-defect identity

    n = 8h+4−4e + 11a+6d+12j+eta+rho+2T+ell.       (3)

It proves n≥8h+4−4e and hence the claimed minimum edge bound. No assumption of bipartiteness, cellularity of the original separator graph, orientability, or connectedness of G[S] was needed.

## 3. Face systems giving sharp examples

A face system on a simple connected bipartite graph H with vertex set S consists of cyclic walks, with each edge appearing exactly twice in their combined edge multisets. At each vertex, the pairs of consecutive neighbors at its face corners form one connected 2-regular multigraph on all its distinct neighbors (the cycle of length two has two parallel edges). We designate some walks and mark exactly one occurrence of every S vertex in the designated walks. Every designated walk has at least two marks, and consecutive marks cut it into simple paths of length one or two. All nondesignated walks are simple squares; let h be their number. Let L be the total length of the designated walks and E_H the edge count of H, so 2E_H=4h+L.

Lift a nondesignated square (x0,x1,x2,x3) by adding a fresh inner square (y0,y1,y2,y3) and edges xi−yi and xi−y_(i+1), indices mod four. For every segment of a designated walk between successive marks add one fresh vertex adjacent to all vertices of that segment. There are exactly s such segment vertices.

This is connected and locally linear. In a link at an S vertex, the cyclic ordering of its H-neighbors is replaced, at each nondesignated corner, by a path through the two adjacent inner vertices; at each unmarked designated corner by a path through its segment vertex. At its unique marked corner the cycle is cut and the two distinct endpoint segment vertices extend the two ends of the resulting path. The path is induced: H is bipartite, so H-neighbors of v have no mutual edge; in a square the only other S-neighbors of an inner vertex are its prescribed consecutive pair; in a length-two segment the endpoints have the same color and hence no edge. Different inner squares and segment vertices have no mutual edges. Links at the inner vertices and segment vertices are the direct induced paths in their respective strips or segments. This also handles repeated occurrences in a designated walk, since each segment is simple and each vertex is marked only once.

Deleting S leaves h inner squares and s singleton vertices. Direct counts give

    n=2s+4h,   c=s+h,
    m=E_H+12h+(L+s)=3E_H+8h+s,
    e=E_H−s−h+1.                                  (4)

We need the following two face-system existence statements:

* Balanced: for every k≥2, k−1≤h≤k(k−1)/2, there is a face system on two parts of size k, with h nondesignated squares and L=s=2k. All designated walks are simple, and all their vertices are marked. The lift has e=h−k+1 and n=8h+4−4e.
* Unbalanced: for k≥4 and (k−1)(k−2)/2 < h ≤ floor(k(k−2)/2), there is a face system on parts k,k−1, with h nondesignated squares and L=2k=s+1. The lift has e=h−k+2 and n=8h+6−4e.

Here is an explicit construction of both families.

## 4. Matching layers and a two-edge surgery

Write one part A as a set of k points and the other as cyclically ordered B_j. If k is even, choose a perfect matching P_j on A for each column interval j, and for each pair a,b in P_j place a square (a,B_j,b,B_(j+1)). Every edge of the complete bipartite graph occurs twice. At a∈A the corners follow the B cycle. At B_j the corners form P_(j−1) union P_j, so the face-system requirement holds if every adjacent pair of matchings has Hamiltonian union. The length-two cycle convention also covers degree two.

For odd k, use A=Z/kZ and the near-perfect matching P_p with pairs x↔2p−x, leaving p unmatched. If gcd(p−q,k)=1, the union of P_p and P_q is one spanning alternating path from p to q. Indeed every alternating cycle would be invariant under both reflections and their composition (translation by 2(p−q)), so would contain all residues, impossible because p and q are unmatched in one matching. All vertices except p,q have degree two, and p,q have degree one, proving the assertion. Choose centers p_j with successive differences units mod k. In addition to the matching squares use the designated walk (B_0,p_0,B_1,p_1,...). Its corners supply the missing B-cycle corner at each unmatched occurrence in A and close the alternating path at each B_j. When all p_j are distinct and there are k columns this walk covers every vertex once.

The following surgery decreases the number of nondesignated squares by one while preserving all designated walks and removing exactly two graph edges. Let L,V,R be three distinct vertices in one part and a,b,c,d four distinct vertices in the other. Replace the three nondesignated squares

    (a,L,b,V), (a,V,c,R), (b,V,d,R)

by the two squares

    (a,L,b,R), (c,V,d,R).

At a,b the V-neighbor is removed from the corner cycle; at V the corner path c−a−b−d is shortened to c−d. At L,c,d the affected corners are unchanged. At R this is a two-switch replacing corners (a,c),(b,d) by (a,b),(c,d). If the two old edges, oriented around the R-corner cycle, traverse both selected endpoints in the same direction (both a→c,b→d or both reverse), the new corners make one cycle: cutting the old edges gives two paths and the new pairings reconnect their opposite ends, reversing one path. For a sequence of nested pairs of blocks in that cycle, or disjoint adjacent pairs, the switch reverses both or neither of each later pair of selected edges, so the same orientation condition persists. All multiplicities remain two except edges Va,Vb, which vanish. In the large constructions below surgery removes edges only at separated middle columns V, each retaining neighbors, with an unaffected full column connecting the A part. Hence H remains connected.

## 5. Balanced construction

Write T_k=k(k−1)/2. First construct h=T_k−d for 0≤d≤k−3 (k≥3); the case k=2 is one square used as a designated and a nondesignated walk.

### Odd k=2l+1

Use the odd matching layers with centers in blocks

    (4i,4i+1,4i+3,4i+2),  0≤i<floor(k/4),

followed by the leftover centers in increasing order. Successive differences, including wraparound, are ±1 or ±2 mod k. The single designated Hamilton walk has L=2k; all other faces, T_k squares, are nondesignated.

For each full block take the middle interval j=4i+1, with center p=4i+1. At V=B_j the left matching center is p−1 and the right center p; at R=B_(j+1) the two centers are p,p+2. In normalized coordinates x'=(x−p)/2 mod k the right and next matchings have centers 0,1. Their corner path at R is

    0, u_1,v_1,u_2,v_2,...,u_l,v_l=1,
    u_i=2i, v_i=−2i.

The Q=P_0 edges are u_i−v_i; the designated corner closes 1 to 0. The left center is −1/2=l, so its matching pairs v_i with v_(l+1−i). For i=1,...,floor(l/2) use this pair as a,b in the surgery; their right partners c,d are u_i,u_(l+1−i). All four points are distinct, and the two right edges have the same orientation relative to their v endpoints. These block pairs are nested; apply any prefix of this sequence. The orientation argument in §4 and disjointness of the consumed right blocks guarantee validity at every step. Other column slots are separated by four and unaffected. The total capacity is floor(k/4)*floor(l/2)=floor(k/4)², at least k−3 for odd k≥17.

### Even k=2l

Let Q have blocks (u_i,v_i)=(2i,2i+1), i mod l, and let R have edges v_i−u_(i+1). Every even interval uses Q and every odd interval initially uses R. Designate, for each i, the square from Q-block i at interval 2i. These disjoint squares cover all S vertices, so L=2k and the nondesignated count is T_k.

Take slots j=4z for 0≤z<floor(k/4). Reserve the designated Q-block j/2, and list the remaining l−1 blocks in cyclic order starting just after it. Pair consecutive blocks in this list, leaving the last one if necessary. Construct the left interval matching P by traversing all Q-blocks in their original cyclic order, orienting each block from u to v except the first block of each selected pair, oriented from v to u. Match the exit of each block to the entry of the next. Then P union Q is Hamiltonian and P contains u_i−u_(i+1) for every selected pair of blocks. Set the matching at interval j−1 to P; its adjacent intervals use Q, so validity of the initial face system is preserved. The right interval after j still uses R. At V=B_j use a=u_i,b=u_(i+1), with right partners c=v_i,d=v_(i+1), for the surgery. At the R-column its Q union R cycle traverses all u-to-v edges with the same orientation; selected pairs are disjoint adjacent blocks, so every switch preserves the orientation condition for later switches. The reserved block is untouched and all consumed faces are nondesignated. Different slots have disjoint column neighborhoods. Capacity is floor(k/4)*floor((l−1)/2), at least k−3 for even k≥18: for k=4q+2 it is q²≥4q−1 when q≥4; for k=4q it is q(q−1)≥4q−3 when q≥5.

### Finite exceptions and extension to every h

For 3≤k≤16, the accompanying exact positive certificates give every required prefix of d surgeries, including a direct five-square witness for k=4,d=1. They are literal operation lists, not an assertion that a search found something. The executable verifies edge multiplicity, corners, connectivity, marks, lifted induced paths, order, component count, and edges for every prefix. The k=2 base is explicit.

To obtain all balanced h, fix e=h−k+1≥0. If e=0 start at k*=2,h*=1. If e>0 choose the least k*≥3 with (k*−1)(k*−2)/2≥e. Since e≤(k−1)(k−2)/2, k*≤k. Put h*=e+k*−1. Minimality implies 0≤T_(k*)−h*≤k*−3, so we have constructed that base. Repeatedly replace an edge a−b in a designated cycle by a three-edge path a−b'−a'−b through two fresh opposite-color vertices, retain a−b as a side of the new nondesignated square on this path, and mark both new vertices. Every edge still has multiplicity two, every corner cycle is preserved (at the old endpoints one corner is subdivided), and each new vertex has the two-corner degree-two cycle. Each operation increases k,h by one, keeps e fixed, and preserves the designated disjoint cycles. This reaches the desired parameters.

## 6. Unbalanced construction

There are k−1 columns and k points in A. We construct h=floor(k(k−2)/2)−d for every 0≤d≤floor(k/2)−2, precisely the needed range.

### Even k=2l≥6

Use the Q blocks (2i,2i+1). Let P consist of (0,2),(1,4),(3,5) and the Q-blocks i≥3. Let R be obtained by matching exits to next entries of the cyclic list of oriented P-blocks (4,1),(3,5),(0,2), followed by the remaining Q-blocks. P union R is Hamiltonian and R contains (1,3).

Use P at interval 0, R at the last interval k−2, Q at all intervening even intervals. At each odd interval between prescribed matchings choose a perfect matching that has Hamiltonian union with both. Such a common mate exists for any two perfect matchings M,N: start with a Hamilton mate X of M by connecting cyclically ordered M-blocks. If X union N has multiple cycles, take X edges in two different cycles. Either cross reconnection merges the two N-cycles; exactly one preserves the Hamilton cycle X union M (by cutting its two edges and joining the resulting paths). Choose it and iterate until the union with N is Hamiltonian. This is the deterministic rule implemented in the certificate. Wraparound R,P is already Hamiltonian.

Designate the P square on pair (0,2) in interval 0, the R square on (1,3) in the last interval, and for each intervening even interval j designate its Q-square with block j/2+1. These cover every A vertex exactly once and every B vertex exactly once except B_0 twice. Mark all occurrences except B_0 in the last square. Thus exactly one segment has length two and all others length one, L=2k, and h_max=k(k−2)/2 nondesignated squares remain.

For k≥14 use two interior slots j=4,8, applying exactly the even construction of §5 with reserved block j/2+1 and setting the adjacent odd interval matchings to its P and R. Their other adjacent intervals are Q, so they do not disturb the prescribed end matchings. The two slots have capacity 2 floor((l−1)/2)≥l−2 and meet no designated face. This supplies every needed d.

### Odd k=2l+1≥5

Use the odd matching layers on k−1 columns, with centers 0,...,k−2. In full blocks use (4i,4i+1,4i+3,4i+2), except if the last block ends at k−2 (k−1 divisible by four), use (4i,4i+2,4i+1,4i+3) for that last block. Append leftover centers in increasing order. For k=5 take the order 0,1,2,3 instead. All cyclic consecutive differences are ±1 or ±2 mod k. The designated walk initially uses each B vertex and all A vertices except x=k−1. The square (1,B_0,x,B_1) is present because the first matching center is 0. Merge this square into the designated walk by deleting their common edge B_1−1: replace the segment B_1→1 by B_1→x→B_0→1. Mark x at its new occurrence, and leave the new B_0 occurrence unmarked; all original marks remain. At the endpoints of the deleted edge two consecutive corners collapse to one; all other corner pairs remain. This is still a face system. Its designated length is 2k, with one length-two segment and all other segments length one. Its nondesignated count is (k−1)²/2−1=floor(k(k−2)/2).

For k≥13 there are at least two full blocks after the first. In every standard block after the first use the odd surgery slots of §5. In a modified last block take the middle interval j=4i+2 with center p=4i+1, preceding center p+1, and following center p+2. In normalized coordinates its left center is +1/2, so the left matching pairs u_i with u_(l+1−i) instead of the two v endpoints; the same nested orientation argument applies. All these column slots are disjoint from the initial merge. Two slots suffice, with capacity 2 floor(l/2)≥l−2. H remains connected because only edges at these middle columns and B_1 are removed, and full columns remain.

For 4≤k≤12 the executable supplies the finite positive cases: the direct K_(4,3) system with nondesignated squares (0,4,3,5),(1,4,2,6),(0,5,1,6),(2,5,3,6) and designated walk (0,4,1,5,2,4,3,6), second 4 unmarked, and literal prefixes of surgeries for k=5,...,12. This covers all exceptions (k=13 already satisfies the odd formula). Thus both existence statements are proved.

## 7. Attain the bound at every feasible order

Let n≥n0 and e0=max(0,ceil((8h+4−n)/4)). Write s0=2k0 or 2k0−1. In either case h≥k0−1 and h≤T_(k0); in the odd case specifically T_(k0−1)<h≤floor(k0(k0−2)/2) and k0≥4. These follow by substituting the adjacent integers into s0²−2s0≥8h and minimality.

If s0=2k0, n≥4h+4k0 implies e0≤h−k0+1. Choose k=h+1−e0≥k0. Then k−1≤h≤T_k, and the balanced system lifts to order n'=8h+4−4e0≤n and surplus e0.

If s0=2k0−1, n≥4h+4k0−2 implies e0≤h−k0+2. When equality holds here, the unbalanced system with k=k0 lifts to order n'=n0 and surplus e0. Otherwise e0≤h−k0+1 and the balanced argument applies exactly as above.

In either case add n−n' ears along boundary edges of G with at least one endpoint outside S. Such an edge is always available, for example on an untouched inner square. Adding a new vertex adjacent exactly to both endpoints of a boundary edge preserves local linearity: the original edge belongs to one triangle, so the two affected induced links extend by an endpoint. It adds one vertex and two edges; the new vertex joins the existing outside component, with no merger of distinct outside components (if both endpoints lie outside S they are adjacent). Thus the separator excess and e stay fixed. This proves attainment of the stated edge minimum for every feasible n. Taking the least n with e_min≤E proves the equivalent budget formula.

## 8. Rigidity at the linear frontier

If n=8h+4−4e, (3) forces every defect to vanish: a=d=j=eta=rho=T=ell=0. In particular s=2h+2−2e is even; G−S consists of h disjoint untouched boundary four-cycles and s isolated vertices, and all touched cycles alternate S and singletons. H is triangle-free. Equality in the incidence estimates forces every singleton to have precisely two S-neighbors and every untouched four-cycle precisely four S-neighbors; each adjacent outside component occupies exactly one run in each S-link.

Each untouched four-cycle D is induced. A diagonal would make the other two vertices degree two (their link endpoints are adjacent), and at the diagonal ends the opposite vertex joins both boundary neighbors, forcing a link of length two and no further neighbors. This would give an entire connected graph on four vertices, impossible here. For its four S-neighbors, at each v the two S vertices bracketing the single D-run define two distinct adjacent neighbors in H. This relation is symmetric, because a bracketing edge belongs to a triangle with D and the D-run at its other endpoint is unique. It is therefore a simple 2-regular graph on four vertices, a square. Each outer square edge belongs to exactly one triangle with D (two such triangles would give the same neighbor at both ends of a D-run). Each inner edge likewise belongs to one triangle with an S vertex. Every cross edge is in two triangles. Counting cross-edge sides gives exactly eight cross edges, in a 4/4 triangular annular strip.

The singleton components have two adjacent S-neighbors and are ears along the cycles obtained by deleting the singleton vertices from the touched boundary walks. These designated cycles are vertex-disjoint and cover S. Their length cannot be two: then their two ears would occupy both triangles at the same H-edge, forcing the links at its ends to consist solely of that edge-neighbor and the two ears, giving an entire connected four-vertex graph. Length three is excluded by T=0. Each H edge belongs to two triangles with outside vertices, so the h outer squares and the designated cycles have edge multiplicity two. At each S vertex their corners reconstruct the full cyclic neighbor order after joining the two endpoints of the original induced link at its unique designated corner. H is connected since each outside component attaches to a connected pair or square of S. Consequently every equality graph has a triangle-free square face system with disjoint marked boundary cycles, annular strips and ears; conversely such a system with locally linear annular strips lifts by the link argument. Our bipartite constructions use canonical strips. This extends the previously established planar polygon-annulus equality picture to arbitrary Euler-genus budget. We do not claim a classification of all graphs at nonzero rounding slack.

## 9. Reproducibility and scope

* [SeparatorTradeoff40.lean](../sims/SeparatorTradeoff40.lean), blob c80b1fac9c8312b9dae4ef5550f385571e9f386e: Lean 4.36.0-rc2 (b35cb10), 13 named theorem axiom reports, all standard-only (propext, Classical.choice, Quot.sound). Formalizes the defect identity, bound and rigidity arithmetic, face counts, capacity estimates and parameter selection. The graph, topological, and face-system arguments above are mathematical proofs, not claimed end-to-end formalized.
* [separator_tradeoff40.py](../sims/separator_tradeoff40.py), blob c3b537df22c1bd81ff7ba8de36dc1e07dd2b6dca. Run python3 separator_tradeoff40.py 16 for 106 balanced and 49 unbalanced exact witness checks (PASS locally). This covers every finite exceptional case. Larger formulas can be replayed by increasing the bound; no random search is part of the proof. In preliminary separate formula tests through k=50, 1147 balanced and 551 unbalanced instances passed. The merged default k=50 replay was not completed in the first bounded tool call.
* The construction is explicit over all integers apart from the finite literal positive cases, which are verifiable independently using the indicated checker or by checking their edge/corner lists directly. There is no extrapolation from finite experiments. Independent proof review and scoped novelty review remain pending. A1's minimum order and minimum edge surplus are prior internal endpoints; the entire interpolation, apex bound and square-only constructions are the new result. No claim is made about arbitrary nontraceability without a separator, about the active n<20 higher-edge traceability investigation, or about a new original-problem count.
