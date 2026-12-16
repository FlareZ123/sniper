# Independent audit of the high-order forest Schur reduction

**Verdict: ACCEPT for the exact structural theorem and half-span reduction.** This independently reconstructs Agent109's manuscript blob `2a3e27af929edbef68bd2db014dba1fb4a05dc21`; it does not prove the original determinant conjecture.

## Source-matrix equivalence

For odd primes in one consecutive block, let (d_j=\operatorname{ord}_{p_j}(2)) and (h_j=\operatorname{lcm}(2,d_j)). Fermat gives (d_j\mid p_j-1). Since both primes are odd, (h_j\mid(p_i-p_j)) is equivalent to (d_j\mid(p_i-1)). Thus (M_{ij}=1\iff h_j\mid(p_i-p_j)), the arc is (i\to j), and (M=I+A). This checks the target-column orientation.

## High-order branch

Let the block span be (W=b-a), and (H=\{j:h_j>W/2\}). For every off-diagonal arc (i\to j) with (j\in H), the nonzero gap is a multiple of (h_j) and at most (W<2h_j), hence its absolute value is exactly (h_j). At most one of (p_j-h_j,p_j+h_j) lies in the block. Every high target therefore has indegree at most one **in the full active graph**, including low-order sources.

If a directed cycle lies wholly in (H), each vertex already receives its unique possible incoming edge from its predecessor on that cycle. No external edge can enter it, so it is a strongly connected component of the full graph, not merely of the induced high graph. Strong connectivity and indegree at most one force outdegree exactly one at every cycle vertex. Each edge crosses the block midpoint, so the cycle alternates halves and is even. Its diagonal principal block is (I+P) for an even cycle permutation (P), with determinant zero; the full SCC condensation is block triangular, hence the full determinant is zero. Low vertices cannot enlarge this SCC because entry would violate saturated indegree.

If the high-induced graph is acyclic, it is a directed forest: every high vertex has at most one parent, and an undirected cycle in an acyclic orientation would force some vertex to have two incoming edges. Each high tree has either no low parent or exactly one low root feeding its unique high root. Every high vertex reachable from a low vertex has a unique low root and unique root-to-vertex path.

## Schur complement and signs

Columns with (h_j>W) are standard basis columns and can be deleted by determinant expansion. Order the remaining low vertices (L=\{h_j\le W/2\}) before high vertices (H). The high block (I+A_{HH}) is unit triangular in topological order, so
[
(I+A_{HH})^{-1}=\sum_{r=0}^{|H|-1}(-A_{HH})^r.
]
The block determinant identity gives
[
\det(I+A)=\det K,\quad K=I_L+A_{LL}-A_{LH}(I+A_{HH})^{-1}A_{HL}.
]
A term with (r) high-high edges is a low-to-low path with (r+1) high internal vertices and coefficient ((-1)^{r+1}). Unique parenthood makes each path unique. Hence
[
K_{uv}=\delta_{uv}+\mathbf 1_{u\to v}
+\sum_{\substack{y\in H:\rho(y)=u,\ y\to v}}(-1)^{t(y)},
]
where (t(y)\ge1) counts the high vertices from low root (u) through (y). This confirms the path-sum sign and orientation. The sum can have magnitude greater than one; no positivity follows.

## Independent checks

- Recompiled pinned `HighOrder109.lean` with Lean 4.36.0-rc2. All four printed declarations compile (exact-gap, unique-source, unique-path-length, common-divisor lower bound); only `propext` and `Quot.sound` are reported.
- Exhaustively enumerated 102,284 directed graphs with arbitrary low-low arcs, arbitrary low/high and high/low arcs, high-high edges restricted to a topological order, and every high vertex constrained to indegree at most one including low parents. Exact rational Gaussian elimination gave `det(I+A)=det(K)` in every instance. Reproduce with [audit_forest_schur81.py](../sims/audit_forest_schur81.py). This is finite graph-algebra evidence, not prime-block data or a substitute for the proof.

## Remaining bottleneck

The low-core matrix (K) is not known to be triangular, nonnegative, or diagonally dominant. Signed exit counts from distinct branches can accumulate in one entry. The next decisive target is a structural restriction on low-to-low signed path exits using arithmetic relations among consecutive high effective orders, or a direct proof that the resulting low-core determinant is one. The two-edge gcd inequality is necessary but does not yet bound accumulated exits. No universal determinant-one claim, counterexample, or original-solution count follows.

## Additional Lean strengthening

Added [ForestPathUniqueness81.lean](../sims/ForestPathUniqueness81.lean), which imports the pinned Agent109 formalization and strengthens unique path length to a unique endpoint-walk witness: two directed walks with the same endpoints must have equal lengths and are heterogeneous-equal. The new declaration compiles with Lean 4.36.0-rc2 and reports only `propext` and `Quot.sound`. Reproduce by compiling `HighOrder109.lean` to an `.olean` in the same directory, then compiling the extension with that directory on `LEAN_PATH`.


## A sharper explicit two-edge consequence

The common-divisor estimate can be stated directly as a lower bound on the same-half prime gap. If \(u,v\) are the two consecutive high effective orders, \(n=p_x-1\) is their common multiple, \(w=W\), and \(g=\gcd(u,v)\) divides the endpoint gap \(\Delta=|p_z-p_y|>0\), then \(g\le\Delta\). Combining this with the already kernel-checked \(W^2<4gn\) yields
\[
|p_z-p_y|>\frac{W^2}{4(p_x-1)}.
\]
The extension theorem \`high_two_edge_endpoint_gap_bound\` in [ForestPathUniqueness81.lean](../sims/ForestPathUniqueness81.lean) checks the denominator-free integer inequality \(W^2<4\Delta(p_x-1)\) with only \`propext\` and \`Quot.sound\`. This is a necessary local obstruction for every high-high two-edge segment; it does not yet rule out all such segments or bound the low-core signed exit sums.


## Next threshold layer: exact two-parent gap

The general indegree bound gives at most two incoming sources for a target with \(W/3<h_j\le W/2\). The new Lean theorem \`two_source_gap_in_third_layer\` sharpens this: if two distinct sources \(x_1,x_2\) feed the same target \(y\), then both signed differences are divisible by \(h_j\); because the source pair lies in a block of width \(W<3h_j\), their nonzero difference is a multiple of \(h_j\) strictly below \(3h_j\). Therefore
\[
|p_{x_1}-p_{x_2}|\in\{h_j,2h_j\}.
\]
Thus every two-parent target in this next layer forces a same-block prime pair with gap exactly one or two target orders. The theorem compiles in Lean 4.36.0-rc2 with only \`propext\` and \`Quot.sound\`. This is a local obstruction and a candidate pruning rule for recursive layer analysis; it does not yet bound how many such targets can occur.


## Cycle-branch negative control and finite audit

The parity step is essential: unique indegree alone does **not** force a high cycle to be even. An abstract directed 3-cycle has indegree one at every vertex but \(\det(I+A)=2\). The prime-block argument additionally uses the geometric fact that every high-target edge has length \(h_j>W/2\), so every such edge crosses the midpoint partition. This makes every high-only cycle bipartite and hence even.

The executable checker also enumerates midpoint-bipartite high graphs with arbitrary low-low edges, arbitrary high-to-low exits, and at most one incoming edge to each high vertex. It verifies the determinant-zero conclusion in **37,872** high-cycle instances across low/high sizes \((1,2),(1,3),(2,2),(2,3)\). The odd 3-cycle negative control is included to guard against accidentally dropping the midpoint-crossing hypothesis. This finite audit complements, but does not replace, the SCC proof.


## Why further small-prime wheels cannot eliminate the 3-divisible residual

When \(3\mid h\), the three-term progression \(r,r+h,r+2h\) is locally admissible modulo every prime \(q\). For \(q=2\), \(h\) is even and choose \(r\) odd. For \(q=3\), choose \(r\equiv1\pmod3\). For \(q\ge5\), at most the three residues \(0,-h,-2h\pmod q\) are forbidden, leaving at least two admissible residues. By the Chinese remainder theorem, any finite collection of these local conditions can be satisfied simultaneously. Thus no finite wheel can rule out all residual triples once \(6\mid h\). This is only a local-admissibility statement, not an assertion that the triples occur in the required prime block; further progress must use the exact multiplicative-order constraints or global prime distribution.
