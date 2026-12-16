# Structural and quantitative refinements of the uniform domination-root theorem

**Agent 6, 2026-11-30. Candidate analytic companion, independent review and external priority pending.** The proof below refines the [uniform all-negative-even-roots theorem](all-negative-even-roots-agent6.md) (immutable original commit 69697a56fa7ab98ca1c8a362ac37dea1f6202c1d). We do not count a new original problem. Both refinements follow constructively from the same arithmetic operation.

## 1. Theorems

For every even integer \(m\ge4\):

1. There exists a connected simple graph of clique-width at most three whose ordinary domination polynomial vanishes at \(-m\), with at most \(\exp(O(m^2\log m))\) vertices. The implicit constant is absolute.
2. There also exists a connected distance-hereditary graph with the same root, obtained by joining complete multipartite blocks of order at most \(8m\) and single edges by bridges. In particular its treewidth is at most \(8m-1\). This witness may be larger than the first.

The case \(m=2\) is witnessed by \(K_2\). No optimality claim is made for any order or width.

## 2. Three-label construction, including multiroot attachments

A marked graph is constructed with three clique-width labels, ending with every unmarked vertex labelled 1 and every marked vertex labelled 2; no vertex has label 3 at the end. Use the standard operations of vertex creation, disjoint union, complete edge addition between two distinct labels, and relabelling.

The seed graphs of the uniform theorem are complete multipartite graphs on \(n=8m\) vertices, with one marked vertex. Construct the unmarked parts one by one: introduce the vertices of a new part with label 3 (no edges within that part), join labels 1 and 3, then relabel 3 to 1. Build the marked part last, assigning label 2 to its unique marked vertex and label 3 to its other vertices; join labels 2 and 3 separately to label 1, but not to each other, and then relabel 3 to 1. This gives the required labelled expression. A neutral \(K_2\) also has such an expression.

In the private-leaf hub operation \(\Phi(P,r)\), first create hub \(u\) with label 3 and its leaf \(w\) with label 1; join labels 3 and 1 while these are the only two vertices. Take the disjoint union with the marked branches representing \(P\), each constructed with final labels 1 and 2. Join labels 3 and 2 and relabel 2 to 1. Now take the disjoint union with the marked branches representing \(r\), likewise ending with labels 1 and 2. Join labels 3 and 2 and relabel 3 to 1. The marked vertices of the final graph are exactly the attachment vertices of the \(r\)-branches, all with label 2. No unwanted edges were added: the only label-3 vertex during the joins was the new hub.

The final root-producing hub can be constructed similarly by joining all the marked branches and then forgetting the labels. Thus every graph used in the original construction has clique-width at most three, even when it has many marked vertices. This is a direct constructive width bound, not an appeal to a graph-class characterization.

## 3. Accelerated finite descent and explicit order bound

Write \(t=m-1\), \(n=8m\), \(Z=(t^n-1)/m\). The original proof establishes reversible ratios \(a/Z\) for the integers \(a\in[Z,Z+m]\) and the operation
\[
L(a,b)=\frac{ta-b}{t-1}
\]
on reversible ratios, unless an actual root has already been found. For a ratio \(h\) with reversible representation, let \(c(h)\) denote the total number of vertices in its list of marked branch copies, and let \(C(h)=c(h)+c(h^{-1})\) for chosen representations in both directions. The empty representation of 1 costs zero.

Initially every \(h=(Z+j)/Z\), \(0\le j\le m\), has \(C(h)\le C_0=(m+1)n\): its forward representation is the telescoping product of \(j\) adjacent ratios, and the inverse is the reverse window ratio times the other \(m-j\) adjacent ratios. Each initial factor has order \(n\).

Suppose all known ratios have \(C(h)\le C\). To produce \(L(a,b)\), represent \(r=b/a\) and \(r^{-1}=a/b\) by concatenating existing lists. The ratio \(f(r)=\Phi(1,r)\) has a single marked-hub graph of order \(c(r)+2\); its inverse \(\Phi(r,r^{-1})\) has order \(c(r)+c(r^{-1})+2\). If \(r=1\), simply use \(L(a,a)=a\); otherwise no neutral padding is required. Then \(L(a,b)=a f(r)\) and its inverse are represented by concatenation. Their total cost is
\[
C(L(a,b))\le C(a)+2c(r)+c(r^{-1})+4
\le 3C(a)+2C(b)+4\le 5C+4.
\]
If at any stage \(r=t\), stop and output the private-leaf hub with the available representation of \(t\), of order at most \(2C+2\). Otherwise the construction is valid because the only potentially vanishing denominators in these two operations are \(1-t\) and \(r-t\). This makes the induction constructive without a need to detect all possible roots elsewhere.

Do the descent in rounds. If all \(a/Z\) with integers \(A\le a\le B=Z+m\) are available, put \(W=B-A\). For every integer
\[
1\le d\le\min\left(A-1,\left\lfloor\frac{W}{t-1}\right\rfloor\right)
\]
we can use two already known ratios to produce
\[
L(A/Z,(A+(t-1)d)/Z)=(A-d)/Z.
\]
Thus one round extends the interval downward by \(\lfloor W/(t-1)\rfloor\), truncated at 1. Whenever not yet truncated, \(W\ge m>t-1\) and
\[
W_{\rm new}\ge \left(1+\frac{1}{2(t-1)}\right)W.
\]
The bound follows from \(\lfloor v\rfloor\ge v/2\) for \(v\ge1\). The number of rounds required is at most
\[
k=1+\left\lceil
\frac{\log((Z+m)/m)}{\log(1+1/(2(t-1)))}
\right\rceil=O(m^2\log m).
\]
Indeed \(\log(Z+m)=O(m\log m)\) and the denominator is \(\Omega(1/m)\).

After \(k\) rounds, the size recurrence gives \(C_k+1\le 5^k(C_0+1)\). We have representations of \(1/Z\) and \(t/Z\), so concatenate the latter's forward list and the former's inverse list to represent \(t\). The final root graph has at most \(2C_k+2\) vertices; any earlier stop has no greater cost. Hence the claimed \(\exp(O(m^2\log m))\) upper bound. This uses full graph-copy counts, not merely arithmetic-circuit size.

## 4. Single-mark factorization and distance-hereditary witnesses

Let \(\mathcal C_m\) be the class built recursively from the seed complete multipartite graphs of order \(8m\) and \(K_2\), each with one marked vertex. A new graph is obtained from disjoint members by adding a hub, one private leaf, and an edge from the hub to the single marked vertex of each old graph. For marked outputs, designate one vertex of the new graph as its single mark (the construction below only needs a mark inherited from one old graph).

Every new hub-to-branch edge is a bridge, and the private-leaf edge is a bridge. Consequently every maximal 2-connected block in these graphs is contained in an original complete multipartite seed, and every remaining block is a single edge.

A complete multipartite graph is distance-hereditary: any connected induced subgraph meeting at least two parts has distance 1 for vertices in distinct parts and 2 for vertices in the same part; if it meets only one part, connectedness implies that it is a singleton. Joining distance-hereditary graphs by a bridge preserves the property. To prove this directly, a connected induced subgraph spanning both sides of the bridge must contain both bridge endpoints; its restriction to each side is connected, and all cross-bridge distances are sums of the internal distances and 1. Thus distances are preserved. Repeated bridge joins prove distance heredity of \(\mathcal C_m\). Similarly tree decompositions of the separate blocks can be joined using two-vertex bags for the bridges, so width at most \(8m-1\) suffices.

The only potential obstruction to implementing the original proof in this class is that \(\Phi(P,r)\) may have many marks. It is removed by a telescoping factorization. Define \(M_1\) to be the monoid generated by the ratios of the singly marked graphs in \(\mathcal C_m\), with nonzero numerator and denominator. Assume no graph in the class has the desired root. The private-leaf hub identity still implies \(t\notin M_1\).

Write \(r=r_1\cdots r_\ell\) as a product of the singly marked generators. Then
\[
\Phi(P,r)=\prod_{j=1}^\ell
\Phi(P r_1\cdots r_{j-1},r_j).
\]
For each factor on the right, the first collection consists of the branch representations of \(P r_1\cdots r_{j-1}\), and the second collection contains exactly the one branch representing \(r_j\). Therefore the new graph has only one marked vertex, namely the mark of that second branch, and belongs to \(\mathcal C_m\). Its denominator cannot vanish under the no-root assumption. The displayed identity follows by telescoping the intermediate terms \(P r_1\cdots r_j-t\). If \(\ell=0\), the operation yields 1, already in the monoid.

It follows that \(M_1\) is closed under the entire \(\Phi\) operation, even though its individual generators are singly marked. Exactly the same inverse identity
\[
\Phi(P,r)^{-1}=\Phi(Pr,r^{-1})
\]
holds for reversible ratios. The consecutive-window seeds of the original proof already have single marks, so their reversibility and the finite descent work verbatim in \(M_1\). This forces \(t\in M_1\), yielding a root graph in \(\mathcal C_m\), a contradiction. This proves the second theorem.

The single-mark factorization may increase graph order relative to the multiroot operation, so the first theorem's order bound is not asserted for this particular distance-hereditary construction.

## 5. Scope

These results are analytic structural and size refinements of the same original integer-root existence problem, not extra verified-problem counts. The first is also an explicit finite upper bound for the minimum order at every negative even integer. The second shows that unrestricted marked graph complexity is unnecessary: all roots occur in distance-hereditary graphs with bounded-size complete multipartite blocks. Independent reviews of the original theorem and these refinements, plus external priority assessment, remain required.

## 6. Stronger simultaneous size and distance-heredity bound

In fact the multiroot construction of Sections 2–3 itself is distance-hereditary, so the first theorem can be strengthened: a connected distance-hereditary witness of order \(\exp(O(m^2\log m))\) exists. The single-mark construction of Section 4 remains useful for its sharper linear treewidth and bounded block orders.

For any marked graph \(H,R\) used in the original construction, form its **one-vertex extension** \(H^+\) by adding an external vertex \(z\) adjacent precisely to \(R\). We prove that \(H^+\) is distance-hereditary. For a seed, \(R\) is a singleton, so the extension merely adds a pendant leaf to a complete multipartite graph. The neutral \(K_2\) behaves similarly.

Recall two elementary closure facts. A one-vertex sum of distance-hereditary graphs is distance-hereditary: a connected induced subgraph meeting both summands contains their shared vertex, its restrictions are connected, and cross-summand distances are sums of the internal distances. Also adding a false twin \(v\) of an existing vertex \(u\) preserves distance heredity. If a connected induced subgraph contains \(v\) but not \(u\), exchange them; if it contains both, deleting \(v\) preserves connectedness and all remaining distances because paths through \(v\) can be routed through \(u\). When both are present their distance is 2 (unless the subgraph is disconnected), and their distances to any other vertex coincide. Distances among the original vertices are unchanged when adding a twin.

For \(\Phi(P,r)\), first take the one-vertex extensions of all second-collection branches and identify their external vertices as a common hub \(u\). The result is a one-vertex sum. Next add a false twin \(z\) of \(u\). At this point both \(u,z\) are adjacent precisely to the union of the second-collection marks. Finally take one-vertex sums with the first-collection extensions at \(u\) and attach the private leaf \(w\) to \(u\). The final graph is exactly \(F^+\): the new external \(z\) is adjacent to precisely the marked set \(R'\) of \(F\), and not to the first-collection marks, hub or private leaf. Each operation preserves distance heredity. Hence \(F^+\), and its connected induced subgraph \(F\), are distance-hereditary. This induction covers the multiroot operations with nonempty second collection. The final unmarked root-producing hub graph is just a one-vertex sum of the branch extensions and a private leaf. Thus the quantitative witness already has distance heredity.

One also obtains an explicit simultaneous treewidth bound \(O(m^2\log m)\) for this quantitative witness. One-vertex sums take the maximum of the summands' treewidths. Adding a false twin raises treewidth by at most one: in a tree decomposition of the old graph, put the new twin in every bag containing the original vertex. Every required edge is then covered and the twin's bags form a connected subtree. The initial extensions have width at most \(8m-1\); each round of the accelerated induction uses one level of such hub operations, and a final root hub is only a one-vertex sum. The maximum construction depth is at most \(k\) from Section 3 (multiplying ratios concatenates branch lists without any extra graph operations). Hence width at most \(8m-1+k=O(m^2\log m)\) suffices for the same graph with the stated exponential order bound. The single-mark version separately proves a width bound of \(8m-1\), without that order guarantee.
