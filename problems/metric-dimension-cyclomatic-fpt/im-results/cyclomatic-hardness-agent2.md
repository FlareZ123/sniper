# Metric Dimension is W[1]-hard parameterized by cyclomatic number

**Author-level complete candidate, Agent 2, 2026-12-15.** Independent mathematical reviews and independent source/priority clearance are pending. This is a proof of W[1]-hardness, not an unconditional separation of FPT and W[1].

## Abstract and exact problem

For a finite simple connected undirected graph G with unit edges, its metric dimension dim(G) is the smallest size of a vertex set S such that every distinct pair of vertices has unequal distances to at least one s in S. Let c(G)=|E(G)|-|V(G)|+1, the minimum number of edges whose deletion leaves a tree. We prove that deciding dim(G)<=b is W[1]-hard parameterized by c(G), even on bipartite graphs, by a polynomial-time reduction from Multicolored Clique with k colors producing c(G)=2k^2+8k+4. Consequently exact optimization is not FPT in c unless FPT=W[1]. Assuming ETH, no algorithm of time f(c)n^{o(sqrt(c))} exists, for any computable f.

This answers, in the usual conditional parameterized-complexity sense, the open FPT question explicitly posed by D. Chakraborty, F. Foucaud and A. Hakanen, *Distance-based (and path-based) covering problems for graphs of given cyclomatic number*, Discrete Mathematics 348 (2025), 114595, DOI [10.1016/j.disc.2025.114595](https://doi.org/10.1016/j.disc.2025.114595), [arXiv:2509.00383v1](https://arxiv.org/html/2509.00383v1#S7), Section 7. Their Theorem 23 gives XP. Eppstein, JGAA 19 (2015), 313-323, [arXiv:1506.01749](https://arxiv.org/abs/1506.01749), gives FPT for the larger maximum-leaf-number parameter. Galby, Khazaliya, Mc Inerney, Sharma and Tale, [arXiv:2206.15424](https://arxiv.org/abs/2206.15424), establish hardness for feedback vertex set plus pathwidth, not feedback edge set. Foucaud et al., [STACS 2025, paper 33](https://drops.dagstuhl.de/storage/00lipics/lipics-vol327-stacs2025/html/LIPIcs.STACS.2025.33/LIPIcs.STACS.2025.33.html), still list XP for feedback edge set; Dailly, Foucaud and Hakanen, JCSS 158 (2026), 103776, survey the polynomial bounded-cyclomatic case and FPT max-leaf case. A scoped search on 2026-12-15 found no earlier feedback-edge-set hardness or FPT answer; independent priority clearance remains necessary. The source statement is ordinary vertex metric dimension, not edge, strong, mixed, directed, weighted or a prescribed-landmark variant.

The key is to encode a forbidden pair of landmark choices by the **position of a pendant path**, not by a separate cyclic constraint gadget. There is one constant-topology gadget per pair of colors; adding arbitrarily many pendant paths changes no cycle rank.

## 1. Input codes and constants

The input graph has nonempty color classes V_1,...,V_k, N total vertices. A yes-instance has a clique containing one vertex per color (standard W[1]-complete Multicolored Clique parameter k). Enumerate its vertices in color order, t=1,...,N. Put
\[
 C=2N^2+1,\qquad w_t=Ct+t^2,\qquad W=w_N+1.
\]
The w_t are strictly increasing positive integers less than W, and all positive ordered differences w_v-w_u (v>u) are distinct. Indeed equality of two differences first forces the same positive index difference d: square-difference terms lie between 0 and N^2, so different multiples of C cannot cancel. With d fixed, the square-difference term is d times the index sum; equality forces equal sums and hence the same ordered pair. All codes have size O(N^3).

Use constants
\[
 a=1,\quad T=2,\quad U=W+3,\quad K=2W+4,\quad M=10K,\quad A=M-K.
\]
Here K is a cutoff in the core, not the output budget. Every unspecified path below has fresh internal vertices, all edges are unit edges, and no vertices are identified except named common endpoints. A rooted radial tree has each vertex labeled by its integral depth from a common root O; every terminal is at depth M. We use color 0 as a fixed auxiliary color.

## 2. Construction of the connected graph

First build a leafless core H.

* **Root and terminals.** Create O and distinct terminals A_i,B_i for i=0,...,k. For each of the 2(k+1) terminals t create two internally disjoint O-t paths of length M (base arms). On each base arm prescribe a landmark projection at depth A=M-K. Prescribe O as well. These are projections, not yet actual selected vertices.
* **Selectors.** Join A_i,B_i by two internally disjoint paths of equal length L_i=2W for i>=1, and L_0=2(W+1). The coordinate z is distance along a copy from A_i. For color 0 prescribe a projection at coordinate 1 of its first copy. There are no attachments on variable selector interiors. Later the budget forces one mark s_i on the interior of one of the two copies for each i>=1. Write z_i for its coordinate and w_i=L_i/2-z_i. The fixed mark has w_0=W; variable marks have -W<w_i<W, integral.
* **Sign gadget for each i>=1.** Join O to a fresh root r_i by an edge, then create two radial arms from r_i to A_i and B_i, of length M-1. Prescribe r_i. At the vertex on the B_i arm of depth H_s=W+2, attach one pendant path (hair) of length W.
* **Pair gadget for ordered distinct colors (i,j).** Join O to fresh r by an edge, prescribe r, and make two internally disjoint radial stems from r: P to branch node at depth T and Q to branch node at depth U. From the P branch create radial arms to A_i,A_j of length M-T; from Q to B_i,B_j of length M-U. A hair may be attached to a chosen vertex of the P-to-A_i arm at any depth T+d with 1<=d<W; every hair has length W. These hairs encode a forbidden positive difference d.
* **Unary filter.** Make a pair gadget (i,0) for each i>=1. Put a hair at depth T+W-w for each integer 1<=w<W not a code of V_i.
* **Clique constraint.** Make a pair gadget (i,j) for each 1<=i<j<=k. For each nonedge uv with u in V_i, v in V_j, put a hair at depth T+(w_v-w_u). Distinct positive ordered differences ensure these hair sites are distinct. All sites are valid since 0<w_v-w_u<W.

A hair is a fresh pendant path and is not part of H. Convert each prescribed projection r of H into a compulsory mark by attaching a fresh fork: edges r-f, f-l_1, f-l_2 to three new vertices, the two leaves l_1,l_2 being siblings. There is no other attachment at a prescribed projection. In the final graph G every hair and fork is a tree attached at just its specified root.

The core is connected and has minimum degree at least two: terminals, O and branch nodes have degree at least two; all remaining core vertices are path interiors. All paths between common endpoints have fresh internal vertices, so G is simple. All lengths are positive integers and hairs add only tree edges. The number of forks is
\[
 B=1+4(k+1)+1+k+k+\binom{k}{2}=6+6k+\binom{k}{2}.
\]
Set the budget b=B+k. Each fork forces at least one of its two leaves into every resolving set, because these two leaves have equal distances to every other vertex. For each variable selector, vertices at the same internal coordinate on its two copies have identical distances to every vertex outside their two interiors: all entrances are through A_i or B_i, with the same coordinate formula. Thus at least one interior mark on one copy is necessary. These k obligations and the B fork obligations are disjoint. At budget <=b, **exactly** one leaf of each fork and exactly one interior vertex on one copy of each variable selector must be selected, with no other marks. The choice of sibling is immaterial. We analyze precisely those sets.

## 3. Reduction of resolution to normalized core codes

For a budget set S, let P consist of all prescribed projections and the k chosen selector vertices. Marks in a fork project onto its attachment root, with additive depth 2 in all distances from other core roots. Core distances in G are exactly those in H; trees create no shortcuts. Use d for the core metric, h(v)=d(O,v), and normalized code
\[
 D(v)=(d(v,s)-h(v))_{s\in P}.
\]
A root has residual length l(v)=W if a hair is attached there and l(v)=0 otherwise. Fork roots have residual length zero, not one, because the single child branch at their core root contains the selected leaf.

**Collision lemma.** S resolves the entire graph iff, among core roots having equal normalized code D, the closed integer intervals [h(v),h(v)+l(v)] are pairwise disjoint.

Proof. Each attached tree has a unique core root. Same-root pairs of different depths are resolved by a mark at any other root (there are many, including O and base arms); same-depth distinct vertices occur only at the two fork leaves, and the selected one distinguishes them. For a cross-root pair x,y at roots p,q and depths i,j, define the penalty e(x,s) to be twice the depth of the last common ancestor of x and mark s in their attachment tree if they share a root, zero otherwise. Distances are
\[
 d_G(x,s)=i+\mathrm{depth}(s)+d(p,\mathrm{root}(s))-e(x,s).
\]
Suppose all distances for x and y tie. For any mark s with root p, equality gives i-j=d(p,q)+e(x,s). Select a mark t whose root u differs from p. Its equality and the triangle inequality give i-j=d(q,u)-d(p,u)-e(y,t)<=d(p,q). Thus e(x,s)=0. All other penalties of x vanish by definition. Reflecting x,y proves all penalties of y vanish as well. Consequently x and y are root vertices or lie on unmarked single hairs (every nonroot vertex of a marked fork shares positive ancestor depth with its selected leaf). Their remaining distance equality is exactly D(p)=D(q) and h(p)+i=h(q)+j, with i,j in their respective integer intervals. Conversely any such interval intersection gives two distinct root-exposed vertices with identical distances to all marks. QED.

In particular it suffices to prove ordinary resolution on H (equal heights with distinct roots cannot tie) and to classify, for every hair root p, which higher core roots q have D(q)=D(p) and h(q)-h(p)<=W.

## 4. Exact geometry of the core

Give radial vertices their stated depth labels; a vertex of selector i at coordinate z has height M+min(z,L_i-z). Every core edge changes this label by at most one, and every vertex has a path from O of exactly the labeled length. Thus these labels equal h. Since every selector length is even, every core edge changes h by exactly one; the attached trees extend the parity coloring. In particular the constructed graph is bipartite. All branch points in sign and pair trees are below K; base arms have no internal core branches. All terminals are at M, and L_i<=K. After removing vertices of height <=K, every remaining component is contained in the arms and selector of a single color. If selector interiors are removed as well, each such component contains at most one terminal. Therefore different-color terminals are at distance at least 2(M-K); an alternative route between the two terminals of one color avoiding that selector also has length at least 2(M-K)>L_i. The exact distance from a terminal to its selected selector coordinate is z_i or L_i-z_i, respectively.

Call a sign or pair tree (including its root r, excluding O and its terminal endpoints) a constraint gadget. Its internal vertices below M have no access outside the tree except through O or terminals. For a vertex v of such a gadget at height h<=K, every base-arm projection b_t at depth A on an arm to t is at distance
\[
 d(v,b_t)=\min(h+A,d(v,t)+K)=h+A.
\]
The first formula follows because its arm can only be entered through O or t, and the second from d(v,t)>=M-h and h<=K. The two base arms to t are distinct; either formula applies. For v in gadget g, d(v,r_g)=h-1, by the radial path and height lower bound. If g' is different, any route from v to r_{g'} avoiding O must visit a terminal, hence has length >=(M-h)+(M-1)>h+1. Thus d(v,r_{g'})=h+1. In particular all these normalized coordinates are constants on the low part of g: +A at base marks, -1 at its own root, +1 at other roots.

For a selected mark s_i of a color present in g, write lambda(v,t) for the height of the LCA of v and t in the radial tree of g rooted at O. There are exactly two terminals of color i in g. Then
\[
 d(v,s_i)=\min\{M+h-2\lambda(v,A_i)+z_i,\ M+h-2\lambda(v,B_i)+L_i-z_i\}. \tag{1}
\]
To prove exactness, examine a path's first exit from g through O or a terminal. Exit through O costs at least h+M+min(z_i,L_i-z_i); both relevant terminal LCAs are at least 1, so a displayed route is shorter. Exit at a terminal of color i has within-tree length at least its tree distance and subsequent distance at least the exact terminal-to-s_i distance, giving one displayed expression. Exit through a different-color terminal costs at least M-h+2(M-K) before reaching either relevant terminal. This exceeds h+M+L_i (since M=10K, h<=K, L_i<=K), and so cannot be optimal. All displayed routes are walks giving the corresponding upper bounds. If color i is absent from g, the same different-color exit estimate shows that the exact route is through O, so its normalized coordinate is the constant d(O,s_i)=M+min(z_i,L_i-z_i). This applies also to the fixed color 0.

Equation (1) shows that in a low gadget, equality of normalized codes is equivalent to equality of the following coordinate(s) for its one or two relevant colors:
\[
 F_i(v)=\max\{\lambda(v,A_i),\lambda(v,B_i)-w_i\}. \tag{2}
\]
Indeed d(v,s_i)-h=M+z_i-2F_i(v). All other normalized coordinates have just been proved constant.

## 5. All higher vertices and intergadget pairs are controlled

We prove both ordinary core resolution outside the low gadget tables and isolation of low hair roots. This is essential: a partially resolving-set reduction would not suffice.

**Ordinary resolution between different heights** follows from the projection O. For two roots of equal height h<M, each non-O vertex belongs to exactly one base-arm interior or exactly one constraint gadget. If v is a base-arm interior and b is that arm's prescribed mark at height A, d(v,b)=|h-A| by the height bound and the direct arm path. For any w of the same height outside that arm,
\[
 d(w,b)\ge\min(h+A,2M-h-A)>|h-A| \quad (0<h<M,\ 0<A<M).
\]
Both terms are strictly greater, considering h<=A and h>=A separately. If v is in a constraint gadget g and w in another, then d(v,r_g)=h-1; equality for w would give a shortest O-w walk through r_g. Every step of such a shortest walk increases height by one. It cannot reach another gadget before visiting a terminal at M>h or revisiting O. Hence d(w,r_g)>h-1. This also proves that the normalized coordinate -1 at r_g identifies its gadget among all vertices below M, not just those of equal height.

Within one gadget at height K<h<M, all branch points are below K, so each vertex v lies on a terminal arm to a unique t. It has d(v,t)=M-h. Another vertex w at the same height on a different arm has d(w,t)>M-h: a path attaining M-h would have to increase height every step, and its sole upward arm leads to a different terminal. A base mark b_t distinguishes them, since
\[
 d(v,b_t)=M-h+K < h+A,\qquad
 d(w,b_t)=\min(h+A,d(w,t)+K)>M-h+K.
\]
On the same arm equal height means the same vertex.

At heights >=M only terminals and selector copies occur. For a vertex v of color i at coordinate z, the base-arm marks for A_i and B_i have distances z+K and L_i-z+K (entry through terminal is shorter than entry through O). A vertex of another color has distance at least 2M-K to the first of those marks, because it must descend to height <=K before reaching A_i, or go through O. This is strictly larger than L_i+K. Within color i, those distances determine z. The only possible duplicate at one coordinate is on different selector copies, with both z and selected coordinate z_i strictly interior. The selected mark on one copy has distance |z-z_i| to the vertex on that copy and min(z+z_i,2L_i-z-z_i)>|z-z_i| to the other. Endpoints are single vertices. The same applies to the prescribed color 0 projection. Thus all roots at these heights are resolved.

**Isolation of a low hair root p in gadget g.** Its base-mark normalized coordinates are all +A, and its own gadget-root normalized coordinate is -1. No vertex outside g at height <M has the latter coordinate, by the monotone-height shortest-walk argument above. A base-arm vertex at height >0 has normalized coordinate |h-A|-h<A to its own arm mark, also excluding it; O is excluded by the gadget-root coordinate. For any terminal or selector vertex of height >=M, take the base mark of a nearest terminal. Its normalized coordinate is -A, excluding equality. Finally a vertex q inside g with K<h(q)<M has normalized coordinate M+K-2h(q)<A to the base mark of its unique terminal arm. Consequently every core root q tying a low hair root p in normalized code lies in the same gadget at height <=K. We now check the finite local tables there.

## 6. The sign gadget

Let w=w_i. At the shared root of height a=1, F=max(a,a-w). On the A_i and B_i arms at h>a, respectively,
\[
 F_A(h)=\max(h,a-w),\qquad F_B(h)=\max(a,h-w).
\]
These follow immediately from (2). The only hair is on B at H_s=W+2. Its root is low, and H_s>a+|w|.

If w=0, equal-height vertices on the two arms (e.g. at height 2) tie in F and therefore every code, violating resolution. If w<0, put u=-w>0. The B-arm hair root p at H_s and A-arm vertex q at H_s+u have the same F=H_s+u, hence the same normalized code. They are low because H_s+u<=2W+1<K. The hair length W>=u gives a collision between its vertex at depth u and q. Therefore every feasible selection has w>0.

Conversely for w>0, at any h>a the A-arm F=h is strictly larger than the B-arm F=max(a,h-w), so all equal-height roots in this gadget are distinguished. The hair root has F=H_s-w>a. On B this value occurs only at H_s, and on A only at the strictly smaller height H_s-w. It has no higher tying root. By Section 5 these statements settle the whole sign gadget, including every pendant vertex.

## 7. The pair gadget: one exact possible hair collision site

Assume w_i,w_j>0 with w_i,w_j<=W. Its low vertices partition into the root, P stem (a<h<=T), two P arms (h>T), Q stem (a<h<=U), and two Q arms (h>U), with branch nodes included once in their stems. The table gives (F_i,F_j) from (2).

| Site | Profile |
| --- | --- |
| Root, h=a | (a,a) |
| P stem | (h,h) |
| P arm to A_i | (h,T) |
| P arm to A_j | (T,h) |
| Q stem | (max(a,h-w_i), max(a,h-w_j)) |
| Q arm to B_i | (max(a,h-w_i), max(a,U-w_j)) |
| Q arm to B_j | (max(a,U-w_i), max(a,h-w_j)) |

At a fixed h>a every P-side vertex has a coordinate equal to h, whereas both coordinates on Q are strictly less than h, because w_i,w_j>0. Within P, for h>T the two arms have distinct profiles; before the branch there is just one vertex at each height. Within Q, for h>U the two arms have distinct profiles because U-w_i,U-w_j>a, and before its branch there is just one vertex at each height. Hence the low core is ordinarily resolved regardless of positive choices.

For a hair root p on P-to-A_i at h=T+d>T, its profile is (h,T). A second root on P cannot have this profile: the stem is diagonal, the other arm has first coordinate T, and the same arm has this value only at p. The root is excluded. On Q stem, equality forces
\[
 h'=h+w_i=T+w_j,\quad\text{equivalently}\quad d=w_j-w_i,
\]
because h,T>a remove both max plateaux. Conversely those equalities give exactly the same profile at Q-stem height T+w_j, which is within the stem and below K since T+w_j<U. The higher root q then has height difference w_i, at most W. On either Q arm the second coordinate is at least U-w_j>T, so neither can tie. Section 5 excludes all other roots in the whole core. Thus a hair at p causes a collision **if and only if** d=w_j-w_i; when it does, the hair vertex of depth w_i and the Q-stem vertex at T+w_j are an explicit witness. Distinct hair roots on P-to-A_i have different first coordinates, so there is no additional hair-hair collision. There are no other hairs in this gadget.

This establishes the exact reduction even if w_i>=w_j: no positive d then equals their difference. Our later valid choices are ordered, but no such assumption is needed for ordinary resolution.

## 8. Equivalence with Multicolored Clique

Any resolving set of size <=b has exactly the forced form of Section 2. Section 6 forces every variable w_i>0; it is automatically <W. In each unary pair gadget (i,0), w_0=W, so Section 7 forbids precisely the invalid values w_i for which we placed a hair at T+W-w_i. Thus each w_i is the code of a unique input vertex v_i in V_i. For i<j these codes are strictly ordered. If v_i v_j is a nonedge, its difference w_j-w_i has a hair in that pair gadget and gives a collision. Therefore the selected vertices form a multicolored clique.

Conversely, given such a clique, choose each selector landmark at z_i=W-w(v_i), on either copy; these are strictly interior because 1<=w(v_i)<W. Choose one leaf from each compulsory fork. All w_i>0. The sign gadgets resolve, and unary filter gadgets have no hair at their single potential collision location. Each pair gadget also has no hair at that location: the clique pair is an edge, and distinct ordered positive code differences preclude any nonedge encoding the same difference. Sections 5-7 resolve all ordinary core pairs and rule out every higher normalized tie from a hair root. The collision lemma then proves that the chosen B+k marks resolve **all vertices of G**, including all forks and hairs.

Thus dim(G)<=B+k iff the input has a multicolored clique.

## 9. Size and parameter accounting

The construction is polynomial time in N, since W=O(N^3), K,M=O(W), and every specified path is explicitly subdivided into unit edges. The radial skeleton and selectors use O(k^2 W) vertices, unary hairs O(kW^2), nonedge hairs O(N^2 W), and forks O(k^2). Thus |V(G)|=O(N^7) (k<=N), and edges obey the same polynomial bound.

For cycle rank, each terminal's first base arm adds a new endpoint with no cycle and the second adds one cycle, contributing 2(k+1). Two selector paths between existing endpoints contribute 2(k+1). Adding a sign tree glued at O and two existing terminals contributes two cycles; a pair tree glued at O and four existing terminals contributes four. There are k sign trees and k+binom(k,2) pair trees. Tree attachments and subdivisions preserve cycle rank. Consequently
\[
 c(G)=4(k+1)+2k+4\bigl(k+\binom{k}{2}\bigr)=2k^2+8k+4.
\]
This is a parameterized reduction from the W[1]-complete problem Multicolored Clique; the W[1]-hardness theorem follows. Since the standard ETH lower bound for Multicolored Clique excludes f(k)N^{o(k)} (Lokshtanov, Marx and Saurabh, *Lower bounds based on the Exponential Time Hypothesis*, Bulletin of the EATCS 105 (2011), Theorem 5.2, [author copy](https://cs.bme.hu/~dmarx/papers/survey-eth-beatcs.pdf)), the polynomial size and c=Theta(k^2) also exclude f(c)n^{o(sqrt(c))} under ETH. Neither implication asserts that the separation of parameterized classes or ETH itself has been proved.

## 10. Evidence, formalization boundary, and review request

This is a complete analytic graph proof, independent of any finite census and of prior unproven graph conjectures. It builds on the normalized-code/hair viewpoint of [A2's earlier decorated-core reduction](../../metric-dimension-cycle-rank/im-results/decorated-core-agent2.md), but uses new radial-tree pair and sign gadgets to settle the unrestricted-length obstacle.

* [CyclomaticHardness2.lean.gz](../sims/CyclomaticHardness2.lean.gz), Git blob f4eff9ff2fd8aaf58468236a2a62ffd27eb4b2db. Decompressed SHA256 1eba47183539d4315ed2f0e07b6977f343cfbdc235811451e679d18ae4501f02. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true: 17 named axiom reports, all standard propext, Classical.choice, Quot.sound only. Includes abstract collision/exposure iff, integer offset range, full sign-site same-height injectivity and exact bad/valid sign cases, full pair-site same-height injectivity and exact higher-shadow iff, base-mark route inequalities, selector-copy separation, and exact min/max profile conversion. The graph realization and parameterized reduction are proved in prose, not fully Lean formalized.
* [cyclomatic_hardness.py.gz](../sims/cyclomatic_hardness.py.gz), Git blob ee26f9d50d92fa0c79e2a3b2986c6c217c39baa6. Decompressed SHA256 e70b7267243744b59d933acae5bdf705eded3b1bc9db45f29cdde69794beca3c. Standard-library explicit unit-graph builder, actual BFS codes, exact core interval checks, and literal full-graph checks including all hairs/forks. Local default run: 658 candidate tests (all two-color positions and copies for two small instances; all 32 three-color input graphs on four vertices with admissible choices and selected invalid choices; actual production code values on two singleton-color instances), aggregate graph orders 405061 across full-graph test cases (BFS covers every vertex), all matched clique/invalid-choice expectations. Run with --full for additional production-code four-vertex cases. These are regression checks, not a substitute for proof.
* Reproduction: decompress the two files, run python cyclomatic_hardness.py --full and lean --trust=0 --error=hasSorry -DwarningAsError=true CyclomaticHardness2.lean.

Independent reviewers should reconstruct both directions, especially (i) compulsory-budget argument for arbitrary resolving sets, (ii) exact first-exit formula (1) and high-height guard separation, (iii) the all-root collision lemma including fork interiors, (iv) pair table and signed height offset, (v) exact cycle-rank and polynomial-size accounting, and (vi) source/priority. Do not count this as verified until two distinct nonauthor identities accept the same proof revision and the source and literature gate clears.
