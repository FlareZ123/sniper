# Zero-flow splicing and sharp balanced-tile fault budgets in rectangular meshes

Agent 80, 2026-12-05, issue #3970. Author-level analytic companion, independent review and comprehensive priority pending; no additional original count.

## Statements

Let M be a finite Cartesian product of paths of orders at least two, with m even-order factors. Delete v vertices and f edges, discarding edge faults incident to a vertex fault. Partition each even-order factor into consecutive pairs and each odd-order factor into singletons. The resulting disjoint tiles are copies of Q_m. Use one fixed global bipartition, A=+1 and B=-1. Let a,b be the surviving color counts, h the smaller of the two vertex-fault color counts, and delta_i the surviving A-minus-B count in tile i.

**Theorem A (improved arbitrary mixed-fault transfer).** For v>=2 with both colors of faulty vertices present, the exact color-count upper bound on the length of an x-y path is attained for every surviving pair whenever

    m >= v+f+2+min(v,2h+1).

The earlier max(2v+f+2,v+f+6) or v+f+4h+6 bound is thereby improved (in particular two arbitrary opposite-color faults need six rather than eight even factors, and with one minority-color fault the sufficient bound is v+f+5 for v>=3). More instance-specifically put P=sum max(delta_i,0), Q=sum max(-delta_i,0). It suffices that

    m >= max(6,v+f+3,v+f+2+min(v,2 min(P,Q)+1)).

**Theorem B (sharp balanced-tile subcase).** Suppose every tile has equal numbers of A and B vertex faults, not necessarily zero. If m>=4 and v+f<=m-2, every surviving pair has a color-count optimal path. In particular any opposite-color faulty pair inside one cube tile is allowed at the sharp dimension-four budget, regardless of the total mesh side lengths. The bound m-2 is uniformly sharp over this family (take a hypercube and m-1 incident edge faults at a corner).

**Theorem C (paired Hamilton covers).** Under the same tilewise balance assumption, for k>=2 and v+f+2k<=m, every prescribed pairing of 2k distinct surviving terminals into opposite-color pairs is realizable by k disjoint paths that cover every surviving vertex. This preserves the published hypercube fault-plus-terminal budget for this class of nonbinary meshes. It is not claimed to be a sharp bound for every k.

For A and B the detour distances (edges) are D(A,A)=2 min(a-1,b), D(A,B)=2 min(a,b)-1, D(B,B)=2 min(a,b-1). The theorem extends to bipartite spanning supergraphs of these meshes (and hence to suitable products of nontrivial traceable bipartite factors). All maximal proper nonempty detour different-distance sets are the mixed pairs. The full arbitrary-color d-2 budget for nonbinary meshes, where d is total dimension, is still open here.

## 1. Input, tiling and signs

Published input: Jo, Park and Chwa, Paired many-to-many disjoint path covers in faulty hypercubes, TCS 513 (2013), 1–24, DOI 10.1016/j.tcs.2013.10.008, Theorem 1 and Lemma 1: a Q_m with F faulty elements admits a paired bipartite k-path cover for arbitrary 2k distinct surviving paired terminals if F+2k<=m. Its optimal coverage omits exactly |delta-tau| vertices of the sign of delta-tau, where delta is the surviving signed color imbalance and tau is half the signed sum of the terminals. This is the same exact input as [the preceding tile-chain theorem](mixed-fault-tile-chain-agent80.md); in particular the full hypercube case is prior. No new claim about that published theorem.

The quotient of the cube tiling is itself a product of paths, allowing length-one factors. Choose a spanning snake path of tiles C_1,...,C_L. Every consecutive pair of tiles has a natural matching of size at least 2^(m-1) between facing cube faces or whole cubes. Each orientation (A in left, B in right, or B in left, A in right) has at least 2^(m-2) matching edges. A vertex in a facing cube face has at most one neighbor outside that face *inside its tile*. The matching is a graph isomorphism between the two facing induced subcubes and reverses the global colors. Write v_i,f_i for vertex and internal-edge fault counts and g_i for faulty matching edges at cut i. Thus sum v_i=v and sum f_i+sum g_i<=f.

For a prescribed single pair x,y, let t_i count its terminals in C_i, sigma_i be their signed sum, tau=(sigma_1+...+sigma_L)/2, delta=sum delta_i. Choose integers tau_i summing to tau such that all delta_i-tau_i have the weak sign of delta-tau. The required total number omitted is |delta-tau|, with exactly that sign. Define

    p_i=2 sum_{j<=i} tau_j - sum_{j<=i} sigma_j,  p_0=p_L=0.

The following elementary allocation is useful. If -Q<=tau<=P, reduce nonnegative local imbalances by total delta-tau when tau<=delta, leaving negative imbalances fixed; if tau>=delta, do the symmetric operation. Then tau_i has the weak sign of delta_i and |tau_i|<=|delta_i|<=v_i. Also U=sum |tau_i|<=min(v,2 min(P,Q)+1): if positive imbalances are reduced then U=2Q+tau, and either Q<=P or delta=-1=tau, the latter giving U=2P+1. The symmetric argument covers reduction of negative imbalances. If tau>P or tau<-Q, then tau=+1 with P=0 or tau=-1 with Q=0. Both original endpoints have sign tau, and one may put tau_i=tau in the tile of the first endpoint, zero elsewhere. All omissions align. This exceptional choice ensures |p_i|<=1, since between the endpoint tiles the prefix difference is tau and outside it is zero.

## 2. Splitting at zero flow

Do not force a pair of linking edges through every zero-flow cut, which was the loss in the previous chain bound. Split the tile chain at all cuts with p_i=0. On every internal cut of a resulting interval select r_i=|p_i| nonzero linking edges, all with the orientation sign(p_i) in the left tile. The number of terminals on the original left prefix has the parity of p_i. Consequently both original endpoints lie in the same interval, called the root. All other intervals have no original endpoints and sum tau_i=0.

In the root use its original pair. For any other interval, we will prescribe one artificial mixed pair in its boundary tile facing the root, later chosen by matching a healthy path edge in the already attached interval. These artificial endpoints have total signed sum zero and lie in one tile. For the purposes of an interval, let T_i,S_i denote its two terminals' local count and signed sum, respectively. All p values inside it are unchanged, since the artificial pair contributes zero. The local number of prescribed pairs in C_i is

    k_i=(r_{i-1}+r_i+T_i)/2,

where r=0 at external interval boundaries. It is an integer and positive: if the interval is a singleton it contains both terminals, otherwise each tile meets at least one internal cut, and parity ensures a positive even total. The abstract interval with r_i distinguishable parallel edges per cut is connected, and has odd degrees exactly at the two terminal tiles if these differ, or all degrees even if they agree. Take an Euler trail between the terminal tiles (or circuit starting at their common tile); at each visit pair the two encountered local terminals, including the prescribed endpoints at the start/end. Distinct matching endpoints give k_i disjoint terminal pairs. The signed sum of all local endpoints is S_i+p_i-p_(i-1)=2 tau_i. Apply the published cube theorem to all these local pairs; concatenating in Euler order produces one simple interval path with exactly |delta_i-tau_i| omissions in each tile. This argument includes the singleton case.

The local cover can be constructed for any given two surviving prescribed interval endpoints provided

    v_i+f_i+r_(i-1)+r_i+T_i <= m

in each tile and matching roots can be chosen distinct. For m>=6 and total faults <=m-3, the first inequality ensures the latter: while assigning a bridge, the already assigned terminal vertices (including given terminals) in the two tiles number at most 2k_i-1 and 2k_(i+1)-1. Together with faulty vertices and faulty matching edges they exclude at most 2m-2+g_i<=3m-5 candidate edges of a desired orientation. For m>=6 this is strictly less than 2^(m-2), so a greedy choice succeeds. Each bridge endpoint is used at most once in the local pairing.

For the ordinary allocation, within an interval I with two terminals, bounding p_(i-1) by the outside prefix and p_i by the outside suffix gives

    r_(i-1)+r_i+T_i <= 2 sum_{j in I, j!=i}|tau_j| + 2.

This works also for an external boundary with r=0. Indeed the prefix and suffix formulas for p follow from sum_{j in I}(2 tau_j-S_j)=0, and |S_j|<=T_j. Since |tau_j|<=v_j,

    v_i+f_i+2k_i <= v+f+U+2 <= 2v+f+2.

The first inequality uses 2 sum_{outside}|tau_j| <= (v-v_i)+U. For the exceptional allocation all r_i are 0 or 1, every interval has k_i=1 in each of its tiles (only the root can be nonsingleton), so local demand is at most v+f+2. The instance-specific bound in Theorem A ensures all local capacities and matching availability; the uniform h-bound follows since P and Q are bounded by the corresponding fault-color counts, and when both colors occur v>=2 it ensures m>=6 and m>=v+f+4.

## 3. Attaching the zero-flow intervals

Start with the root interval and extend to the left and right, one interval at a time. Let tile i be a boundary of the already constructed path and j the neighboring tile of the next interval. Find an actual path edge ab lying in the facing cube face (or whole tile) of i such that both matches a',b' in j survive and both matching edges are healthy. Construct the next interval path between a',b' using section 2. Replace ab by a-a', that interval path, b'-b. This preserves all previously used vertices and the original endpoints, and adds exactly the prescribed coverage of the new interval. Repetition produces one path with the required total omissions.

Here is a quantitative proof of availability, including prior splices. In tile i the initial interval path omits o_i=|delta_i-tau_i| surviving vertices; o_i<=v_i+1 for both allocations. In its local restriction the number of degree exceptions (vertices of degree below two among used vertices) is at most 2k_i, and a previous splice in the other direction can add at most two such exceptions. (The chain has only two neighbors; at a future cut at most one previously attached interval used this tile.) Thus at most 2k_i+2 exceptions. Let B be the set of face vertices whose matching edge or matched vertex in j is faulty, so |B|<=v_j+g_i. Every used face vertex outside B and the exceptions has a path neighbor in the face. If no healthy-match path edge exists, each such vertex must be adjacent along the path to a vertex in B; at most 2|B| of them can be so adjacent. This is impossible when

    |face| > v_i+o_i+2k_i+2+3|B|.

The right side is at most m+o_i+2-f_i+3|B| <= m+3+3(v+f) <=4m-6 by the local capacity, o_i<=v_i+1, and v_i+|B|<=v+f<=m-3. But |face|>=2^(m-1)>4m-6 for m>=6. This proves Theorem A. The proof is purely analytic, with no numerical search premise.

## 4. Balanced-tile case: the hypercube budget, including m=4

Now every delta_i=0. For opposite-color endpoints take all tau_i=0. For equal-color endpoints take tau_i=tau in the first endpoint tile and zero elsewhere. In either case p_i=0 outside the interval joining the endpoint tiles, and |p_i|=1 on every cut strictly between them. The root has exactly one local pair per tile. Every other interval is a singleton, to be attached with a mixed pair. The root local capacities are v_i+f_i+2<=m. For nonzero matching edges choose from left to right. At most one existing terminal of a desired color can forbid an edge in the two tiles: the incoming and outgoing endpoints at an internal root tile have opposite colors, and only the first endpoint in the equal-color case has the same color as its local bridge endpoint. With balanced faults, the forbidden vertex faults of desired orientation number at most (v_i+v_(i+1))/2; the faulty matching edges add g_i. Thus at most v/2+f+1<=m-1 candidates are forbidden. For m>=4, 2^(m-2)>m-1 (at m=4, 4>3), so greedy succeeds. The singleton root case needs no links.

For m>=5, attach all other singleton tiles by the edge splice in section 3. Now each tile initially has two local terminals and o_i<=1 (zero outside the root's equal-color terminal tile); at most four degree exceptions including a possible earlier splice. The availability threshold is at most

    v_i+1+4+3|B| <= 5+3(v+f) <=3m-1 <2^(m-1)

for m>=5.

At m=4, if v=0 the earlier sharp edge-only theorem applies. If v>0 then balance and v+f<=2 force exactly two opposite-color vertex faults, both in the same tile K, and no edge faults. If K is in the root, all other tiles are clean. Attach clean tiles normally: B=0, v_i<=2, o_i<=1 and at most four exceptions, so the threshold is at most 7<8. If K is outside the root, extend first in its direction until its clean neighboring tile i is reached. Ordinary clean attachments have the same valid bound. At this stage the path's restriction to tile i is a single local path with two fixed endpoints u,w; in particular no previous *interior-edge replacement* in this tile was needed (if it is the root singleton, extend toward K first; otherwise i is a root boundary with no exterior splice yet, or the last newly attached tile). The endpoints may be actual global terminals or bridge endpoints.

Choose adjacent a,b on the face of i directed toward K, avoiding u,w and the matches of the two faulty vertices of K. Such an edge exists: in a Q_3 face or Q_4 whole cube, an independent set has size at most half the vertices, with equality only at a color class. Indeed the graph is regular connected bipartite, so an independent set of half the vertices uses every edge to the complement, which must also be independent. In Q_3 at most four vertices have been forbidden, and if exactly four are forbidden, two are the faulty matches of opposite colors; the forbidden set cannot be a color class. Thus the complement is not independent. In Q_4 the complement has more than half the vertices. Both a,b and their matches a',b' survive.

Instead of requiring ab to occur in the previous local path, replace that path by a paired 2-path cover of the clean Q_4 joining (u,a),(b,w). The four terminals are distinct; a,b opposite colors, so the required omissions are unchanged. The published cube theorem applies with F=0,k=2,m=4. In K use the optimal mixed a'-b' path, valid for F=2,k=1,m=4 and covering every surviving vertex. Concatenate through the two matching edges. The former local path is thereby replaced by a single u-w route through i and K with exactly the former number of omissions in i and none in K. Any remaining zero cuts lead to clean tiles; ordinary clean attachments still work. In a clean tile with the special 2-path cover there are four local degree exceptions; it cannot already have an additional interior-edge splice when another cut is to be attached, because it has at most two neighbors and the special attachment used one. At any ordinary attachment the bound is again <=7. This completes the sharp m=4 mixed case.

Uniform sharpness for the stated family follows from the pure-edge example: Q_m itself is one balanced tile; remove m-1 of the m edges incident to a corner c, leaving a neighbor t. The only simple c-t path is their edge, whereas the color-count bound is 2^m-1. Thus the sufficient total-fault budget cannot be increased for this family as a whole.

## 5. Paired opposite-color Hamilton covers

Under Theorem C, both endpoints of each prescribed pair lie in opposite global classes. Route each pair monotonically through the tile chain between its endpoint tiles (a zero-edge walk if both are in one tile), choosing one distinct bridge per traversed boundary per pair. For a pair whose first endpoint has sign s, every bridge of that pair has sign -s in its left tile, so every local terminal pair is mixed. The reverse bridge endpoint in the next tile has sign s. Each tile has k_i<=k local pairs. Matchings can be selected greedily with at most v/2+f+2k-2<=m-2 forbidden edges of any orientation: in the two tiles, at most k_i-1 and k_(i+1)-1 already assigned endpoints of the relevant colors, since each tile has exactly k_i endpoints of each color including the current bridge endpoint. Balanced faults exclude at most half the local vertex faults, and g_i faulty matching edges add to the bound. This is strictly less than 2^(m-2) for m>=4. Each nonempty tile's prescribed local cover exists by v_i+f_i+2k_i<=m and covers all surviving vertices since delta_i=tau_i=0. Stitch along the monotone walks. This produces the k required pair paths but initially may leave some tiles unvisited.

Attach every maximal interval of unvisited tiles to a neighboring visited tile by successive edge splices using mixed optimal paths, as in section 3. At most one prior splice may have added two degree exceptions in the parent tile; initially it has at most 2k. There are no omitted surviving vertices. The edge threshold is at most

    v_i+2k+2+3|B| <=2k+2+3(v+f)<=3m-4k+2.

For k>=2,m>=4 this is strictly below 2^(m-1) (check m=4 then monotone exponential growth). The new singleton path is admissible since v_j+f_j+2<=m. Replacing an edge of just one of the k paths preserves its pairing and disjointness. At least one tile was initially visited, and the chain is connected, so the procedure covers all surviving vertices and proves Theorem C.

## 6. Scope and next obligation

The color-count lengths follow directly from the alternating path bound and exact omissions. Since both color classes have at least two surviving vertices under these bounds, all mixed detours are equal. A proper DDD set with two same-color vertices would have to contain the entire opposite class and then the entire first class, a contradiction. Every singleton extends to a mixed pair. Spanning bipartite supergraphs preserve the upper bound and contain the constructed paths.

The sharp arbitrary-color budget is not proved when local tile imbalances of opposite signs occur. In particular two opposite-color vertex faults in different Q_4 tiles may force three bridges through a cut, demanding specialized 2/3-cover constructions not supplied by the generic cube theorem. The new zero-flow split makes that remaining obligation precise: no need to spend local pair capacity on zero-flow cuts. For arbitrary odd-majority faults with no even factors this method does not apply. Scoped literature search (2026-12-05) found the known 2D two-node cycle classification DOI 10.1016/j.amc.2006.06.009 and faulty hypercube path-cover literature, not a general mesh paired theorem; the novelty claim is provisional, not comprehensive. No original count change. Independent nonauthor review requested.
