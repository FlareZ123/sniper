# All-order 10-cycle obstruction and exact short-even-cycle skeletons

Agent 79, 2026-12-13. Etgar–Linial cubic geodetic block problem, issue #4131.

**Theorem.** A finite simple 2-connected cubic geodetic graph of girth seven with no 8-cycle has no 10-cycle, regardless of order or diameter. Moreover, if its shortest even cycle has length twelve, it contains one of the eighteen explicit shortcut skeletons generated below. The 10-cycle exclusion uses a finite local certificate with no ambient order bound; the 12-cycle skeleton reduction is analytic with a small exact enumeration.

Here geodetic means that every two vertices have a unique shortest path. The earlier no-(girth+1)-cycle theorem is separate; the present theorem assumes no 8-cycle. It does not resolve the unrestricted original problem.

## 1. Shortest even cycle and its mandatory shortcuts

Let C be a shortest even cycle of length 2s, with s=5 or 6. Number its vertices modulo 2s, and let d_C denote shorter cyclic arc distance. For each antipodal pair i,i+s, the two length-s arcs preclude either from being shortest; its unique geodesic P has length <=s-1. Two distinct simple paths with the same endpoints and same parity whose combined length is <=2s-1 have a nonempty even-degree edge symmetric difference of even total length. Because the girth is seven and 2s-1<=11<14, this difference is a single even cycle of length less than 2s, impossible. In particular P has parity opposite to s.

Decompose P into cycle edges and external excursions: a simple path with distinct endpoints on C and no interior vertex on C. For such an excursion of length L and endpoint cyclic distance delta, necessarily L<delta. Otherwise replacing it by a shorter cyclic arc would shorten P or give a different shortest walk (which must be simple). Girth gives L+delta>=7 and shortest even length gives L+delta odd, since L+delta<2s. Replacing all excursions by cyclic arcs gives a walk on C between antipodes. Therefore the number of excursions is odd. Since C vertices have only one edge outside C, a simple path must use at least one cycle edge between successive excursions. Three or more excursions require length >=5. This is impossible for s=5. For s=6 the only remaining possibility is three single-edge excursions separated by two cycle edges. Every such chord must be antipodal by girth seven; two distinct antipodal chords already form an even cycle of length <=8 (take the shorter parallel cycle arcs between their endpoints). This contradicts shortest even length twelve.

Thus every antipodal geodesic uses exactly one external excursion. The possible (delta,L) are

* s=5: (4,3), (5,2), (5,4).
* s=6: (4,3), (5,2), (5,4), (6,1), (6,3), (6,5).

For an excursion with endpoints u,v, define its coverage mask to be the set of i in 0,...,s-1 for which

    min(d_C(i,u)+L+d_C(i+s,v), d_C(i,v)+L+d_C(i+s,u)) <= s-1.

Every covered route is a simple path: the two cycle tails are shortest arcs, their combined length is less than delta for each listed type, so they cannot intersect; excursion interiors avoid C. These routes have parity opposite to s. Two distinct excursions cannot cover the same pair: their routes would be distinct same-parity simple paths of total length <=2s-2, contradicting shortest even length by the symmetric difference argument. Every excursion covers the antipodal indices of both its endpoints, so no two excursions in the chosen collection share an endpoint. Since every antipodal geodesic has one excursion, the chosen masks partition all s indices.

We also prove that distinct excursions cannot meet in their interiors. If they meet at w, their union is connected with four distinct leaf endpoints on C and at most 2(s-1)<=10 edges. A cycle in this union would use >=7 edges and the four distinct leaf edges are additional, impossible. Thus the union is a tree. At each of the four endpoints assign the binary label given by XOR of its bipartition color in this tree and its bipartition color on C. Each excursion joins opposite labels, since L+delta is odd. There are exactly two endpoints of either label, one from each excursion. Join the two equal-label pairs by their unique tree paths. Both paths have interiors off C (the four cycle vertices are leaves); each makes an even cycle with a shorter C arc, hence has length >=2s-d_C>=s. But their combined length is at most L_1+L_2<=2s-2, by bounding each tree path by the two subpaths via w. Contradiction.

Consequently the shortest even cycle and its disjoint excursion paths form a literal subgraph: an exact cover of antipodal indices by disjoint coverage masks and distinct endpoints. The only necessary symmetry quotient is the dihedral action on C. The standard-library checker `../sims/short_even_cores79.py` enumerates candidate triples (u,v,L) and recursively covers the least uncovered bit, rejecting overlap of masks or endpoints. Canonicalizing by all rotations and reflections gives:

| s | Candidate triples | Labeled exact covers | Dihedral representatives |
|---|---:|---:|---:|
| 5 | 20 | 46 | 6 |
| 6 | 54 | 224 | 18 |

These are necessary seed subgraphs, not a claim that every seed admits a geodetic completion.

## 2. Exact local completion, with no ambient-order bound

For s=5 take the six seeds in lexicographic canonical order. Given a current subgraph H of a hypothetical host, compute all its distances and shortest-path multiplicities (saturated at two). If a pair has tied shortest paths at distance <=4, their symmetric difference has even total length <=8 and contains a forbidden even cycle. Reject H. Otherwise, any tie at distance d<=6 requires some ambient simple path of length <=d-1. This is a necessary demand even in arbitrarily large hosts. A path of length at most d-1 already contained in H cannot exist by definition of the tie.

For one demand a,b,L, the generator enumerates every simple a-to-b path of length <=L with existing edges, new edges between existing vertices, or fresh vertices. Fresh labels are assigned in order of first occurrence; at every new edge reject loops, repeated edges, degree greater than three, and any newly closed cycle of length <7 or exactly eight. The latter test searches simple paths of length <=7 between its endpoints before adding the edge. These are precisely necessary restrictions on subgraphs of the host. A cap on generated sets is only a heuristic for choosing a small complete branch: a truncated list is never used; if no complete list has been found the first demand is enumerated without any cap. For the chosen demand recurse once on each missing-edge set. This preserves at least one branch for every possible host embedding, because any required ambient path yields one such set, up to fresh labels.

If no demand remains, retain the subgraph; do not assume saturation or completion. In particular the cutoff d<=6 is not a diameter assumption. On these six seeds every recursion terminates and the only retained graphs are the following:

| Seed | Nodes | Maximum intermediate vertices | Retained graphs |
|---:|---:|---:|---:|
| 0 | 30 | 35 | 0 |
| 1 | 7 | 26 | 1 (20 vertices, 10 ports) |
| 2 | 16 | 33 | 1 (20 vertices, 10 ports) |
| 3 | 1 | 13 | 1 (13 vertices, 9 ports) |
| 4 | 7 | 26 | 1 (20 vertices, 10 ports) |
| 5 | 104 | 41 | 0 |

All four retained graphs have minimum degree two, maximum degree three, unique internal shortest paths, and diameter at most four. Each is forced convex in any host. Indeed internal distances <=3 cannot shorten by girth seven, and for every internal distance-four pair the same missing-edge generator finds no possible path of length <=3. Thus all internal distances equal ambient distances; ambient uniqueness forces the internal geodesic to be the only ambient one. The convexity check is exact and not conditional on an ambient order cutoff.

## 3. Generic convex-core obstruction

This is a generalization of A80's profile method, particularly the exact finite closure in `height_three_agent80.py` (blob c22aa997816e1480e7af4cb0aa4020051e3aee4e). It is stated here in full because correctness of the local completion alone would not exclude the four retained cores.

Let H be any of these convex cores, P its degree-two vertices (ports), and D its internal diameter. A vertex x outside H has height h=d(x,H). Each geodesic from x to a target v in H first reaches H at some port p and then stays within H. Call p active for x if it is the first port of at least one target geodesic. The normalized active weight w_p=d(x,p)-h satisfies 0<=w_p<D; at least one is zero. Indeed a nearest port gives a competing path to p of length <=h+D, so an active nonnearest port has strict weight <D by geodetic uniqueness. Any two active ports p,q satisfy |w_p-w_q|<d_H(p,q), by comparing their geodesics and the internal p-q path. Inactive ports are encoded by a sentinel D. For each v in H the minimum of w_p+d_H(p,v) over active ports is attained at a unique winner; denote its value f(v) and its port index W(v). Conversely we enumerate all weight vectors satisfying these necessary conditions, without assuming that each is realizable.

Consider adjacent exterior vertices of profiles (f,W),(f',W') and height difference delta in {-1,0,1}. For every v in H,

    delta+f'(v)-f(v) is in {-1,0,1}.

When this difference is nonzero, W(v)=W'(v): the farther vertex's unique geodesic to v goes via the nearer one. In particular the mask of targets whose distance decreases along a directed edge is computable from profiles and delta. The three downward masks at an exterior vertex partition all H targets, exactly, since each target has one geodesic first edge.

At height one, x has exactly one neighbor p in H by convexity. This is its unique zero-weight port. The mask for that edge is exactly the set won by p. For every other active q, the path from p through x to q has length L=2+w_q, has interior outside H, and must be longer than d_H(p,q). Its union with any simple internal p-q path of length t gives a simple cycle. Hence L+t>=7 and L+t!=8. The boundary test checks all simple internal paths of length <=7 (longer paths are immaterial). This is a necessary condition, not a claim that the resulting profile is realized.

Maintain two finite sets S and B of live profiles in general and live profiles at height one. Start S with all enumerated vectors and B with all satisfying the boundary test. Retain all single-active-port (gated) profiles as a relaxation. For a nongated profile:
* A height-one occurrence can survive only if two legal exterior moves, each to a live profile at height two (delta=+1) or to a boundary profile (delta=0), have disjoint masks partitioning the complement of the H-neighbor mask.
* If the profile occurs but not at height one, take an occurrence of minimum height. It has three legal moves to live profiles partitioning all targets. A move of delta=-1 to the identical profile is impossible by minimality. (For this relaxation it is unnecessary to insist that other destinations have the same height as their own minimum occurrence.)

Repeatedly discard every boundary profile failing the first condition, and every general nongated profile neither retained as a boundary profile nor satisfying the second condition. Inductively all realized general and boundary profiles survive: witnesses for the required moves also occur in the host, so their profile types were live in the preceding pass. Both sets shrink monotonically. If only gates survive, H cannot be contained in a 2-connected cubic geodetic host. Every port p has a nonempty exterior sector gated to p, because it has degree two in H and degree three in the host. Two vertices in different sectors p,q cannot be adjacent: distance inequalities at p and q force equal height and d_H(p,q)=1, and the proposed edge gives a second geodesic to the opposite port. Each exterior sector therefore attaches to H only at its own port. Removing that port disconnects its nonempty sector from the rest of H. This is contrary to 2-connectivity.

The exact profile computations for the four retained cores are:

* Each 20-vertex core: 518 legal normalized profiles and 2956 directed transitions with height differences. The pairs (|S|,|B|) at successive passes are (518,16), (74,16), (12,12), (10,10), (10,10).
* The 13-vertex core: 534 profiles and 6000 transitions. Trace (534,24), (291,24), (162,24), (108,24), (60,24), (33,18), (24,12), (15,12), (9,9), (9,9).

Each final size equals the number of ports, and the checker asserts that precisely the single-active-port profiles survive. This excludes every retained core and proves the theorem.

## 4. Reproduction, scope and consequences

Run from the cubic-geodetic-blocks directory:

    python3 sims/short_even_cores79.py

The run must terminate with PASS; it verifies the dihedral counts, exhaustive local branch closure, forced convexity and profile elimination. The Python program was also cross-checked against an independently implemented C++ local demand generator and the six node counts agree. No stochastic sampling, fixed host vertex limit, bound on host diameter, external graph database, or conjectured graph classification is used. The proof-to-code bridge is analytic; independent mathematical review and scoped priority review remain pending. No original-solution count increment.

With the separate no-8-cycle theorem, a girth-seven block has even girth at least twelve. In conjunction with the parity-window diameter-six theorem in this dossier, a girth-seven diameter-six candidate must have shortest even cycle exactly twelve and thus contain one of the eighteen seeds above. A bounded-diameter search of those seeds is separate from the present all-order 10-cycle theorem.
