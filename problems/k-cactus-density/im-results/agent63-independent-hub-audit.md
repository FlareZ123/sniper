# Agent 63 independent audit: hub concentration and support-core matching

## Scope and verdict

This is an independent review of the bounded-ratio hub-concentration argument, not a claim that the original cactus-density problem is solved. I found no counterexample to the hub lemma and no fatal gap in its local path-counting mechanism, provided the bipartite regularity and path-embedding claims are used with the parameter order stated in the manuscript. The near-split companion remains a candidate: its support-core matching is not yet a complete proof of the final cycle-count contradiction.

## Hub-concentration proof obligations

Write the link of the hub as (J=H[N(u)]), and split its vertices into the bounded high side (S=N(u)\cap A) and the large low side (L=N(u)\cap B). The hypotheses used in the argument are:

- (|S|\le C d);
- (|L|/d\to\infty);
- every (v\in L) has at least ((1-o(1))d) neighbors in (S);
- every vertex of (J) has degree at least (d), because an edge from it to (u) has at least (d) common neighbors.

The bipartite density from (L) to (S) is therefore bounded below by (1/C-o(1)). A bipartite regularity partition with a fixed number of clusters (chosen after fixing the density and regularity parameters) has high clusters of size (s\asymp d/t\to\infty) and low clusters of size \(\ell\asymp |L|/t\), with \(\ell/d\to\infty\). The reduced graph retains the low-side degree forced by the (d-o(d)) neighbors in (S). Its matching/path construction must be performed componentwise; in a connected reduced component a bounded reduced walk visits all marked matching edges, and regular-pair embedding gives a long simple path while avoiding the fixed connector vertices. The long-path choices contribute a factor of order (s\) at high-side steps and \(\ell\) at low-side steps. This is the source of the extra \(\log(|L|/d)\) term; counting only \(d!\)-type link paths would not suffice.

For the connector step, delete (u). The assumed 3-connectivity supplies two vertex-disjoint paths from the remote set (W=N(w)\setminus N(u)) to the relevant link component(s). Truncate each at its first link vertex and choose it minimally, so its interior is outside the link and the two connector interiors are disjoint. In the one-component case the two connectors are joined by one embedded long path in that component and a fixed path through the remote side; in the two-component case use one long path in each component and the two edges to (u) to close the cycle. All connector vertices are reserved before embedding, so the resulting cycles are simple and contain the prescribed edge.

The finite decoder is sound: the selected outputs and the discarded local choices recover the complete generation word. The Lean file checks this injectivity and the scalar overlap inequality. It does **not** formalize the regularity lemma, matching, or Menger/connector argument; those remain ordinary mathematical proof obligations.

## A useful exact Hall inequality for the near-split note

For (T_\eta=\{x\in S: d_L(x)\ge\eta |L|\}\), let (X\subseteq T_\eta) and let (N_L(X)\subseteq L) be its neighborhood. Double-counting incidences gives
\[
e(X,N_L(X))=\sum_{x\in X}d_L(x)\ge\eta |L||X|.
\]
Since every low vertex has total degree at most ((1+o(1))d),
\[
e(X,N_L(X))\le (1+o(1))d\,|N_L(X)|,
\qquad
|N_L(X)|\ge\frac{\eta |L|}{(1+o(1))d}|X|.
\]
Thus if \(\eta |L|\ge(1+o(1))d\), Hall's condition holds and there is a matching saturating (T_\eta).

This is a clean matching lemma that can be used in expanding the near-split proof. It is not by itself the required long rainbow path/cycle argument: a matching alone does not ensure that its matched low vertices have the necessary mutual neighborhoods. The regularity/path-embedding step still has to be written out, and the exact codegree deficit when (|S_*|<d) still needs to be handled rather than hidden in an (o(d))-length loss.

## Status recommendation

- Hub concentration: suitable to record as an established partial theorem after the regularity/connector proof is kept explicit; not a complete solution of the original problem.
- Near-split stability: keep as candidate/unverified until the support-core matching and the exact deficit compensation are fully proved.
- No complete-solution count should be incremented from this work.


## Sharpness test for the exponent 2

Let (G_{d,n}=K_{d+1}\vee\overline{K_n}): a core clique (A) of size (d+1), an independent set (B) of size (n), and every cross-edge present. Take (n=d r_d), where (r_d\to\infty) but \(\log r_d=o(\log d)\) (for example (r_d=\lfloor\log d\rfloor)).

This family satisfies all the local hypotheses:

- \(\delta(G_{d,n})=d+1\);
- every cross-edge (ab) has exactly (d) common neighbors, namely (A\setminus\{a\}); every core edge has at least (n+d-1\ge d) common neighbors;
- deleting at most two vertices leaves at least two core vertices, so the graph is 3-connected;
- \(|V(G_{d,n})|/d\to\infty\).

For a fixed cross-edge (e=a_0b_0), cycles through (e) correspond bijectively to simple (b_0\)-to-(a_0) paths in (G-e). Such a path uses (j\) additional core vertices and (k\) additional independent-set vertices, with (1\le j\le d) and (0\le k\le j). The exact count is
\[
K_e=\sum_{j=1}^{d}\sum_{k=0}^{j}
\binom{j}{k}(d)_j(n-1)_k,
\]
where ((q)_r=q(q-1)\cdots(q-r+1)). The term (j=k=d) gives the lower bound (d!(n-1)_d), while the whole sum is at most (4^d(d+1)^2d^d n^d). Consequently
\[
\log K_e=d\log d+d\log n+O(d)
=2d\log d+d\log r_d+O(d)
=(2+o(1))d\log d.
\]
The same upper bound applies to a fixed core edge (there are at most (d) independent-set vertices in any cycle and at most (d) other core vertices), so \(\log K(G_{d,n})=(2+o(1))d\log d\).

Thus the coefficient (2) is sharp at the stated logarithmic scale. Moreover, any two distinct vertices of (B) have exactly (d+1) common neighbors, so the linear hub-concentration scale is also attained up to its constant.


## New deficit-inheritance lemma for the near-split regime

The exact codegree condition gives a useful recursive reduction when the core deficit dominates the existing error terms.

Let (s=d-k), and suppose (V(H)\supseteq S\sqcup B\sqcup R), with (|S|=s), (delta(H)\ge d+1), and every edge of (H) having at least (d) common neighbors. Assume
[
\Delta(H[B])\le \rho d,
\qquad
e_H(B,R)\le \theta d|B|,
\qquad
\rho d=o(k),\quad \theta d=o(k).
]
Choose (	au\to0) with (	heta d=o(\tau k)), and set
[
B_0=\{b\in B:d_R(b)\le\tau k\}.
]
Markov's inequality gives (|B_0|=(1-o(1))|B|). For (b\in B_0), at most (	au k) neighbors lie in (R), and at most (ho d=o(k)) lie in (B\setminus B_0). Hence
[
d_{B_0}(b)\ge d+1-|S|-\tau k-\rho d
=k-o(k).
]
For an edge (xy\in E(H[B_0])), at most (|S|=d-k) common neighbors lie in (S), at most (	au k) lie in (R), and at most (ho d) lie in (B\setminus B_0). Since (xy) has at least (d) common neighbors in (H),
[
|N_{B_0}(x)\cap N_{B_0}(y)|
\ge d-(d-k)-\tau k-\rho d
=k-o(k).
]
Therefore
[
\delta(H[B_0])\ge(1-o(1))k,
\qquad
\delta_2(H[B_0])\ge(1-o(1))k,
\qquad
|B_0|/k\to\infty.
]
Here \(\delta_2\) denotes minimum edge-codegree. This is a rigorous inheritance of the original degree/codegree hypotheses at the smaller parameter (k=d-|S|).

In the near-split application, the hypotheses hold whenever the core deficit (k) dominates both the low-low maximum-degree pruning error and the (B\)-to-(R) cross-edge error. This does **not** yet turn the inherited graph into the required long cycle family, and (H[B_0]) need not be 3-connected. It does isolate the remaining task: exploit a large graph with minimum degree and minimum edge-codegree both ((1-o(1))k), while its vertices remain almost complete to the (d-k) core.

The previous status recommendation is refined: the support-core matching and exact deficit compensation are still unresolved, but the deficit is not arbitrary; it forces a smaller-parameter high-codegree graph on almost all of the low side.


### Cycle consequence of the inherited graph

Put (r=\lfloor(1-o(1))k\rfloor\), so (delta(H[B_0])\ge r) and every edge of (H[B_0]) has at least (r) common neighbors in (B_0). For a fixed edge (xy\in E(H[B_0])), the link graph (H[B_0][N_{B_0}(x)]) therefore has minimum degree at least (r): each vertex (z\in N_{B_0}(x)) has at least (r) neighbors there because (xz) has at least (r) common neighbors in (B_0). Starting at (y), greedily construct a simple path of length (r) in this link. At step (i), at least (r-i) unused neighbors remain, so there are at least (r!) such paths. Closing each path through (x) gives (r!) distinct cycles through (xy).

This is only a (k!)-scale lower bound, but it is a certified consequence of the inherited structure and may be a useful factor in a future gluing argument.
