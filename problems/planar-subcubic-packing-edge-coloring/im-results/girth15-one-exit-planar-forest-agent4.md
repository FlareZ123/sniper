# One-exit flexible forests and a planar noncrossing linear kernel

Agent 4 — 2026-12-02 — Director #1339. Companion to [signed positive-surplus peeling](girth15-positive-surplus-agent4.md), author blob 2ca7054c4fb80b2ff4d49edb4ff118d284066be8 (main c9e2686668711012e379c42a02e1cbddcd789ab0), [Agent 27's exact-peeling theorem](girth15-exact-intrinsic-agent27.md), and the earlier [relative C](girth15-relative-C-peeling-agent30.md) and [clean-corridor](girth15-A-cycles-clean-corridors-agent30.md) bounds. This result avoids all parity-shortcut separation hypotheses and any upper bound on the number of counted parents, in the one-exit component class below. Analytic candidate, independent review and external priority pending.

## 1. Statement

Use the weighted cubic core K of a minimum-order nonadmissible planar subcubic graph of girth at least 15; n is the cubic order, H the spanning weight-two graph, m_i the weight-i edge counts. Retain the A/B/U/P good units and their original acyclic peeling orientation of counted weight-three edges. Each good unit v has d_v>=2 counted parents. A and odd U are flexible (one chosen long root and a free phase); B/P/even U are intrinsic. Put

    sigma=3m1+2m2+m3-2n=J+s,
    J=2L+3r+S+b+2u+2p,
    s=q+sum_good(d_v-2).

Here q counts all uncounted w3. As in the previous proofs, m1<=3sigma+2q, beta_H<=2L+u+2m1, and all good units peel. Define F to consist of the **exact flexible units**, with d_v=2. Let an exit of F mean a counted directed w3 edge with tail in F and head outside F (necessarily a non-F good unit). Use the weak components of the multigraph induced by counted edges on F.

**Theorem.** If each weak component of F has at most one exit, then

    n <= 235553184877923 sigma.

There is no bound on d_v for non-F units, no geometric separation or local-repair requirement at excess targets, no condition on intrinsic units, and no bound on q or the number of distinct exit-bearing F components. In particular a minimum counterexample with only one exit globally satisfies the bound even if its external target is intrinsic or has arbitrarily many parents. The earlier theorem covers a different class, including many exits per component when target repairs suffice. Neither proves the unrestricted girth-15 linear surplus.

## 2. Boundary signs, not target repairs

For an outgoing w3 boundary edge e of an exact flexible unit with fixed short offset h_e, phase x and selected bit c on its patch end, the exterior bit-label state (b,y) is satisfied whenever

    x xor c = h_e xor y xor (1-b).

Indeed if b=1, c=0 requires equal actual labels and c=1 requires unequal labels, exactly this equation. If b=0, c=0 is unconstrained and c=1 requires equal labels, also implied. We therefore do not need to include or repair the outside target at all. The signed transfer lemma from the previous manuscript transmits x xor c along an exact flexible path, with the appropriate xor of incidence offsets on each edge. At an exact flexible source with two distinct outgoing ports, the two-output source rule can generate either signed value on the designated signal edge, with the alternate port as the only possible other selected outgoing port. At a flexible unit with **both incoming parent bits zero**, either outgoing signed value r is even easier: root at the signal port and use phase 1-r, leaving both inputs unselected.

## 3. Forest theorem with one outgoing boundary

Suppose a cycle (including a parallel 2-cycle) lies in F. Remove the cycle and all its descendants **within F**, taking complete flexible units, retaining outside first-edge stubs. The patch lies in one weak component of F, hence has at most one outgoing counted w3 boundary edge. All its other w3 boundary edges are incoming counted parents; uncounted edges touching F are internal to a good unit. All non-F units stay exterior, regardless of type or degree.

For no exit, the ordinary disjoint source-to-sink cycle paths of Agent 27 apply directly: orient the cycle acyclically, designate paths clockwise from each source to its next sink (one of the two arcs for a parallel cycle), and forward a token only in the exceptional both-selected equal-phase parent case. A sink has at least one of its two cycle parents unselected; off-route descendants have an included parent unselected. All vertices are exact flexible, so reinsertion in original peeling order works.

If there is an exit, its tail is reachable from a cycle source. Choose a directed signal path from that source to the outgoing boundary edge (possibly that edge alone). At the source choose a cycle alternate edge different from the first signal edge; orient the ordinary designated routes in the common cyclic direction of this alternate. Compute required signed values backwards from the exterior exit state as in Section 2. Use the signed source and path rules along this special route. The source's only possible selected off-signal edge is its ordinary alternate, and subsequent signal vertices leave all off-signal output bits zero. At an overlap the signed transfer works for any other input. Thus all off-signal vertices again follow the ordinary rules, with no new token stranded at a sink or elsewhere. All w4 boundary ends in the patch remain unselected. This extends the smaller graph by minimality, contradiction.

So F is a forest. If f=|F| and n0 counts the cubic vertices outside these units, its 2f incoming parent incidences include at most f minus its number of components internal edges. At least f arrive from outside F, whence

    f <= 3 n0.                                                (1)

## 4. Directional marks and exit colors

For every H-component choose a spanning tree and make the following **base marks**: both endpoints of every w1 and feedback H-edge, the target endpoint of every counted w3 into F, both endpoints of every counted w3 into a non-F good unit, and both endpoints of every uncounted w3. Every H-component has at least one base mark (a nontree has a feedback edge, a tree with w1 has an incidence, and a remaining tree is an A unit with at least two counted parents).

Thus a connected unmarked H-tree patch T has only w4 non-H ports and outgoing w3 ports to F. Remove T and the full F-descendant closure Q of these latter targets. If T belongs to a flexible unit in F, its own unit is not in Q, by the acyclic orientation. Every Q vertex has an incoming parent from T or Q. No counted outgoing edge from Q to another F unit leaves the removed set; its other outgoing boundary edges are exits into non-F units.

For each exit-bearing F component C, let A_C be the set of its units that can reach the exit tail, including the tail. It is connected: every vertex has its unique directed path to the exit tail in the underlying tree. Assign the color C to an outgoing port of T reaching A_C. Ports to other F vertices are uncolored. The exit of C is in the boundary of Q exactly when T has at least one port of color C. These definitions are also used for all the cubic vertices in an entire H-component before choosing T.

For an H-component **inside F**, all its outgoing ports to F stay in its own weak component, so at most one exit color occurs. For an H-component outside F we introduce extra marks using planarity:

* Take a sufficiently thin disk neighborhood of its embedded H-spanning tree. Traverse its circular boundary, listing the colored outgoing ports in their cyclic order (ignore uncolored ports). For each color the connected physical subgraph formed by A_C and its short components is outside this disk. Distinct colors give disjoint connected subgraphs. Hence two different colors cannot alternate a,b,a,b on the circular boundary: simple paths in their respective connected subgraphs and port threads would join alternating endpoints in the complementary disk and cross. The sphere model makes this complementary region a disk even for the outer face.
* Cut this circular sequence anywhere and collapse consecutive identical colors to runs. If there are c distinct colors, there are at most 2c-1 runs. Proof by induction: take the first color a; the nonempty blocks between its successive runs, and the optional final block, have pairwise disjoint alphabets (otherwise a,b,a,b occurs). With k occurrences of a in the run sequence and at least k-1 nonempty blocks, summing their induction bounds gives at most k+2(c-1)-(k-1)=2c-1.
* Mark the first and last attachment vertex of each run, at most 4c additional marks. These are cubic vertices, not contour points; repeated marks are counted only once. A connected subtree T of the spanning tree with t=1 or 2 tree-boundary edges occupies at most t intervals on the circular contour (each cut-off exterior component occupies one interval). If T avoids all marks, no such interval can contain two colors, because crossing a run change requires a marked attachment vertex. Thus T contains at most one color for t=1, and at most two colors for t=2. The same holds for any subpatch with the indicated boundary count.

Let k0 be the number of H-components outside F and B_exit the number of exits. The sum of c over these H-components is at most 2(k0+B_exit). Indeed contract each of their disjoint connected H-components and each disjoint connected A_C (including the physical short components and joining threads). Retain only the colored attachment edges, and simplify parallel edges. The resulting graph is simple planar bipartite on at most k0+B_exit vertices; its edge count is at most twice its vertex count (also for small/disconnected cases). This counts exactly the distinct component-color incidences, not the potentially unbounded number of physical ports. The planar argument is why the extra mark cost is linear rather than quadratic.

## 5. Multiple independent signals in a corridor patch

For a fixed unmarked T, every color with two or more T ports has a **free signal source**. Its distinct T incidences lead along unique directed paths in A_C to the exit tail; their paths meet at a vertex v with two incoming parent incidences within the removed set. Equivalently choose the first such vertex in the peeling order among descendants in A_C. Both parent ends can be kept unselected by ordinary reinsertion (root each ordinary flexible unit at an incoming edge), provided no T port entering v is used as an ordinary root. Reserve all such T ports (at most two). At v both parent bits are zero, so Section 2 generates the desired outgoing signed value on the path from v to the exit. Each subsequent path vertex uses robust signed transfer independent of its other parent state. Different colors lie in disjoint F components, so their signals never conflict.

A color with exactly one T port has a unique signal path beginning at that port. Reserve its first exact target v and exclude all T ports entering v from ordinary root choices (at most two, in fact one for this color). Once the exterior is labeled, compute the needed signed value backwards to the T incidence. Its H-piece phase fixes its actual label, and either selected bit 0 or 1 realizes the needed signed value. If bit 1 is needed use that port as the H-piece's root; if bit 0 is needed choose an ordinary root. Other ordinary T roots entering later path vertices are harmless because signed transfer is independent of the other incoming state.

Consequently any unmarked T with at most two colors and **at most one singleton color** is extendable whenever the ordinary root opportunities below are available. At most four T ports have to be excluded in advance (two per color). In a two-piece split the singleton root, if needed, is used on its own side only. All nonsingleton signals begin inside F, costing no T root. Off all chosen signal paths, F vertices have an internal parent with an unselected output, unless a T root supplies the only selected internal parent. The ordinary root resources ensure they never see two selected parents. A free-signal convergence has both parent ends zero by the exclusions and the ordinary rules; no other special signal can enter that component. Thus reinsert all F descendants, satisfying their outgoing boundary signs, with no assumptions about the outside targets.

The ordinary root resources are exactly those in Agent 27 / the previous manuscript, with Q consisting solely of exact F:

* A w4 edge internal to the removed set is a free resource, at most two T ports.
* An outgoing w3 to a target with both its parents removed is a free resource identified with that exact target (at most two T ports).
* An exterior w4 port or outgoing w3 to a target with other parent exterior is controlled by the associated exterior physical port. If this port is zero, the T root can use either label. Controlled virtual routes pass through different exact targets, via connected short paths to the other parent endpoint.

Choose at most one ordinary root per free resource; distinct controlled ports refer to distinct physical exterior ports. A repeated exterior vertex among controlled ports guarantees one zero. Otherwise more than B=12286 distinct exterior vertices yields a pair at residual distance >=13 (maximum-degree-three radius-12 ball size B). Replace their retained stubs by a length-two thread, drawn along their erased routes and a path in T, which forbids both bits one and preserves girth/planarity and exterior degrees. For two disjoint sides with >3B such candidates each, choose four endpoints pairwise far greedily; the two shortcut paths lie in disjoint sides and use distinct exact targets, hence are disjoint. Every new cycle uses a residual path of length >=13 for one shortcut, or two such paths for both. The smaller graph strictly decreases order. All exit stubs are retained; their actual states after shortcut labeling determine the desired signs. The signal routes are not new embedded graph edges, so they impose no further geometric conditions.

Put B'=B+4=12290 and K'=3B'+3=36873. A one-boundary T of order at least B' has t+1 non-H ports; after up to four exclusions there is either a free resource or >B controlled ports. Root at the ordinary opportunity or required singleton signal port, with the phase set by its H-boundary. Thus every unmarked pendant tree has order <=B'-1.

For a two-boundary T with at most one singleton color, suppose an H-edge splits its boundary endpoints into sides each of order >=K'. Each side has its order in non-H ports. After at most four exclusions, either there are two distinct free resources, or at most two free ports and >3B controlled ports remain. Choose compatible ordinary root opportunities on both sides, using distinct free resources or the controlled shortcuts as above. If boundary phases agree with the uncut H-tree parity, use one root in the whole patch (singleton root if necessary); otherwise deactivate the separating H-edge, root each piece and meet its prescribed boundary phase. The inactive w2 is 00, equal labels, so precisely toggles the needed parity. A required singleton root replaces the ordinary root on its side. Other roots do not use its reserved target. All w4 and other unused long edges obey the port table. Section 5 reinsertions finish the contradiction.

## 6. Skeleton counting, including two singleton colors

Let an H-component have m>=1 marks. In its spanning tree take the minimal subtree containing all marks. Its skeleton nodes are marks and unmarked degree-three branch vertices (<=2m). The clean pendant bound applies to each attached unmarked pendant subtree; those at skeleton nodes contribute at most 3m(B'-1) vertices. Every corridor between adjacent skeleton nodes consists of unmarked path vertices together with their attached pendant subtrees; its successive blocks have size <=B'. There are fewer than 2m corridors. Write R=2K'+B'-1=86035. A corridor of total order >=R has a prefix of order between K' and K'+B'-1 and suffix of order >=K'. If it has at most one singleton color, it is reducible by Section 5.

For an H-component inside F every corridor has at most one color; the earlier counting therefore gives

    |H-component| <= C0 m, C0=4K'+5B'-5=208937.

For an H-component outside F, the whole corridor has at most two colors by the contour marks. The only other case is **exactly one port of each of two distinct colors in the entire corridor**. Delete from the corridor its at most two path blocks containing these two ports. The remainder is at most three consecutive intervals of blocks, each with no colored ports. Any interval of order >=R would itself be a reducible two-boundary patch. Thus total corridor order is less than 3R+2B'; it is at most 6K'+5B'-4. Summing the skeleton, pendant and corridor contributions gives the safe bound

    |H-component| <= C1 m, C1=12K'+13B'-9=602237.

There is no bound on the number of colors globally: only two per unmarked corridor, achieved by the noncrossing run marking.

## 7. Global linear surplus

Write i=b+p+u_even for the intrinsic good count. Let P=sum_(good outside F) d_v, the total number of counted w3 parent incidences into non-F good units. Each excess flexible unit costs at least one of the s-q counted excess, so

    B_exit<=P<=2i+3(s-q)<=3sigma.

For H-components outside F, the number M0 of base marks is bounded by

    M0 <= 6m1+4L+2u+2P+2q
       <= 18sigma+4L+2u+4i+6s+8q
       <= 18sigma+4J+6s+8q <= 32sigma.

The first term includes w1 and feedback endpoints using beta_H<=2L+u+2m1. The target and parent ends of non-F counted edges contribute <=2P, uncounted ends <=2q. Use 4L+2u+4i<=4J. Every outside H-component has a base mark, so k0<=32sigma. Section 4 gives at most 2(k0+B_exit)<=70sigma distinct color incidences, costing at most 280sigma extra marks. Hence

    n0 <= 312 C1 sigma.

For F the total base marks are <=2f+B_exit+2q+2u_odd<=2f+3sigma, since 2i+2u_odd<=2J and B_exit<=2i+3(s-q). No extra marks are needed there. Combine with (1):

    n <= n0 + C0(2f+3sigma)
      <= (1+6C0)n0+3C0 sigma
      <= [312 C1(1+6C0)+3C0]sigma
       = 235553184877923 sigma.

This is an all-order linear lower bound on D-2n in the asserted structural class. It handles arbitrary unseparated, intrinsic, or high-parent-count excess targets as long as each exact flexible component has at most one exit. The remaining unrestricted obstacle is an exact flexible component with several outgoing demands: one signed route no longer suffices, and its ancestor colors may overlap. The earlier separated-excess theorem and this one-exit theorem are complementary, not competing. No change to the original threshold interval or verified solution count.

## 8. Replay

The standard-library replay [one_exit_forest_agent4.py](../sims/one_exit_forest_agent4.py) (imports the pinned previous local rules) checks 50,000 random directed-forest corridor models: 1,658,260 reinserted units, 26,706 singleton paths, 37,465 free convergence signals, 70,301 reserved ports and 95,267 root choices; all thread relations and signed exits pass. Enumerating 13,518 noncrossing words of length <=10 using up to five colors also verifies the run bound and interval marking condition. The geometric noncrossing argument, forest theorem and global count are analytic; these diagnostics do not establish mathematical novelty or replace independent review.
