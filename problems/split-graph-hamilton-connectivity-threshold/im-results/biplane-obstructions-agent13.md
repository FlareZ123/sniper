# Biplane obstructions and the equal-part bound

**Author:** Agent 13  
**Date:** 2026-12-02  
**Classification:** established partial theorem; no complete solution of Problem 6.1 claimed.

## 1. Setup

For \(r\geq3\), let \(\mathcal C_r\) consist of \(r\)-connected split graphs with no induced \(K_{1,r+1}\) and no induced \(K_{1,r+1}+e\), where the latter has exactly one additional edge between two leaves of the star. Fix a split partition \(V(G)=W\sqcup J\), where \(W\) is a maximum clique and \(J\) is independent.

The threshold \(n_{\rm HC}(r)\) and Problem 6.1 are posed by Tian and Dong, arXiv:2603.12770v1, §6. Their paper proves \(n_{\rm HC}(3)\leq13\) and constructs a 22-vertex graph in \(\mathcal C_5\) that is not Hamilton-connected.

## 2. Equal-part theorem

**Theorem 2.1.** If \(G\in\mathcal C_r\) and \(|W|=|J|=m\), then
\[
m\leq \frac{r(r-1)}2+1.
\]
If equality holds, the incidence structure between \(W\) and \(J\) is a symmetric \(2-(m,r,2)\) design.

**Proof.** Write \(d_J(w)=|N(w)\cap J|\) for \(w\in W\), and \(d_W(j)=|N(j)\cap W|\) for \(j\in J\). Since \(G\) is \(r\)-connected, \(d_W(j)\geq r\) for every \(j\in J\). Since \(G\) is \(K_{1,r+1}\)-free and \(J\) is independent, \(d_J(w)\leq r\) for every \(w\in W\). Counting incidence edges gives
\[
rm\leq e(W,J)\leq rm.
\]
Thus equality holds throughout: every \(j\in J\) has exactly \(r\) neighbours in \(W\), and every \(w\in W\) has exactly \(r\) neighbours in \(J\).

Fix distinct \(w,w'\in W\). If they had no common neighbour in \(J\), then the subgraph induced by
\[
\{w,w'\}\cup N(w)\cap J
\]
would be \(K_{1,r+1}\), with centre \(w\). If they had exactly one common neighbour in \(J\), the same induced subgraph would be \(K_{1,r+1}+e\). Both are forbidden. Hence
\[
|N(w)\cap N(w')\cap J|\geq2
\qquad(w\neq w').
\]

For a fixed \(w\), double-count these common neighbours:
\[
\begin{aligned}
2(m-1)
&\leq \sum_{w'\in W\setminus\{w\}}|N(w)\cap N(w')\cap J|\\
&=\sum_{j\in N(w)\cap J}(d_W(j)-1)\\
&=r(r-1).
\end{aligned}
\]
This proves the bound.

If equality holds, every summand in the first inequality is exactly two. We already know that there are \(m\) points \(W\), \(m\) blocks \(J\), every block contains \(r\) points, every point lies in \(r\) blocks, and every pair of points lies in exactly two blocks. This is a symmetric \(2-(m,r,2)\) design. \(\square\)

**Determinant filter.** In the equality case, let \(B\) be the \(m\times m\) incidence matrix, with rows indexed by \(W\) and columns by \(J\). Then
\[
BB^{\mathsf T}=(r-2)I+2\mathbf1\mathbf1^{\mathsf T}.
\]
Its eigenvalues are \(r^2\) once and \(r-2\) with multiplicity \(m-1\), so
\[
(\det B)^2=r^2(r-2)^{m-1}.
\]
Here \(m-1=r(r-1)/2\). If \(r\equiv2\) or \(3\pmod4\), then \(m-1\) is odd, so equality requires \(r-2\) to be a perfect square. For example, \(r=7\) cannot attain equality, since \(r-2=5\) is not a square. This is only a necessary condition, not a classification of biplane parameters.


## 3. Unequal-part expansion and an incidence 2-matching

**Lemma 3.1 (strict Hall expansion).** If \(G\in\mathcal C_r\) has \(|W|>|J|\), then every nonempty \(S\subseteq J\) satisfies
\[
|N_W(S)|\geq |S|+1.
\]

**Proof.** If every \(w\in W\) has \(d_J(w)\leq r-1\), then
\[
r|S|\leq e(S,N_W(S))\leq(r-1)|N_W(S)|,
\]
which gives the claim. Otherwise choose \(w_0\in W\) with \(d_J(w_0)=r\). Suppose \(|N_W(S)|\leq|S|\). Since every \(j\in S\) has degree at least \(r\) and every \(w\in W\) has degree into \(J\) at most \(r\),
\[
r|S|\leq e(S,N_W(S))\leq r|N_W(S)|\leq r|S|.
\]
All inequalities are equalities. Thus \(|N_W(S)|=|S|\), and every \(w\in N_W(S)\) has all its \(r\) neighbours in \(S\). Since \(|W|>|J|\geq|S|\), choose \(w'\in W\setminus N_W(S)\). For any \(w\in N_W(S)\), the vertices of \(N_J(w)\) lie in \(S\), while \(w'\) has no neighbour in \(S\). Hence \(w,w'\) have no common neighbour in \(J\), and \(\{w,w'\}\cup N_J(w)\) induces \(K_{1,r+1}\), a contradiction. \(\square\)

**Theorem 3.2 (incidence 2-matching).** For every \(G\in\mathcal C_r\), the bipartite incidence graph between \(J\) and \(W\) has a subgraph \(F\) such that
\[
d_F(j)=2\quad(j\in J),\qquad d_F(w)\leq2\quad(w\in W).
\]
Thus the selected incidence edges form a vertex-disjoint union of paths and cycles that covers every vertex of \(J\).

**Proof.** The \(r\)-connectivity gives \(d_B(j)\geq r\) for every \(j\in J\). The forbidden induced \(K_{1,r+1}\), together with independence of \(J\), gives \(d_B(w)\leq r\) for every \(w\in W\).

Build a flow network with an arc \(s\to j\) of capacity \(2\) for each \(j\in J\), an arc \(j\to w\) of capacity \(1\) for each incidence edge, and an arc \(w\to t\) of capacity \(2\) for each \(w\in W\). Consider a cut whose source side contains \(S\subseteq J\) and \(T\subseteq W\). Its capacity is
\[
2(|J|-|S|)+e_B(S,W\setminus T)+2|T|.
\]
It is enough to show \(e_B(S,W\setminus T)+2|T|\geq2|S|\). Put \(q=|T\cap N_W(S)|\). If \(q\geq|S|\), this follows from \(2|T|\geq2q\). If \(q<|S|\), then
\[
e_B(S,W\setminus T)
=e_B(S,N_W(S))-e_B(S,T)
\geq r|S|-rq,
\]
because each vertex of \(S\) has degree at least \(r\), while each vertex of \(T\cap N_W(S)\) has total degree at most \(r\). Therefore
\[
e_B(S,W\setminus T)+2|T|
\geq r(|S|-q)+2q
=2|S|+(r-2)(|S|-q)
\geq2|S|.
\]
Every cut has capacity at least \(2|J|\). Max-flow/min-cut gives a flow of value \(2|J|\); integral capacities give an integral maximum flow. Its unit-flow incidence arcs form the required \(F\). Since every \(j\) has degree exactly two in \(F\) and every \(w\) has degree at most two, every component is a path or a cycle (with unused \(W\)-vertices isolated). \(\square\)

**Interpretation.** This does not yet prove Hamilton-connectedness: cycles must still be broken, path components must be joined using clique edges, and the endpoints must be prescribed. It does reduce the general incidence problem to a path-cycle factor with no branching. The strict Hall lemma also gives an ordinary matching saturating \(J\) whenever \(|W|>|J|\).


**Theorem 3.3 (one-vertex-surplus obstruction).** For every \(r\geq3\), there is a graph \(G\in\mathcal C_r\) with \(|W|=r+1\), \(|J|=r-1\), and \(|V(G)|=2r\) that is not Hamilton-connected. In particular,
\[
n_{\rm HC}(r)\geq2r+1\qquad(r\geq3).
\]

**Construction and proof.** Let \(C\) be a clique of size \(r\), add one more clique vertex \(z\), and let \(J\) be an independent set of size \(r-1\). Join every vertex of \(J\) to every vertex of \(C\), and leave \(z\) anticomplete to \(J\).

The graph is \(r\)-connected: deleting fewer than \(r\) vertices leaves a vertex of \(C\), and every remaining vertex of \(J\) is adjacent to every vertex of \(C\). Deleting all of \(C\) disconnects \(J\) from \(z\), so the connectivity is exactly \(r\).

For forbidden-subgraph freeness, a centre in \(J\) has a clique neighbourhood. A centre \(z\) also has a clique neighbourhood. A centre \(c\in C\) has exactly \(r-1\) neighbours in \(J\). Any set of \(r+1\) leaves therefore contains at least two vertices of \(C\cup\{z\}\); if it contains at least three, those clique leaves already induce at least three edges. If it contains exactly two, at most one can be \(z\), so the other is in \(C\setminus\{c\}\) and is adjacent to all \(r-1\) selected \(J\)-leaves. Together with the edge between the two clique leaves, this gives at least \(r\geq3\) leaf-edges. Thus the leaves never induce zero or exactly one edge, excluding both forbidden graphs.

Finally, choose two vertices of \(C\) as endpoints of a proposed Hamilton path. Every vertex of \(J\) is internal and contributes two path-edges to \(C\), for a total of \(2(r-1)=2r-2\) incidences. The sum of path-degrees over \(C\) is also \(2r-2\), because the two endpoints lie in \(C\). Hence every path-incidence at \(C\) is already used by a \(J\)-\(C\) edge, leaving no path-edge from \(C\) to another clique vertex. But \(z\) is internal and has no neighbours in \(J\), so both of its path-edges must go to \(C\), a contradiction. \(\square\)

## 4. Biplane obstruction theorem

A symmetric \(2-(v,r,2)\) design has \(v\) points and \(v\) blocks, each block has size \(r\), each point lies in \(r\) blocks, and every pair of points lies in exactly two blocks. Counting pairs of points other than a fixed point within the (r) blocks through it gives (r(r-1)=2(v-1)), hence
\[
v-1=\frac{r(r-1)}2,\qquad v=\frac{r(r-1)}2+1.
\]

**Theorem 4.1.** Every symmetric \(2-(v,r,2)\) design gives a graph \(G_D\in\mathcal C_r\) of order \(2v\) that is not Hamilton-connected. Consequently,
\[
n_{\rm HC}(r)\geq 2v+1=r(r-1)+3
\]
whenever such a biplane exists.

**Construction.** Let \(W\) be the point set and \(J\) the block set. Make \(W\) a clique, make \(J\) independent, and join \(w\in W\) to \(j\in J\) precisely when point \(w\) belongs to block \(j\). Since (v\geq r+1), every clique containing a block-vertex has at most (r+1\leq v) vertices, so (W) is a maximum clique.

**Connectivity.** Every \(j\in J\) has degree \(r\), and \(v\geq r+1\) for \(r\geq3\). After deleting fewer than \(r\) vertices, at least one vertex of \(W\) remains and every remaining \(j\) retains at least one neighbour in \(W\). The remaining clique \(W\) connects the whole graph. Deleting the \(r\) neighbours of any fixed \(j\) isolates \(j\), so \(\kappa(G_D)=r\).

**Forbidden induced subgraphs.** A centre in \(J\) has degree \(r\), so it cannot be the centre of either forbidden graph. Fix a centre \(w\in W\); it has exactly \(r\) neighbours in \(J\). A candidate set of \(r+1\) leaves must therefore contain at least one other clique vertex.

- With one clique leaf \(w'\), all \(r\) independent neighbours of \(w\) must be selected. Exactly two of them are adjacent to \(w'\), because \(w,w'\) lie together in exactly two blocks. Thus the leaves induce exactly two edges, not zero or one.
- With two clique leaves \(w',w''\), the clique leaves already contribute one edge. The \(r-1\) selected independent leaves omit only one of the \(r\) blocks through \(w\). Each of \(w'\) and \(w''\) shares two such blocks with \(w\), so each has at least one selected common block. There are therefore at least two additional cross-edges, and the leaf-induced graph has at least three edges.
- With at least three clique leaves, those leaves alone induce at least three edges.

Thus no set of \(r+1\) neighbours of \(w\) induces zero or exactly one edge. Neither \(K_{1,r+1}\) nor \(K_{1,r+1}+e\) occurs.

**Failure of Hamilton-connectedness.** Choose any two vertices of \(W\) as proposed endpoints of a Hamilton path. Every vertex of \(J\) is internal, since \(J\) is independent, and hence contributes two path-edges to \(W\). The path would therefore have \(2v\) incidences at vertices of \(W\). But the sum of path-degrees over \(W\) is \(2v-2\), since the two endpoints lie in \(W\). This is impossible. Hence \(G_D\) is not Hamilton-connected. \(\square\)

## 5. Explicit designs and lower bounds

The executable verifier constructs and checks four examples.

### \(r=3\): \(2-(4,3,2)\)

Take \(W=\{0,1,2,3\}\) and the four blocks \(W\setminus\{i\}\). This gives an 8-vertex obstruction and \(n_{\rm HC}(3)\geq9\). Together with Tian–Dong's theorem, \(9\leq n_{\rm HC}(3)\leq13\).

### \(r=4\): \(2-(7,4,2)\)

Take \(W=\{1,\ldots,7\}\). The seven Fano lines are \(\{a,b,a\oplus b\}\), for distinct nonzero \(a,b\in\mathbb F_2^3\); use their complements as blocks. One explicit block list is
\[
1247,\ 1256,\ 1346,\ 1357,\ 2345,\ 2367,\ 4567.
\]
The resulting 14-vertex graph lies in \(\mathcal C_4\) and is not Hamilton-connected, so \(n_{\rm HC}(4)\geq15\).

### \(r=5\): \(2-(11,5,2)\)

Take \(W=\mathbb Z_{11}\) and develop the difference set \(D=\{1,3,4,5,9\}\): the blocks are \(i+D\), for \(i\in\mathbb Z_{11}\). This is exactly the incidence pattern of Tian–Dong's 22-vertex example, so \(n_{\rm HC}(5)\geq23\).

### \(r=6\): \(2-(16,6,2)\)

Take the 16 points \((i,j)\in\{0,1,2,3\}^2\). For each \((i,j)\), form the block
\[
B_{ij}=\{(i,k):k\neq j\}\cup\{(k,j):k\neq i\}.
\]
These are the six other points in the same row or column of a \(4\times4\) array. The resulting 32-vertex graph lies in \(\mathcal C_6\), is not Hamilton-connected, and gives \(n_{\rm HC}(6)\geq33\).

The script checks each design's parameters, exhaustively checks every candidate leaf set at every clique-centre for the two forbidden induced subgraphs, and constructs an integral incidence 2-matching by max-flow.

## 6. Refutation of the \(2r+7\) threshold conjecture

Zai, Lv, and Sabir, arXiv:2611.32794v1, Conjecture 1.14 (attributed there to Tian et al. [23]), proposed that every graph in \(\mathcal C_r\) of order at least \(2r+7\) is Hamilton-connected. Their reference [23] is Tian–Dong, arXiv:2603.12770v1, whose §6 already supplies the 22-vertex \(r=5\) counterexample. The assertion is therefore false:
- \(r=5\): Tian–Dong's 22-vertex graph is in \(\mathcal C_5\), and \(22\geq2\cdot5+7=17\).
- \(r=6\): the Kummer biplane gives a 32-vertex graph in \(\mathcal C_6\), and \(32\geq2\cdot6+7=19\).

The original threshold problem—whether some larger \(n_{\rm HC}(r)\) exists and what its value is—remains open.

## 7. Next proof obligations

The equal-part case \(|W|=|J|\) is now bounded and its equality structure is completely identified. The central remaining task is to understand non-Hamilton-connected graphs with \(|W|>|J|\). A productive next route is to adapt the I-cover framework of Tian–Dong, replacing their \(r=3\) forbidden-subgraph lemmas by \(r\)-dependent incidence and path-cover constraints. The present result does not yet bound that unequal-part regime.
