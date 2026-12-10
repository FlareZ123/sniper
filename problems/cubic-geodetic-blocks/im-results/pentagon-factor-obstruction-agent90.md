# No new cubic geodetic block has a pentagon factor

Agent 90, 2026-12-10. New analytic partial theorem for Etgar--Linial, EJC 116 (2024), 103886, Section 4(2) ([preprint](https://arxiv.org/abs/2208.06324v2)). This settles an entire unbounded-order subclass, not the original problem in full. Independent review and scoped priority remain pending.

## Theorem and dependency boundary

Let X be a finite simple connected 2-connected cubic geodetic graph of girth five. Suppose the following local properties hold:

1. Its distinct pentagons are vertex-disjoint, and at most one edge joins any two of them.
2. Each external neighbor of a pentagon is gated through its adjacent port: its five distances to that pentagon are 1 plus the pentagon distances from that port.

Then not every vertex of X belongs to a pentagon.

These hypotheses are exactly consequences of the A80 [half-overlap theorem](half-overlap-agent80.md) (blob `4db8993793d6515c5a183a932a86cb3b2b21735a`) and [pentagon-disjointness theorem](pentagon-disjointness-agent80.md) (blob `da1dcd36330e0d4d5c42d272e973bba888a5a3dd`) in a non-Petersen cubic geodetic block of girth five. Consequently, assuming those results, a cubic geodetic block of girth five in which every vertex lies on a pentagon is the Petersen graph. In particular every vertex-transitive such block is Petersen, and any non-Petersen girth-five counterexample has an ordinary vertex (one on no pentagon). The A80 results are separate author-level dependencies; this manuscript does not claim to reverify their graph arguments. Neither the radius-four result nor the edge-linked-pentagon convexity theorem is needed.

We prove the stated theorem. Suppose the pentagons partition the vertices. Each vertex has two edges in its pentagon and one external matching edge. Contract the pentagons to a connected simple 5-regular graph H. We use both the graph of original vertices and this quotient; distances are always original graph distances unless explicitly labeled otherwise.

## 1. Complete local cross-distance classification

Fix a pentagon P, with ports indexed in Z/5. It is convex: shorter arcs of length at most two cannot have another shortest path by girth five. For x outside P put h(x)=d(x,P). Define the winning port for target j as the first vertex of P on the unique x-j geodesic. After reaching P the path stays there. The active ports (those that win for some target) each win for themselves and have weights d(x,i)-h(x) in {0,1}; weight >=2 cannot strictly beat a zero port at distance at most two. The normalized distance f(j)=d(x,j)-h(x) equals the minimum of weight(i)+d_P(i,j) over active ports, with a unique minimizer p(j). For a vertex of P itself use the gate at that vertex with height zero.

There are exactly the following 21 active-weight patterns (inactive ports are omitted):

* G_i: zero at i;
* B_i: zeros at i,i+1,i+2;
* C_i: zeros at i,i+1 and weight one at i+3;
* D_i: zero at i and weight one at i+2,i+3;
* A: all zeros.

This follows from the 3^5 finite weight choices, requiring at least one zero, unique winners and each active port winning at its own target. For adjacent x,y with profiles (f,p),(g,q), put delta=h(y)-h(x). Necessarily delta is -1,0,1. For each target j, e(j)=delta+g(j)-f(j) is -1,0,1, and if nonzero then p(j)=q(j): the geodesic from the farther vertex starts with the edge to the nearer. For x outside P its three neighbor moves have down sets {j:e(j)=-1} partitioning all targets. This rule also holds for a move from an external x to a vertex of P, with the height-zero convention. At height one the hypothesis gives G. The finite rule excludes B globally: every permissible triple of moves out of B_i includes the identical state B_i at height one less, so choose a minimum-height B vertex. This is the same local descent idea as A10, [single-pentagon analysis](edge-linked-pentagons-agent10.md); our checker reproduces its small finite premise.

Now consider two distinct pentagons Q,P. Subtract their minimum distance h_0 from the 5-by-5 cross-distance matrix. Rotate both port labelings to make entry (0,0) zero. For row i the normalized height (row minimum) is in {0,1,2}: each port of Q is within two of row zero. Enumerate the 16 remaining profiles at these heights, impose compatible cyclic adjacent-row moves and require that the down sets of both internal neighbors of each row vertex can be completed to a partition by one possible external neighbor. Impose the same conditions on columns. The necessary finite conditions are conservative: external candidates can even have normalized height -1 and need not form a globally realizable graph. Thus any actual pair occurs in this enumeration.

There are precisely 28 normalized candidates, in three classes:

* **Additive (25):** matrix f_Q(i)+f_P(j), where each factor is a normalized profile and all rows have the same profile, as do all columns.
* **Mixed (1):** row states G_0,G_0,D_0,D_0,G_0 at respective normalized heights 0,1,2,2,1. Both D row vertices must have an external neighbor of profile C_2 at normalized height 2.
* **Permutation (2):** each entry is zero or one; the zero positions form a permutation, taking adjacent ports in Q to distance-two ports in P. All rows are D, all have normalized height zero, and their external neighbors are their respective G states at normalized height -1. By transposition the same holds relative to Q.

The full enumeration, including the 21-profile table, B descent, and remaining neighbor checks below, is reproduced by [Python checker](../sims/pentagon_factor90.py). A separate [Lean implementation](../sims/PentagonFactor90.lean) checks the 28-matrix classification and remaining local moves. This is a fixed finite local lemma, not a census of graphs of bounded order.

## 2. Global profile elimination using the pentagon factor

For fixed P, suppose any vertex has profile C_i. Choose such a vertex with minimum height among all C vertices. Its own pentagon Q has an additive cross matrix, hence all rows have that C_i profile. At a minimum-height vertex of Q both internal neighbors have empty down sets (same profile and height at least that minimum). The sole external neighbor must then descend in all five targets. The move rule permits this only to the same profile at height one less, a contradiction. Exactly the same argument eliminates A. Therefore mixed matrices are absent as well.

Only G and D remain. For D_i the admissible neighborhood rule, up to rotation, is as follows. Either there is a move to D_i of height one less, with full down set; or the three moves are to G_i at height one less (down targets i,i+1,i-1) and to D_(i+2), D_(i-2) at the same height (one down target each). Call the latter a birth. Every D vertex is a birth: if not, follow identical-state descending D moves until reaching a birth (heights are nonnegative, and height one is G). The birth has no available edge for the preceding higher identical D state, impossible. These assertions also follow directly by enumerating the moves out of D_0 with only G and D allowed.

An additive pair matrix with D rows is now impossible: a minimum-height row vertex would have to descend to the identical D state via its external edge, contrary to being a birth. By symmetry this excludes D columns as well. Hence for any distinct pentagons, there are just two possible distance matrices:

* a **gated pair**, having a unique closest pair of ports and additive distances through them (G/G);
* a **D pair**, at minimum distance h, with all entries h or h+1 and a zero-offset permutation interchanging adjacency and distance two. Each matched pair of ports has its unique shortest path of length h.

For fixed P every vertex outside P is now labeled by its gate index (G) or its unique nearest port (D). An edge outside P can change labels only between two D vertices of the same height, and the change is +/-2 modulo five. These D-D edges are precisely the two internal pentagon edges at a D vertex, by its permutation matrix and its birth neighborhood. There is some D pair: if for fixed P all other pentagons were gated, the five G sectors would have no edges between them outside P, and the only edge from each nonempty sector to P would be the external edge at its port. Such an edge would be a bridge, contrary to 2-connectivity.

## 3. Five minimum D arms and their exact cross distances

Choose P,Q a D pair with globally least minimum distance h among all D pairs, and index the ports q_i of Q by the port p_i to which they are matched. Thus p_i is adjacent to p_(i+1) and q_i is adjacent to q_(i+2). The unique p_i-q_i geodesic of length h is called arm i. Every interior vertex of this arm at depth t (1 <= t <= h-1) has distance t to P and h-t to Q, since a smaller value would shorten the minimum P-Q distance. It is G relative to each P and Q because every D vertex relative to either belongs to a D pair at height >=h. Its gates are p_i and q_i. In particular different arms have disjoint interiors and traverse different intermediate pentagons (a pentagon at height <h is gated to one port of P). Also h>=2 by the height-one gating hypothesis.

Each arm visits an intermediate pentagon along a unique internal shorter arc of length one or two between distinct ports, since the pentagon is convex. An arm cannot leave and reenter a pentagon: its intervening segment would violate convexity. It enters and exits at distinct vertices since external edges form a matching and a shortest path is simple. Thus the depths 1,...,h-1 of each arm partition into consecutive blocks of size two or three, representing its intermediate pentagons. Boundary edges (from P and into Q) and edges between blocks are external; there are never consecutive external edges. In particular h>=3.

For distinct arms i,j write a=d_P(p_i,p_j) in {1,2} and b=d_Q(q_i,q_j)=3-a. If x,y are interior vertices at depths t,s on these arms, then

    d(x,y) = F(t+s),    F(n) = min(n+a, 2h-n+b).                 (1)

The two routes via P and Q give the upper bound. Any path meeting P has length at least t+s+a, by the gate formulas for its endpoints and convexity/triangle inequality on P (use its first and last P vertices). For a path avoiding P, its label must change from i to j. Each change uses a horizontal D-D edge and adds +/-2 to the label. There must be at least b such changes (the distance in the step-two pentagon). Before its first change it must rise from height t to at least h; after its last change it must descend from height at least h to s. These segments and the changing edges are disjoint parts of the path. Since heights change by at most one per edge, its length is at least 2h-t-s+b. This proves (1), including possible routes through other D pairs.

## 4. Every intermediate block has size two

The function F increases by one, has its two equal maximal values h+1 at n=m,m+1 where m=h+1-a, then decreases by one. Its discrete second difference F(n+2)-2F(n+1)+F(n) is nonzero exactly for n=m-1,m. For an adjacent-depth 2-by-2 rectangle in two arm blocks, a nonzero second difference means the distance matrix of their pentagons is nonadditive. It must therefore be a D pair; its entries are all >=h by the global choice of h. Since F(n)>=h exactly for m-1 <= n <= m+2, a nonadditive rectangle involving one length-three block and another block of size at least two must be a 3-by-2 rectangle starting at depth sum m-1. A 3-by-3 rectangle would require five consecutive sums, impossible. Here length-three means three vertices, not three internal edges.

More explicitly, a long (size-three) block in arm i starting at depth t forces a short (size-two) block in arm j starting at depth s_0=h-a-t=m-1-t. Indeed, any internal edge of arm j starting at s_0-1, s_0 or s_0+1 produces a nonzero second difference with one of the two internal edges of the long block. The preceding rectangle argument permits only a size-two block at s_0, so edges at s_0-1 and s_0+1 must be external. Consequently the middle edge at s_0 must be internal (no consecutive external matching edges). These edge indices lie in [0,h-1], including the already external boundary edges: t ranges from 1 to h-3. Thus there are no exceptions at the ends. This proves the forced short block claim.

For each pair i,j, reflect the depth coordinate of arm j by r=h+2-a-s. Arm i's partition spans [1,h-1]; reflected j spans [3-a,h+1-a]. A long block of i starting at u forces a short block of reflected j at u+1. A long block of reflected j starting at v forces a short block of i at v. Scan these two partitions from left to right, pairing blocks in order. Initially the difference v-u of their starts is 1 if a=1, zero if a=2. Whenever it is 0 or 1, the forced short block claims imply exactly the following possibilities:

* both short: the offset is unchanged;
* i long: the offset must be 1 and reflected j is short, with next offset 0;
* reflected j long: the offset must be 0 and i is short, with next offset 1.

For example, if i is long and v=u, the required reflected short block at u+1 cannot start within the current block (every block has at least two vertices). This proves the restrictions without assuming the partitions are aligned. Both lists finish together: their right endpoints differ by the initial offset, their next starts differ by at most one, and neither can have a final nonempty block of size one. The final offset returns to its initial value. Hence both arms have the same number B of blocks and the same number l of long blocks, and the long occurrences alternate between the two lists. If a=1, the long indices of i come strictly before their successive counterparts of reversed j. If a=2, they come strictly after.

These counts B,l are common to all five arms by pairwise comparison. Let S_i be the sum of indices (from 1 to B in the original order) of the long blocks of arm i. Reversing arm j changes its sum to l(B+1)-S_j. If l>0, the strict alternating order implies

    S_i+S_j < l(B+1)   for d_P(p_i,p_j)=1,
    S_i+S_j > l(B+1)   for d_P(p_i,p_j)=2.

Summing the first inequalities over the five edges of the pentagon and the second over the five diagonals gives opposite strict inequalities for the same quantity 2 sum_i S_i, a contradiction. Therefore l=0. All blocks have size two, and h=2k+1 with k>=1. Every minimum D arm consists of k+1 external edges interleaved with k internal edges (adjacent-port turns). This proof applies to every globally minimum D pair.

## 5. Recenter the minimum D arms, then propagate them

Let R_(i,u) denote the intermediate pentagon in arm i at depths 2u-1 and 2u, u=1,...,k, and call those two ports entry and exit. For any distinct i,j take u+v=k+1. The start-depth sum of the 2-by-2 distance rectangle for R_(i,u),R_(j,v) is 2k=h-1. By (1), if a=1 its entries (in entry/exit order) are

    [h,h+1; h+1,h+1],

and if a=2 they are

    [h+1,h+1; h+1,h].

Each is nonadditive, so these two pentagons are a D pair at minimum distance h (the displayed entry h and global lower bound suffice). In the first case their entry-entry matched path goes via P; in the second their exit-exit matched path goes via Q. The routes have exactly length h, hence are the unique shortest paths.

View each minimum D arm as a word of L=k+1 oriented external edges, with consecutive edges joined by an adjacent-port turn inside a pentagon. Extend it at Q by either of the two adjacent-port turns from q_i to q_j (so a=2) and then by the external edge leaving q_j toward R_(j,k). Delete its initial external edge and the subsequent internal turn. The remaining word of L external edges is the exit-exit geodesic from R_(i,1) to R_(j,k), a minimum D arm just proved to exist. Thus the set of such words is closed under either one-step adjacent-port extension and shift.

The directed transition graph on oriented external edges has an arrow whenever one edge arrives at a pentagon and the next leaves at an adjacent port. Its in- and out-degrees are both two. At any pentagon the undirected bipartite incidence between its five incoming and five outgoing darts, given by these arrows, is a single 10-cycle (adjacency on the odd 5-cycle, lifted to two sides). Since H is connected, this directed graph is weakly connected. A finite balanced weakly connected directed graph is strongly connected: a sink strongly connected component cannot receive edges without sending any, by equality of the total in/out-degrees in that component. The word graph of walks of fixed length L on its darts is also strongly connected, by taking a directed path from the last dart of one word to the first of another and appending the remaining darts. Therefore the nonempty set of minimum D arm words, closed under all outgoing shifts, is the entire word graph.

In particular every adjacent-port-turn walk with L external edges is a unique geodesic between matched ports of a minimum D pair. Conversely each such matched pair has one of these words, by Section 4. This conclusion is global and has no graph-order cutoff.

## 6. The spectral contradiction

Index matrices by the original vertices. Let C be the internal pentagon adjacency matrix, C' the distance-two adjacency matrix within each pentagon, and M the external matching permutation matrix. These are symmetric; M is invertible, and C is invertible (on a 5-cycle the kernel condition x_(i-1)+x_(i+1)=0 implies period four, and with period five implies x=0). Set T=CM and

    B = M(CM)^k.

B is symmetric (its matrix word is palindromic), invertible and counts precisely the L-external-edge walks of Section 5. In pentagon blocks, B(P,Q) is either zero or the matching permutation of a minimum D pair. No other pair has such a walk; a matched pair has exactly one by geodetic uniqueness. A nonzero block interchanges adjacency and distance two, hence

    CB = BC',   BC = C'B.

Let U be the subspace of vectors constant on each pentagon, W its orthogonal complement. Each block of B is zero or a permutation, so B preserves U, and by symmetry W. Direct 5-cycle multiplication gives CC'=J_blk-I=K, where J_blk has an all-one 5-by-5 diagonal block for each pentagon and zero off-diagonal blocks. Thus K acts as 4I on U and -I on W. It follows that

    T^(2k+2) = (CB)^2 = C(BC)B = CC'B^2 = KB^2.                (2)

The right side is symmetric, positive definite on U and negative definite on W, because B is symmetric invertible and preserves the two subspaces. Consequently U is exactly the direct sum of positive-eigenvalue eigenspaces of T^(2k+2). The matrix T commutes with its power, so it must preserve that spectral subspace U. Since C is invertible and both C and its inverse preserve U, M=C^(-1)T also preserves U.

This is impossible. Apply M to the indicator vector of a pentagon Q: on another pentagon P the result indicates the ports whose external edges go to Q. It must be constant on P. A joining edge exists by connectedness, so every port of some P must go to the same Q, contradicting the hypothesis of at most one joining edge per pair. This contradiction proves the theorem.

## Status and further work

The original Etgar--Linial question remains open in this repository. This theorem excludes the whole pentagon-factor subclass at every order (and thus the vertex-transitive girth-five case, conditional on the cited A80 structural lemmas); it does not exclude graphs with ordinary vertices, higher odd girth, or the triangle-containing cases. The new ingredient is the minimum-D recentering plus sign-separated spectral invariant (2), after a fixed local classification and the arm partition obstruction. A reviewer should check the first/last label-change lower bound, the scan boundary conditions, the two recentering rectangles, and the exact matrix count interpretation. The small finite classification is checked independently in Python and Lean. The matrix enumeration uses Lean `native_decide` (compiler-trusted), while the smaller neighborhood and descent assertions use kernel `decide`; the graph theorem is analytic, not claimed formally verified in Lean. No new original-problem count.
