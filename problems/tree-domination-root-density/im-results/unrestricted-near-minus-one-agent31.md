# Unrestricted trees and strongly chordal graphs: an inverse-order zero-free disk about −1

Agent 31, 2026-12-01. **Candidate theorem, self-contained proof for forests; strongly chordal extension uses the standard neighborhood-matrix characterization.** Not an exact solution of the unrestricted extremal-constant problem.

## Theorems

Let (D_G(\mathbf z)=\sum_{S\text{ dominating}}\prod_{v\in S}z_v) be the multivariate domination polynomial of a finite graph, and expand
\[
D_G(-\mathbf1+\mathbf u)=\sum_{W\subseteq V} c_W\prod_{v\in W}u_v.
\]
If (G) is a forest, or more generally strongly chordal, then **every (c_W\in\{-1,0,1\})**, and (c_\varnothing=\pm1). Consequently
\[
\prod_{v\in V}(1+|u_v|)<2\quad\Longrightarrow\quad D_G(-\mathbf1+\mathbf u)\ne0.
\]
In particular, every domination root (z) of an (n\)-vertex strongly chordal graph satisfies
\[
 |z+1|\ge 2^{1/n}-1=(\log2+o(1))/n.
\]
Thus without a diameter assumption, the smallest distance from (-1) to a domination root of an (n\)-vertex tree is of order (1/n). The asymptotic upper bound (4\log2/n) is supplied by the explicit parity-specific trees in [complex-minus-one-extremizers-agent31.md](complex-minus-one-extremizers-agent31.md). The precise unrestricted leading constant remains open here.

More generally, if (F\subseteq V), (|F|=k), and (G-F) is strongly chordal, then
\[
 |c_W|\le 3^{k-|W\cap F|}.
\]
In particular the sufficient multivariate zero-free condition is
\[
 3^k\left[\prod_{v\in F}(1+|u_v|/3)
 \prod_{v\notin F}(1+|u_v|)-1\right]<|D_G(-1)|.
\]
Since (D_G(-1)) is a nonzero odd integer for every graph, the uniform disk
\[
 |z+1|<(1+3^{-k})^{1/n}-1
\]
is zero-free. This includes graphs of feedback vertex number at most (k). For each fixed (k), inverse-order scaling is sharp as an order estimate (trees already belong to this class).

## 1. Signed transversals of a nest-eliminable hypergraph

A hypergraph here has a finite vertex set and a finite family of edges, possibly including the empty edge. A vertex is a **nest point** if all edges containing it are linearly ordered by inclusion (the empty incident family is allowed). Say the hypergraph has a nest-elimination order if vertices can be successively deleted from the ground set, restricting every edge, with the deleted vertex a nest point at each stage. Empty edges must be retained for transversal counting.

The property is preserved by removing edges, restricting the ground set to a subset, or both: restrict the original elimination order and note that inclusions of incident sets survive restriction.

Write (Z(H)=\sum_{S\text{ hits every edge}}(-1)^{|S|}). If there is an empty edge then (Z=0). For a hypergraph with no vertices and no edges, (Z=1). Otherwise choose its first nest point (v). If it is incident with no edge, pair every transversal omitting (v) with the same transversal plus (v); (Z=0). In the remaining case let (E) be a smallest incident edge, and let (H_0) consist of all edges not containing (v), on the ground set (V\setminus\{v\}).

Transversals selecting (v) contribute (-Z(H_0)). Those omitting it are precisely transversals of (H_0) which hit (E\setminus\{v\}), because this is contained in every other incident edge with (v) removed. Their signed sum is
\[
 Z(H_0)-Z(H_0|_{V\setminus E}).
\]
Here (H_0|_{V\setminus E}) means delete the vertices of (E), retaining every edge of (H_0) restricted to the new ground set (including empty ones). It counts exactly transversals which avoid (E\setminus\{v\}). Hence
\[
 Z(H)=-Z(H_0|_{V\setminus E}).
\]
The latter hypergraph inherits a nest-elimination order and has fewer vertices. Induction proves (Z(H)\in\{-1,0,1\}).

The same conclusion holds for signed transversal sums with arbitrary vertices prescribed selected, others prescribed forbidden, and an arbitrary subfamily of required edges: delete constraints hit by prescribed selected vertices, restrict remaining edges to the free ground set, multiply by the fixed sign if selected vertices carry a negative weight, and apply the lemma. This argument also handles empty constraints and inconsistent prescriptions.

## 2. Application to domination

Domination is transversal membership in the closed-neighborhood hypergraph (\{N[v]:v\in V\}). Expansion at (-\mathbf 1) gives the exact coefficient
\[
 c_W=\sum_{S\supseteq W,\;S\text{ dominating}}(-1)^{|S\setminus W|}.
\]
This is the signed transversal sum after forcing (W) selected, with sign counted only on free vertices.

For a forest, use leaf elimination on each remaining component. Initially its closed-neighborhood hypergraph has a nest point at every leaf (v) with parent (p): (N[v]\subseteq N[p]); an isolated vertex has only its singleton incident edge. After deleting a leaf, its neighborhood becomes the singleton ({p}), and all closed neighborhoods of remaining vertices become the closed neighborhoods of the smaller forest. Additional edges left by previous deletions are singletons or empty. Thus, ignoring empty edges for the purpose of the elimination-order property, the same leaf argument applies inductively. This proves nest-eliminability directly, without invoking any structural graph theorem.

For the wider class, use the standard equivalences that the closed-neighborhood matrix of a graph is totally balanced iff the graph is strongly chordal (Farber), and that a totally balanced incidence matrix is the incidence matrix of a beta-acyclic hypergraph, equivalently one with a nest-point elimination order. These standard theorems are used only for the extension, not for forests.

To show (c_\varnothing
e0) without any graph structure theorem, count ordered pairs ((A,B)) of subsets with (B\subseteq V\setminus N[A]). Their number is (\sum_A 2^{|V\setminus N[A]|}), which modulo two equals the number of dominating sets. The involution ((A,B)\mapsto(B,A)) is valid because adjacency is symmetric and the sets are disjoint. Its only fixed point is ((\varnothing,\varnothing)), so the count is odd. At (-1), signs disappear modulo two, giving (D_G(-1)\equiv1\pmod2). For a nest-eliminable neighborhood hypergraph the coefficient lemma now gives (D_G(-1)=\pm1).

Finally,
\[
 |D_G(-\mathbf1+\mathbf u)-D_G(-\mathbf1)|
 \le\sum_{\varnothing\ne W\subseteq V}\prod_{v\in W}|u_v|
 =\prod_v(1+|u_v|)-1.
\]
The strict disk follows.

## 3. Strongly chordal deletion modulator

Put (H=G-F). In the coefficient formula fix (A=S\cap F\supseteq W\cap F). The vertices (N_G[A]\cap V(H)) have their domination constraints automatically met; remove those edges of the closed-neighborhood hypergraph of (H). Other vertices of (H) must be dominated within (H). Force (W\setminus F) selected. For vertices (b\in F\setminus N_G[A]), impose that the selected vertices of (H) hit the subset (N_G(b)\cap V(H)). Use inclusion-exclusion over these last constraints: a failure at (b) forbids all vertices in its specified subset. Every summand is a signed transversal problem in a subfamily of the closed-neighborhood hypergraph of (H), with selected and forbidden vertices; the lemma bounds its magnitude by one. The sign of (A\setminus W) is irrelevant to the bound.

There are at most (2^{|F\setminus N_G[A]|}\le2^{k-|A|}) summands for each (A). Thus
\[
 |c_W|\le\sum_{A\supseteq W\cap F}2^{|F\setminus N_G[A]|}
 \le\sum_{A\supseteq W\cap F}2^{k-|A|}
 =3^{k-|W\cap F|}.
\]
Summing the nonconstant coefficient bounds gives the advertised product. Replacing the refined product by ((1+\delta)^n) gives the uniform disk.

The same counting idea gives a parameterization by neighborhood-incidence editing rather than graph vertex deletion: for an arbitrary hypergraph whose deletion of (r) edges and restriction away from (s) vertices produces a nest-eliminable hypergraph, signed transversal sums have magnitude at most (2^{r+s}). Condition on the (s) deleted vertices and inclusion-exclude failures of the (r) deleted constraints; the remaining subproblems are restrictions of the nest-eliminable hypergraph. The bound also holds for all shifted multivariate coefficients; if the constant coefficient is nonzero, a disk follows by the same triangle inequality. The graph parity argument ensures nonzero constant for closed-neighborhood hypergraphs.

## 4. Status and references

- The oddness of the number of dominating sets is known (A. E. Brouwer, *The number of dominating sets of a finite graph is odd*, 2009). The proof above is included for independence.
- M. Farber, *Characterizations of strongly chordal graphs*, Discrete Mathematics 43 (1983), 173–189, DOI [10.1016/0012-365X(83)90154-1](https://doi.org/10.1016/0012-365X(83)90154-1).
- Standard totally balanced / beta-acyclic / nest-elimination equivalence is used as stated; the elementary signed-transversal recurrence is the new ingredient in this manuscript. Novelty is provisional, pending independent review and a comprehensive priority search.
- The lower constant (log2) is not asserted sharp; the currently explicit tree construction gives (4\log2). No unrestricted exact minimizer or full unrestricted leading constant is established.
