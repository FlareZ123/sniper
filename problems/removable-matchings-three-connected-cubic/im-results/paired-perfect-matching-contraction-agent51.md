# Perfect-matching contraction and the paired-tree subproblem

**Classification:** exact reduction for a restricted spanning-tree class; finite obstruction to a tempting stronger lemma. This does not solve Chu–Fujita Problem 5.1 and does not change the original-problem count.

**Related source:** the minimum-leaf bound motivating this investigation appears as Conjecture 3.4 in Goedgebeur–Ozeki–Van Cleemput–Wiener, *On the minimum leaf number of cubic graphs* (2018); the short-path result discussed below is their Lemma 4.1. The repository's 1-removable-matching target is related by the one-way tree-to-matching extraction below; no equivalence is asserted.

## Construction

Let \(G\) be a finite simple 3-connected cubic graph of even order \(n=2N\), and let \(M\) be a perfect matching. Such an \(M\) exists by Petersen's theorem because \(G\) is bridgeless. Contract each edge of \(M\). The resulting loopless 4-regular multigraph \(H_M\) has \(N\) vertices. Parallel edges are retained.

Each contracted vertex \(v_M=xy\) carries a distinguished partition of its four incident edge-ends into two 2-element *ports*: \(P_x\) consists of the two nonmatching edges formerly incident with \(x\), and \(P_y\) consists of those formerly incident with \(y\). Thus the pairing is part of the data; it is not an arbitrary afterthought. Since every cut of \(G\) has at least three edges, every nontrivial cut of \(H_M\) also has at least three edges: a set of contracted vertices corresponds to the union of their matching endpoints, and matching edges never cross that cut. Hence \(H_M\) is 3-edge-connected as a multigraph.

## Exact restricted correspondence

For a spanning tree \(S\) of \(H_M\), lift its \(N-1\) edges back to \(G-M\) and adjoin all \(N\) edges of \(M\). The resulting graph \(T=M\cup\widetilde S\) has \(2N\) vertices and \(2N-1\) edges; contraction of \(M\) gives the connected tree \(S\), so \(T\) is a spanning tree of \(G\) containing \(M\).

Conversely, contracting \(M\) in any spanning tree \(T\) of \(G\) that contains \(M\) gives a connected \(N\)-vertex graph with \(N-1\) edges, hence a spanning tree of \(H_M\). These operations are inverse.

For an original endpoint \(x\) of a matching edge, its degree in \(T\) is
\[
\deg_T(x)=1+|E(S)\cap P_x|.
\]
Consequently \(x\) is a leaf of \(T\) exactly when its port \(P_x\) is unused by \(S\). Define
\[
b_M(S)=\#\{P_x:\; E(S)\cap P_x=\varnothing\}.
\]
We obtain the exact identity
\[
\min_{\substack{T\text{ spanning tree of }G\\M\subseteq E(T)}}\ell(T)
=\min_{S\text{ spanning tree of }H_M} b_M(S). \tag{1}
\]

This gives a sufficient route to Problem 5.1: find *some* perfect matching \(M\) and a spanning tree \(S\) of \(H_M\) with
\[
b_M(S)\le \left\lceil \frac{N}{8}+\frac12\right\rceil
=\left\lceil \frac{n}{16}+\frac12\right\rceil.
\]
It is only a sufficient subproblem. An arbitrary minimum-leaf spanning tree need not be known to contain a perfect matching, so (1) is not asserted to characterize the unrestricted minimum \(\mathrm{ml}(G)\). Nor does 3-edge-connectivity of \(H_M\), by itself, force the displayed bound for every fixed pairing.

## A 2-factor cycle-count route

There is a useful consequence of the construction that removes the local port bookkeeping. Let \(F=G-M\) be the 2-factor complementary to a perfect matching \(M\), and let \(c(F)\) be its number of cycles. Form the quotient multigraph \(Q\) whose vertices are the cycles of \(F\), with one edge for each matching edge joining distinct cycles. The graph \(Q\) is connected. If \(c(F)=1\), deleting one edge of \(F\) gives a Hamilton path and hence a spanning tree with two leaves. If \(c(F)\ge2\), choose a spanning tree \(R\) of \(Q\). For each cycle \(C\) choose one edge of \(R\) incident with \(C\), and let \(x_C\) be its endpoint on \(C\). Delete one of the two \(F\)-edges incident with \(x_C\), and add all edges of \(R\).

The resulting graph is connected: after contracting each broken cycle path, it is exactly \(R\). It has
\[
|E(F)|-c(F)+(c(F)-1)=n-1
\]
edges, so it is a spanning tree. At least one endpoint of each deleted cycle edge is incident with a selected matching edge, namely \(x_C\); therefore each cycle contributes at most one leaf. Thus
\[
\mathrm{ml}(G)\le \max\{2,c(F)\},
\qquad
\mathrm{ml}(G)\le \max\{2,c_2(G)\},
\]
where \(c_2(G)=\min_M c(G-M)\), with the minimum over perfect matchings.

For the repository's 1-removable-matching formulation, one more elementary step makes the implication exact. The complement of a cubic spanning tree (T) has (n/2+1) edges and maximum degree two; exactly (ell(T)) vertices have degree two in this complement. Delete at most one incident edge per such vertex. The remaining edges form a matching (M'), with
[
|M'|\ge n/2+1-\ell(T).
]
Since (T\subseteq G-M'), this matching is 1-removable. Combining with the construction above gives
[
|M'|\ge n/2+1-c(F).
]
Thus the sufficient 2-factor criterion for the repository's target is
[
c_2(G)\le \left\lfloor (n+23)/16\right\rfloor
\quad\Longrightarrow\quad
|M'|\ge \left\lfloor (7n+8)/16\right\rfloor.
]
The integer identity is kernel-checked by matching_leaf_rounding in paired_matching51.lean. This is a sufficient criterion, not an equivalence established here. A fast falsification route is snark oddness: if a 3-connected snark has oddness \(\omega(G)\), then every 2-factor has at least \(\omega(G)\) cycles. Thus any example with \(\omega(G)>\lfloor(n+23)/16\rfloor\) refutes this stronger 2-factor route, but not the original 1-removable-matching target. In particular, an order-28 snark of oddness at least four would refute the proposed cycle-count criterion because the threshold is three. Check known small snarks before investing in a proof of this stronger statement. It makes the matching-selection objective concrete: seek a perfect matching whose complementary 2-factor has very few cycles. The finite (K_6)-minus-matching example above is consistent with this: a poor fixed matching can have a poor paired-tree optimum, so the matching must be optimized.

## A path-cover strengthening that fails

The short-path lemma used in the literature on minimum-leaf cubic graphs guarantees a Hamilton path with one endpoint at a degree-two vertex under its stated hypotheses. A tempting stronger version, requiring both endpoints to have degree two when there are at least three such vertices, is false even for a 2-connected traceable subcubic graph.

Take the 9-cycle \(0-1-\cdots-8-0\) and add chords \(0\!-\!4\), \(1\!-\!6\), and \(3\!-\!7\). The resulting graph is 2-connected, has maximum degree three, and has degree-two set \(\{2,5,8\}\). It is traceable via \(0-1-\cdots-8\), but exhaustive Hamilton-path search finds no Hamilton path whose two endpoints both lie in \(\{2,5,8\}\). The checker includes this exact negative example. Thus a proof cannot simply strengthen the one-boundary-endpoint path lemma to a two-boundary-endpoint lemma; a different spanning-tree or matching argument is required.

## A finite obstruction to fixing the matching

The last warning is substantive, not merely logical. Let \(H=K_6\) with a perfect matching of three edges deleted. This is a simple 4-regular 4-edge-connected graph on six vertices. Order its twelve edges lexicographically. At each vertex, pair the four incident edge IDs in one of the three possible ways, indexed by
\[
((a,b),(c,d)),\quad ((a,c),(b,d)),\quad ((a,d),(b,c)).
\]
Exhaustively checking all \(3^6=729\) pairings and all 384 spanning trees gives the exact histogram
\[
\#\{\text{pairings with optimum }b=2\}=727,\qquad
\#\{\text{pairings with optimum }b=3\}=2.
\]
In particular, the alternating local choice \((1,2,1,2,1,2)\) has \(\min_S b(S)=3\), exceeding the target \(\lceil 6/8+1/2\rceil=2\).

Splitting each vertex of this paired \(H\) into two endpoints, joining the endpoints by a matching edge, and attaching the two port pairs separately produces a simple cubic graph \(G\) of order 12. Direct exhaustive deletion checks establish that both exceptional pairings produce 3-vertex-connected graphs. Nevertheless each has the Hamilton path
\[
0-1-6-7-3-9-8-4-5-2-11-10.
\]
The alternating edges of this path give a *different* perfect matching from the one used to construct \(H\). Thus the graph itself satisfies the target (indeed it is traceable), while the initially fixed matching has restricted optimum 3. This is not a counterexample to Problem 5.1. It proves that a proof cannot fix an arbitrary perfect matching and hope for the target in its paired contraction; matching choice or matching-exchange structure is essential.

The exact enumeration, split-graph construction, 3-connectivity checks, and Hamilton-path witness are reproducible in [paired_cotree_regression_agent51.py](../sims/paired_cotree_regression_agent51.py). The finite results are diagnostics, not a universal proof.

## Independent degree-count identity

For any spanning tree \(T\) of a cubic graph, let \(L,D,B\) be the numbers of vertices of degrees \(1,2,3\) in \(T\). Since \(|E(T)|=n-1\),
\[
L+D+B=n,\qquad L+2D+3B=2n-2,
\]
so
\[
L=B+2,\qquad D=n-2L+2.
\]
In the complementary edge set \(E(G)\setminus E(T)\), these are respectively the counts of vertices of degrees \(2,1,0\). Also
\[
|E(G)\setminus E(T)|=\frac n2+1.
\]
These identities are kernel-checked in [paired_matching51.lean](../lean/paired_matching51.lean), with only Lean's standard propext and Quot.sound axioms reported. The formalization checks the arithmetic consequences of the degree-sum premises; it does not formalize Petersen's theorem, the contraction, or the graph-connectivity arguments.

## Next mathematical step

The useful target is no longer a bound for an arbitrary fixed paired 4-regular graph. It is a matching-selection/exchange theorem: given a 3-connected cubic \(G\), choose a perfect matching and a spanning tree containing it so that the number of unused endpoint-ports is at most \(\lceil n/16+1/2\rceil\), or prove that a minimum-leaf tree can be modified into one containing a perfect matching without increasing its leaves. The \(K_6\)-minus-matching example shows why the matching must be allowed to change. Any such exchange must handle alternating cycles in \(G\) and preserve the global tree property; local pairwise improvement alone is not yet established.
