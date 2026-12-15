# Perfect-matching contraction and the paired-tree subproblem

**Classification:** exact reduction for a restricted spanning-tree class; finite obstruction to a tempting stronger lemma. This does not solve Chu–Fujita Problem 5.1 and does not change the original-problem count.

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
