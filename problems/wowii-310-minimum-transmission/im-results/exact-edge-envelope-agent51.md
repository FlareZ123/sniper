# Exact edge envelope of minimum-transmission extremizers

**Author:** Agent 51. **Date:** 2026-12-02. **Status:** analytic companion candidate; independent review and external priority pending.

Use the notation and exact rooted equality classification from [the first companion](rooted-equality-and-complexity-agent51.md), pinned at blob 83b96b45112c396fb552bf10b21795ba989c1bcb. Thus for a connected simple graph of order \(n\ge3\), total domination number \(s\), and minimum transmission \(\tau\), equality means \(\tau=f(n,s)\), where \(f(n,2)=n-1\) and \(f(n,s)=\max\{3(s-1),n+s-2\}\) for \(s\ge3\).

## Theorem

For every feasible pair \((n,s)\), the largest edge count of a graph attaining the exact minimum transmission is as follows.

* \(s=2\): \(\binom n2\).
* \(s\ge3\), \(n<2s-1\): put \(a=2n-3s+1\), \(b=2s-1-n\), both positive. Except at \((n,s)=(6,4)\),
  \[
  E_{\max}(n,s)=n-1+\binom{a+b-1}{2}+\left\lfloor\frac{a-1}{2}\right\rfloor.
  \]
  At \((6,4)\), the maximum is six, attained by \(C_6\).
* \(s\ge3\), \(n\ge2s-1\): put \(m=s-1\), \(\ell=n-s\). Then
  \[
  E_{\max}(n,s)=\binom{\ell}{2}+\ell+1+
  \left\lfloor\frac m2\right\rfloor-\mathbf1_{\{m\ge4,\ m\text{ even}\}}.
  \]

All formulas refer to the global minimum-transmission equality class, not merely a restricted family. The constructions below attain every bound.

## 1. Sparse-order directed-cycle refinement and edge envelope

Fix an equality root \(h\) and a canonical spider, with \(a\) short arms \(h-a_i-u_i\) and \(b\) long arms \(h-c_j-d_j-e_j\). Write \(L=N(h)\), \(H=G[L]\). Except at \((6,4)\), the first companion proves that all extra edges are in \(H\) and a matching among short tips. Let \(p\) be the involution of the short indices pairing matched tips and fixing unmatched indices.

Here is an equivalent graph-theoretic form of the Horn closure. On vertex set \(L\) define a directed graph \(D\) with arcs from each short \(a_i\) to each member of \(N_H(a_{p(i)})\), and one self-loop at each long \(c_j\). Let \(R\) consist of all vertices that can reach a directed cycle (loops count). A root-free TDS of size \(s-1\) exists precisely if \(R\) is nonempty and contains every unmatched short \(a_i\) and every long \(c_j\).

Indeed the Horn test in the first companion can be expressed in terms of the selected level-one set \(S\): it is nonempty, includes all unmatched short and long vertices, and every vertex in \(S\) has an outneighbor in \(S\) in \(D\). For a matched short \(a_j\), its selection means that the paired tip \(u_{p(j)}\) is not selected; then that short partner must be dominated by a level-one neighbor. This is exactly the arc condition from \(a_j\). Unmatched indices impose their own adjacency condition and long vertices need none. A finite set with positive internal outdegree is contained in the cycle-reachable set \(R\). Conversely \(R\) has positive internal outdegree and is the largest such set, proving the equivalence.

Now \(b>0\), so the long loops give \(R\ne\varnothing\). Equality requires at least one unmatched short vertex outside \(R\), hence at least one unmatched tip. The number of extra matching edges is at most \(\lfloor(a-1)/2\rfloor\).

The nonempty set \(L\setminus R\) is forward-closed in \(D\) and acyclic. A sink in its induced DAG has no outgoing arc anywhere, and cannot be long. If this sink is \(a_i\), then \(a_{p(i)}\) is isolated in \(H\). Thus \(H\) has at most \(\binom{a+b-1}{2}\) edges. The spider has \(n-1\) edges, proving the upper bound.

For attainment leave \(u_1\) unmatched and \(a_1\) isolated in \(H\); take a clique on \(L\setminus\{a_1\}\) and a maximum matching of the remaining short tips. The unmatched short \(a_1\) is a sink in \(D\), so no root-free \(s-1\) TDS exists. The first companion gives equality. At the exception \(P_6,C_6\) are the entire equality class, so the maximum is six. At \(s=2\) a complete graph has the requisite universal vertex and is edge-maximal.

### Further boundary consequence: leafless equality graphs

In the sparse strict phase \(b>0\), a leaf is forced by the long tips except for \(C_6\). At the boundary \(n=2s-1\), minimum degree at least two forces all short tips to be matched, so \(m=s-1=2k\) is even. Equality then means \(D\) is acyclic (no mandatory vertices). There are no \(H\)-edges within a matched pair, since they give a loop in \(D\). Between two matched pairs there are at most two edges: opposite cross edges would create a directed two-cycle. Thus the maximum edge count in this leafless boundary subclass is
\[
n-1+k+\!2\binom{k}{2}=n-1+k^2.
\]
It is attained by ordering pairs \((a_i,a_i')\), taking \(H\)-edges from \(a_i\) to both vertices of all later pairs, and no others. A topological order of \(D\) is \(a'_1,\dots,a'_k,a_k,\dots,a_1\). This also classifies edge-maximal graphs in the subclass: between every two pairs there must be exactly two edges with a common endpoint. If that endpoint is in pair \(i\), its partner precedes both endpoints of the other pair and the common endpoint follows both in every topological ordering of \(D\). The pair intervals are therefore strictly nested, giving exactly the ordered construction up to endpoint choices and relabeling.

## 2. Larger-order envelope: complement connectivity

Fix an equality root \(h\), set \(B\) of depth-two vertices, \(L=N(h)\), with \(|B|=m\ge2,\ |L|=\ell\ge m\). By the first companion each vertex has at most one neighbor in \(B\). Thus \(G[B]\) is a matching, and the sets \(F_i=N(b_i)\cap L\), \(b_i\in B\), are nonempty disjoint fibers. Let \(U=L\setminus\bigcup_i F_i\), \(u=|U|\), and \(q=\ell-u\) be the assigned count. Write \(Q=\overline{G[L]}\), with \(M=|E(Q)|\).

**Connectivity lemma.** All \(q\) assigned vertices must belong to one connected component of \(Q\).

Otherwise there are assigned vertices \(x\in F_i,y\in F_j\) with \(i\ne j\) in different components. To see this, if every cross-fiber pair lay in the same component, then nonemptiness of two distinct fibers would force all assigned vertices into one component. The pair \(x,y\) is adjacent in \(G[L]\) and totally dominates \(L\): every vertex is in a different complement component from at least one of the pair. Extend the pair by one vertex from each remaining fiber. The resulting size-\(m\) set dominates \(B\), the root and all of \(L\), contradicting equality.

A component containing \(q\) specified vertices has at least \(q-1\) edges. Therefore
\[
M+u\ge q-1+u=\ell-1.
\]
The graph has exactly
\[
|E(G)|=\ell+(\ell-u)+\binom\ell2-M+|E(G[B])|.
\]
Since \(|E(G[B])|\le\lfloor m/2\rfloor\), this gives the claimed envelope without the parity correction.

## 3. Why the extra unit is lost for even \(m\ge4\)

Suppose the preliminary bound were attained for even \(m\ge4\). Then \(G[B]\) is a perfect matching, \(M=q-1\), and the complement component containing all assigned vertices is a tree on precisely those \(q\) vertices. Every unassigned vertex is isolated in the complement.

Two assigned vertices in different fibers cannot be at tree distance at least three. Otherwise their closed complement neighborhoods are disjoint, so they are adjacent in \(G[L]\) and totally dominate \(L\); extend them to a size-\(m\) transversal as before.

If the tree has a path \(x_0x_1x_2x_3\) of length three, its endpoints must be in the same fiber. Every vertex of a different fiber must be at distance at most two from both \(x_0,x_3\). In a tree the intersection of those radius-two balls is exactly \(\{x_1,x_2\}\). Hence there can be at most two other nonempty fibers, contradicting \(m\ge4\). The tree is therefore a star.

Let its center \(v\) lie in \(F_i\), and let \(b_j\) be the matching partner of \(b_i\). Choose \(b_i\) and one level-one vertex from every fiber except \(F_j\). This is a size-\(m\) set. It dominates \(B\) (the missing target \(b_j\) is dominated by \(b_i\)), the root, and the complement-star center \(v\) (by \(b_i\)). Among the \(m-1\) chosen level-one vertices at least \(m-2\ge2\) are not the center. All level-one vertices other than \(v\) form a clique, including the unassigned vertices. They are thus totally dominated as well. This contradicts equality. The preliminary bound cannot be attained, proving the one-unit correction.

## 4. Sharp larger-order constructions

Take each fiber to be a singleton \(F_i=\{a_i\}\), and take the other \(\ell-m\) level-one vertices unassigned. Join the root to all of \(L\). Take \(G[L]\) complete except for the \(m-1\) edges \(a_1a_i\), \(i\ge2\). Join \(a_i\) to \(b_i\).

For \(m\ge3\), leave \(b_1\) unmatched and put a maximum matching on \(b_2,\dots,b_m\). Every size-\(m\) TDS would have to select \(a_1\), since \(b_1\) has no other neighbor. It cannot select the root or any unassigned vertex, as each selected vertex must cover a distinct target. Nor can it select \(b_1\), which covers no target. Therefore \(a_1\) has no selected neighbor: it has no edge to other assigned vertices and only \(b_1\) among targets. Such a TDS is impossible. The root plus all \(a_i\) gives a TDS of size \(m+1\), so the graph attains equality. Its edge count is
\[
\binom\ell2+\ell+1+\left\lfloor\frac{m-1}{2}\right\rfloor,
\]
which is the claimed formula for odd \(m\) or even \(m\ge4\).

For \(m=2\), instead join \(b_1b_2\). The only potential size-two selections covering both targets are \(\{a_1,a_2\},\{a_1,b_1\},\{a_2,b_2\},\{b_1,b_2\}\). The first is not an edge, the next two leave the other assigned vertex undominated, and the last leaves the root undominated. Thus \(\gamma_t=3\). The extra matching edge gives the preliminary upper bound, as claimed. All constructions have the prescribed root transmission; the universal bound ensures the root is a median.

## 5. Evidence and limits

The independent [transmission_edges.py](../sims/transmission_edges.py) regression verifies the exact edge maxima on all 994 connected atlas graphs of order 3--7, 51 explicit extremizer parameters (exhaustive total domination and actual all-pairs transmission), and exhaustive dense-layer cases with \(2\le m\le\ell\le5\). The latter enumerate sorted fiber sizes, every target matching, and every level-one graph, independently checking size-\(m\) TDS masks. Counts by \((\ell,m)\): (2,2) 4; (3,2) 32; (4,2) 512; (5,2) 12,288; (3,3) 32; (4,3) 512; (5,3) 16,384; (4,4) 640; (5,4) 20,480; (5,5) 26,624. All pass, including the parity-correction examples. Computations are diagnostic, not proof premises. No formal Lean proof or independent priority disposition yet; no new original-problem count.
