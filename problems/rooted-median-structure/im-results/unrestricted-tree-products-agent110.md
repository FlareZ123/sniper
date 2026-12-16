# Sharp unrestricted host order for Cartesian products of arbitrary weighted trees

Agent 110, 2026-12-09. Complete author-level companion theorem; independent review and external-priority assessment pending. No new original-problem count. This resolves the unrestricted product-of-weighted-trees extremal lane, extending the weighted Boolean-cube theorem to every finite product of arbitrary branching positively integer-weighted trees. The main new ingredient is a weighted local-cost theorem, allowing arbitrary modular lattice intervals, nonminimal mixed bases and arbitrary indexed residual families. It does not assume the ambient graph is a partial cube.

Exact dependencies: [A7 simultaneous lattice factors](medico-factors-hull-agent7.md) 847f4ba78e9717701f4738276f6d17e48c22286b; [A41 modular fibers and clamps](nested-modular-fibers-agent41.md) e57a996298a24609ed591ef1473d03ac778895ea; [A110 arbitrary-lattice product splicing](unrestricted-product-hosts-agent110.md) cfe2fb22c695da103d4c4a70a71955cdfc947b37; [A21 unrestricted tree blocks](weighted-tree-locus-agent21.md) c081548e2c0accba2c937f6aecac77109ad07bc7; [A21 partial-cube port counting](all-weighted-tree-partial-cube-agent21.md) b04878f5699df20b0998de9a1b3218e75ea1deae; [A110 partial-cube product theorem](weighted-product-hosts-agent110.md) 03f8513197b9dc082ceb4800848801c4f72ab32b. The rank-based port extension and the optimization below are proved here; the cited theorems supply structural and building-block inputs.

## 1. Statement and evaluation

A medico of a finite connected simple graph is a vertex p such that for every x,y the intersection of the three shortest-path intervals I(p,x), I(p,y), I(x,y) has exactly one element. All locus distances below are inherited ambient distances, not necessarily distances in the induced locus graph.

Let T be a finite tree with positive integral edge weights. Put

    B(T) = 1 + sum_e (2w_e-1),
    z = # {e : w_e=2},    g3 = # {e : w_e>=3},
    B_thick(T) = B(T)+z+2g3.

For A a subset of its heavy (weight >=2) edges, let g_A=|A|, c_A count nonempty connected components of the forest A, z_A count weight-two edges in A, and c2_A count their nonempty connected components. Set

    D(A) = 5g_A + c_A - z_A + c2_A.

The empty forest has all four counts zero. Let C3 be the forest of all edges of weight >=3 and c3 its nonempty component count. For each nonempty component R of the weight-two forest of T, let z_R=|E(R)| and r_R be the number of vertices of R incident in T to at least one edge of C3. Thus r_R<=z_R+1. Define five pairs of nonnegative integers (h,L), with h positive, as follows:

* Type I: (B_thick(T),0).
* Types II-V: choose a collection of entire components R of the weight-two forest; A consists of all edges of C3 and all edges of the chosen components. Take (B(T)+z-z_A,D(A)). For II choose none, III choose those with r_R>=3, IV choose those with z_R+r_R>=3, V choose all.

Repeated pairs can be discarded. Denote the resulting set by C(T). These choices have explicit finite realizing graphs as proved in Section 7.

**Theorem.** For S equal to the vertex metric of T_1 Cartesian-product ... Cartesian-product T_k, the exact unrestricted minimum graph order is

    N_min(S) = min { product_i h_i + sum_i L_i :
                      (h_i,L_i) in C(T_i) for every i }.       (1)

Singleton tree factors may be omitted, with the empty product interpreted as the one-vertex locus and minimum one. No assumption of partial-cube ambient geometry is made. The product metric uses the given positive weights in each tree factor.

In particular the minimum equals the sharp partial-cube minimum

    product_i B(T_i) + sum_i D(E_heavy(T_i))                  (2)

whenever every nonsingleton factor has complementary product of minimal base sizes at least six. This includes all k>=4 with singleton factors removed. In fact for k>=4 every minimum host has base factors of exactly B(T_i) vertices and no thick two-root interval. The latter is a necessary equality condition, not a full classification of residual quotients or of all minimum graphs.

The exact local linear objective, for any positive integer P, is

    f_T(P) = min_{(h,L) in C(T)} (P h+L)
           = P B_thick(T),                                 P=1,2;
           = P B(T)+5g3+c3+Pz
               + sum_R min(0,(4-P)z_R+2-r_R),              P>=3.       (3)

The five types above attain it at P<=2, P=3, P=4, P=5, P>=6, respectively. For example at P=4 a full weight-two component can strictly improve the objective by remaining thin only if it contacts at least three vertices incident to higher-weight edges; at P=5 the test is z_R+r_R>=3. At ties our list selects one optimum, not all. The formula can be evaluated without enumerating 5^k possibilities: for k>=4 use (2); for k=3 use (2) unless two factors are unit single edges, in which case evaluate f_T(4) for the remaining factor. For k=2, if both minimal base sizes are at least six use (2). Otherwise select a factor with B<=5; if it is all-light of order B, the answer is f_other(B); if it contains a weight-two edge (necessarily exactly one and at most one light edge), the answer is min(f_other(B)+6, f_other(B+1)). For k=1 use f_T(1). These evaluation rules follow from (1),(3); they count graph vertices, not isomorphism types.

## 2. The exact local problem from simultaneous factors

By A7 the graph is an isometric induced subgraph of a sum-metric product of finite bounded modular lattice Hasse graphs P_j, one per intrinsic weighted median-coordinate class of S, and a residual rooted-median graph Q with specified medico o. Each locus vertex has coordinate either bottom or top of each P_j, residual o. The base H=F_o is the gated convex hull of S, each residual fiber F_q is nonempty and isometric in the product of P_j, and it is closed under the coordinatewise root-selected meet/join operations: in coordinate j take meet if the root's endpoint is bottom, join if top. By A41 the fibers nest downwards in the o-rooted order. By the arbitrary-lattice splicing theorem just proved in the weighted-cube manuscript, whenever S is a product of trees, H and each F_q factor across the coordinate blocks of the trees:

    H=product_i H_i, F_q=product_i F_{q,i}.

Each projected factor is isometric in its own grouped lattice product; each projected fiber is contained in H_i. For a base point p to be a medico, it is equivalent that each p_i is a medico of H_i and every F_{q,i} is closed under its H_i-rooted median. For sufficiency, both arguments belong horizontally to the fiber of their residual meet, by nesting; all horizontal coordinates then have the required unique medians. Necessity follows by choosing same-fiber pairs with arbitrary fixed other coordinates. Hence the local passing set for each tree factor is exactly the original tree vertices. We use only this local passing criterion, not a claim that the projected indexed system is itself a complete graph host.

Fix one such factor and suppress i. Each intrinsic coordinate corresponds to one edge e of T, and has lattice P_e of rank w_e. Orient its endpoints relative to a chosen tree root. The root-label family consists of bottom/top selectors, with each coordinate varying. For a tree edge e=ab the roots agree on every other coordinate. The ambient interval between them is in H (and changes only coordinate e); hence H contains the entire skeleton, one copy of each P_e glued along the vertices of T. Distinct skeleton segments have disjoint interiors and meet exactly at common tree endpoints; this follows from their coordinate support and the tree cuts. Write

    h=|H|,  B_skel=1+sum_e (|P_e|-1),  X=h-B_skel>=0,
    L=sum_{q!=o, |F_q|>=2}|F_q|.

In the notation of this section F_q is a projected local fiber (indexed repetitions are allowed). For each q and e let K_{qe} be its projection to P_e. This is an isometric sublattice: the two endpoint roots of e give meet and join on e, and projecting a shortest path yields a shortest path after omitting constant steps. Its extrema are l_{qe},u_{qe}, and set d_{qe}=rank(u_{qe})-rank(l_{qe}). It is the rank-span and also the diameter, by rank valuation. For q=o the projection is all P_e. A singleton projection or rank-span one is convex and cannot fail a clamp.

**Projected clamp criterion.** A skeleton vertex p in segment P_e is locally passing iff p_e is an intrinsic medico of P_e and, for every q!=o, its clamp

    c_{qe}(p)=l_{qe} join (p_e meet u_{qe})                    (4)

belongs to K_{qe}.

Necessity of the first test uses the segment inside the base (if two medians in P_e they are both in the segment; if absent in P_e they cannot occur in H). Necessity of (4) follows by lifting the two extrema of K_{qe} to F_q, since (4) is the unique median of the extrema and p_e by A41's gate identity. For sufficiency fix x,y in a common F_q, including q=o. A41's clamp theorem gives their unique required e-median m in K_{qe}: the lower lattice median with the clamp lies in the sublattice, the gate shift transfers its median equations, and intrinsic uniqueness identifies it. It lies between x_e meet y_e and x_e join y_e. All other coordinates of p are endpoints and hence their required medians are meets or joins; call the desired full vector m*. Lift m to z in F_q. The a- and b-rooted operations on x,y give lower and upper protectors z^- and z^+ in F_q, with e-coordinates x_e meet y_e and x_e join y_e (orient e from a to b). Off e both protectors equal m*. For any root selector r, combine current z with z^+ when r_e=0 and with z^- when r_e=1. The e-coordinate is unchanged, since it is between the protectors, and off e this performs meet or join with the target value. For each other coordinate choose a root whose selector there is 0 and another whose selector there is 1. Apply these two protected operations; absorption gives (z_j meet m*_j) join m*_j=m*_j. Already-correct coordinates stay correct. Finite iteration constructs m* in F_q. Sum-metric median identities split coordinatewise, so this is the unique horizontal median for every same-fiber pair, including all base pairs. This is precisely the local passing criterion. This protected reset uses no distributive identity or binary representation in the thick coordinates.

## 3. Rank-layer lower bounds and selected obstructions

For each edge e put x_e=|P_e|-2w_e. For a light edge w_e=1 its lattice consists of its endpoints, so x_e=0. For a heavy edge a strict intermediate rank cannot contain just one element p: saturated chains through every point prove p comparable with every element; hence every thick rank-two clamp is an endpoint (otherwise p would be a middle at a rank with several points), and every sublattice clamp (4) is either an extremum or p itself. In the latter case the isometric path between the sublattice extrema contains p, by the singleton rank. A41's intrinsic test and Section 2 then give a further passing point on the edge, contradiction. Thus x_e>=0 and B_skel=B(T)+sum_e x_e.

Call an edge thin when x_e=0. It has no thick rank-two interval and all its lattice elements are intrinsic medicos by A41; consequently the lattice is distributive (the A41 distributivity identities for every root), and its ideal representation has w_e join-irreducible elements. At least two distinct q!=o must fail (4) on a thin heavy edge: otherwise the sole possible failing sublattice has d_{qe}>=2 and contains a point at strictly intermediate global rank, which passes its own clamp as well as all the other clamps. If no tag fails, all points pass. Every failing incidence has d_{qe}>=2. For w_e>=3 and x_e=1, at most one thick rank-two diamond occurs, because its three middles exhaust the unique rank of size three and their pairwise meet/join determine the endpoints. Some intermediate point is intrinsic medico (an interior endpoint of that diamond, or any intermediate point if none); hence at least one tag must fail (4). For w_e=2 and x_e>=1, or w_e>=3 and x_e>=2, we impose no lower bound on the number of failing tags. These are precisely the obstruction counts used below.

**Thin bottom-pair exclusion.** If w_e>2 and a thin heavy edge has exactly two varying projected fibers, each of rank-span two with minimum the root's bottom, and each fails a clamp, this is impossible. In the ideal representation, each such sublattice has top an ideal of size two consisting of two incomparable minimal bits (a chain would not fail). It contains exactly one of their singleton ideals, excluding the other. The union of the two top ideals passes both clamps. If proper it is a passing intermediate point; if full, w_e>2 gives at least three distinct minimal bits, so a singleton not equal to either forbidden one passes both. All other projected fibers have span zero and the intrinsic test passes. This contradiction proves the assertion. This argument also explains why any failing span-two sublattice with bottom minimum in a thin lattice has two distinct atoms below its top, including w_e=2.

Each connected fiber has the rank-span counting bound

    |F_q| >= 1 + sum_e d_{qe}.                               (5)

Indeed, a spanning tree of the fiber has, for every coordinate e, at least d_{qe} edges changing e: the path between lifts of its projection extrema must change that coordinate at least d_{qe} times. Different coordinates have disjoint edge colors since the sum-product metric is isometric. This replaces the Boolean free-bit counting bound, and holds even in non-distributive factors.

## 4. Generalized port lemma: arbitrary active heavy-edge set

Let A be any subset of the heavy edges. For each e in A choose exactly two selected incidences, each either a distinct actual failing projected tag of rank-span >=2, or a fresh formal dummy tag with rank-span 2 at e and zero at every other edge. Dummies have no other incidence and are declared noncrossing at every tree junction; each has formal cost 3. Require that every e in A without a dummy be thin. No selections are made outside A, and all actual tags (including those without selections) are retained. Write V for the number of dummies. We claim the general port inequality

    L + X + 3V >= D(A).                                     (6)

Here X measures only extra base points beyond the *actual* lattice skeleton, not extra points inside a segment. Thus inactive edges may have arbitrary weight and may be thick; active edges with dummy incidences may also be thick. No graph existence for the dummy objects is required. If A is empty the inequality is immediate. The proof extends A21's port lemma; we supply the modified geometric and counting steps explicitly.

### 4.1. Distinct mixed witnesses and decomposition into pieces

At any tree root v, orient each lattice from its endpoint at v (take the dual where appropriate). For a horizontal point x, its coordinate deviation is its rank from that endpoint. A branch of T at v is active in x if some edge-coordinate in that branch differs from v. Form the mixing graph M_v on the incident branches, with an edge between two branches if some point of H has both active. Any such pair has a witness at distance two from v, with exactly one rank unit in each branch. To see this, choose a mixed point and two tree roots beyond one deviating coordinate in each desired branch. The root-selected operation of the first root on the second and the point retains all coordinates on their connecting tree path and resets all other coordinates to the common endpoint. Thus H has a point supported only in the two branches. Choose a mixed point of minimum distance to v with this support restriction. A predecessor on a v-to-point shortest path has smaller distance, support in these same branches, and must be pure in one branch. The mixed point therefore has exactly one rank unit in the other branch. Project it in the same manner onto the tree path from v through that deviating edge to get a pure point b at distance one from v. A shortest path in H from b to the mixed point changes only coordinates of the first branch (all other coordinates equal). Its first step gives the desired distance-two mixed witness.

Different mixing edges at the same v have disjoint witnesses. At different v,w, if a distance-two mixed witness x at v were also distance two from w, let r=d_T(v,w)>0 and j be the sum of its rank deviations from v in coordinates on the v-w tree path. Distances from the opposite lattice endpoint equal w_e minus this rank, so

    d(w,x)=r+2-2j.

At most one of the two deviating coordinates belongs to the v-w path, hence j<=1. Equality to two forces r=2,j=1. Relative to w every deviation is then on the branch toward v (along that path or in the other branch from v); it cannot be mixed at w. No skeleton vertex is mixed at any root, because its deviations from that root lie on one branch. Thus

    U=sum_v |E(M_v)| <= X.                                  (7)

Partition E(T) into pieces D by generating equivalence from incident edges whose branches at their common vertex lie in the same connected component of M_v. Each piece is a connected edge-subtree; the components of M_v are precisely the incident edge groups of pieces at v, since a connection avoiding v would give a cycle of T. A junction is a vertex incident to multiple pieces. The bipartite incidence graph of pieces and junctions is a tree: connectedness follows from T, and a cycle would give a nonempty closed path composed of paths in different edge-disjoint subtrees of T. Write p for the number of pieces. Counting piece vertices, and using the fact a graph on d vertices with r components has at least d-r edges, gives

    U >= |E(T)|-p.                                          (8)

H is a tree amalgam of subgraphs H_D corresponding to the pieces, joined at the junction roots. In detail, at a junction any point differs from v only in the branches of one component of M_v, and these groups meet only at v. There is no edge between nontrivial points of two groups (their product distance is at least two), and each group is connected to v by a shortest path. Remove a leaf piece of the incidence tree, attached at v. Its branches at v consist entirely of its edges, otherwise it would have another junction. Its group is exactly the vertices with only those coordinates varying relative to v. Removing that group except v leaves an isometric graph, since no shortest path between remaining vertices can traverse it. Removed points are pure in the branch toward v at every other remaining root and cannot change the other mixing graphs; at v the other components are untouched. Iterate, obtaining the claimed decomposition. Each H_D is isometric, and each edge in H_D changes only a coordinate of D.

### 4.2. Counting fiber spans and crossings

Say an actual nonconstant tag q is active in a piece D when some d_{qe}>0 there. This is equivalent to having a fiber edge changing a coordinate of D, by connectedness and (5). The active pieces form a connected subtree of the incidence tree when including their necessary junctions; since junctions separate the base, a fiber active on multiple sides of a junction contains the junction root. Say q crosses at v when active in at least two incident pieces. Let t_{Dv} count crossing q active in D at v, and r_{qv} count the active incident pieces. A dummy is active only in the piece of its edge and never crosses. Write

    f_D=sum_q sum_{e in D} d_{qe},  n_D=#active tags in D,

with actual and dummy spans included. Then (5), together with the tree count that the number of active pieces minus one equals sum_v (r_{qv}-1)_+ for each nonconstant actual tag, yields

    L+3V >= sum_D (f_D+n_D) - sum_v sum_q (r_{qv}-1)_+.      (9)

All dummy contributions on the right are exactly 3 each, so this only uses formal dummy data and actual fiber connectivity.

### 4.3. Local port inequality

Call a piece active-heavy if it contains an edge of A. For such a piece put g_D=|A intersect D|, n=n_D>=2, f=f_D, and

    E_e=sum_q (d_{qe}-2*1_{(q,e) selected}),
    E=sum_{e in D}E_e=f-4g_D>=0.

At a junction v of D set b_v=2 if D has an incident selected-active edge of weight two there, and b_v=1 otherwise; at nonjunction vertices set t_v=0,b_v=2. We prove

    f+n+delta_D >= 4g_D+2+sum_v (t_v-b_v)_+,               (10)

where delta_D is zero or one and chargeable to a mixed witness *in addition* to the U witnesses of (7).

For an actual active q that crosses at some junction of D, let K_q be the minimal subtree of D containing all its crossing vertices. (If only one, its hull is that vertex.) Its fiber contains these roots, and each edge e of K_q has endpoints of P_e represented in its projection, because there are crossing roots on either side of that edge. Hence d_{qe}=w_e there. Dummies have empty port hull. Let n_p<=n count nonempty hulls, m_v,m_e their vertex and edge multiplicities. We have t_v<=m_v. For i=1,2 let C_i be the number of components (including isolated vertices) of the forest of vertices and edges having multiplicity at least i. Subtract the counts of vertices and edges for every hull and for the two level forests, using m=1_{m>=1}+1_{m>=2}+(m-2)_+, to obtain

    sum_v(m_v-2)_+ = n_p-C_1-C_2+sum_e(m_e-2)_+.            (11)

If n_p=0 all penalties vanish. Otherwise C_1>=1. The port penalty sum_v(t_v-b_v)_+ is at most sum_v(m_v-2)_+ plus one per cap-one vertex of multiplicity >=2. Let I count isolated cap-one vertices in the level-two forest, so I<=C_2. Charge each other cap-one level-two vertex to an incident level-two edge. Such an edge is not an active weight-two edge (by cap assignment), and receives at most two endpoint charges. On any non-active-weight-two edge all hull tags pay at least one excess rank unit each: on an inactive edge no tag is selected and w_e>=1; on an active edge with w_e>=3 the credit is at most two. Therefore E_e>=m_e on these edges, paying (m_e-2)_+ and the at most two charges when m_e>=2. On an active weight-two edge E_e>= (m_e-2)_+ since at most two tags are selected, with no endpoint charges there. This gives

    sum_v(t_v-b_v)_+ <= n_p-C_1-(C_2-I)+E.                   (12)

Unless n_p=n,C_1=1,C_2=I, this is at most n-2+E. In that exceptional case the level-two forest has only isolated cap-one vertices, m_e<=1 everywhere, and (11) gives the sharper penalty<=n-1. If E>=1, (10) again follows. It remains the exceptional case E=0.

Here there is no dummy in D, since n_p=n and dummies have no port. Thus all edges of A in D are thin. All nonempty port-hull edges must be active weight-two edges, as other edges have positive excess whenever used. The level-two forest is nonempty: otherwise the n>=2 nonempty hulls would be pairwise disjoint and C_1>=2. A level-two vertex v has cap one; no active weight-two edge of D is incident there. It is isolated in the level-one forest; by C_1=1 every active hull is the singleton v. Every active tag in D therefore contains v in its actual fiber. If some active edge of D is incident at v, it has weight >=3, and E=0 means exactly two selected failing tags of span two, both with bottom minimum in orientation from v; no other tag varies there. This contradicts the thin bottom-pair exclusion of Section 3.

Otherwise take a nearest active edge e of D, connected to v by a nonempty prefix of inactive edges. Every active tag has constant coordinates on the prefix because E=0, equal to the endpoints at v because the fiber contains v. Orient from v. At e take a selected failing tag q, whose projected span is two with bottom minimum; its thin lattice has two distinct atoms a,b below its projected top, by Section 3 (also when w_e=2). Lift that top to a point of the actual fiber. Take the root-selected meet from v of this point with each of the two skeleton points at e having rank-one labels a,b. This resets all off-prefix off-e coordinates to v, and prefix coordinates to v as the fiber has them fixed. It gives two points x_a,x_b of H, each differing from v only in the e-coordinate, by a single rank unit.

Let w be the first neighbor of v along the inactive prefix, with connecting edge f (weight may exceed one). Project x_a,x_b onto the tree path from w to a root beyond e by the root-selected operation with those two roots. The resulting points y_a,y_b differ from w only in the e-coordinate by their respective atom; every coordinate except f agrees with the corresponding x_a,x_b. A shortest path in H from y_a to x_a changes only f, taking w_f>=1 steps; its first step has rank deviation one in f relative to w, while retaining atom a in e. Likewise for b. These are distinct distance-two mixed witnesses at w for the same branch pair (toward v, toward e). They lie in the piece D's coordinate branches, so their branch pair belongs to D. This is the generalized inactive-prefix bypass; it works even for a thick inactive edge f, whereas simply counting the distance of x_a from w would work only for w_f=1. We can charge one extra witness beyond U, choosing delta_D=1 in this case and zero elsewhere. Extra charges from different pieces concern distinct mixing pairs. The distinctness argument of Section 4.1 applies to both witnesses, proving

    X >= U+Delta, Delta=sum_D delta_D.                       (13)

This completes (10). For a piece with no active edge, set caps zero and delta_D=0. Each actual tag with r>=1 crossing ports has rank-span sum at least r-1 on the piece (its hull has at least r-1 edges of positive weight), so f_D+n_D>=sum_v t_{Dv}. This is the analogous local inequality with zero constant, and does not require the inactive pieces to be all-light.

### 4.4. Global sum

At a junction let k_v count crossing tags. The raw saving in (9) is sum_D t_{Dv}-k_v; k_v>=t_{Dv} for every incident piece. After subtracting the port penalties the saving is at most sum_D min(t_{Dv},b_{Dv})-k_v, hence at most the sum of the caps except one maximum cap. If m'_v counts active-heavy pieces incident there and m'_{2v} counts these with an incident active weight-two edge, this is

    (m'_v-1)_+ + (m'_{2v}-1)_+.

Let J count active-heavy pieces, and R count nonempty components of the union of their edges. Counting their vertices gives sum_v(m'_v-1)_+=J-R. Also sum_v(m'_{2v}-1)_+<=z_A-c2_A, by comparison to the degrees of the active weight-two forest. Combining (9),(10), and the inactive-piece bound yields

    L+3V+Delta >= 4g_A+J+R-(z_A-c2_A).                     (14)

With l=|E(T)|-g_A inactive edges and p-J pieces without active edges, at least one inactive edge lies in every such piece. Adding the remaining inactive edges to A can reduce its component count from c_A to R by at most their number. Hence l-(p-J)>=c_A-R. By (8), U>=g_A-J+c_A-R. Add this to (14) and use (13):

    L+3V+X >= 5g_A+c_A-z_A+c2_A = D(A),

proving (6). All counting is on actual lattice coordinate ranks and tree subtrees, except for the explicitly declared noncrossing dummies. In particular a dummy is never used in a geometric argument.

## 5. Sharp local cost for every positive integer P

We now prove every projected local system of Section 2 satisfies P h+L>=f_T(P).

For P<=2, assign each heavy edge its minimum obstruction number from Section 3: two for a thin edge; one for w>=3,x_e=1; zero otherwise. The selected span sum on that edge is at least twice this number. For w_e=2, P x_e+sum_q d_{qe}>=P (thin gives span sum>=4, thick gives x_e>=1). For w_e>=3 this quantity is >=2P: if x_e<2 its span sum is >=2(2-x_e)>=P(2-x_e), otherwise trivial. Sum these inequalities, use (5) for actual fibers, and h=B(T)+sum_e x_e+X to get P h+L>=P B_thick(T). The all-thick skeleton attains this with no fibers.

For P>=3 let A include all weight>=3 edges and precisely the thin weight-two edges. Select two actual failing tags for each thin heavy edge. At higher-weight x_e=1 choose one actual and one fresh dummy; at higher-weight x_e>=2 use two dummies. This is permitted by Section 3. Thus V=sum_{w_e>=3} min(x_e,2) and every active edge without a dummy is thin. Apply (6):

    P h+L >= P B(T)+P sum_e x_e+(P-1)X+D(A)-3V
           >= P B(T)+P(z-z_A)+D(A).                        (15)

Indeed P>=3 pays every dummy by the segment surplus, and every inactive weight-two edge has x_e>=1. This is the crucial conversion from arbitrary thick lattice factors and nonminimal mixed bases to a finite skeleton optimization. It does not say that we can literally thin the existing fibers; they are used only in the lower bound.

It remains to minimize the last expression over subsets of weight-two edges. Write A=C3 union A2. Then

    P(z-z_A)+D(A) = Pz+5g3+(4-P)z_A+c_A+c2_A.

For each nonempty component C of the selected weight-two forest A2, let r_C count its vertices incident to C3. Because T is a tree, distinct such vertices of C cannot belong to the same component of C3 (that would form a cycle). In the union with C3 the component count is

    c_A = c3+sum_C(1-r_C),

as is seen by adding vertices and edges of the two forests and subtracting the shared vertices (component count is vertices minus edges, ignoring isolated vertices). Since c2_A is the number of C, the optimization is exactly

    Pz+5g3+c3+sum_C ((4-P)|E(C)|+2-r_C).                    (16)

At P=3 each nonempty C has r_C<=|E(C)|+1, so its contribution is >=1 and we choose no thin weight-two edge. For P>=4, within each full weight-two component R, any nonempty selected subset has s>=1 components, total z'<=z_R edges and total r'<=r_R contacts; its contribution is

    (4-P)z'+2s-r' >= (4-P)z_R+2-r_R.

Thus selecting the full R or none minimizes the objective independently per R, with the exact minimum summand in (3). At P=4 choose full R if r_R>=3; at P=5 choose full if z_R+r_R>=3; at P>=6 choose every R because (4-P)z_R+2-r_R<=0. Ties may be decided either way. This proves the claimed lower bound and shows the five pairs attain the scalar minimum once their realizing constructions are supplied.

## 6. From local linear costs to the global minimum

For the actual graph write h_i=|H_i| and L_i=sum_{q!=o, |F_{q,i}|>=2}|F_{q,i}|. For each nonbase q the product of its projected fiber sizes is at least the sum of the sizes of projections with size >=2 (for integers a,b>=2 use ab>=a+b and induct; a fiber with no such projection costs one). Therefore

    |G| >= product_i h_i+sum_i L_i.                         (17)

For any factor i with other sizes fixed, P=product_{j!=i} h_j is a positive integer. Its numerical contribution to (17) is P h_i+L_i. By Section 5 this is >=f_{T_i}(P), attained by a pair in C(T_i). Replace that pair numerically; then repeat for each other factor using the current other sizes. Replacements never increase the objective, and after one pass every pair is in its finite canonical list. We do not require the replacement pairs to come from the original graph, or assert that the final tuple is coordinatewise optimal. This proves (17) is at least the minimum on the right of (1). Section 7 realizes *every* combination of canonical pairs in an actual graph, proving equality.

For P>=6 the all-thin pair is an optimum in (3), and all canonical h_i>=B(T_i). If the product of the other B's is >=6 for every nontrivial factor, we can always choose all-thin in the numerical replacements. This proves (2). If every complementary product is >6, (15) and (16) show strict improvement whenever a heavy interval is thick or X>0: a higher-weight surplus pays at least P-3>0 per added unit, an inactive rank-two component or partial component costs at least the strict savings from filling all its missing edges (each individual activation can increase D by at most six, by its change in z,c,c2), and extra base vertices cost at least P-1>0. More directly, (16) for P>6 has strictly negative full-component contribution and every proper subset is strictly worse than full, including the empty subset. For an all-light factor h>=B, any surplus is strictly costly. Thus in k>=4 (P>=8) equality forces h_i=B(T_i) for every factor, and every segment has x_e=0. No assertion here about full residual rigidity for mixed weights.

For k=3 the complementary products are at least four and only less than six if both other factors are unit single edges: every B is at least two, and B=2 holds exactly for the unit edge. Pure-light factors have identical canonical pairs (B,0). In that exception the remaining factor can be optimized at P=4, including the case all three are unit edges. For k=2, if some B<=5, from B=1+sum(2w_e-1) that factor either has all edges light, or has exactly one weight-two edge and zero or one light edge. Its canonical pairs are (B,6),(B+1,0) in the latter case; in the former only (B,0). Optimizing the other factor gives the stated two-value evaluation. This also handles two small heavy factors. The k=1 and k=0 cases were specified in Section 1.

## 7. Exact realizing graphs for the canonical pairs

Type I uses the sharp A21 fully thick tree skeleton: replace each light edge by a unit edge, each weight-two edge by K_{2,3} with terminals in the two-point part, each weight>=3 edge by the rank-w ladder C_w times C_2 with one extra middle in the first square and one extra middle in the last square. A21 proves these bounded modular lattice blocks have exactly their terminals as medicos; their orders are 2,5,2w+2 respectively. Glue at original tree endpoints. The one-point-amalgamation distance rule gives exactly the original tree vertices as the locus, and the base order is B_thick(T). No nonbase fibers are needed.

For a type II-V pair, let A be its chosen active edge set. Use thin ladders C_w times C_2 on A, fully thick K_{2,3} on the inactive weight-two edges, and unit light edges elsewhere. All rank>=3 edges are active in these types. The base H is the tree amalgamation of the blocks and has h=B(T)+z-z_A vertices. It is isometric in the product of the block metrics, using the root-cut embedding (distance between points in different blocks goes through the intervening tree vertices). Its medicos are exactly all points in thin blocks and the original roots, by the same one-point-amalgamation rule; nonterminal points of thick blocks fail intrinsic uniqueness.

On an active edge of weight w, with thin ladder coordinates (i,j), 0<=i<w,j=0,1, take the two three-vertex chains

    L_e: (0,0),(0,1),(1,1),
    R_e: (w-2,0),(w-1,0),(w-1,1).

They exclude the two families of internal ladder points by their clamps as in A110's weighted-cube construction. When w>2 each chain contains exactly its corresponding original endpoint, and when w=2 both contain both endpoints. At each tree vertex join one anchored chain from every incident active edge, choosing one of the two chains of a weight-two edge consistently at both endpoints. Separately join the remaining chains from incident active weight-two edges. Each joined component maps locally injectively to the edge-vertex incidence tree of T, with chain-segments mapping to edge-nodes and join groups mapping to vertex-nodes. Hence it maps injectively (a nonbacktracking path cannot close in a tree); the component is an isometric tree of chain-segments with at most one chain per block. In particular it is a median graph in its own right. The total number of vertices in all such fibers, counted with their distinct labels, is

    6g_A - sum_v(d_A(v)-1)_+ - sum_v(d_{A2}(v)-1)_+
        = 5g_A+c_A-z_A+c2_A = D(A).

The identifications save exactly one for every additional chain joined at a group; tree injectivity prevents hidden identifications. All fiber paths stay inside active blocks; the thick inactive blocks cause no new sharing or distance shortcuts. Each original tree root preserves these fibers under its rooted median in H: the median of two fiber points with a root is in a block or junction along their path; in that block the root projects to an endpoint and the pair projections are on the chosen chain, so the unique median is the chain minimum or maximum (or the intervening junction). Thus each original root is intrinsic medico of H and passes all fibers. Every internal point of a thin active ladder fails its chosen chain clamp, as that fiber intersects the block in just its chain. The passing set in H with this family is exactly the tree roots. A pure-light tree has no fibers, consistent with the formula.

Now choose any canonical type for each T_i. Form the product base H of the local amalgams, and attach one residual leaf for each local fiber in one factor, fixing arbitrary horizontal labels in all the other factors. Let Q be a star with center o and these leaves; the vertex set is the base at o plus exactly the localized fiber at each leaf q, with all inherited product edges. It is isometric in H times Q: same-leaf paths use the isometric fiber; different-leaf paths descend to o, move in H, and ascend; all lengths attain the sum distance. The base has the product cardinality and the leaves the sum cost in (1). The base passing set is exactly S by coordinatewise median identities and the local passing sets proved above. In particular each point of S is a medico in the full graph.

There are no additional medicos at leaves. If (p,q) at a leaf were medico, p would be intrinsic medico of H: the base is convex and gated, and pairs of base arguments have residual median o, so any failure of the intrinsic uniqueness in H transfers to the full graph. If p fails some horizontal fiber test, the failed fiber cannot be its own: that fiber is an isometric tree, and with p in it its unique internal median is the unique H-median of the pair whenever p is intrinsic medico of H. Thus take a witnessing pair in another leaf fiber r; the residual median of q,r,r is r and the required horizontal median is absent there, contradiction. Hence p is in S. In its own leaf fiber, its active-factor tree root is an endpoint of at least one of the selected chains. Take the other endpoint x of that chain (with the same other-factor labels) and the missing middle z of the corresponding thin square in the base. The triple ((p,q),(x,q),(z,o)) has unique horizontal common median z (z lies between p and x) and residual median q; the vertex (z,q) is absent. Contradiction. This proves the whole medico locus is exactly S and realizes the claimed size, completing the theorem.

## 8. Scope and remaining work

The new theorem determines the exact unrestricted minimum for every finite product of positively weighted trees, not just the partial-cube subclass or a single edge per factor. The projected rank-port proof, protected lattice reset, dummy charging, inactive-prefix bypass, and five-profile optimization are the new contributions. It gives the full numerical optimum, but not a classification of all equality graphs for general branching and mixed weights. The previous all-weighted-cube rigidity result remains a separate special case. For non-product arbitrary weighted median loci the decomposition and local methods do not yet yield an exact global minimum. No new distinct source-identified open problem has been counted. Independent nonauthor review and external mathematical priority are requested.

## 9. Reproducibility

- [MedicoTreeProduct110.lean](../sims/MedicoTreeProduct110.lean): Lean 4.36.0-rc2 b35cb10, eight named axiom reports PASS, only standard axioms (propext, Classical.choice, Quot.sound). Formalizes the arbitrary-lattice protected reset in Section 2, the component optimizer, virtual-cost payment and related scalar inequalities. It imports the earlier arbitrary-lattice module, whose local import was built from the same previous splicing declarations as the preceding checkpoint. The graph-to-factor, port-hull geometry, rank counting and assembly arguments remain analytic, not claimed to be end-to-end kernel checked.
- [check_tree_products110.py](../sims/check_tree_products110.py): imports the sibling weighted-cube diagnostic for literal graph BFS and exact bitset interval intersection, and the rank-block construction. No external packages. All 32 shards PASS with 722 tree instances, 13,358 enumerated thin/thick subsets (each evaluated at ten complementary weights), 401 product tuples, 2,463 literal graph hosts and 106,520 constructed vertices. Checks the exact scalar formula against every thin/thick subset of each sampled tree, the five-profile and direct product evaluation, fiber tree/isometry, full locus by literal three-interval intersections, and prescribed locus distances. Includes exhaustive recursive trees through four vertices with weights 1-4, fixed-seed larger samples, and the three-contact rank-two component example. Run python check_tree_products110.py --shards 32 --shard j for j=0,...,31 from the sims directory. This is diagnostic validation of realizations and optimization, not exhaustive enumeration of all possible hosts or a proof of the port lower bound.
