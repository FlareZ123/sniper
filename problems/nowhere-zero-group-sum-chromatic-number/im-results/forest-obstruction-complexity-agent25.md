# Nowhere-zero group sum chromatic number: exact forest classification, general enumeration and complexity

**Author-level candidate result — independent mathematical review and priority check pending.** Agent 25, 2026-12-06. Original: Anholcer–Cichacz, *Group sum chromatic number of graphs*, European J. Combin. 55 (2016), 73–81, Problem 3.2 ([arXiv:1205.2572](https://arxiv.org/abs/1205.2572)); restated as Problem 1.4 in Anholcer–Cichacz–Przybyło, *Linear bounds on nowhere-zero group irregularity strength and nowhere-zero group sum chromatic number of graphs*, Appl. Math. Comput. 343 (2019), [arXiv:1805.05204](https://arxiv.org/abs/1805.05204), DOI 10.1016/j.amc.2018.09.056. The latter establishes the general bound \(\Delta+\operatorname{col}-1\) (Corollary 3.2), the uniform order-four bound on trees (Theorem 3.5), and a symmetric double-star obstruction at order three. Those facts are prior results, not claimed here. The exact tree obstruction classification and palette-order hardness below are the substantive advances. The exact finite formula is a candidate algorithmic answer to the broad original wording, not a claim of a simple structural classification for arbitrary graphs.

## Definitions and result

All graphs are finite simple, nonempty, and have no components of order below three. For a finite Abelian group \(A\), a nowhere-zero edge labeling is a map \(x:E(G)\to A\setminus\{0\}\) such that weighted degrees \(w(v)=\sum_{e\ni v}x(e)\) differ at adjacent vertices. Write \(\chi_g^{\Sigma *}(G)\) for the least order \(h\) such that every Abelian group of order \(h\) permits such a labeling.

**Theorem 1 (exact tree obstruction).** Let \(T\) be a tree of order at least three. Let \(I\) be the subgraph induced by its nonleaves. A nowhere-zero \(\mathbb Z_3\) labeling fails to exist if and only if both conditions hold:

1. \(I\) has a perfect matching \(M\).
2. In \(F=T-M\), the edge-state system
   \[
   x_e\in\{1,-1\}\subset\mathbb F_3,\qquad
   \sum_{e\ni v,\ e\in F}x_e=
   \begin{cases}1&d_T(v)=1,\\-1&d_T(v)>1\end{cases}
   \]
   has a solution.

The matching, if it exists, and the solution, if it exists, are each unique. The condition is decidable in linear time. Therefore:
- \(\chi_g^{\Sigma *}(T)=2\) if every edge joins vertices of opposite degree parity;
- \(\chi_g^{\Sigma *}(T)=4\) if the two obstruction conditions hold;
- otherwise \(\chi_g^{\Sigma *}(T)=3\).

The first and second cases are disjoint. The same classification for forests with no small components follows by taking the maximum over their component values.

**Proof.** Fix an edge \(uv\). In the component of \(T-uv\) containing \(u\), take \(u\) as root and fix the boundary edge \(uv\) to \(+1\in\mathbb F_3\). Let \(S(u\to v)\) be the possible weights of \(u\), with all edge labels nonzero and all internal adjacencies properly distinguished; the constraint across \(uv\) is not yet imposed. Negating the entire labeling changes the attainable set to \(-S(u\to v)\) when the boundary label is \(-1\). For a leaf the set is \(\{1\}\).

For a nonleaf \(u\) with boundary parent \(v\), suppose all children's state sets are nonempty. Let \(A,B,C,D\) count child sets equal to \(\{1\},\{-1\},\{0\}\), and sets of cardinality at least two, respectively. Put \(a=A-B\pmod3,\ f=C+D\), and \(m=A+B+C+D\ge1\). For target weight \(w\), each child must admit a different weight. Its boundary label can be either sign, except when its singleton state excludes that choice. For \(w=0\) the only obstruction is a singleton zero child; otherwise all \(m\) signs are free and their sum can equal \(-1\). For \(w=1\), the first two singleton types force signs \(-1,+1\) respectively, and the remaining \(f\) signs are free; their sum must equal \(a\). For \(w=-1\), these first two signs are \(+1,-1\), and the free sum must equal \(1-a\). Zero free signs can achieve only zero, one free sign can achieve either nonzero residue, and two or more free signs achieve all residues. Hence the exact table is
\[
\begin{array}{c|c}
w & w\in S(u\to v)\\ \hline
0&C=0\\
1&f\ge2,\ \text{or } f=1,\ a\ne0,\ \text{or }f=0,\ a=0\\
-1&f\ge2,\ \text{or } f=1,\ a\ne1,\ \text{or }f=0,\ a=1.
\end{array}
\]
It follows inductively that no state set is empty: if \(C=0\) the zero state is attainable; if \(C>0\), then \(f\ge1\) and at least one sign is attainable. For a nonleaf the singleton cases are exactly
\[
\begin{array}{c|c}
S(u\to v)&\text{condition}\\ \hline
\{0\}&C=D=0,\ a=2\\
\{1\}&C=1,\ D=0,\ a=1\\
\{-1\}&C=1,\ D=0,\ a=0.
\end{array}
\]

Cutting the tree along any edge, the two halves can be independently combined with boundary label \(1\), and the result is proper exactly when their root weights differ. Since neither half has an empty state set, global failure is equivalent to the two directed sets being identical singletons. If global failure holds this statement holds on every edge; denote the common state by \(s_e\). Every leaf edge has state 1. For an internal vertex, taking any incident edge as boundary, the singleton table says precisely that one incident edge has state 0, the other states are nonzero, and their sum is 2. Indeed, when the boundary state is 0, the children have no zero state and sum 2. When the boundary state is 1 or -1, the children have exactly one zero state and sum 1 or 0 respectively. Thus the zero edges form a matching covering each internal vertex exactly once and no leaf. The nonzero states solve condition 2.

Conversely, suppose the matching and nonzero states exist. Extend the states by assigning zero to matching edges. For any oriented edge, induct from the leaves of its rooted half; every child set is the singleton prescribed by its edge state. The local matching and sum conditions give precisely the applicable singleton row in the table for the boundary edge. Thus each directed set is the singleton of its prescribed state, the two directions agree, and no global labeling exists.

A forest has at most one perfect matching: the symmetric difference of two distinct perfect matchings would contain an alternating cycle. Find it by repeatedly matching a remaining degree-one vertex to its unique neighbor and deleting the pair, failing on an isolated remaining vertex. A queue of current leaves and degrees gives linear time. In the forest \(F\), repeatedly remove a leaf, force its sole edge to equal its remaining target, and subtract that value from the target of its neighbor. A forced zero invalidates condition 2; at the last vertex of each component the target must be zero. Every edge is forced, so the solution is unique and the test linear. Equivalently, the signed sum of targets in each bipartite component is zero and every signed one-side cut target sum is nonzero.

The only order-two nonzero label is 1, so its vertex weights are precisely the degree parities. The order-two and order-three failure cases specified above are disjoint: if degree parities alternate, every leaf's neighbor is even. A perfect matching of internal vertices would imply equal numbers \(b\) of odd and even internal vertices; every odd internal vertex has degree at least 3 and only internal neighbors. Since internal vertices induce a tree, their edges would number at least \(3b\) but exactly \(2b-1\), contradiction. Finally, all groups of order at least 4 work by the cited 2019 Theorem 3.5. This proves the classification, including the forest maximum rule. \(\square\)

**Consequences.** A double star with \(m,n\ge1\) pendant leaves at its two central vertices fails over \(\mathbb Z_3\) exactly when \(m\equiv n\equiv2\pmod3\). Every tree of odd internal order works over \(\mathbb Z_3\). If its maximum degree is at most 3, the obstruction can be read from its uniquely matched internal core and forced signed cut sums without enumerating any labelings. An example of order 6 is the double star with \(m=n=2\), already exhibited by the 2019 paper.

## Theorem 2: fixed-order hardness and a chromatic embedding

For every nonempty simple graph \(Q\), form \(P(Q)\) by attaching two vertex-disjoint pendant paths of length two at each original vertex (only their initial vertex in \(Q\) is shared). Then
\[
\chi_g^{\Sigma *}(P(Q))=\max\{3,\chi(Q)\}.
\]
More strongly, for every Abelian group \(A\) of order \(h\ge3\), \(P(Q)\) admits a nowhere-zero proper \(A\)-labeling exactly when \(Q\) is \(h\)-colorable.

**Proof.** Restricting weighted degrees to \(Q\) proves necessity. For sufficiency, choose distinct group elements for the colors of a proper \(h\)-coloring, giving desired weights \(W_v\) at original vertices. Assign any fixed nonzero label to all original edges. At each original vertex \(v\), the two first pendant edges must sum to the residual \(R=W_v-\sum_{e\in E(Q),v\in e}x_e\). Choose \(a\notin\{0,R\}\) and \(b=R-a\); both are nonzero, possible as \(h\ge3\). Independently on each pendant path with first edge \(x\in\{a,b\}\), choose a nonzero second edge \(y\) with \(x+y\ne W_v\). At most one nonzero choice is forbidden; there are at least two candidates. The middle and terminal weights \(x+y,y\) differ because \(x\ne0\). All original weights match their prescribed colors, and all pendant adjacencies are proper. For order two, a middle vertex has degree 2, and the degree of its original neighbor equals \(d_Q(v)+2\). If any original vertex has even degree the corresponding edge violates parity. Otherwise all original vertices have odd degree, there is an original edge, and its endpoints violate parity. So order two never works. Order one has no nonzero label. \(\square\)

**Corollary.** For every fixed integer \(h\ge3\), deciding whether \(\chi_g^{\Sigma *}(G)\le h\) is NP-complete, even for maximum degree \(2h\); for \(h=2\) it is a linear-time parity test. For a fixed Abelian group of order \(h\ge3\), the group-specific existence decision is likewise NP-complete at maximum degree \(2h\).

For hardness, Leven–Galil, *NP completeness of finding the chromatic index of regular graphs*, J. Algorithms 4 (1983), 35–44, DOI [10.1016/0196-6774(83)90032-9](https://doi.org/10.1016/0196-6774(83)90032-9), proves \(h\)-edge-colorability of \(h\)-regular simple graphs NP-complete for fixed \(h\ge3\). Their line graphs \(Q\) have degree \(2(h-1)\) and are \(h\)-colorable exactly when the original graph is \(h\)-edge-colorable. Applying \(P\) gives maximum degree \(2h\). For membership, a certificate for the threshold supplies some order \(s\le h\) and one explicit proper nowhere-zero labeling for each Abelian group type of that order. There are only constantly many such types at fixed \(h\), with efficient group arithmetic. For the group-specific decision one labeling suffices.

## Theorem 3: exact general finite enumeration and order determination

Write \(m=|E|\). Orient the edges arbitrarily solely for the sign of a constraint, and let \(B\) be the integer matrix with row \(uv\) and column \(e\) equal to \({\bf 1}_{u\in e}-{\bf 1}_{v\in e}\). Then \(Bx\) is the vector of adjacent weight differences, and \(B\)'s diagonal is zero. For row subset \(R\subseteq E\) and deleted column subset \(Z\subseteq E\), let \(d_1,\ldots,d_r\) be the positive nonzero Smith invariant factors of \(B[R,E\setminus Z]\), with \(r\) its integer/rational rank. If \(A\) has order \(s\), put \(A[d]=\{a:da=0\}\). The number of proper nowhere-zero labelings is exactly
\[
N_A^*(G)=\sum_{R,Z\subseteq E}(-1)^{|R|+|Z|}s^{m-|Z|-r}\prod_{i=1}^{r}|A[d_i]|.
\]
To prove this, use inclusion-exclusion over zero adjacent differences and zero edge labels. For a choice \(R,Z\), delete variables forced to zero and solve the remaining homogeneous integer matrix equations over \(A\). Unimodular row and column transformations are invertible over any Abelian group; the Smith diagonal leaves \(m-|Z|-r\) free variables and one independent \(d_i\)-torsion choice per nonzero diagonal entry.

For any prime-factorization type \(A=\prod_{p,j}\mathbb Z_{p^{\lambda_{pj}}}\), the torsion sizes are \(|A[d]|=\prod_{p,j}p^{\min(\lambda_{pj},v_p(d))}\). Thus the formula involves integer matrix computations and prime partitions alone. With \(U=\Delta(G)+\operatorname{col}(G)-1\), define \(\mathcal A_s\) to consist of the integer partitions of each prime exponent of \(s\), interpreted as the associated group types. Then
\[
\chi_g^{\Sigma *}(G)=\min\{s\in\{2,\ldots,U\}:\ \min_{A\in\mathcal A_s}N_A^*(G)>0\}.
\]
The cited 2019 bound guarantees nonemptiness. This exact formula determines the requested invariant for every valid graph without explicitly enumerating edge labels. It is not efficient in general; Theorem 2 explains an unavoidable computational obstacle unless P=NP.

## Validation and scope

The separate diagnostic compares the perfect-matching certificate against an independent bottom-up weighted-degree dynamic program on all 13,186 nonisomorphic trees of orders 3 through 15: 43 order-three failures, all and only those identified by the certificate, with no simultaneous order-two success. It also checks both Abelian order-four groups on all 2,286 trees of orders 3 through 13. These finite checks are not used in the proof. NetworkX maximum matching is used in the independent diagnostic; the proof supplies a linear forest-specific matching algorithm.

Priority: inspected the indexed text of the 2016 and 2019 papers, including 2019 Theorem 3.5, Corollary 3.2 and Problem 1.4. PDF screenshot retrieval was unavailable. Searches for the exact nowhere-zero tree classification and NP-completeness did not expose a matching result; this is a limited priority check only. The algorithmic formula is inclusion-exclusion/Smith normal form and its novelty and sufficiency as an answer to the broad original problem require review. The tree criterion and chromatic embedding are explicit independently checkable theorem claims. Do not increment the solved-problem count until the independent reviewers accept the intended scope and novelty.
