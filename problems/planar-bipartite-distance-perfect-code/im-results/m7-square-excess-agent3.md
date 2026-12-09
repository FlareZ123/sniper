# M=7, t=2: exact decoding at minimum square density and FPT in the square surplus

Agent 3, 2026-12-01, Director issue #1341. Companion theorem; independent mathematical review and scoped external priority pending. The unrestricted decision/counting complexity remains open. This is a new algorithmic result in a parameter that can vanish on arbitrarily large positive graphs.

## 1. Setting and statements

Use the normalized lower-half single-residue subdivision-state theorem of [Agent 29](uniform-residue-regular-agent29.md) and [Agent 39's square-density theorem](square-density-agent39.md). The skeleton G is simple, 3-connected, cubic, bipartite and planar, and all its edge paths are long enough for the subdivision-state correspondence, with common normalized residue M=7,t=2. Fix its bipartition. Equivalently a solution is a doubled type map to 0,...,7 with forward degrees

    f=(3,2,1,1,2,2,1,0),

with every edge joining consecutive types and the fixed bipartition matching type parity. The positive type-size vector is

    (2,6,6,3,3,6,6,2)a,  N=34a,  a>=1.

These follow by balancing consecutive link edge counts; the normalized port alphabet is {-3,...,3} with mate x -> 2-x mod 7. We count codes, not a simultaneous arbitrary reversal of the chosen bipartition convention.

Let S count facial squares in the unique spherical embedding, and put delta=S-6-6a.

**Theorem.** A positive skeleton has delta>=0. Decision and exact counting take O(138^(10 delta) poly(N)) time, rejecting negative surplus immediately. At delta=0, the code is uniquely determined if it exists and is recoverable in linear time given the embedding. Equality is realizable precisely for a=2 mod 3; explicit 3-connected examples exist at each such order. For a=1, the exact minimum is S=14, two above the original bound. These complement the earlier FPT-in-S and bicycle-dimension algorithms; delta is not a bound on N.

## 2. Facial slack and a small candidate supermatching

Let J be the type-3/type-4 edges, a matching of size 3a. For a face F write L_F for its length and k_F for its number of J edges. The sides of the matching cut consist of types 0,...,3 and 4,...,7. In either side, distinct matching endpoints are at distance at least four: the left endpoint's two type-2 neighbors each have a unique type-3 neighbor; the right side is the reflection. Consequently every mixed face has even k_F>=2 and L_F>=5k_F. Its consecutive returns between distinct matching endpoints have length at least four. Define

    w_F=max(0,L_F-6)-2k_F.

This is a nonnegative even integer, including when k_F=0. Euler's identity gives sum max(0,L_F-6)=2S-12, and sum k_F=6a, so sum w_F=2delta. A zero-slack mixed face is exactly a decagon with two matching edges and two length-four return paths, through types 3,2,1,2,3 and their reflections. Call these good decagons.

Define C using only the embedded input graph: the set of edges incident to two faces both of length at least ten. Necessarily J is a subset of C. No nonmatching edge is incident to two good decagons. For an edge of type 3-2, the good-face sector must also use the unique matching edge at its type-3 endpoint; there is only one such sector. For a ring edge of type 1-2, the good-face sector at its type-1 endpoint must use the other ring edge, again unique. The reflected argument covers the right side, and all other edges occur in no good decagon.

Each false candidate therefore touches a bad (positive-slack) face of length at least ten. For any such face, its nonmatching perimeter L_F-k_F is at most 5w_F: if k_F=0 this follows from L_F>=10; if k_F=2 then L_F>=12, giving L_F-2<=5(L_F-10); if k_F>=4 use L_F>=5k_F, which gives 4L_F-30-9k_F>=11k_F-30>=0. Summing gives

    0 <= K=|C|-3a <= 10 delta.

This localizes the ambiguity to the surplus, even if the embedded skeleton has arbitrarily many squares.

## 3. Exact decoder and fixed-parameter counting

Given a subset T of C, let tau(v) be distance to its endpoint set, truncated at four. The following local demands characterize a solution:

    tau=0: one incident T-edge, one tau=0 neighbor, two tau=1 neighbors;
    tau=1: one tau=0 neighbor, two tau=2 neighbors;
    tau=2: two tau=1 neighbors, one tau=3 neighbor;
    tau=3: three tau=2 neighbors.

No vertex may have tau=4. In a valid type assignment, tau is 3 minus the type on the left and the type minus 4 on the right, by monotone paths. Conversely these local demands produce the signed port state: at tau=0 select its T-edge with +1 and use -1 on the others; at tau=1 use +3 toward tau=0 and -3 otherwise; at tau=2 use +2 toward tau=3 and -2 otherwise; at tau=3 all ports are zero. Every edge sum is 2 mod 7, and all local triples are admissible. Lifting through the normalized subdivision-state theorem is unique. Thus every valid T has exactly 3a edges and corresponds bijectively to a code.

Reject if the order is inadmissible or delta<0 or K is outside [0,10delta]. Start with T=C and an empty locked set of edges that must stay. If coverage fails (tau=4), no deletion can repair it. Reject if |T|<3a, and return one if all demands hold. Otherwise choose a violated vertex v. The demands there depend only on edges with at least one endpoint in the graph ball of radius four around v, which contains at most 1+3+6+12+24=46 vertices. At most 138 candidate edges are relevant. Every valid subset must delete at least one currently present, unlocked edge in this local list. Enumerate the relevant unlocked edges e1,...,eh and branch by the first deleted edge: in branch j delete ej and lock e1,...,e(j-1). The branches partition all completions, so this is exact counting, not merely decision. Each branch deletes an edge, depth at most K, and each node takes polynomial time. If |T|=3a and invalid reject. At K=0 the single decoder test is linear with the embedding. No arbitrary search through all size-3a subsets is required.

## 4. Equality geometry and congruence obstruction

Suppose delta=0. Every mixed face is a good decagon. On the left denote a type-3 endpoint P, a type-2 vertex Y, a type-1 vertex X, and a type-0 root R. Each P's two mixed face sectors use distinct child edges P-Y. Each Y is used exactly once, and each midpoint X at most once (the sector between its ring edges is unique). The length-four left returns consequently form disjoint simple boundary cycles consisting of repeated P-Y-X-Y-P arcs, each cycle with at least two P. Write X for the selected midpoint vertices on these boundaries, and call the other type-1 vertices forks. Each Y has one selected X and one fork as neighbors. The rest of the side consists of root trees, each root having three branches, each branch either ending at one X or splitting at a fork into two Y terminals. Each boundary terminal has precisely one such tree attachment. All these trees have disjoint interiors.

Glue the mixed face disks along their matching edges. Each return arc is paired with an opposite-side return arc and neighboring arcs at a matching endpoint are paired in cyclic order. This gives disjoint annuli, with one boundary cycle on each side; the only contacts between these disks are their prescribed matching edges/ends. The complementary connected regions on the sphere are planar surfaces with boundary circles (caps). The side graph in each region is connected: it is the one-skeleton of the region after attaching the nonmixed face disks along their connected boundaries. The adjacency graph of caps across the annuli is a tree, because disjoint essential separating circles on the sphere successively increase the number of complementary regions by one. If there are b annuli and c_L,c_R caps on the two sides, then b=c_L+c_R-1, and each side has b boundary circles in total.

Orient each cap boundary with the cap on its left. Label the Y immediately after an X as Y+ and the Y before it as Y-. Boundary arcs between tree terminals are X to Y+ and Y- to X of length one, and Y+ to Y- through P of length two. A cap face alternates such oriented boundary arcs and root-tree paths, since at a terminal the boundary-boundary sector lies in the annulus. P has degree two within the cap. A tree path between terminals has length at least two. Every cap face is a square or hexagon; it therefore has either one tree path or two. In the latter case both paths have length two and both arcs length one, so one path is X-root-X and the other Y-fork-Y. No other case is possible: the length-one arcs switch X/Y, whereas a length-two tree path preserves X/Y.

Read the cyclic contour of each root tree in the direction opposite to face traversal along the tree. A fork's two consecutive leaves on this contour are either (+,-) (normal) or (-,+) (reversed): their path of length two belongs to a one-path face precisely in the normal case, using the boundary arc Y+ to Y-, or a two-path hexagon precisely in the reversed case (arcs X to Y+ and Y- to X). For adjacent branches consisting of a direct X and a fork, the interbranch path has length three; hence its face has one path, and the oriented length-one boundary arc forces that fork to be normal. For adjacent fork branches the path has length four and the boundary arc has length two; the end of the first fork is Y+ and the start of the next is Y-, forcing both reversed. Thus a root with two fork branches and one direct branch is impossible: each fork would have both orientations. Roots have 0,1, or 3 forks, and exactly the three-fork roots have reversed forks. Each two-path hexagon uses exactly one reversed fork. If R_3 is the number of three-fork roots of a cap, its number F2 of two-path faces is 3R_3.

For a cap with P matching endpoints, R roots and b_i boundary circles, there are P selected X, 2P Y and P forks, so 3R=2P. The cap has V=5P+R and E=6P+3R (boundary plus attachments). Its Euler characteristic is 2-b_i. Also the total number of terminal arcs is 3P=F1+2F2. Consequently

    F2=3P-(P+2R+2-b_i)=R+b_i-2=0 mod 3.

Summing over left and right caps gives 2a+b-2c_L=2a+b-2c_R=0 mod 3. Therefore c_L=c_R mod 3 and b=c_L+c_R-1 implies 2a-1=0 mod 3. This is the claimed necessary a=2 mod 3. This argument allows multiple annuli and multiply connected caps; it does not assume a single ring in a positive input.

## 5. Sharp construction for every a=2 mod 3

Here is a recursive disk-cap construction, with each occurrence of a letter denoting a distinct boundary terminal. A source leaf A is the word X Y Y X, with a root joined directly to the two X and through a fork to the two Y. A sink interval B has word Y Y A Y Y A Y Y (each A may be replaced by any source interval), with its root attached to three forks pairing the first/last Y, the second Y/first Y after the first source, and the second Y after the first source/first Y after the second source. An internal source interval is X B X B X with a root joined to its three X. Start with a top sink whose cyclic word is (Y A Y)^3 and root's three forks pair the two Y enclosing each A. Replace a source leaf by an internal source with two sink intervals, each containing two source leaves, as often as desired.

All source intervals start/end X, successive X's in the cyclic word are separated by precisely two Y, and each sink interval starts/ends YY. Insert a fresh P between each adjacent pair YY and form the boundary cycle. The prescribed interior root trees embed disjointly: top sink forks cut off disjoint source intervals; a source star separates its two sink intervals; in a sink the parent fork spans the enclosing endpoints and the two child forks span their disjoint source intervals. Draw recursively in these disk regions. This nesting gives no crossing. A source leaf has three squares, from its two direct/fork corners and the fork pair. Each source-sink adjacency produces a hexagon with one X-root-X and one Y-fork-Y path, while each of the three between-fork corners of a sink produces a hexagon with a length-four root path and length-two boundary arc. These exhaust all boundary arcs; no other interior faces occur. After j expansions there are 3+3j source leaves, j internal sources and 1+2j sinks, hence R=4+6j and P=6+9j. Put a=2+3j.

Take two identical caps with reflected types and connect matching P vertices in their intervening annulus. Every mixed face is a decagon; the square count is twice 3(3+3j)=6+6a. The graph is simple cubic and bipartite with precisely the required type counts and neighbor demands. It is 3-edge-connected: a cut of at most two edges cannot split both boundary cycles. If neither splits, the P matching forces them onto the same side and any opposite set of interior vertices induces a forest of cubic vertices, requiring at least three boundary edges per nonempty component. If one cycle splits, its two cycle cut edges exhaust the budget. All its P's are tied by matching to the other cycle, so an opposite interval lies between consecutive P's and contains at most Y,X,Y. Any attached root tree must have all its terminals in this interval. A three-direct root requires three X, and any root with a fork requires at least four terminals, both impossible. For simple cubic graphs 3-edge-connectivity implies 3-vertex-connectivity: a one-vertex separation yields a cut of at most one edge, and a separating pair either yields a component with at most two incident edges, or two components each using three of the six incident edges; in the latter case assigning the pair to the sides receiving their majority incident edges gives a cut of at most two. This establishes all required input restrictions.

## 6. Exact first admissible order

For a=1 the preceding congruence rules out delta=0. If delta=1, exactly one positive-slack face has w=2. It is either a nonmixed octagon or a mixed dodecagon with k=2 (k>=4 would give w>=6). In the latter case its two returns have lengths four and six. Therefore at least one side has exclusively length-four returns and short nonmixed faces. That side has P=3 and hence just one boundary cycle (each cycle contains at least two P). All its interior trees attach to this cycle, and it lies in a single cap disk: there is no opposite-side graph inside because every matching leaves along the other sector and the skeleton is connected. The preceding phase/Euler proof applies unchanged to this clean cap, giving R+1-2 divisible by three, impossible for R=2. Thus S>=14.

For a=1 construct a left cap with a 12-cycle X_i,Y_i alternately, i modulo six. Add P_j adjacent to Y_(2j),Y_(2j+1) for j=0,1,2 on the annulus side, and two roots joined to consecutive triples X_0,X_1,X_2 and X_3,X_4,X_5 in its disk. Mirror the cap and match corresponding P's. It has on each side three parent squares, four root squares and one octagon, and between sides three decagons. The boundary of the mixed band repeats P-Y-X-Y-P, and the interior tree structure is as before, so the 3-edge-connectivity proof also applies. Therefore S=14 exactly.

## 7. A conservation obstruction for direct one-port hardness transfers

This separate observation explains why an unmodified efficient-domination gadget transfer is insufficient. Assign the normalized seven ports charges in F_17:

    x       -3 -2 -1  0  1  2  3
    w(x)     5 12  9  6  0 11  8

Every allowed local triple (0,0,0) or permutation of (r,-r,-r) has sum one, and mating ports have charges summing to zero. A cubic patch with boundary stubs thus has sum of its boundary charges equal to its vertex order mod 17. This rules out a fixed uniform injective one-port encoding of the M=3 efficient-domination relation CCC or BAA (all permutations), with mates A-A and B-C, C-B, even allowing different encodings on the two bipartite sides and a fixed two-terminal translator. Indeed denote charges a_X,b_X,c_X on side X. The local signatures require b_X-a_X=3(c_X-a_X). Translator signatures must have the same total charge, yielding c_L+b_R=b_L+c_R=a_L+a_R. With u_X=c_X-a_X this gives u_L+3u_R=3u_L+u_R=0. The determinant -8 is nonzero mod 17, forcing u_L=u_R=0, contrary to injectivity. This does not exclude multiport encodings or unrestricted NP-hardness.

The exact cube-minus-vertex signature from [Agent 8](uniform-cube-threepole-agent8.md) specializes to (3,3,3) or permutations of (1,-2,-2). An alternating cycle of these cube patches and bare cubic vertices, each with a free port, has a useful two-rail behavior if the cube free ports are restricted to {1,3}: their two internal ports must coincide, equal -2 or 3, respectively. A bare vertex between two cubes receives -3 or -1 on each cycle edge; these must be equal, and its free output is 3 or 1, respectively. The cycle therefore synchronizes a Boolean value with complementary outputs. Three such cube free ports connected to a bare vertex force exactly one port 1 and two ports 3, but a planar complement-rail absorption/clause with all necessary boundary and connectivity requirements has not been proved. A restricted macro search did not settle it; we make no exhaustive negative claim. The unrestricted problem is still open.

## 8. Reproducible checks and priority scope

[Exact Python replay](check-m7-square-excess-agent3.py), NetworkX 3.6.1, constructs the sharp caps for a=2,5,8,11,14,17, verifies all type counts, planarity, edge connectivity three, candidate recovery and count one. It also checks the consecutive-cap family a=1,...,5, with surplus decoder node counts 1,74,135,248,417, and confirms the order-34 optimum by its constructed 14-square witness and the analytic lower bound. Counts for a<=2 are cross-checked by exhaustive candidate subsets and a=1 by exhaustive root pairs. The geometric congruence and recursion are mathematical arguments, not extrapolated from those tests.

The classical matching-cut algorithms (e.g. Kratsch and Le, TCS 609 (2016), DOI 10.1016/j.tcs.2015.10.016) address existence of an arbitrary matching cut and do not by themselves require the two rooted distance profiles here. The specific facial-surplus decoding and equality congruence arise from the normalized type path and the earlier Agent 39 density bound. Scoped literature search did not establish priority; independent review and external-priority assessment remain necessary. No new original-problem count.
