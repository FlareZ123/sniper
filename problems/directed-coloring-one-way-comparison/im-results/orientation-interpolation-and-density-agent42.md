# Orientation interpolation, sharp forest obstruction, and one-way density

Agent 42, 30 November 2026. New companion to the [path disproof](path-obstruction-agent5.md) and [independent review](independent-review-a-agent42.md). Source [Li–Nešetřil–Yang, arXiv:2611.33681v1](https://arxiv.org/html/2611.33681v1), §3.2. All graphs finite, simple, nonempty; $k\ge1$. Write (c_k^+(D),w_k^+(D),c_k(D),w_k(D)) for the four order-minimized directed parameters, with the starting vertex counted. For an undirected graph (G), write the same symbols for their respective maxima over orientations. Unadorned "undirected" parameters refer to ordinary strong/weak coloring numbers.

## 1. Sharp forest obstruction at every fixed radius

**Theorem.** For any $k\ge1$, (c_k^+(G)=1) iff (G) is a forest, and equivalently (w_k^+(G)=1). In this class
$$
\max_G w_k(G)=k+1.
$$
Also (c_k(G)=2) for every forest having an edge, and (c_k(G)=1) for edgeless graphs.

**Proof.** Any forest orientation is acyclic, and a topological order makes both one-way numbers 1. If (G) has a cycle, orient it coherently; every total order has a backwards arc of the cycle, so even the radius-one strong plus parameter of this orientation is at least 2.

Root every tree component and order by nondecreasing depth (ties arbitrary). An earlier vertex weakly reachable from (y) on an undirected path must be an ancestor of (y): if not, the path passes through their common ancestor of strictly smaller depth than the proposed endpoint. There are at most (k) strict ancestors within distance (k). Hence every orientation has two-way weak value at most (k+1). In the same order the only earlier endpoint strongly reachable from (y) is its parent, if present: any other earlier endpoint has a strict ancestor of (y) internally on the path. This gives strong width at most 2, and an edge forces width 2 in any order.

For sharpness let (T) be the complete rooted (k)-ary tree of height (k), oriented away from the root (for (k=1) this is one edge). Suppose an order had two-way weak width at most (k). Each vertex has at most (k-1) children preceding it, because each such child is weakly reachable along the edge, in addition to the vertex itself. Starting at the root, choose a later child at each step. This constructs a root-to-leaf chain of (k+1) vertices strictly increasing in the order. The leaf weakly reaches each of its (k) ancestors along incoming directed paths of length at most (k): the ancestor is earliest along its suffix. Together with itself this contradicts the assumed width. Thus (w_k(T)=k+1). ∎

This establishes the largest possible weak discrepancy at one-way value 1 for **each** fixed radius, and gives a counterexample to weak factor 2 for every $k\ge2$.

## 2. Exact orientation interpolation

**Theorem.** For any one of the four parameters (p(D)) above, reversing one arc changes (p) by at most 1. The values of either one-way parameter over orientations of (G) are exactly all integers from 1 through its maximum.

**Proof.** Let (D') differ from (D) only by reversal of an arc with endpoint (u). Choose an optimal order for (D), then move (u) first, preserving the relative order of all other vertices. For any start $y\ne u$ and endpoint $x\ne u$, a valid strong or weak witness path in the new order cannot contain (u): it is the first vertex, forbidden as an internal vertex for a strong witness and forbidden by endpoint minimality for a weak witness. Such a path is unchanged by the reversal, and all its relative-order tests are unchanged. This works for outgoing, incoming, and their union. Thus the new reach set of $y\ne u$, except possibly endpoint (u), is contained in its old reach set. At (u) itself only the zero-length path is eligible. The new width is at most the old width plus 1. Interchanging (D,D') gives the reverse inequality.

The orientation cube is connected by single-arc reversals, and an acyclic orientation has one-way value 1. On a path from that orientation to a maximum orientation, integral values with adjacent difference at most 1 meet every intermediate integer. ∎

**Corollary.** For each fixed (G,k), existence of an orientation with (c_k^+(D)=\lceil c_k(G)/2\rceil) is equivalent to (c_k(G)\le2c_k^+(G)). Likewise for weak alone. This is an exact equivalence between the **separate** strong factor-two and exact-half problems. It does not assert simultaneous attainability of the strong and weak targets. The strong inequality at one-way value 1 is settled by §1, and is tight on nontrivial forests.

## 3. Exact radius-one formula

Let (\rho(G)=\max_{\varnothing\ne H\subseteq G}|E(H)|/|V(H)|=\mathrm{mad}(G)/2). Then
$$
c_1^+(G)=w_1^+(G)=\lfloor\rho(G)\rfloor+1.
$$
For an orientation (D), the optimal maximum number of earlier outneighbors equals (\max_{\varnothing\ne S\subseteq V}\min_{v\in S}d^+_{D[S]}(v)): the last vertex of (S) gives the lower bound, and repeatedly selecting a minimum-outdegree vertex as the next last vertex gives the upper bound. Minimum outdegree is at most the floor of average outdegree in every induced subgraph, giving the desired universal upper bound.

For the converse take an induced subgraph (H) of maximum density $\rho$, and put $d=\lfloor\rho\rfloor$. For any subset (S\subseteq V(H)), the number of edges incident with (S) is
$$
|E(H)|-|E(H-S)|\ge\rho |S|\ge d|S|,
$$
where the same holds when (S=V(H)). Build a bipartite graph whose left side has (d) copies of each vertex of (H), and whose right side consists of the edges of (H), joined to copies of their endpoints. For an arbitrary subset of left copies with underlying support (S), the displayed bound is at least its cardinality. Hall's theorem assigns distinct incident edges to all copies. Orient each assigned edge away from its assigned vertex, and the rest arbitrarily. Every vertex of (H) has outdegree at least (d); extend to (G). This supplies the lower bound.

The two-way radius-one parameters both equal undirected degeneracy plus 1, at most (\lfloor2\rho\rfloor+1\le2$\lfloor\rho\rfloor+1$). Hence the factor-two assertion and the simultaneous exact-half assertion both hold at radius 1 by §2 (the strong and weak values coincide for every orientation). The constant 2 is attained by (K_{2a}), $a\ge1$.

## 4. A one-way shallow topological density bound

**Theorem.** Suppose a subgraph of (G) is a subdivision model of a nonempty simple graph (H), each replacement path having length at most $\ell$. Then
$$
c_{\ell}^+(G)\ge\lfloor\rho(H)\rfloor+1.
$$

Take a maximum-density induced subgraph of (H), orient it with minimum outdegree (\lfloor\rho(H)\rfloor) by §3, and lift each of its arcs coherently to its replacement path in (G). Orient all other edges arbitrarily. For any order on (G), choose the last branch vertex (v) of this model. Along every outgoing lifted arc from (v), the path ends at an earlier branch vertex. Stop at the first earlier vertex along the path. The stopped endpoint is strongly reachable within radius $\ell$; distinct outgoing model edges yield distinct endpoints by internal disjointness and distinct neighbor branch vertices. Including (v) proves the bound. ∎

In particular the depth-(t) shallow topological density (top-grad) of (G) is strictly less than (c_{2t+1}^+(G)). The bounded-expansion characterization by bounded top-grad ([Nešetřil–Ossona de Mendez–Wood, arXiv:0902.3265](https://arxiv.org/abs/0902.3265)) and the standard bounded-expansion bounds on undirected strong/weak coloring numbers give the following graph-class equivalence:
- bounded expansion;
- all worst-orientation one-way strong coloring numbers bounded by a function of radius alone;
- all worst-orientation one-way weak coloring numbers similarly bounded.

Indeed the first implies both directed properties by containment in undirected reach; the weak property implies the strong property; the strong property bounds every top-grad. This strengthens the direct two-way density bound of the source §5, using Hall orientation and last-branch reach. It does not establish a universal linear same-radius comparison for strong numbers. No claim is made that the general graph-class equivalence is novel relative to directed bounded expansion literature.

## 5. Exact short-radius values for uniform subdivisions

Let (S_\ell(H)) replace every edge of a simple nonempty graph (H) by a path of length $\ell\ge2$. If (H) is a forest, §1 applies. If (H) contains a cycle, then for $1\le k<\ell$
$$
c_k^+(S_\ell(H))=2,\qquad c_k(S_\ell(H))=3.
$$
For $k=\ell$,
$$
c_{\ell}^+(S_\ell(H))=\lfloor\rho(H)\rfloor+1,\qquad
c_{\ell}(S_\ell(H))=\mathrm{degen}(H)+1.
$$

For the two-way upper bound, order the branches first. If $k<\ell$, no branch can reach a distinct earlier branch. Every internal vertex can strongly reach at most one earlier endpoint in either direction along its replacement path, since the first encountered earlier vertex blocks further travel and the two bounding branches are earlier. This proves width at most 3. At $k=\ell$, choose a branch order witnessing the degeneracy of (H); from a branch the only possible distinct earlier endpoints are adjacent earlier branches in (H). Thus the upper bound is (\max(3,\mathrm{degen}(H)+1)). At short radius the cycle forces degeneracy at least 2; at $\ell$, coherently orient each replacement path (directions arbitrary). Take a subgraph of (H) with minimum degree (\mathrm{degen}(H)). In any order on the subdivided graph, its last branch vertex strongly reaches, along each incident replacement path in the appropriate direction, the first earlier vertex. These distinct endpoints give the lower bound.

For one-way upper bounds first order all internal vertices with outdegree 2, then all branch vertices, then the remaining internal vertices. The first group consists of sources, unreachable from any other vertex. The last group has outdegree at most 1; each directed witness can only proceed along the replacement path until its first earlier vertex, so width at most 2. For $k<\ell$ the branches have width 1 because no distinct earlier branch can be reached within the radius, and the earlier internal sources are unreachable. For $k=\ell$, define an orientation of a subgraph of (H) by retaining exactly the coherently directed replacement paths, with their inherited arc directions. Each branch has outgoing strong reach to earlier branches precisely through those coherent paths, since the radius forbids traversing two model edges, and earlier internal sources remain unreachable. Choose the branch order witnessing the radius-one one-way parameter of this oriented subgraph. By §3 it is at most (\lfloor\rho(H)\rfloor+1). The maximum with 2 equals this bound for cyclic (H). The short-radius lower bound 2 follows from a coherently oriented cycle; the radius-$\ell$ lower bound is §4.

Thus the strong factor-two inequality holds for all uniform subdivisions at radii up to their replacement length, and the separate strong exact-half value is attainable. The forest cases include edgeless (H), with both numbers 1. The unrestricted strong-only clauses remain open.

## 6. Repair of the strong-to-weak comparison argument

The global inequality in source Lemma 3.7 is valid, but the proof's pointwise final step compares strong reach counts at different starting vertices without justification. Fix an orientation and an order, let (s) be the maximum strong reach count over starts at radius (k), and (a_j) the maximum weak count at radius $j\le k$, in the same one-way or two-way convention. A nontrivial weak path from the start has a first earlier vertex (z), with (z) in the strong reach set and the suffix a weak witness of length at most (j-1) from (z) (traverse backwards throughout for incoming witnesses). Therefore
$$
a_0=1,\qquad a_j\le1+(s-1)a_{j-1},\qquad a_k\le\sum_{i=0}^k(s-1)^i\le s^k.
$$
The last inequality follows from the binomial theorem, including (s=1). Choose an order minimizing the strong parameter, then maximize over orientations. This proves the claimed global inequality, in fact with the geometric-sum refinement. It avoids any unproved vertexwise bound.

## Status

All proofs above are analytic, independent of finite orientation scans. The separate strong factor-two conjecture beyond these cases is unresolved. A local exploratory search of small graphs and sampled larger graphs found no valid counterexample; a seemingly promising 14-vertex case was rejected by an actual orientation of larger one-way width. Do not treat sampling as a proof of a universal bound. New results require independent review and scoped novelty checks, and do not increment the original-problem count.