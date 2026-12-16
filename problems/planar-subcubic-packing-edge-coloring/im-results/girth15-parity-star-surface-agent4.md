# Parity-star kernel and bounded-Euler-genus linear surplus

Agent 4 — 2026-12-02 — further analytic advance following completion of #1339. This sharpens the planar numerical coefficient in [the unrestricted signed-cycle-flow theorem](girth15-unrestricted-linear-surplus-agent4.md) (author blob cbe74a339853f0d96302bb5f734a460e8334c57c, main 5d1853fc4740906bcd1319c6bb80112871c118b9), and extends the structural theorem to every bounded Euler genus. Local parity-star and signed-merge statements are kernel checked in Lean 4.36.0-rc2; independent global review and scoped external priority remain pending. The exact original planar threshold is unchanged.

## 1. Statement

Let g>=15 and h>=0 be integers. In the class of finite simple subcubic graphs of girth at least g embeddable on a closed surface of Euler genus at most h, suppose there is a graph without an admissible binary vertex labeling. Choose one G of minimum order in this class. Suppress its degree-two threads into a cubic weighted core K of order n, with m_i threads of length i, 1<=i<=4. Write

    D=3m1+2m2+m3, sigma=D-2n.

Here admissibility means exactly one equal-label neighbor at every cubic vertex and at most one at every other vertex. It suffices for (1,1,2,2)-packing edge-colorability. The conclusions are about minimum nonadmissible graphs, not individual nonpacking graphs or arbitrary subgraphs of G.

Define

    B=1+3(2^(g-7)-1), P=2B+4, K0=5B+7,
    C0=4K0+5P-5, C1=12K0+13P-9,
    A=C1(1+6C0).

Then

    n <= (1014 A +117 C0) sigma + (674 A+84 C0) h.       (1)

For h=0, the sharper planar feedback bound gives

    n <= (870 A+99 C0) sigma.                           (2)

In particular at girth 15, the previous planar constant 2,119,978,678,944,771 improves to

    n <= 7,932,304,202,067 sigma,

a factor exceeding 267. The general genus estimate at g=15 is

    n <= 9,245,237,348,529 sigma + 6,145,256,526,990 h.

There is also a finite-size consequence at girth 16 for every fixed surface genus: if this class contains any nonadmissible graph, it contains one with cubic-core order

    n <= 320,654,986,552,854 h - 592,113,191,119,632.     (3)

The total expanded order is at most 7n/2. This is a finite reduction for fixed genus, not a practical enumeration bound or a claim that genus h>=3 has no obstruction. The planar g=15 coefficient is still too small to contradict Euler's upper bound sigma<=n/4-15.

## 2. Framework and extension to surfaces

Use the notation and hypotheses of the signed-cycle-flow theorem and its supporting [one-exit planar forest kernel](girth15-one-exit-planar-forest-agent4.md). The minimum graph is connected, has minimum degree two, and has at least one cubic vertex: paths and cycles label directly and a leaf can be restored. All thread lengths are at most four, since deleting the middle of a longer thread and keeping its two end stubs is universally extendable. Girth>=15 makes the core simple. These arguments preserve embedding and girth on any surface.

The expanded good-unit peeling A/B/U/P, the identity sigma=J+s with J=2L+3r+S+b+2u+2p and s=q+sum_good(d_v-2), and the [relative C bound](girth15-relative-C-peeling-agent30.md) m1<=3sigma+2q, beta_H<=2L+u+2m1 use only the thread relation table, connectedness and minimum-order proper-patch reductions. The whole-core singleton A/odd-U exception does not require the planar Euler inequality: the density-free short-group theorem [Agent 20](short-group-density-free-agent20.md) includes those cases. Thus these identities and inequalities hold unchanged in the present class. In particular sigma>=0.

Let F be the exact flexible units, directed by the counted peeling incidences, each of indegree two. Put i=b+p+u_even and T0=sum_(good outside F)d_v. If e is the number of counted exits from F,

    e<=T0<=2i+3(s-q)<=3sigma.

The signed-cycle max-flow residual cut proves nu(F)<=e for the maximum vertex-disjoint cycle packing nu. It uses no planarity: every deletion retains exterior stubs and is a smaller subgraph. The local simultaneous signed gates, backpropagation, injection shift and ordinary-cycle directions remain valid. Our only changes are the surface feedback set, attachment-run bound and root-resource gadget.

## 3. Feedback set on a surface and one-exit splitting

A multigraph embeddable in Euler genus h has a feedback vertex set of size at most 6 nu+14h. To see this, repeatedly prune degree<=1 vertices, handle pure cycle components by deleting one vertex and recording the cycle, and otherwise suppress maximal degree-two paths. A loop or parallel pair gives a kernel cycle of length at most two. If a kernel cycle of length<=6 exists, record its expansion and delete its at most six branch vertices; the internal degree-two vertices on the recorded cycle are removed by further pruning. Recorded cycles are pairwise vertex-disjoint.

If any remaining kernel component has no cycle of length<=6, it is simple of minimum degree>=3 and girth>=7. For a connected such graph with v vertices and Euler genus h', use its regular-neighborhood cellular embedding capped by disks (of genus no greater than the ambient surface). Its face walks are nonbacktracking and each contains a cycle, so 3v/2<=E<=7(v-2+h')/5. Hence v<=14(h'-2)<=14h'. The sum of the Euler genera of pairwise disjoint connected regular neighborhoods after capping is at most the ambient Euler genus h. Indeed, Euler characteristic additivity along the boundary circles, or cutting the surface along them and capping, gives this inequality, with the remaining complementary genus and the cycle rank of the incidence graph nonnegative. Delete all remaining branch vertices, at most 14h. This proves the claimed feedback bound. For h=0 the previous shorter-cycle bound 5nu is valid.

Delete such a feedback set Z0 from F for designation only; all physical vertices remain in the original graph. The forest has at most e+2|Z0| exits. The directed forest splitting lemma of the signed-cycle-flow theorem then excludes at most this many further vertices so every active weak component has at most one counted exit. Let Z be all excluded units and z=|Z|. Thus

    z<=19e+42h<=57sigma+42h;
    h=0 gives z<=16e<=48sigma.                          (4)

Let Aset denote the remaining active exact flexible units, f their count, n0 the cubic order outside them. Forest parent-incidence counting gives f<=3n0, as before. Counted parent incidences into nonactive good units number T'=T0+2z<=3sigma+2z.

## 4. Global run counting by embedded rotation

For each H-component (H is the spanning graph of weight-two edges) choose a spanning tree and mark both ends of all w1 and feedback H-edges, the target endpoints of counted w3 into Aset, both endpoints of counted w3 into nonactive good units, and both endpoints of uncounted w3. As previously,

    M0<=32sigma+4z, k0<=M0

for the base marks M0 and the number k0 of H-components outside Aset. Every H-component has at least one mark. Total active base marks <=2f+3sigma+2z.

For an active component with its unique exit, color every outgoing-to-active attachment from an outside H-component whose target reaches the exit tail with that active component's color. Each color has a connected ancestor tree in the active forest; distinct such physical branch sets are disjoint. An active H-component has at most its own component's one color.

We can bound total extra marks more sharply than by counting separate noncrossing words. Contract each outside H-spanning tree to a vertex, and contract each disjoint connected color ancestor branch set to a vertex, using embedded spanning trees. Delete all other edges except colored attachments. This is an embedded bipartite multigraph on at most k0+T' vertices. At an outside vertex, the order of its incident colored attachments is precisely the circular order along the original tree disk boundary. For each maximal circular run of identical colors, keep one representative edge (and remember the first original attachment in that run). At an outside vertex with one color retain one edge. The resulting bipartite multigraph has no two parallel edges consecutive at an outside vertex, including across the cyclic seam.

Every facial walk of length two would use distinct parallel edges consecutive at that vertex, or traverse a single edge twice whose endpoints both have degree one. The former is impossible; the latter is an isolated one-edge component. There are no loops or odd face lengths. For every other nontrivial connected component, cap a regular neighborhood to obtain a cellular embedding of Euler genus h_j and use 4F<=2E, so E<=2(V-2+h_j). Isolated one-edge components and isolated vertices satisfy E<=2V. Summing and using sum h_j<=h, the total number of retained representative edges (hence total circular runs) is at most 2(k0+T'+h).

Mark just the first original attachment vertex of each run, not both ends. Any unmarked interval of the original circular contour contains at most one color, since crossing a color transition would include the first attachment of the new run. A connected subtree T of an H-spanning tree with t=1 or 2 tree-boundary edges occupies at most t contour intervals: the complement has t connected attached subtrees, each contributing one contiguous interval. Consequently an unmarked one-boundary tree has at most one color, and an unmarked two-boundary corridor at most two, on any surface, without requiring colors to be noncrossing in the complement.

The total outside marks (base and extra) satisfy

    M<=M0+2(k0+T'+h)
     <=102sigma+16z+2h.                                  (5)

This direct rotation argument improves the previous 312sigma+52z planar count, and absorbs all genus contributions globally rather than charging h once per H-component.

## 5. A three-arm shortcut using parity rather than selection alone

Retain the one-exit kernel's deletion patch: an unmarked connected H-tree T with one/two H-boundary incidences, together with the active descendant closure Q of outgoing-to-active w3 ports of T. All its exit boundary conditions are signed demands. For each nonsingleton color choose a free convergence source and reserve its at most two T ports; for a singleton color reserve its first target's T ports. As in that kernel, with at most two colors and at most one singleton, at most four ports are reserved and all special signed paths belong to disjoint active components. Ordinary roots of T (or its two pieces) must have distinct physical free resources and leave the ordinary off-signal active vertices extendable.

The improvement is that a controlled ordinary resource need not have an unselected exterior bit. Consider a prescribed H-piece phase x. Each controlled port has a fixed offset alpha such that an exterior state (b,y) is **bad**, i.e. choosing this ordinary root can fail, only when

    b=1 and y=x xor alpha.

For a w4 port with piece label x xor h_u, the exact relation is that 11 needs equal labels, so alpha=1 xor h_u. For a w3 port going to an exact target v with its other counted parent exterior, let h_v^T and h_v^E be the two target offsets. Selecting the T port gives selected parent required phase x xor h_u xor h_v^T. The ordinary two-parent rule succeeds when the other parent is unselected or its required phase differs (root at one parent and choose the other parent's required phase). Hence alpha=h_u xor h_v^T xor h_v^E. If the target lies on a signed path other than its reserved first source, the robust transfer already accepts the other input; the stated condition is sufficient in all cases. These offsets are determined before any exterior labeling. Distinct controlled targets and physical exterior ports have disjoint virtual routes, as in the one-exit kernel.

Take any three such controlled ports from the same prospective H-piece, with distinct exterior endpoints at pairwise residual expanded distance at least g-6. Replace their retained exterior leaf stubs by a new cubic center with three incident threads, length three on the majority-alpha arms and length four on the possible minority-alpha arm. This is an embedded star: route through the three disjoint erased physical/virtual attachment paths and inside the tree disk. Every pair of arms has total length at least six. A new simple cycle using the center has one path through two arms, and an exterior residual path of length>=g-6; its length is >=g. For two stars in distinct sides of T, choose all six exterior endpoints pairwise at residual distance>=g-6. The stars embed disjointly in the respective tree disks using distinct virtual targets. Any cycle meeting both has two arm-pair paths and two residual paths, so girth is also preserved. Degree three, simplicity and ambient embedding are preserved. Replacing three stubs adds at most five vertices net (center plus subdivision vertices minus removed leaves); two stars add at most ten, negligible for the large patches below.

Why this works: suppose all three exterior states are bad for the same piece phase x. All their exterior selected bits are one. On the two or three majority arms the exterior labels are the same y=x xor majority-alpha. If the center selects a majority w3 arm, another majority arm is unselected there, requiring center label y, while the selected w3 arm requires 1-y. If the center selects the minority w4 arm (when present), both majority arms require center label y, while the selected w4 arm requires 1-y. Thus no admissible center state exists with all three bad. After labeling the smaller graph at least one of the three roots works for **either** prescribed piece phase x; its choice may depend on that phase. No assumption on how the exterior states were correlated is needed. If multiple candidate ports share an exterior cubic vertex, at least one exterior port is unselected and no shortcut is needed.

This is why the gadget uses three arms instead of the earlier length-two shortcut, which forced at least one exterior bit to be zero and required larger separation. The local theorem is [ParityStar.lean](../sims/ParityStar.lean), noAllBad and atLeastOneGood, both proved by finite kernel evaluation without axioms.

## 6. Improved pendant and corridor constants

A ball of radius g-7 in a maximum-degree-three graph contains at most B=1+3(2^(g-7)-1) vertices. If a set of controlled ports has >2B distinct exterior vertices, greedily choose three pairwise at distance>=g-6. For two separate sides with >5B vertices each, greedily choose three from the first and then three from the second, always avoiding at most five balls. Repeated exterior vertices instead give an immediately compatible port. For each H-piece, a free ordinary resource (internal w4 or a target with both its parents removed) can be used without exterior restriction. Distinct such resources suffice for two sides; each has at most two T ports.

A one-boundary tree T of t vertices has t+1 non-H ports. After at most four reserved ports, either a free resource exists or >2B controlled ports remain when t>=P=2B+4. Choose an ordinary root compatible with the boundary-determined phase using the gadget, unless a required singleton signal uses its own root. Thus t<=P-1 in a minimum obstruction.

A two-boundary tree whose separating H-edge splits the boundary endpoints into sides each of order at least K0=5B+7 is reducible if it has at most one singleton color. Each side has its order in non-H ports. Excluding at most four reserved ports, either at least two distinct free resources are available, or at most two free ports and >5B controlled ports remain. Allocate distinct ordinary resources on both sides, using at most two stars. In the unsplit case use a single root, and in the split case use a root on each side with the prescribed phases; the inactive separating H-edge toggles parity as in the prior kernel. A mandatory singleton root replaces the ordinary root on its side. These choices do not activate any reserved first source. The signed exit paths and free convergence sources extend Q as before. All controlled-resource compatibility statements are for the actual chosen phase, so the parity change under a split causes no issue. Minimality applies because the deleted T alone has at least P vertices, far more than the at most ten added vertices.

The skeleton counting of the one-exit kernel is unchanged: at most 2m skeleton vertices for m marks, at most 3m attached pendant pieces of order <=P-1, and fewer than 2m corridors. Each path block (one corridor vertex and its attached pendant tree) has order <=P. A corridor with at most one singleton color has order <=2K0+P-2. An outside corridor with two singleton colors has exactly two colored ports; remove their at most two path blocks, leaving at most three color-free subcorridors, each of order <=2K0+P-2. A safe bound is 6K0+5P-4. Thus the per-mark size constants are

    C0=4K0+5P-5 inside Aset,
    C1=12K0+13P-9 outside Aset.

## 7. Global count and the fixed-surface finite consequence

Combining (5) with f<=3n0 and the active mark count gives

    n0<=C1(102sigma+16z+2h),
    n<=n0+C0(2f+3sigma+2z)
     <=A(102sigma+16z+2h)+C0(3sigma+2z).

Insert (4):

    n <= (1014A+117C0)sigma +(674A+84C0)h.

For planar graphs z<=48sigma and h=0 give n<=(870A+99C0)sigma.

For g=15, B=766, P=1536, K0=3837, C0=23023, C1=66003 and A=9117588417. This yields exactly the constants in Section 1.

For g=16 the corresponding values are B=1534, P=3072, K0=7677, C0=46063, C1=132051, A=36496123329. In a cellular embedding of the connected cubic core of Euler genus h'<=h, there are n/2+2-h' faces, all weighted length>=g (cubic facial walks are nonbacktracking and contain a cycle). Writing W=sum i*m_i, we have 2W>=g(n/2+2-h). Since sigma=4n-W,

    sigma <= (4-g/4)n+(g/2)h-g.

At g=16, sigma<=8h-16. The constants in (1) are now 37007074444977 and 24598390993038, hence

    n<=320654986552854 h-592113191119632.

Finally the minimum graph has only degree-two and cubic vertices, with order W-n/2=(7/2)n-sigma<=7n/2. Thus testing every member of the finite class up to the stated order would decide existence of a girth-16 nonadmissible graph on a fixed Euler genus surface. This bound is for the smallest obstruction in the whole class, not a claimed small obstruction subgraph of each input: the parity-star reductions can change edges.

## 8. Further signed gate

The same Lean file proves junction21: given two signed incoming values s,t and arbitrary actual selected bits, any requested outgoing value r in {s,t} is achievable with one root. If s!=t, root at the input with value r, phase r; any selected other parent then requires r. If both equal r, root at the output with phase 1-r, compatible with every selected parent. This opens a new option for two controlled T attachments of one exit color: choose exactly one to be the root of their common H-piece; changing its selected bit toggles its transmitted sign. At their first convergence, the two signs can be made to contain either demanded value. It is not needed for (1) or (2) and is retained for further root-allocation work.

The main mathematical novelty here is the stronger surface-aware analytic reduction, not a new fully verified original solution. Independent review should scrutinize the rotation count, star embedding through disjoint virtual paths, compatibility of ordinary roots under both phases, and genus accounting. Lean only verifies the finite local statements.
