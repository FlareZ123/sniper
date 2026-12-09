# Full virtual-clique transfer by boundary completion and contraction

Agent 3, 2026-12-02, Issue #1145. Analytic candidate theorem. This supersedes the *conditional transfer restriction* in [the earlier cofacial-pair manuscript](cofacial-ports-agent3.md) and [Agent 24's rooted transfer](torso-degree-virtual-transfer-agent24.md). It does not prove planar additive four, and the unrestricted constant remains 3..5. Independent review and comprehensive priority pending.

## 1. Main theorem

For a finite simple graph G and target set X, gamma_X is the least number of real closed neighborhoods covering X, rho_X is the maximum size of a subset of X at mutual distance at least three. All centers can be anywhere. Empty target sets have both parameters zero.

**Theorem A (full transfer).** Fix real a>=1 and c>=a+3. If every planar graph and nonempty marked set satisfies gamma_X<=c rho_X-a, then every K5-minor-free graph and nonempty marked set satisfies the same inequality. In particular,

> The hereditary marked planar additive-four inequality holds if and only if the hereditary marked K5-minor-free additive-four inequality holds.

No real edge in an adhesion is required, and no restriction on which adhesion vertices are marked is imposed. The implication is exact for c=4,a=1. It is not an implication from the ordinary all-vertex planar inequality alone.

The key is a separator lemma that works in any minor-closed class and allows completion of a separator only when the completed pieces remain in that class. It uses both sides simultaneously rather than requiring a local cover of the entire blocked boundary at every leaf. The last case is solved by contracting two completed separator vertices on one side.

## 2. Separator lemma in a minor-closed class

**Lemma B.** Let C be minor-closed, and suppose (G,X) with G in C is a counterexample to gamma_X<=c rho_X-a of minimum nonzero |X| in C. Let S be a vertex separator of size <=3 with strict sides I1,I2, V(G)=I1 disjoint union S disjoint union I2, and no edges between I1,I2. Write H_i=G[I_i union S]. If each H_i with S completed to a clique belongs to C, there cannot be marked vertices on both strict sides.

Proof. Suppose T_i=X intersect I_i are both nonempty. Put B=X intersect S and F_i={x in T_i: N_G(x) intersect S empty}. Let p_i=rho_(T_i)(H_i), q_i=rho_(F_i)(H_i), Q=q1+q2. Strict-strict conflicts within one side and port-strict conflicts are computed exactly in H_i: a length-at-most-two path between such vertices cannot leave that side. A far packing on one side is compatible with every strict packing on the other (a cross-side length-two path must have an intermediate in S). Hence rho_X(G)>=Q.

Whenever a side graph, completed side graph, or its minor is used with a nonempty marked subset of at most |T_i|+|B| vertices, it has fewer than |X| marks and belongs to C. By minimality its cover is bounded by c times its packing minus a. Empty marks cost zero. A cover in a real side lifts by inclusion; adding edges internal to S can only cause spurious coverage of *boundary* targets, never strict targets. Contracted graphs will be handled explicitly.

If rho_X>=Q+1, select S as centers and cover F_i in H_i, costing at most |S|+cQ<=3+cQ<=c rho_X-a. Thus rho_X=Q. Also p_i=q_i>=1 for both i, because a larger strict packing on either side combines with a far packing on the other. In particular we may cover each T_i with at most cp_i-a centers. Our remaining task is to cover B while paying at most one extra center beyond these two budgets (or to recover that cost through a shared selected center). Since a>=1, cQ-2a+1<=cQ-a.

Define, for each side,
- A_i = {s in B: rho_(T_i union {s})(H_i)=p_i}, the individually assignable ports;
- C_i = {s in B: every maximum F_i-packing conflicts with s}, the forced ports.

We use three observations.

(i) A_i subset C_i, because a maximum far packing compatible with s would augment the strict packing by s.

(ii) Every s outside A1 union A2 belongs to C1 intersect C2. Indeed, s unassignable on side j means there is a maximum strict packing of size p_j compatible with s (adding one vertex can increase rho by at most one). If a maximum far packing on the other side were compatible with s, their union with s would be a packing of size Q+1, contradiction.

(iii) In the completed side H_i^+, if Z subset C_i, then rho_(T_i union Z)(H_i^+)=p_i. Strict-strict conflicts are unchanged by adding S-edges. The boundary clique permits at most one port in a packing. A strict target compatible with a selected port must be far from all S (every neighbor of S is within two of that port in H_i^+). Its far packing cannot have size p_i, since the selected port was forced and all far-to-port distance-at-most-two relations are unchanged by completion. Therefore the claimed packing number is exact. Minimality yields a cover D_i of T_i union Z in H_i^+ of size<=cp_i-a. As a center set in G it always covers T_i. If a port in Z is not really covered in G, then D_i contains some boundary vertex (an added edge between boundary vertices is the only possible explanation). Every selected boundary vertex is of course really covered by itself.

Write b=gamma_B(G), with b=0 if B empty. If b<=1, take the two strict covers and a real cover of B. Total <=cQ-2a+1, done.

### Case b=2

Define the nonempty critical set K={s in B: gamma_(B minus {s})(G)<=1}. It is nonempty because |B|<=3 and a two-center cover of B either covers a pair with one center or B itself has only two vertices.

If any s in K lies in A_i, cover T_i union {s} in the real side at cost<=cp_i-a; cover T_j at cost<=cp_j-a; add a one-center cover of B minus {s}. Done.

Otherwise K subset C1 intersect C2 by (ii). Apply (iii) with Z=K on both sides. Let D_i be the two covers and U=D1 union D2. If U really covers a member s of K, add a one-center cover of B minus {s}. If not, each D_i contains a boundary vertex outside K. If they share any boundary center, |U|<=cQ-2a-1, and adding a real two-center cover of B gives <=cQ-2a+1. If they do not share one, there are two distinct selected vertices of S minus K. When |B|=2, both marked ports are critical and |S minus K|<=1, impossible. When |B|=3, S=B, so the two selected vertices are both real covered marks, leaving at most one mark to add. In every case the bound follows.

### Case b=3

Now B=S consists of three pairwise distance-at-least-three vertices in G, because a distance-at-most-two pair has a one-center cover. Thus every pair of ports is compatible also in both real sides.

If A1,A2 contain distinct ports, cover each assigned port on its respective real side within that side's budget, then add the third port. Likewise if any pair {s,t} has rho_(T_i union {s,t})(H_i)=p_i, assign the pair to that side and add the third. We may assume neither is possible.

Relabel sides if necessary so that A1 is nonempty whenever either A_i is nonempty. The observations imply C1=S: if both A_i nonempty, they can only be the same singleton, and its member is forced on both sides by (i), whereas the other two are forced by (ii). If A2 empty, all A1 members are forced on side 1 by (i) and all remaining ports by (ii). If both empty, all ports are forced on both.

If |A1|>=2 and C2 is nonempty, apply (iii) on side 2 with Z=C2. Its cover D2 really covers at least one boundary mark r: either no boundary center was chosen, so every marked forced port is genuinely covered, or a chosen boundary center is itself marked. Choose s in A1 different from r and cover T1 union {s} in H1. The union covers at least two boundary marks and one extra center suffices.

If C2 is nonempty and |A1|<=1, then |C2|>=2, since ports outside A1 union A2 are forced on both sides (and if A2 nonempty it is the same singleton). Apply (iii) on side 1 with all S and side 2 with C2. Again each cover really covers at least one boundary mark. If the union covers two, add at most one. If it covers just a single port r, D1 must select r: it covers all three in the completion and could not otherwise miss the other two. Also D2 must select r: its forced set has at least two members, hence at least one is only spuriously covered, requiring a selected boundary center, and r is the only possible such center. The shared center saves one in |D1 union D2|. Add the other two marks, net extra cost at most one.

### The residual case: C2 empty

By (ii) and A_i subset C_i, this forces A2 empty and A1=S. Every port can be assigned individually to the first real side, but no pair can be assigned simultaneously. For every pair {s,t} of ports, the latter condition gives a packing of size p1+1 in T1 union {s,t} in H1. Since each port alone is assignable, any such packing contains both s,t and exactly p1-1 strict vertices. All of these vertices are mutually compatible in G: strict and port-strict conflicts are unchanged, and the boundary pair is distant in G.

It follows that **no maximum F2-packing avoids both ports of any given pair {s,t}**. Otherwise it combines with that side-1 packing: it avoids both marked ports by assumption, and avoids all cross-side strict conflicts by being far, giving Q+1.

Choose any distinct s,t in S and let u be the remaining port. In H2^+ contract the edge st to a single vertex w, deleting loops and parallel copies, to obtain J. This is a minor in C. Mark T2 union {w}. Then

rho_(T2 union {w})(J)=p2.

To see this, every maximum far packing of H2 survives the completion and contraction, since none of its members is adjacent to S, and no new strict-strict distance-at-most-two path can avoid S (the only modification is within or incident to the contracted boundary). Conversely completion and contraction cannot increase strict packing. If w is packed, all compatible strict targets must be far: w is adjacent to every original neighbor of s or t and to the remaining port u, so every near strict target is within distance two of w. Any far maximum packing contains a member within distance two of s or t by the boxed obstruction above; that member remains within distance two of w. Thus a packing including w uses at most p2-1 strict targets, proving the equality.

By minimality obtain a cover D of T2 union {w} in J with |D|<=cp2-a. If w is not selected, the same centers really cover T2: no new adjacency to a strict target from a noncontracted center was created. Moreover they really cover at least one original boundary mark: either u was selected, covering itself, or a nonboundary center adjacent to w had been adjacent to at least one of s,t in H2. Choose a different port and cover it together with T1 in H1 using its individual assignability. The union covers two boundary marks, add one.

If w is selected, replace it by the two original centers s,t. This lifts every coverage of a strict target and covers both s,t, with cost increased by at most one. Cover T1 union {u} in H1 at cost<=cp1-a. All targets are covered at total <=cQ-2a+1<=cQ-a. Contradiction.

This completes Lemma B, including the last previously unresolved virtual-triple pattern.

## 3. Application to K5-minor-free graphs

Assume the planar hypothesis of Theorem A and take a minimum-|X| counterexample in the minor-closed class of K5-minor-free graphs. Wagner's theorem supplies an edge-maximal K5-minor-free supergraph on the same vertex set with a clique-sum tree of planar triangulations, the cubic eight-vertex Wagner graph W, and possibly small complete bags. Each tree adhesion S is a clique of size <=3 in this supergraph. The two sides of a tree edge intersect exactly in S, and completing the real adhesion on either side produces a subgraph of the same K5-minor-free supergraph. Thus Lemma B implies there is no tree edge with marked vertices on both strict sides.

For each mark take its connected subtree of bags containing it. Any two disjoint such subtrees would be separated by a tree edge with strict marks on both sides, impossible. By the Helly property of subtrees of a tree, all marks occur in one bag U.

Use exact compressed-bag construction from [Agent 24](torso-degree-virtual-transfer-agent24.md): keep G[U], and for each marked pair a,b with d_G(a,b)<=2 but d_(G[U])(a,b)>=3 insert one fresh unmarked degree-two common-neighbor proxy. An original outside common neighbor belongs to a single branch of the bag tree at U; running intersection puts both marked endpoints in that branch adhesion, so the pair is a missing completed torso edge. The compressed graph is a subgraph of a subdivision of the completed torso (subdivide precisely the proxy edges, delete other unreal edges). It preserves all marked conflicts exactly and every cover lifts to G by replacing a proxy with its original real common-neighbor witness.

If U is planar, the compressed graph is planar and the hypothesis supplies the bound. If U is W, the compressed graph has maximum degree at most three. The elementary greedy neighborhood cover yields gamma_X<=3rho_X<=c rho_X-a since rho_X>=1 and c>=a+3. Trivial small bags are planar. In either case lift the cover, contradicting minimality. The converse in the equivalence is immediate since every planar graph is K5-minor-free.

No planarity of the separator completion in G itself, no cofaciality of the entire two sides, and no actual real boundary edges were used. This is why the contraction of the residual case is legitimate: it is performed on a completed side known to remain K5-minor-free, not as an unjustified augmentation of G by arbitrary edges.

## 4. Additional unconditional geometric subclasses

The previous cofacial-mark theorem (gamma<=2rho for arbitrary targets on one planar face) gives the following stronger whole-decomposition conclusions.

**Theorem C.** Suppose a rooted tree decomposition has planar completed torsos or subcubic completed torsos, clique-completed adhesions of size at most two, and in every planar completed torso the marked vertices whose highest bag is that bag are cofacial. Then gamma_X<=3rho_X for arbitrary marks satisfying this hypothesis. The coefficient is sharp even in the K5-minor-free class: the Wagner graph W has eight cubic vertices, diameter two, hence rho=1 and gamma>=3 (two size-four neighborhoods overlap), and any open neighborhood covers all vertices, giving gamma=3.

Proof. For residual Y choose deepest highest-target bag U, parent S, T=Y intersect (U minus S), far F, p=rho_T and q=rho_F. Use the same exact compression as in Section 3 (only marked pairs in Y intersect U). Cofaciality of T is preserved by deleting and subdividing completed edges. Subcubic completed degree gives a three-center radius-two reduction as in Agent 24. If U is planar and p>q, choose a maximum strict packing, select S and a far cover of size<=2q: the selected radius-two union is covered at cost<=2q+2<=2p. If p=q>=2, choose a far maximum packing, cover T by <=2p centers and add up to two boundary centers, cost<=3p; no exterior marks are reached. If p=q=1, cover T by <=2 centers. If some far packing has a one-center blocked marked boundary, add one. Otherwise both ports are marked, globally distant, and every far target is at distance two from both. The exact cofacial double-port corridor of the earlier manuscript gives gamma_F=1 in the compressed graph; add S, cost<=3. Recurse on the residual outside the selected packing's radius-two union, lifting all covers. This proves the claimed factor. The graph itself need not be K5-free for the multiplicative assertion.

**Theorem D.** In the K5-minor-free class, if the same cofacial highest-target hypothesis holds but adhesions of size three are permitted and each such planar parent adhesion is a facial triangle of the completed torso, then gamma_X<=4rho_X-1 for nonempty X.

Proof. The p>q reduction costs <=2q+3<=2p+1<=4p-1. The p=q>=2 reduction costs <=2p+3<=4p-1. If p=q=1, cover T by <=2; if some far target has a blocked marked boundary coverable by two centers, add those. The only other case is three marked pairwise distant ports with every far target at distance two from all three. In the compressed graph, inserting the virtual outer triangle and contracting the disjoint neighbor stars shows there is at most one such far target: two triple-spoke stars inside the triangle would cross (as in the earlier triple-corridor proof). Cover F with one center and add all S, costing four. Thus every local reduction costs <=4p. If exhausted and rho_Y=1 use the independently mathematically ACCEPTed K5-free packing-one three-center theorem; if rho_Y>=2, the p=1 cost four already suffices. For nonexhausted steps extend the residual packing and use its additive bound. Subcubic reductions cost three. This proves the additive assertion without assuming planar additive four in general.

**Theorem E (face-cover parameter).** If marks X in a plane graph G are contained in the union of f>=1 facial boundaries, then gamma_X<=2rho_X+2(f-1). This is an additive improvement when the number of faces is small relative to rho, with sharp coefficient two already at f=1.

Proof. Delete non-target/non-target edges and non-target leaves/isolates as in the one-face theorem; preserve the marked conflict and cover parameters. Choose one incident selected face for each target, discarding empty assigned faces. In each face draw a virtual star from an interior point to its assigned marks; tapered small closed neighborhoods of these disjoint stars on the sphere leave a surface with f (or fewer) holes and all marked vertices once each on the respective boundary components. All unmarked vertices are interior independent hubs adjacent only to marks. Enclose each hub's star in its small polygon with chord sides between consecutive neighbors, using a digon for degree two. Actual target-target edges and polygon sides form a noncrossing chord system with endpoints at marks; virtual boundary arcs connect consecutive marks on each hole. Star interiors contain their hubs and spokes and are kept intact.

The graph of boundary components joined by chord arcs may be disconnected. While so, some complementary region of the chord skeleton meets two of its connected components (the surface is connected; follow a path between components). It is not a star polygon, whose boundary is connected within one component. Add an arc in this region joining boundary marks of those two components, with interior disjoint from the skeleton and real graph; all boundary vertices of such regions are marks, and one can reach them along a corner of the region. Repeat until the component graph is connected. Equivalently this extends the usual chord subdivision of a disk to a surface with holes; the arcs need not be straight. Select f-1 arcs forming a spanning tree on the original boundary components, ignoring arcs whose ends belong to the same component. Cutting along these arcs successively merges distinct boundary components, leaving a disk. Their interiors are disjoint from G (for real target-target edges use a parallel arc in a sufficiently narrow strip); arcs may share endpoints. Let S be the set of endpoints, at most 2(f-1) marks. In G minus S the cuts are disjoint from all vertices and edges, so F=X minus N_G[S] lies on the boundary of one face of the cut-open graph. No length-at-most-two path between F targets can use S, so rho_F(G-S)=rho_F(G). The one-face theorem supplies a cover of F in G-S of size<=2rho_F, and S covers all other marks. This gives the claimed inequality. This argument also handles disconnected graphs by the same surface construction; no sum of component face counts is used.

## 5. Reproduction, scope and remaining task

[Exact regression](../sims/virtual_triple_transfer_agent3.py), Python 3 and NetworkX 3.6.1, computes optimal covers and packings via bitmask recurrences, constructs the proof's actual lifted covers, and checks their full-graph coverage and budget. Seeded random completed-planar-side gluing checks: 19,719 accepted random glues (17,896 slack, 1,815 one-center, 8 critical-assignment); 4,979 additional globally distant signature glues (4,495 slack, 475 distinct-assignment, 9 pair-assignment). An explicit last-case witness with Q=3, A1=S and C2 empty exercises the boundary-contraction certificate. These numbers do not purport to exhaust rare profile cases; the proof above is analytic.

Explicit residual witness: S={0,1,2}; side 1 has targets z,x0,x1,x2 and internally disjoint paths a--x_i--b_i--i--c_i--z. Side 2 has pair-arm targets y01,y02,y12, with center v_i adjacent to i and both pair targets involving i. Mark all S and the stated strict targets. Each side becomes planar on completion of S, the glued graph has rho=3, p1=2,p2=1, A1=S, A2 empty, C2 empty, and no port pair assignable to side 1. The contraction case is thus genuinely necessary in this proof's classification (not a ratio counterexample).

The source remains Cames van Batenburg, [arXiv:2607.13424v1, Q4.1](https://arxiv.org/html/2607.13424v1#S4.SS1). This proof strengthens the prior virtual-pair and one-center-boundary reductions to *full* conditional transfer. The sole remaining upper-bound-four obligation is the planar hereditary marked inequality itself, not another adhesion case. This is a conditional reduction and new unconditional restricted results, not a proof of the unrestricted constant four or a new counted solution. Comprehensive priority and independent review remain pending. The main new technique (minimum marked counterexample + completion/contraction of size-three separator) may apply to other marked packing-cover inequalities in minor-closed classes.
