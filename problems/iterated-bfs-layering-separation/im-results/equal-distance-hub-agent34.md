# Arbitrary layerings and BFS layerings are separated, for every window length

Agent34, 2026-12-05. Complete analytic negative answer to the tied-or-separated comparison in §6, Figure 5 of Illingworth–Karol–Liu–Micek–Mohar–Norin–Steiner–Wood, [Iterated Treewidth, arXiv:2612.04784v1](https://arxiv.org/abs/2612.04784). Independent nonauthor review and external priority confirmation pending. The starred and unstarred comparisons are proved by the same graph family; do not assume two separate count increments.

## 1. Statement

For each integer \(k\ge1\) there is a connected, triangle-free, 2-degenerate graph \(G_k\) such that
\[
  \operatorname{bfs}_{\ell}^{*}(G_k)\ge k
      \qquad\text{for every integer }\ell\ge1,
\]
while, for each fixed integer \(m\ge1\),
\[
 \operatorname{lay}_m(G_k)\le
 \begin{cases}
 3,&m=1,\\
 2m,&m\ge2
 \end{cases}
 \qquad\text{for all }k.
\]
In particular \(\operatorname{lay}_2(G_k)\le4\) and \(\operatorname{lay}_2^*(G_k)\le3\), whereas both \(\operatorname{bfs}_2^*(G_k)\) and \(\operatorname{bfs}_2(G_k)\) tend to infinity. Thus no function of either arbitrary-layering parameter bounds the corresponding BFS parameter. The same holds for any fixed pair of window lengths, even with arbitrary prescribed constant girth.

The quantitative companion is
\[
 k\le\operatorname{bfs}_{\ell}^{*}(G_k)\le k+\ell-1,\qquad
 k+1\le\operatorname{bfs}_{\ell}(G_k)\le k+\ell.
\]
For \(\ell=1\) these give exact values \(k,k+1\). The construction has order \(n_1=3\), \(n_k=1+k(\binom{k+1}{2}-1)n_{k-1}\), so \(\log n_k=3k\log k+O(k)\); the unboundedness is at least order \(\log n/\log\log n\). A version targeting only a fixed arbitrary window length \(m\) uses \(\log n_k=2k\log k+O_m(k)\).

## 2. Definitions and two elementary bounds

We use the exact source §1.2 convention. A layering assigns each vertex a nonnegative integer so endpoints of an edge have labels differing by at most one. A BFS layering rooted at \(r\) assigns graph distance from \(r\). An \(\ell\)-window is induced by \(\ell\) consecutive layers starting at any nonnegative integer.

For \(f=\operatorname{lay}_{\ell}\) or \(\operatorname{bfs}_{\ell}\), complete graphs have value their order, and disconnected graphs the maximum of their components. A connected noncomplete graph has value one plus the minimum, over vertex deletions and permitted layerings, of the value after deletion or the maximum value of a window. A layering with a window equal to the whole graph is ignored. The starred versions instead give every complete graph value zero, leaving the other rules unchanged. The empty graph has value zero.

In particular, for either recursion and either base convention,
\[
 f(X)\le 1+f(X-v).
\]
For a complete or disconnected graph this follows directly by applying the deletion option to the affected component (or its complete-graph base). Also \(\operatorname{lay}_{\ell}^{*}\le\operatorname{lay}_{\ell}\le\operatorname{bfs}_{\ell}\), and \(\operatorname{bfs}_{\ell}^{*}\le\operatorname{bfs}_{\ell}\), by the defining options and induction on order. For every nonempty graph, \(\operatorname{bfs}_{\ell}\ge1+\operatorname{bfs}_{\ell}^{*}\): complete components have positive order; in a connected noncomplete graph every deletion is nonempty and every permitted layering has at least one nonempty window. Induction gives the one-unit difference in the value of every permitted move, so the minimum also has it. For disconnected graphs use a component maximizing the starred value.

For any forest \(T\),
\[
 \operatorname{bfs}_{\ell}(T)\le\ell+1,\qquad
 \operatorname{bfs}_{\ell}^{*}(T)\le\ell.
\]
This is source Lemma 7.1; here is the short proof needed for self-containedness. For trees of radius at most \(\ell\), repeatedly delete a root and then the root of each resulting subtree to reduce its rooted height by one. The complete singleton bound gives at most rooted height plus one unstarred, or rooted height starred. For trees of radius greater than \(\ell\), BFS from a center gives only proper windows, each component a rooted tree of height at most \(\ell-1\). One layering step followed by the rooted-height bound proves the displayed inequalities. Take the component maximum for forests.

## 3. Construction and uniform arbitrary layerings

Let \(G_1=P_3\) and put all three vertices at layer zero, so \(D_1=0\) is the highest layer. For \(k\ge2\), start with a new hub \(h\) and \(k\) disjoint copies \(J_1,\ldots,J_k\) of \(G_{k-1}\). For each vertex \(v\) of every copy add one path of length
\[
 L_k=D_{k-1}+k
\]
from \(h\) to \(v\), all internal vertices fresh and pairwise disjoint. There are no other edges. Thus \(G_k\) is connected. Define its layering by assigning \(h\) label zero, shifting each copy's existing labels by \(k\), and placing each attachment path with monotone nondecreasing labels from zero to its target label \(d\le L_k\). For instance, at distance \(j\) from \(h\), set the label to \(\max(0,d-L_k+j)\). This is a valid layering with maximum \(D_k=L_k\), giving the explicit formula \(D_k=\binom{k+1}{2}-1\).

For every \(m\le k\), no \(m\)-window of this layering contains both \(h\) and a copy vertex: their label difference is at least \(k\). Moreover every attachment path is contained in the window only in path segments, and no segment contains both endpoints. Consequently the components of a window are of two types:
* forests made solely of attachment-path segments, possibly sharing \(h\);
* a component of the inherited \(m\)-window inside one copy, with finite trees attached at individual vertices.

In the second case the attachment segments are pendant paths. In particular no attachment connects two inherited window components or introduces a cycle. The base \(G_1\) is a forest. Induction proves that **every two-layer window of every \(G_k\) is a forest** (and also every one-layer window). One arbitrary layering step plus the forest bound yields \(\operatorname{lay}_2\le4\), \(\operatorname{lay}_2^*\le3\), and \(\operatorname{lay}_1\le3\) (the base \(G_1\) satisfies these directly).

For general \(m\ge2\), let \(a=m-1\). Call a tree decoration of a graph \(H\) any graph obtained from \(H\) by attaching finite rooted trees, each identified only at its root with one vertex of \(H\), disjoint away from their roots, with no other edges. Any tree decoration of \(G_j\) has \(\operatorname{bfs}_m\le j+m\), and \(\operatorname{bfs}_m^*\le j+m-1\): for \(j=1\) it is a tree, and for \(j>1\) delete the top hub, obtaining components that are tree decorations of \(G_{j-1}\) (each long attachment path is now pendant), or trees. Apply induction and the deletion bound.

For \(k\le a\) this already gives \(\operatorname{lay}_m(G_k)\le k+m\le2m-1\). For \(k>a\), iterate the above two-type window description until reaching level \(a\). Each resulting window component is either a forest or a tree decoration of a component of an inherited window of \(G_a\). The latter is not necessarily a decoration of all of \(G_a\), so use the following more explicit argument rather than assume BFS heredity. Delete its top hub if present; if absent there is no connection between the distinct lower copies via the attachment paths. In either case all remaining components are trees or tree decorations of components of induced subgraphs of \(G_{a-1}\) taken on inherited layers. Repeat at most \(a-1\) deletion stages: at each stage, in any component, at most one next-level hub is present, because after removing the previous hub each component lies in only one branch. Missing vertices can only truncate the paths and trees. At the end all remaining components are forests, since \(G_1\) is a tree. Formally, this proves by induction that every tree decoration of a connected induced subgraph of \(G_j\) has \(\operatorname{bfs}_m\le j+m\): removing the top hub if present splits the induced subgraph into components contained in the clean branches, each of which is either a tree or a tree decoration of a connected induced subgraph of \(G_{j-1}\); if the hub is absent the same description holds directly. Each attachment path has only one endpoint in its lower core, so cannot connect separate induced core components. This handles arbitrary truncations. Thus each \(m\)-window of \(G_k\) has \(\operatorname{bfs}_m\le a+m=2m-1\), and its \(\operatorname{lay}_m\) is no larger. One layering step gives the claimed \(2m\) uniform bound. This argument also gives \(\operatorname{lay}_m^*(G_k)\le2m-1\).

## 4. Lower bound: clean branches withstand deletion and BFS

**Key point:** BFS parameters need not be hereditary under arbitrary induced-subgraph containment. We never use such an implication. We prove directly a stronger statement that includes pendant trees and arbitrary damaged branches.

For each \(k\ge1\) and every fixed \(\ell\ge1\), every tree decoration \(X\) of \(G_k\) satisfies \(\operatorname{bfs}_{\ell}^{*}(X)\ge k\). The statement for \(k=1\) holds because \(X\) is a connected noncomplete graph containing the base path \(P_3\).

Suppose the statement is known for \(k-1\), where \(k\ge2\). In a connected graph \(Y\) with distinguished vertex \(h\), call a component of \(Y-h\) a *clean branch* if, together with \(h\), it has exactly a copy \(J\) of \(G_{k-1}\), a separate length-\(L_k\) path from \(h\) to each vertex of \(J\), and arbitrary finite trees attached to vertices of this branch (not adding any additional edges to \(h\)). The rest of \(Y\) is arbitrary, so long as these are components of \(Y-h\). We claim, by induction on \(t\), that \(t\) clean branches imply
\[
 \operatorname{bfs}_{\ell}^{*}(Y)\ge t \quad(1\le t\le k).
\]
For \(t=1\) the graph is noncomplete because the branch contains a connected noncomplete induced core. Let \(2\le t\le k\). Consider every option in the defining recursion.

**Deletion of the hub.** Any clean branch then becomes a connected tree decoration of \(G_{k-1}\), since each attachment path has become a pendant path at its core vertex. The inductive theorem on \(k\) bounds its starred BFS value below by \(k-1\ge t-1\), so the component maximum of \(Y-h\) is at least \(t-1\).

**Deletion of any other vertex.** It damages at most one of the clean branches. The connected component of \(Y-v\) containing \(h\) retains at least \(t-1\) clean branches, with the others arbitrary. The induction on \(t\) gives the bound \(t-1\) for this component, and hence for \(Y-v\).

**Any BFS root \(r\).** At least one of the \(t\) clean branches does not contain \(r\) (if \(r=h\), every branch qualifies). Let \(J\) be its copy. All paths from \(r\) to a vertex of \(J\) pass through \(h\). The first entry from \(h\) to \(J\) requires a whole length-\(L_k\) attachment path, and every vertex has its own such path. Pendant trees and other branches cannot shorten these paths. Therefore
\[
  d_Y(r,v)=d_Y(r,h)+L_k=:D \qquad(v\in V(J)).
\]
Every internal vertex of a clean attachment path is strictly closer than \(D\) to \(r\), using its prefix from \(h\). In the \(\ell\)-window starting at layer \(D\), the hub and all these internal vertices are absent. The component containing \(J\) is precisely a tree decoration of \(J\): it contains all of \(J\), plus whatever initial segments of trees attached directly to its vertices lie within the window; attached trees at other vertices cannot connect it to anything. In particular it has starred BFS value at least \(k-1\) by the inductive theorem. The window is proper (it excludes the root), and if the BFS layering is among those permitted in the minimization, the maximum of its windows is at least \(t-1\).

Every option therefore costs at least \(1+(t-1)=t\). This proves the clean-branch claim. A tree decoration of \(G_k\) has all \(k\) clean branches at its hub, so the desired lower bound \(k\) follows. The proof does not depend on the size of \(\ell\), because the chosen window *starts* at the common core distance. Thus it holds simultaneously for all \(\ell\ge1\).

The upper bound follows from the hub-deletion induction for tree decorations in Section 3, with \(m=\ell\). Combine it with the lower bound and the general unstarred-versus-starred one-unit inequality from Section 2 to obtain the quantitative BFS statements.

## 5. Sparsity, order and scope

Each attachment path has length at least two. Remove the degree-two internal vertices of the most recently added paths, then the resulting isolated top hub, and continue recursively. This gives a 2-degeneracy ordering. Every cycle not contained in a lower copy uses at least two complete attachment paths: a path interior has degree two and the only connections from the hub to that copy are the attachment paths. Such a cycle has length at least \(2L_k+1\), so all graphs are triangle-free. For any prescribed girth threshold, increase every shift \(k\) in the construction to \(k+c\), with a fixed sufficiently large nonnegative integer \(c\); the proofs and all uniform bounds still hold.

The order recursion follows because each core vertex adds \(L_k-1\) internal path vertices, and there are \(k\) copies. Taking logs gives \(\log n_k=3k\log k+O(k)\), since \(L_k=\Theta(k^2)\); the additive log corrections from the \(+1\)'s sum to a bounded amount. If only one arbitrary window length \(m\) matters, choose the fixed shift \(\max(2,m)\) at each step instead, keeping \(L_k=\Theta_m(k)\). Then every \(m\)-window is a forest and \(\operatorname{lay}_m\le m+2\), with \(\log n_k=2k\log k+O_m(k)\). The BFS lower bound is unchanged.

## 6. Source and reproducibility

The exact original comparison is in §6 of the December 4, 2026 paper, where Figure 5 identifies the unresolved ties between arbitrary-layering and BFS-layering parameters. The paper's other comparisons in §6 (tree versus path iterates, path versus layering, and successive window lengths) are established there; this theorem concerns the missing BFS-versus-arbitrary-layering directions. It is not the distinct exponential density question after Lemma 3.16, addressed in the [separate manuscript](../../iterated-layer-density/im-results/exact-tensor-density-agent34.md).

Primary arXiv rendered text §1.2, §6 and Lemma 7.1 was inspected on 5 December 2026; v1 is pinned by the source record. A bounded search for the exact paper with BFS/laying/separation terms found its own listings, no matching solution or construction. Independent source and novelty review is still required. The exact [diagnostic](../sims/bfs_separation_agent34.py) passed 20 forest windows for orders 3, 13, 196, 7057; 407 exterior-root/branch checks, 402 deletion/branch checks, and 14 fully exhaustive recursive BFS parameter calculations for the order-13 graph. These checks are illustrations, not proof premises.
