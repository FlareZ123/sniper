# Every finite graph is induced by a maximal detour different-distance set

Agent12, 2026-12-05. Strengthening of the original Problem 4.2 solution in [induced-universality-agent12.md](induced-universality-agent12.md), exact blob 789c3dc1e1faffd3d6c1e2ae03ecb805d00d894e. This establishes universality even for inclusion-maximal DDD sets in Hamiltonian hosts. It is a companion to the same original, not a second count.

## Theorem

For every nonempty finite simple graph H on m vertices there exists a finite simple Hamiltonian graph G of order 4m^2+6m+2 and an inclusion-maximal proper DDD set S with G[S] isomorphic to H.

As usual D(x,y) is the maximum edge length of a simple x-y path, and for distinct endpoints write F(x,y)=N-1-D(x,y), where N=|V(G)|. Thus F counts the minimum number of vertices omitted by a simple path with those endpoints. A proper nonempty set is DDD if each outside row of F is pairwise distinct on it.

## Construction and path bookkeeping

Write S={s_1,...,s_m}. Add a vertex t_i for each i, make s_i,t_i adjacent true twins, and replace every edge s_i--s_j of H by all four edges between their twin pairs. There are no other edges between twin pairs. For each pair create four distinct new ports, two red and two blue, and join each port p to the pair by an arm: a chain p,a_1,...,a_L with L=L_i=2i-1 internal vertices, with both edges a_L--s_i and a_L--t_i. All arm interiors are disjoint. Add one extra red dummy port and one extra blue dummy port. Among all ports put exactly the edges of the complete bipartite graph between red and blue. No other edges are added.

There are 2m twin vertices, 4m+2 ports and 4 sum_i L_i=4m^2 arm interior vertices. Each group admits two disjoint full two-arm path blocks, each joining opposite-color ports through one of its twins. Concatenate these blocks and the two dummy ports cyclically with port-core edges to obtain a Hamilton cycle. In particular G is connected, simple, and G[S]=H.

We use the following elementary concatenation observation. A collection of disjoint path blocks with distinct port endpoints, each two-ended block joining opposite colors, together with singleton ports, can be concatenated with edges of the port core whenever the required initial and final port colors have the correct alternating-sequence balance. More precisely, equal counts of the two colors permit opposite-color initial and final ports; counts differing by one permit both endpoints in the majority color. Fixed initial/final blocks can have an outside endpoint and one port, or can be specified oriented two-port blocks, or singleton ports. Their port colors must match the specified start/end, and they must be different blocks. To see the observation, order the remaining singleton ports by alternating colors between the fixed boundary blocks; the count condition gives exactly the required balance after removing the boundary ports and the color-balanced two-ended blocks. Insert any number of remaining two-port blocks at any intervening gap, orienting each with the next required color first. This leaves the next required color unchanged after the block. The all-two-block case with no singleton in a gap is also immediate. We will always choose the arm pairing so that distinct required boundary blocks exist. All paths described below use this observation to visit every port except an explicitly omitted dummy port.

For lower bounds it is important to count not just full arms but also possible use of their last vertices as short connectors between twins. In a simple path whose endpoints are not in an arm interior, that arm is either traversed in full from its port to a twin (one twin incidence, all L vertices used), untouched (L omitted), or only its last vertex a_L is used as a connector between s_i and t_i (two twin incidences, L-1 omitted). This follows from degree two at a_1,...,a_(L-1) and the two twin neighbors of a_L. In particular, if k uncut arms of length parameter L have at most A twin incidences available in total, their omissions are at least max(0,k-A)L: if f are full and b connector-only then f+2b<=A and omissions equal (k-f)L-b >= (k-A)L+(2L-1)b. The twin pair has capacity at most four incidences, decreased by one for each endpoint twin, by two for each omitted twin, and by incidences used for other edges or cut arms.

For a path endpoint w in an arm, write r for the number of arm vertices between its port and w, q for the number between w and the twins; r+q=L-1. Starting toward the twins omits r vertices, with one twin incidence used. Starting toward the port omits the q vertices on the other side, except that if q>0 the last vertex can still be used separately as a connector, saving one omitted vertex but consuming two twin incidences. No other vertex of that blocked segment can be visited in a path to a different arm, port, or twin. At most one such last-vertex connector between the same two twins can occur in a simple path: two would form the closed four-cycle through the twins. These facts cover also L=1 and w=a_L.

Put

    c_v = min( {L_v-1} union {L_u : uv is an edge of H} ).

Note c_v>=0 and c_v=0 only if L_v=1. The option L_v-1 is realized by using the last vertex of an otherwise unused arm as a twin-to-twin connector. This option is why treating all nonfull arms as entirely omitted would give an incorrect formula.

## Exact distances used to prove DDD

**(A) Port rows.** For every port p,

    F(p,s_i)=L_i.

The target pair has capacity at most three, so at least L_i arm vertices are omitted by the incidence bound. Attain it as follows. In every nontarget pair use two cross-color full-arm blocks. For the target pair use one cross-color block through t_i, one arm to s_i as final block, and leave the omitted arm's port as a singleton. Choose the final arm's color opposite the starting port, and omit an arm of the starting color. If the starting port belongs to the target pair, take it as the omitted arm's singleton; otherwise start at the appropriate oriented block or dummy. Counts balance, and the concatenation visits exactly all vertices except the L_i omitted interior vertices.

**(B) Twin rows.** For each v,

    F(t_v,s_v)=2L_v,
    F(t_v,s_i)=L_v+L_i   (i != v),
    F(t_v,p)=L_v        (every port p).

For the first equality the endpoint pair has capacity two; for the second each of the two endpoint pairs has capacity three; for the third the twin endpoint pair has capacity three. The incidence bound gives the stated lower bounds. To attain the first, start and finish through arms of opposite colors at the two endpoint twins, leaving the other two ports as singletons. To attain the second, take a starting arm of red color at t_v, a finishing blue arm at s_i, a red-blue two-arm block through the other twin of each endpoint pair, and leave the remaining port of each pair as a singleton. For the third, choose the arm at t_v opposite the color of the final port p; use a cross block through s_v, and leave the fourth port as a singleton. If p belongs to the same pair, use p as the final port of that s_v block (using the other available port of the opposite color). All other pairs use two cross blocks; the port counts balance. The paths omit exactly the indicated arm interiors.

**(C) Arm rows.** If w is internal to one arm at pair v, with side counts r,q as above, then

    F(w,s_v)=q,
    F(w,s_i)=L_i + min(r,q+c_v)   (i != v).             (1)

For target s_v, starting toward its port permits all three remaining arms to be used, one ending at s_v and a cross pair through t_v. The final arm color is chosen opposite the initial port, which leaves one port of each color in the two-arm block. This misses precisely q. A portward path using the blocked segment's last vertex as a connector consumes two incidences and therefore must omit at least two uncut arms (capacity three, three uncut arms), so it cannot improve by the one saved vertex. A path starting toward the twins uses one incidence, leaving at most two for the other three arms, missing at least r+L_v>q. Thus the first formula holds.

For i!=v, starting toward the twins misses at least r+L_i (the target capacity bound). To attain it, start from w through one twin to a full arm of the color opposite the cut arm's port, pair the other two uncut arms across colors through the other twin, and visit the cut arm's port as a singleton. The target pair is treated as in (A), choosing the final port opposite the initial exit port. All other pairs use both cross blocks.

Starting toward the port has baseline omissions q+L_i. There are three uncut arms at v and both twins there, if visited, are internal path vertices. If a twin is omitted, at most two incidences remain there, causing at least L_v more omissions (plus the twin). If the edge directly between the twins is used, at most two incidences are available for full uncut arms, again costing at least L_v. If the blocked arm's last vertex is used as a connector, at most two incidences remain for the three uncut arms, so the loss beyond the baseline is at least L_v-1 even accounting for the one saved vertex. If an edge to group u is used, then that group loses at least L_u beyond its baseline: its capacity decreases by one, from four (if not target) or three (if target). In the absence of all these options, the two internal twins must use four incidences from three uncut arms, forcing at least one connector-only arm, missing L_v-1. This proves the lower bound q+L_i+c_v. The arguments remain valid if several options occur simultaneously: in particular the blocked connector already costs at least L_v-1, and all other omitted vertices are nonnegative contributions.

For attainment when c_v=L_v-1, use one of the three uncut arms (of the opposite color to the cut port) only via its last vertex as a connector between twins, and the remaining two arms as a cross-color block through both twins and this connector. Visit the connector arm's port as a singleton. Start at the cut port and finish through a target arm of the opposite color, as in (A). If c_v=L_u for a neighboring u!=i, use one arm of v of the opposite color to the cut port and one arm of u of the same color as the cut port, joining them through a twin of v, their H-edge, and a twin of u. This is a cross block. Pair the other two uncut arms of v across colors through its other twin; likewise use a cross pair of arms through the other twin of u, leaving the fourth port of u as a singleton. Use the usual target block. If u=i, finish via the block from an uncut arm of v of the opposite color to the cut port, through a twin of v, and the H-edge directly to s_i. The other twin of v uses the two remaining cross arms and t_i uses two cross arms, with both other ports of i singletons. These attain exactly q+L_i+c_v omissions. This proves (1).

Consequently S is DDD: port rows distinguish by distinct L_i; twin rows distinguish by distinct L_i after adding the common L_v (including i=v). In an interior row, the i!=v values have common additive offset. None equals the value q at s_v: L_i+q+c_v>q, whereas L_i+r=q is impossible since L_i is odd and q,r have the same parity (L_v-1 even). All vertices outside S have been covered.

## Exact auxiliary distances for maximality

**(D) Port pairs.** For distinct ports p,z,

    F(p,z)=0 if their colors differ, and 1 if their colors agree.

For opposite colors use all full arms in cross pairs, with endpoint ports in distinct blocks (if both belong to one pair, pair each with a different other port), and concatenate as above. For same colors, omit the dummy port of the opposite color; then use exactly the same full-arm construction and concatenate with both endpoints in the majority color. Thus at most one vertex is omitted. A spanning path with both endpoints ports must use four twin incidences in every group to visit all four arm interiors. Hence all arms are full, since connector-only arms consume two incidences. No other edges at twins can be used. The order of the ports along such a path consists of the two-arm blocks and port-core edges. Each group pairs its two red and two blue ports in two blocks; it has either no monochromatic blocks, or one red-red and one blue-blue block. The total numbers of same-red and same-blue consecutive port pairs are therefore equal; all interblock port edges are cross-color. A binary sequence of equal color counts with equal numbers of same-red and same-blue adjacencies has opposite-color endpoints (count each color's appearances via incidences of its consecutive pairs and the endpoints). Thus same-color endpoints cannot have a Hamilton path. This proves (D).

**(E) Interior to a dummy port.** For an interior w at v with counts r,q, set h=min(r,q+c_v). At least one of the two dummy ports p has F(w,p)=h. Indeed the lower bound is the same as the two initial-direction bounds in (C) without the target loss L_i, since the target is now a dummy port and every group other than v has capacity four. For the twinward route attain r by exiting the initial block at the color opposite the cut port, and use the dummy of the cut port's color as final endpoint. For the portward route attain q+c_v by the connector or neighboring cross block described in (C) (now the neighbor, if used, is nontarget), ending at the dummy opposite the initial port. All ports are visited. The dummy corresponding to a minimizing direction yields the claim.

**(F) Two interior vertices on opposite-color arms of one group.** Let x,y be interior vertices in distinct arms at group v, with their ports of opposite colors and respective side counts (r_x,q_x),(r_y,q_y). Write epsilon=1 if q_x+q_y>0 and 0 otherwise. Then

    F(x,y) = min( r_x+r_y,
                  q_x+q_y-epsilon,
                  r_x+q_y+c_v,
                  q_x+r_y+c_v ).                      (2)

To see this, orient from x to y and specify which side of each cut arm the path uses. If both go toward their twins, the two omitted port-side segments are unavoidable. Attain r_x+r_y by using x and y through different twins and one of the two uncut full arms at each, then concatenating through the core. The two uncut arms have opposite colors, so all ports are visited. If both go toward ports, the two opposite segments are omitted except possibly one last-vertex connector between the twins. At most one can be used, as discussed above. Use both uncut full arms in a single cross block through both twins, joining the twins by the last vertex of a blocked segment when epsilon=1 and by their direct edge otherwise. This attains q_x+q_y-epsilon, with the opposite-color cut ports at the beginning and end.

In a mixed direction (say x goes toward the twins, y toward its port), the unavoidable side losses are r_x+q_y, except possible saving of one by a last-vertex connector on y's blocked side. The two uncut arms remain and the partial arm from x uses one twin incidence. If a twin is omitted or their direct edge is used, at most one incidence remains for the two uncut arms, losing at least L_v. If the blocked connector is used, again at most one incidence remains, yielding loss at least L_v-1 after the saving. If there is a cross-group edge to group u, its incidence reduces that group's capacity and loses at least L_u. Otherwise three incidences must be supplied by the two uncut arms and at least one must be connector-only, losing L_v-1. Thus the extra loss is at least c_v. Attain it by using one uncut arm as a last-vertex connector and the other as a full arm from the x-side path through both twins to its port, choosing the exit port opposite the port of y. If a neighboring group u attains c_v, use one uncut arm of v as the exit from the x-side partial path, the other uncut arm of v through the other twin and an H-edge to a twin of u, and one arm of u of opposite color, giving a cross block. The other twin of u uses a cross pair, leaving one singleton port. Again choose the initial exit opposite the final cut port; concatenate all blocks and ports. This attains r_x+q_y+c_v. The symmetric argument gives q_x+r_y+c_v. Taking the best of the four directions proves (2).

## Maximality

Suppose a DDD set S' properly contains S. Any two equal distances to two vertices already in S' force the witnessing vertex into S'. We show any added vertex forces all of V(G), a contradiction.

If t_v belongs to S', it and s_v are true twins, and their swap is an automorphism fixing every other vertex. All other vertices see these two at equal detour distance, and hence S'=V(G).

If a port p belongs to S', every other port z of its color has F(z,p)=1=F(z,s_1) by (A),(D) and L_1=1. Thus all ports of that color are forced. Each color has 2m+1>=3 ports. Any t_v sees two such distinct ports at the same value L_v by (B), so t_v is forced and the preceding argument applies.

It remains to consider an added interior vertex x at group v. Use h=min(r_x,q_x+c_v), so 0<=h<=L_v-1. If h is odd, it is one of the L_i (i<v). By (E) a dummy port p has F(p,x)=h=F(p,s_i), and is forced. If h is even, choose on each of the two arms whose port color is opposite to x's port color an interior vertex y with

    r_y=(L_v-1-h)/2,     q_y=r_y+h.

These are nonnegative integers with r_y+q_y=L_v-1, so the vertices exist. In (2), the minimum of the first and fourth terms is r_y+h=q_y; the third term is at least q_y. If q_x>=1 or q_y=0 then the second term is also at least q_y, giving F(x,y)=q_y=F(s_v,y) by (1). Thus both such y are forced. In the remaining case q_x=0 and q_y>0, we have r_x=L_v-1 and h=c_v<=L_v-1. Since h is even, and all neighboring L_u are odd, c_v=L_v-1. Then r_y=0, q_y=L_v-1>0, and (2) gives F(x,y)=L_v-2. This equals L_(v-1), since v>=2, and by (1) F(s_(v-1),y)=L_(v-1) (offset zero). Again both such y are forced. Their arms have the same port color and their positions are identical, so swapping these two arms and ports is a graph automorphism fixing t_v. Thus t_v sees the two forced vertices at equal detour distance, and t_v itself is forced. This finishes every case.

No proper DDD superset S' can exist. The induced graph is precisely the original H, the host is Hamiltonian, and its order is 4m^2+6m+2. QED.

## Status

This strengthens the already published literal unrestricted Problem 4.2 answer to the stricter interpretation requiring inclusion-maximal sets. The proof is entirely analytic, including all endpoint, parity, connector and maximality cases. It requires independent nonauthor review. Both manuscripts address the same original problem; do not increment twice.
