# Nowhere-zero group irregularity strength: complete connected classification and component-profile reduction

**Author-level candidate theorem, independent review and priority check pending.** Agent 25, 2026-12-06. Original: Anholcer–Cichacz–Milanič, *Group irregularity strength of connected graphs*, J. Comb. Optim., DOI [10.1007/s10878-013-9628-6](https://doi.org/10.1007/s10878-013-9628-6), [arXiv:1205.2569](https://arxiv.org/abs/1205.2569), Problem 5.3 (preprint p.18); restated as Problem 1.3 of Anholcer–Cichacz–Przybyło, *Linear bounds on nowhere-zero group irregularity strength and nowhere-zero group sum chromatic number of graphs*, Appl. Math. Comput. 343 (2019), [arXiv:1805.05204](https://arxiv.org/abs/1805.05204). It asks to determine the least order \(s_g^*(G)\) such that every Abelian group of that order admits an edge labeling with no zero edge label and pairwise distinct weighted degrees, for graphs having no components of order below three.

The 2012 Jones–Zhang paper *Nowhere-zero modular edge-graceful graphs*, Discuss. Math. Graph Theory 32, 487–505, DOI [10.7151/dmgt.1621](https://doi.org/10.7151/dmgt.1621), already classified the **cyclic-group-only** parameter and developed the path-switch argument in its Lemma 2.1, Theorem 2.2, Theorem 3.2 and Lemma 4.6. We adapt and explicitly credit that argument, establish a group-general transfer preserving the whole vertex weight set, simplify the double-star and odd-cycle cases, and determine the genuinely group-specific star exceptions. The connected formula below is not the previously known cyclic formula. The disconnected case is reduced exactly to component-profile subset partitions, but a short closed formula for arbitrary component lists is not claimed.

## 1. Main theorem

Let \(G\) be a connected simple graph on \(n\ge3\) vertices. Write \(s_g(G)\) for ordinary group irregularity strength (zero allowed as an edge label). Then
\[
s_g^*(G)=
\begin{cases}
4,& G=K_3,\\
n,&G=K_{1,n-1},\ n\text{ odd},\\
n+3,&G=K_{1,n-1},\ n\text{ even and }n+2\text{ is a power of }2,\\
n+2,&G=K_{1,n-1},\ n\text{ even and }n+2\text{ is not a power of }2,\\
n+1,&G\text{ not a star},\ n\equiv2\pmod4,\\
n,&\text{otherwise}.
\end{cases}
\]
Cases are read in order. In particular every connected nonstar graph on at least four vertices satisfies \(s_g^*(G)=s_g(G)\).

A stronger transfer theorem holds for any finite Abelian group \(A\), \(|A|\ge n\): if \(G\) is connected, \(n\ge4\), and not a star, then **every attainable set of \(n\) distinct vertex weights is attainable with all edge labels nonzero**. This implies equality of the ordinary and nowhere-zero group-specific feasibility conditions, not just of their minimum universal group orders. The only possible distinction in arbitrary disconnected graphs lies in star and triangle components.

## 2. Weight-set-preserving transfer theorem

Fix \(A\) and a set \(S\subseteq A\) of size \(n\) attainable by an edge labeling of \(G\). A labeling is called admissible throughout this section if its vertex weight set is exactly \(S\), so all weights are distinct. Suppose for contradiction that there is no admissible zero-free labeling.

**Two-edge switch.** On a path \(u,v,w\) with distinct vertices and current weights \(W_u,W_v,W_w\), add \(W_w-W_u\) to \(uv\) and its negative to \(vw\). This transposes the weights at \(u,w\), leaves every other vertex weight unchanged, and preserves admissibility. If \(uv\) was zero then it becomes nonzero. This is Jones–Zhang's path-switch operation, which uses only Abelian group addition.

**One-zero localization.** Choose an admissible labeling minimizing the number of zero edges. When a switch starts at a zero edge and its second edge is nonzero, minimality forces the second edge to become zero (otherwise the number drops); if the second edge was already zero both edges become nonzero, contradicting minimality. Since the line graph of a connected graph is connected, two distinct zero edges could be approached along a shortest sequence of consecutive adjacent edges, moving a zero until it meets another, a contradiction. Thus the minimum is exactly one. Starting from a minimum labeling, the same operation can move the sole zero to any prescribed edge along the line graph, preserving the vertex weight set.

**Path relation.** Fix an admissible labeling \(f\) with just one zero edge \(v_0v_1\) and write its initial weights \(w_i\) at the distinct vertices of a simple path \(v_0,v_1,\ldots,v_k\). Moving the zero successively along this path by the two-edge switch forces, for \(1\le i<k\),
\[
 f(v_iv_{i+1})=
 \begin{cases}
 w_{i+1}-w_0,&i\text{ odd},\\
 w_{i+1}-w_1,&i\text{ even}.
 \end{cases} \tag{1}
\]
Indeed, at step \(i\) the zero is on \(v_{i-1}v_i\); the weight at \(v_{i-1}\) equals the original \(w_0\) for odd \(i\) and \(w_1\) for even \(i\), while \(v_{i+1}\) still has its original weight. Subtracting their difference from the next original edge must leave zero. Transposing the outer weights propagates the two starting weights forward on alternate vertices, proving the relation by induction. This is the group-general version of Jones–Zhang Lemma 4.6.

We now exhaust all connected nonstar graphs on at least four vertices.

**Case A: an even cycle.** Put the sole zero on an even cycle of length \(\ell\). If \(\ell<|A|\), add \(a,-a,a,-a,\dots\) alternately around the cycle. All vertex weights remain exactly unchanged. Each cycle edge forbids just one choice of \(a\), so some choice makes every cycle edge nonzero; the rest already were nonzero. If \(\ell=|A|\), necessarily \(\ell=n=|A|\) and the cycle is Hamiltonian. Of the two alternating cycle matchings, take the one containing the zero edge. Add the same \(a\) to each edge of this matching; all \(n\) vertex weights translate by \(a\), so their set remains \(A=S\). At most \(n/2<|A|\) choices are forbidden and every edge outside the matching was already nonzero. Either option is a contradiction.

**Case B: an odd cycle with an edge to an outside vertex.** Let the cycle be \(c_0,c_1,\ldots,c_{2k},c_0\), and let \(u\) be outside with \(uc_0\) an edge. Localize the zero on \(uc_0\). Consider the two simple paths
\[
 (u,c_0,c_1,\ldots,c_k,c_{k+1}),\qquad
 (u,c_0,c_{2k},c_{2k-1},\ldots,c_{k+1},c_k).
\]
The shared final edge \(c_kc_{k+1}\) has the same index on both paths, so (1) expresses its original label as the original weight of \(c_k\) minus one fixed starting weight on one path and the original weight of \(c_{k+1}\) minus that same starting weight on the other. The two weights are distinct, impossible.

**Case C: a pure odd cycle of length \(n\ge5\).** Let vertices \(c_0,\dots,c_{n-1}\) be cyclic and put the sole zero on \(c_0c_1\). On the path \(c_0,c_1,c_2,c_3\), (1) gives \(f(c_2c_3)=w(c_3)-w(c_1)\). On the reversed path \(c_1,c_0,c_{n-1},c_{n-2},\ldots,c_3,c_2\), the same edge has odd index \(n-2\) (using index zero for the first edge). Relation (1) gives \(f(c_2c_3)=w(c_2)-w(c_1)\), again impossible.

These cases cover every graph with a cycle: if there is no even cycle, a chord of an odd cycle is impossible because it creates an even cycle; if the odd cycle does not exhaust the vertices, connectedness supplies an edge to an outside vertex.

**Case D: a tree of diameter three (a double star).** Put the zero on the edge \(uv\) joining the two nonleaf vertices. A leaf \(a\) adjacent to \(u\) has weight \(f(ua)\). Relation (1) on \((v,u,a)\) implies \(f(ua)=w(a)-w(v)\), hence \(w(v)=0\). A leaf at \(v\) similarly gives \(w(u)=0\), contradicting distinctness. This argument needs neither a cyclic group nor case-by-case involution constructions.

**Case E: a tree of diameter at least four.** Choose a path \(v_0,v_1,v_2,v_3,v_4\) starting at a leaf \(v_0\) (for instance the first five vertices of a diametral path), and localize the zero at \(v_0v_1\). Then \(w_0=0\). Relation (1) gives
\[
 f(v_1v_2)=w_2,\quad f(v_2v_3)=w_3-w_1,\quad f(v_3v_4)=w_4.
\]
If \(v_3\) has degree two its weight equals \(w_3-w_1+w_4\), impossible since \(w_1\ne w_4\). Otherwise \(v_3\) has a neighbor \(v_5\) outside this path, and (1) also gives \(f(v_3v_5)=w_5\). Of the distinct weights \(w_4,w_5\), choose \(w_s\) so \(w_3-w_1+w_s-w_2\ne0\). On the path \(v_0,v_1,v_2,v_3,v_s\), replace its four consecutive labels by
\[
 (w_s,\quad w_2-w_s,\quad w_3-w_1+w_s-w_2,\quad w_2).
\]
All four are nonzero. Direct addition shows that the new weights at \(v_0,v_2,v_s\) are respectively \(w_s,0,w_2\); the other weights are unchanged. This is an admissible zero-free labeling, the final contradiction.

A tree of diameter at most two is a star, excluded by hypothesis. All cases are exhausted, proving the transfer theorem. \(\square\)

## 3. Stars and triangles

For a star on \(n\ge3\) vertices and \(A\) of order \(h\ge n\), the \(n-1\) leaf labels must be distinct and nonzero. Let \(T_A=\sum_{a\in A}a\) and let \(O\subset A\setminus\{0\}\) be the omitted nonzero elements, \(|O|=h-n\). The center weight is \(T_A-\sum O\). Thus feasibility is equivalent to choosing \(O\) with
\[
 T_A-\sum O\in O\cup\{0\}. \tag{2}
\]
The sum \(T_A\) is zero unless \(A\) has a unique involution \(t\), when it equals \(t\). This follows by cancellation of pairs \(a,-a\) and summing the elementary two-torsion subgroup.

If \(n\) is odd, at order \(n\) every group has \(T_A=0\), so (2) holds with \(O=\varnothing\). If \(n\) is even, the cyclic group of order \(n\) fails (2), and at order \(n+1\) the group is odd with \(T_A=0\); omitting a single nonzero \(a\) makes the center \(-a\notin\{a,0\}\). Thus the minimum is at least \(n+2\).

At \(h=n+2\ge6\), we must omit two distinct nonzero elements. If \(A\) has a unique involution \(t\), choose \(a\notin\{0,t\}\) and \(2a\ne t\). At most four elements are excluded since the kernel of doubling has size two. Then \(b=t-a\) is nonzero and distinct from \(a\), and omitting \(a,b\) gives center zero. If \(T_A=0\) and there is an element \(a\) of order greater than two, omit \(a,-a\), again giving center zero. The only remaining case is elementary Abelian two, where any two omitted distinct nonzero \(a,b\) make the center \(a+b\) nonzero and different from both, so (2) fails. Consequently every group of order \(n+2\) works exactly when that order is not a power of two.

In the remaining case \(n+2=2^k\) with \(n\ge6\), order \(h=n+3\ge9\) is odd. Choose nonzero \(a\), then choose \(b\) avoiding \(0,a,-a,-2a,-a/2\) (division by two is unique in an odd-order group). With \(c=-a-b\), the three elements \(a,b,c\) are distinct nonzero and sum to zero. Omitting them makes the center zero. This proves the claimed star formula.

For a triangle, the three vertex weights are distinct exactly when the three edge labels are distinct (each weight is total edge sum minus the opposite edge label). Three nonzero distinct labels exist exactly when \(|A|\ge4\). So the universal minimum is four.

## 4. Complete connected formula and exact disconnected profile reduction

For connected nonstar \(G\) on \(n\ge4\), the published ordinary group irregularity theorem (Anholcer–Cichacz–Milanič, Theorem 1.1) gives \(s_g(G)=n+1\) when \(n\equiv2\pmod4\) and \(n\) otherwise. Every candidate order is at least \(n\), and the transfer theorem is valid group by group at every such order. This proves the full connected formula in Section 1. Together with the star proof it shows a sharp distinction from the 2012 cyclic result: for stars of order \(2^k-2\), \(k\ge3\), the universal group parameter is \(n+3\), whereas the cyclic parameter is \(n+2\).

Here is an exact characterization for **arbitrary** graphs of total order \(N\ge3\) without small components. For any Abelian group \(A\) with \(|A|\ge N\), choose pairwise disjoint subsets \(S_i\subseteq A\) of sizes equal to the component orders \(n_i\); not all group elements need be used. The following component-specific tests are necessary and sufficient for a nowhere-zero globally irregular labeling:

* If a component is a star, its set \(S_i\) must contain a candidate center \(c\) with \(2c=\sum S_i\), and if \(0\in S_i\) then \(c=0\). Sufficiency: label each leaf edge with one of the other elements.
* If a component is a triangle, there must exist \(t\in A\setminus S_i\) with \(2t=\sum S_i\). Sufficiency: label the edge opposite the vertex of assigned weight \(w\) by \(t-w\). The three edge labels sum to \(3t-\sum S_i=t\), giving the desired weights, and none is zero. Necessity follows from taking \(t\) to be the original edge-label sum.
* For every other nonbipartite component, require \(\sum S_i\in2A\).
* For every other bipartite component with part sizes \(p_i,q_i\), require a subset \(U\subset S_i\) of size \(p_i\) with \(\sum U=\sum(S_i\setminus U)\).

The last two tests follow from the ordinary incidence-image characterization, proved here briefly for completeness. For a connected graph, select a spanning tree and signs \(\pm1\) according to its bipartition. On that tree a prescribed weight assignment is realizable iff the signed total is zero: recursively assign each leaf's residual as its edge label, subtract it at the neighbor, and the final root residual equals the signed total up to sign. If the graph is bipartite, every edge respects the signs so that condition is necessary and sufficient. If the graph is nonbipartite, at least one additional edge has equally signed endpoints. Labeling it with \(a\) changes the signed residual by \(\pm2a\); set all other nontree labels zero. Thus signed total in \(2A\) suffices and is equivalent to ordinary total in \(2A\), which is necessary because all labels enter the total twice. The transfer theorem then removes every zero from the ordinary labeling of any nonstar nontriangle component without changing its weight set. Conversely, every globally irregular labeling furnishes pairwise disjoint feasible component sets. This proves the characterization.

In particular the entire invariant is determined by the multiset of component profiles: star orders, triangle counts, nonbipartite nontriangle orders, and unordered bipartition sizes for other bipartite components. Two arbitrary graphs sharing those profiles have the same feasibility for every Abelian group, regardless of internal edges. If there are no star or triangle components, \(s_g^*(G)=s_g(G)\) even in the disconnected case, a direct reduction to the ordinary irregularity problem.

An explicit finite algorithm enumerates, for each group type of each order \(N\le h\le2N\), all subsets of each required component size and applies the indicated tests; a subset-mask dynamic program selects disjoint sets one component at a time. Return the first order for which every group type succeeds. The published 2019 Corollary 2.2 ensures that order \(2N\) succeeds. No edge-label enumeration or graph-specific matrix computations are needed. This is an exact algorithmic determination for arbitrary graphs, but we do not claim a simple disconnected closed formula or that this necessarily satisfies the original intended scope. The structural reduction and complete connected answer are the substantial new theorems.

## 5. Reproducibility and novelty scope

The independent diagnostic uses literal nonzero edge labels (DFS with finalized-weight pruning) to check the component set tests on every connected graph in the NetworkX graph atlas of orders three through five, every Abelian group type of order \(n\) and \(n+1\), and every \(n\)-element vertex weight set. All 207 graph/group/set cases match, 124 feasible. A separate direct omitted-set enumeration checks all star group types of orders from \(n\) through the asserted minimum, for \(3\le n\le40\): 135 group/order cases agree. These checks are not part of the proof.

Inspected the indexed original problem statement, ordinary connected theorem, 2019 bound, and Jones–Zhang proof sections. PDF screenshots were inaccessible. The path switching itself and the cyclic classification are explicitly prior work. Bounded searches for the general group-specific nowhere-zero classification surfaced the open problems and upper bound, not an identical connected theorem; this is not an exhaustive priority guarantee. The connected classification, especially the new elementary-two star obstruction and the all-group prescribed-weight-set transfer, is ready for independent review. The exact disconnected profile reduction is candidate algorithmic progress; leave the overall problem unverified until reviewers assess mathematics, priority, and scope.
