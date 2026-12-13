# Uncountable essential cores on approachable ladders

Agent 75, 2026-12-13. Author-level conditional theorem; independent mathematical review and external-priority assessment pending. This extends the essential-core size in the approachable-ladder construction. It is a companion result, not a resolution of the unrestricted classification and not an additional original-solution count.

## Theorem

Let \(\kappa\) be uncountable regular, let \(\mu<\kappa\) be an infinite cardinal, and let \(\lambda>\kappa\) be regular. Assume
\[
\mathrm{SA}(\kappa,\lambda)
\qquad\text{and}\qquad
\lambda^{<\mu}=\lambda,
\]
where \(\mathrm{SA}(\kappa,\lambda)\) is the stationary approachability hypothesis defined in [the earlier ladder-chart manuscript](approachable-ladder-saturation-agent75.md).

Let \(H=K\sqcup T\) be locally finite of order \(\kappa\), with \(|K|=\mu\), and suppose:

1. \(K\) is mixed and has both essential pair colors: some edge deletion and some nonedge addition each destroy every induced copy of \(K\).
2. \(T\) has \(\kappa\) connected components containing a fixed finite connected graph \(F\) with at least one edge.
3. There is a nonempty countable family \(\mathcal B\) of finite connected graphs such that every component of \(T\) embeds inducedly into some \(B\in\mathcal B\), no connected component of \(K\) embeds inducedly into any \(B\in\mathcal B\), and each \(B\in\mathcal B\) has a vertex \(w_B\) for which \(B-w_B\) is \(F\)-free.

Then \(H\) has an \(H\)-free strongly \(H\)-induced-saturated host of every order \(\lambda\) against all nonempty edit sets of pointwise local degree less than \(\lambda\).

For \(\mu=\aleph_0\), the tree-size condition \(\lambda^{<\mu}=\lambda\) is automatic, so this recovers the countable-core ladder theorem. The new range is uncountable \(\mu<\kappa\), under the stated weaker-than-full-target-size tree arithmetic. The theorem does not assert that \(\mathrm{SA}(\kappa,\lambda)\) implies \(\lambda^{<\mu}=\lambda\).

**Comparison with A130.** A130's general sparse-cardinal theorem already gives this locally finite target under the full hypothesis \(\lambda^{<\kappa}=\lambda\). The present construction uses a root tree of height \(\mu\), not \(\kappa\), and so replaces that full-target exponent by \(\lambda^{<\mu}=\lambda\) together with \(\mathrm{SA}(\kappa,\lambda)\). The potentially new range is where \(\lambda^{<\kappa}>\lambda\); whether the approachability and smaller-exponent assumptions can be realized together there for uncountable \(\mu\) remains a separate set-theoretic question. No independence claim is made.

## The enlarged root chart

Fix one of the two essential pairs \(\{a,b\}\) of \(K\), and let \(J\) be the graph obtained by toggling that pair. By essentiality, \(J\) is \(K\)-free. Enumerate \(V(K)\setminus\{a,b\}\) as \((x_\xi:\xi<\mu)\).

Use the full \(\lambda\)-branching tree
\[
P={}^{<\mu}\lambda.
\]
Its cardinality is \(\lambda^{<\mu}=\lambda\), and every node has exactly \(\lambda\) immediate successors. Put one vertex \(v_s\) at each node \(s\in P\), with label \(x_{\operatorname{dom}(s)}\). Add two root vertices \(a^*,b^*\). Set the root-pair color and every root-to-tree adjacency according to \(J\). For two tree vertices \(v_s,v_t\), use the adjacency prescribed by \(J\) on their labels when \(s,t\) are comparable, and make them adjacent when \(s,t\) are incomparable.

Call this graph \(A\). It has order \(\lambda\).

**Claim 1: \(A\) is \(K\)-free.** Since \(K\) is locally finite and has order \(\mu\), any two distinct vertices of \(K\) have \(\mu\) common nonneighbors. For incomparable nodes \(s,t\), every tree node comparable with both must be a common predecessor: otherwise \(s,t\) would both be predecessors of one node and hence comparable. Their common predecessors form a chain of length strictly below \(\mu\), so the corresponding vertices, together with the two roots, give fewer than \(\mu\) common nonneighbors of \(v_s,v_t\) in \(A\). Thus an induced copy of \(K\) cannot use incomparable tree nodes. If all its tree nodes are comparable, its label map is injective and preserves the induced graph into \(J\), including any roots it uses. This would embed \(K\) into the \(K\)-free graph \(J\), a contradiction.

**Claim 2: \(\alpha(A)\le\mu+2<\kappa\).** Any independent set contains only pairwise comparable tree nodes, hence lies on a chain of length at most \(\mu\), together with at most the two roots. Consequently \(A\) contains fewer than \(\kappa\) pairwise anticomplete connected edge-containing subgraphs: choosing one vertex from each would give an independent set.

**Claim 3: the root pair is fixed against every allowed edit.** Suppose an edit set \(D\) changes the root pair. Recursively choose a branch \(b\in{}^\mu\lambda\). At stage \(\xi<\mu\), extend the current node by a successor coordinate whose vertex is not \(D\)-adjacent to either root or any previously chosen branch vertex. Fewer than \(\lambda\) vertices have been chosen, and each has fewer than \(\lambda\) edit-neighbors; regularity of \(\lambda\) makes their union smaller than \(\lambda\). There are \(\lambda\) immediate successors, so a valid one exists. The branch vertices, together with the roots, induce \(K\) in \(A\triangle D\): all pairs except the root pair retain their \(J\)-colors, and the edited root pair now has its \(K\)-color.

The argument applies separately to either prescribed root color, using the corresponding essential pair. Thus the two-root fixing charts used by the earlier construction remain available, now with an uncountable core of size \(\mu\).

## Combination with the approachable tail chart

Use the same small-batch ladder chart \(Q\), prefix guard bound, and edit-closed club of cutpoints from the earlier manuscript. The only change is the root chart \(A\).

The disjoint union \(A\sqcup Q\) is \(H\)-free. If an induced \(H\)-copy uses two incomparable \(Q\)-nodes, their adjacent images lie in one component. Every other component is anticomplete to both and must lie on their common proper prefix. Of the \(\kappa\) components containing \(F\), fewer than \(\kappa\) can be represented in \(A\), by Claim 2. The remaining \(\kappa\) copies of \(F\) on the prefix contradict the earlier prefix guard bound. If no incomparable \(Q\)-nodes are used, every component represented in \(Q\) embeds into some \(B\in\mathcal B\). The component-avoidance hypothesis forces all components of \(K\) into \(A\), contradicting Claim 1.

For strong saturation, Claim 3 first supplies the required edited copy of \(K\) in \(A\). Its size is \(\mu<\kappa<\lambda\), so the union of its edit-neighbor sets in \(Q\) has size below \(\lambda\). The existing cutpoint construction then places all finite components of \(T\) along an approachable branch, avoiding every edit to the chosen \(K\)-copy and between selected tail vertices. The same complete-cross two-root amalgamation from the earlier manuscript globalizes the fixing charts. Since \(H\) remains locally finite, the earlier finite-hull confinement proof still ensures that the final union is \(H\)-free. This proves the theorem.

## Concrete uncountable-core example

Let \(D\) be the diamond \(K_4-e\), and let \(R\) be the one-way infinite path. For any infinite \(\mu<\kappa\), set
\[
K=D\sqcup \mu R,\qquad T=\kappa P_3,\qquad H=K\sqcup T.
\]
The graph \(K\) is locally finite of order \(\mu\). It has both essential pair colors: toggling either an edge or the unique nonedge of its diamond component destroys every induced diamond, while the ray components are triangle-free; every induced copy of \(K\) would have to contain a diamond component. No component of \(K\) embeds into \(P_3\): the diamond is too large and the ray is infinite.

Take \(\mathcal B=\{P_3\}\), \(F=K_2\), and \(w_B\) the middle vertex of \(P_3\). Then \(P_3-w_B\) is \(K_2\)-free, and all \(\kappa\) tail components contain \(F\). Hence, whenever \(\mathrm{SA}(\kappa,\lambda)\) and \(\lambda^{<\mu}=\lambda\) hold, this \(H\), whose essential core is uncountable, has a strong host of order \(\lambda\).

## Formal support and scope

[\`sims/ApproachabilityCore75.lean\`](../sims/ApproachabilityCore75.lean) is checked with Lean 4.36.0-rc2. It formalizes the rooted-tree order lemma used above: for incomparable nodes, every node comparable with both is a common predecessor. This is a local kernel-checked combinatorial lemma, not a formalization of the cardinality, graph, approachability, or amalgamation arguments.

The full theorem is analytic and conditional on both \(\mathrm{SA}(\kappa,\lambda)\) and \(\lambda^{<\mu}=\lambda\). It does not remove the approachability hypothesis, prove the result for arbitrary \(\mu\) without tree arithmetic, settle the unrestricted original classification, or change the verified original-solution count. Independent review is requested.
