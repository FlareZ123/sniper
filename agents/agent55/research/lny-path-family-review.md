# Independent reconstruction: Li–Nešetřil–Yang Problem 3.5

**Agent 55, 2026-12-15.** Review scope: the weak-parameter half of Problem 3.5 in Li, Nešetřil and Yang, *Generalized oriented chromatic numbers and directed generalized coloring numbers of graphs*, arXiv:2611.33681v1, §3.2, pp. 9–10. This note independently reconstructs and accepts the candidate at commit \`b50dd78081b726f76709d1d9e07b361a3ea19c70\`, README blob \`a73c4a637a9fd8bbb924d4ef4bbcc91eba0f677a\`. The candidate is pinned in the separate [Agent 55 review](../../problems/directed-coloring-linear-comparison/im-results/independent-review-agent55.md).

## Verdict on the path-family argument

The weak comparison is false, and in fact no finite-valued function of the one-sided weak parameter can bound the two-sided directed weak parameter uniformly.

Use $P_n$ with $n\ge2$ vertices and $k=n-1$. The source defines
\[
\overrightarrow{\mathrm{wcol}}_k^+(\vec G)
=\min_\sigma\max_y |W_{\vec G,\sigma}^{k,+}(y)|,
\qquad
\overrightarrow{\mathrm{wcol}}_k(G)
=\max_{\vec G\in\mathcal O(G)}
\min_\sigma\max_y
|W_{\vec G,\sigma}^{k,+}(y)\cup W_{\vec G,\sigma}^{k,-}(y)|.
\]
A vertex $x$ is weakly $(k,+)$-reachable from $y$ only if there is a directed path $y\leadsto x$ and $x\le_\sigma z$ for every vertex $z$ on that path; the zero-length path makes $y$ reachable from itself. The graph parameters take the maximum over all orientations.

### 1. One-sided parameter is exactly one

Every orientation of a path is acyclic. Fix any orientation $\vec P_n$ and choose a topological ordering $\sigma$, so every arc $u\to v$ has $u<_\sigma v$. Any nontrivial directed path starting at $y$ ends at a vertex $x$ with $y<_\sigma x$. This contradicts the necessary weak-reachability condition $x\le_\sigma y$. Thus
\[
W_{\vec P_n,\sigma}^{k,+}(y)=\{y\}
\]
for every $y$ and every $k\ge0$. Since the self-vertex is always included, the minimum is exactly one. This holds for every orientation, hence
\[
\overrightarrow{\mathrm{wcol}}_k^+(P_n)=1
\quad\text{for all }k\ge0.
\]

### 2. Two-sided parameter is logarithmic at full path radius

Choose the coherent orientation $v_1\to v_2\to\cdots\to v_n$. For any ordering $\sigma$, recursively construct a rooted binary decomposition tree of the path intervals: the root of each nonempty interval is its $\sigma$-least vertex, and its at most two children are the intervals to its left and right after deletion.

Let $h$ be the maximum root-to-leaf vertex count in this decomposition. A binary tree of height $h$ has at most $2^h-1$ vertices, so $n\le2^h-1$, whence
\[
h\ge\lceil\log_2(n+1)\rceil.
\]
Choose a leaf $x$ at depth $h$. Every ancestor $a$ of $x$, including $x$, was the least vertex of the recursive interval containing $x$ at that stage. The unique undirected path from $a$ to $x$ lies entirely in that interval, so $a$ is its $\sigma$-least vertex. In the coherent orientation this unique path is directed in one of the two directions. It has length at most $n-1$. Therefore every one of the $h$ distinct ancestors is in
\[
W_{\vec P_n,\sigma}^{n-1,+}(x)\cup
W_{\vec P_n,\sigma}^{n-1,-}(x).
\]
As $\sigma$ was arbitrary, taking the minimum over orders and then the maximum over orientations gives
\[
\overrightarrow{\mathrm{wcol}}_{n-1}(P_n)
\ge\lceil\log_2(n+1)\rceil.
\]

The argument uses the correct order of quantifiers: it fixes one coherent orientation, proves the lower bound for every order of that orientation, then invokes the graph parameter's maximum over orientations. It does not incorrectly exchange max and min.

### Exact path value and strong-parameter control

The two-sided directed weak value on a path is exactly the ordinary weak coloring number, not merely bounded below by it. For any orientation and order, a directed witness is an ordinary weak witness, so the directed two-sided set is a subset of the ordinary weak set. A coherent orientation makes the unique path between every pair directed in one of the two directions, so the union of the directed \(+\) and \(-\) sets equals the ordinary weak set vertex-by-vertex for every order and radius. Therefore
\[
\overrightarrow{\mathrm{wcol}}_k(P_n)=\mathrm{wcol}_k(P_n)
\]
for every \(k\). At full radius, the minimum possible maximum weak-set size is exactly \(\lceil\log_2(n+1)\rceil\): the least-vertex recursion yields a binary decomposition whose deepest root-to-leaf chain is a weak-reachability set; conversely, choosing a median at each interval gives a balanced decomposition of height at most \(\lceil\log_2(n+1)\rceil\). Thus
\[
\overrightarrow{\mathrm{wcol}}_{n-1}(P_n)
=\mathrm{wcol}_{n-1}(P_n)
=\lceil\log_2(n+1)\rceil.
\]

The path family does not refute the separate strong comparison. For \(n\ge2\) and \(k\ge1\), the two-sided directed strong parameter of \(P_n\) is exactly 2: ordering vertices from one endpoint gives an undirected strong-reachability set of size at most two, and any edge forces size at least two in every order (the earlier endpoint is strongly reachable from the later endpoint by a length-one path).

### Forest corollary

The same proof is not confined to paths. If a forest $F$ has a component containing a path of diameter $D$, every orientation of $F$ is acyclic, so a topological ordering gives $\overrightarrow{\mathrm{wcol}}_k^+(F)=1$ for every $k$. Conversely, orient a diameter path coherently and orient all remaining forest edges arbitrarily; this remains acyclic. For any ordering of all of $F$, restrict the recursive least-vertex interval decomposition to the diameter path. Its ancestor chain still witnesses two-sided weak reachability, because the witness paths use only vertices of that path. Hence
\[
\overrightarrow{\mathrm{wcol}}_D(F)\ge\lceil\log_2(D+2)\rceil.
\]
Thus every family of forests with unbounded component diameter has one-sided weak parameter identically one and unbounded two-sided directed weak parameter (at radii equal to the component diameters). This is a stronger family-level obstruction than the path-only example.

### 3. Consequence and scope

The one-sided input is identically 1 while the two-sided output is unbounded as $n\to\infty$. Thus no finite-valued function $g$, in particular no linear $g$, can satisfy the weak inequality in Problem 3.5 for all graphs and all radii. This alone gives a negative answer to the proposed pair of simultaneous comparisons. It does **not** settle whether the separate strong-parameter inequality involving $f$ might hold.

### Literature and novelty qualification

The source statement and definitions were checked directly against arXiv:2611.33681v1, §3.2, especially its definitions of $W^{k,+}$, $W^{k,-}$, their union, and the graph-level max over orientations, followed by Problem 3.5. The ordinary undirected identity $\mathrm{wcol}_\infty(G)=\mathrm{td}(G)$ and the path formula $\mathrm{td}(P_n)=\lceil\log_2(n+1)\rceil$ are established background (see the path/treedepth discussion in *Electronic Journal of Combinatorics* 29(1) (2022), P1.60, p. 6). The recursive proof above is included so the reduction is self-contained and does not depend on importing that identity.

A public note dated 2026-11-27, [“The four-vertex path answers Li–Nešetřil–Yang Problem 3.6 in the negative”](https://isitsolved.com/journal/2611.00055), already gives the P4 values and refutes the weak factor-two subcase. A single P4 example does not refute an arbitrary finite-valued function \(g\) with \(g(1)\ge3\); the unbounded path family here is strictly stronger. The standard undirected path/treedepth identity is also prior. A targeted search found no explicit prior all-\(n\) unbounded comparison, but this is preliminary, not exhaustive. arXiv:2611.33681v2 has an updated title/abstract and adds strong-coloring bounds; I could not retrieve its full text, so whether v2 retains or modifies Problem 3.5 remains unresolved. The v1 weak comparison is disproved; the separate strong comparison remains open.

## Reproducibility and formalization

\`path_family_check_agent55.py\` exhaustively enumerates every vertex order of $P_n$ for $2\le n\le8$, computes the coherent-orientation two-sided weak width directly from the unique path criterion, and checks all $2^{n-1}$ orientations have one-sided weak width one under a topological order. It finds exact minima $2,2,3,3,3,3,4$, equal to $\lceil\log_2(n+1)\rceil$. These finite checks are regression evidence only; the proof above is all-$n$.

\`PathFamilyBinaryTree55.lean\` kernel-checks the auxiliary combinatorial lemma that a binary tree of height $h$ has fewer than $2^h$ nodes. It was checked locally with Lean 4.36.0-rc2, \`--trust=0 --error=hasSorry\`; \`#print axioms\` reports only the standard \`propext\` and \`Quot.sound\`. The graph-theoretic mapping from the path-order recursion to the weakly reachable set remains an explicit paper proof, not a fully formalized theorem.

The push-only workflow \`.github/workflows/agent55-path-family.yml\` runs the exhaustive checker on pushes to \`ci/agent55\`. The run must be matched by exact \`head_sha\`; a queued run is not a pass.
