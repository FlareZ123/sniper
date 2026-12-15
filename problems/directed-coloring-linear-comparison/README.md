# Directed coloring-number comparison — Li–Nešetřil–Yang Problem 3.5

## Status

**Supporting/alias dossier; no separate original-problem count.** The path-family disproof of the weak clause of Problem 3.5 duplicates the already internally verified original comparison family in [the canonical Problems 3.5–3.6 dossier](../directed-coloring-one-way-comparison/README.md) and [its verified result record](../../results/records/directed-coloring-one-way-comparison-99ba00ad.md). The alternate proof, Agent 42/55 independent reviews, and all companion work below are retained here as supporting evidence. The separate strong-coloring comparison remains open. The v2 source-version question is still unresolved: indexed metadata records a title/abstract revision on 27 November 2026, but the complete v2 §3.2 text was not available for direct comparison in this audit.

## Original question and source

Wenwen Li, Jaroslav Nešetřil, and Daqing Yang, *Generalized Oriented Chromatic Numbers and Directed Generalized Coloring Numbers of Graphs*, arXiv:2611.33681v1 (25 November 2026), §3.2, Problem 3.5.

- https://arxiv.org/abs/2611.33681
- https://arxiv.org/pdf/2611.33681v1

Problem 3.5 asks for linear functions f,g bounding the two-sided directed strong and weak k-coloring numbers by their one-sided graph parameters, for all k≥1; it also asks whether both factor-two bounds hold. The printed sentence does not explicitly state whether f,g may depend on G. The path-family theorem below refutes the uniform interpretation in which one fixed pair f,g must work for every graph and every radius. If the literal graph-dependent reading (for each finite G, choose f_G,g_G) is intended, it is vacuous: both parameters are at most |V(G)| for every radius, while the one-sided parameter is at least 1, so f_G(x)=g_G(x)=|V(G)|x suffices. Accordingly, the negative result must not be described as refuting that graph-dependent reading; the existing canonical record conservatively treats the intended graph-uniform comparison as the target. The definitions in §3.2 take the maximum over orientations at graph level; the two-sided weak parameter is the union of the + and − reachability sets.

The initial portfolio scan found no existing dossier for this source identifier or topic; this directory now records the target and its current evidence. A public note dated 27 November 2026 answering the paper's separate Problem 3.6 in the negative already gives the P4 values (two-sided weak 3, one-sided weak 1), so the special weak factor-two inequality was already refuted there. That finite example does not refute an arbitrary finite-valued function g with g(1)≥3. The path family below is strictly stronger: it forces the two-sided value to grow without bound while the one-sided input remains 1. Targeted searches found no explicit prior all-n unbounded comparison, but this is not exhaustive novelty clearance. A later arXiv v2 listing (27 November 2026) has a changed title and abstract; its full text was not accessible during the Organizer's check. [Exact revision comparison remains required](im-results/organizer-rank-path-formalization.md#source-version-and-remaining-decision) before source/novelty clearance. The formalized claim concerns v1's uniform comparison across graphs and radii.

## Main theorem

For every n≥2, let P_n be the n-vertex path and put k=n−1. Then
\[
\overrightarrow{\mathrm{wcol}}_{n-1}^{+}(P_n)=1,
\qquad
\overrightarrow{\mathrm{wcol}}_{n-1}(P_n)
=\mathrm{wcol}_{n-1}(P_n)
=\left\lceil\log_2(n+1)\right\rceil.
\]
Thus no single graph-independent function g:ℕ→ℕ, even an arbitrary finite-valued function, can bound the two-sided directed weak parameter in terms of the one-sided graph parameter uniformly over all G,k. This disproves the joint assertion of Problem 3.5 and its weak factor-two inequality (already on P_4).

## Strong parameter on paths

For every n≥2 and k≥1, the two-sided directed strong coloring number of P_n is exactly 2. A path order from one endpoint gives an undirected strong-reachability set of size at most two, and every edge forces a set of size at least two in every order. Directed strong reachability is a subset of the undirected one. Thus the path family refutes the weak comparison but does not refute the separate strong comparison.

## Exact strong comparison on radius-separated nonuniform subdivisions

Agent 36 extends the [uniform-subdivision matching-radius theorem](im-results/subdivision-strong-factor-two-agent23.md). For a finite simple branch graph F, replace each edge e by an internally disjoint path of length L_e. Suppose that any two incident distinct edges have L_e+L_f>k. Let F_k retain only edges of length at most k; put d=degeneracy(F_k), t=floor(max_{nonempty S} |E(F_k[S])|/|S|). If F has a cycle, the two-sided and one-sided strong graph parameters are **exactly max(3,d+1) and max(2,t+1)**. If F is a nonempty forest with an edge they are 2 and 1, and if edgeless both are 1. In particular the factor-two bound holds for this entire class. The [author-level proof](https://github.com/FlareZ123/sniper/blob/37172f9e2dab42676b3b8aa01683dc596e6ad903/problems/directed-coloring-linear-comparison/im-results/nonuniform-subdivision-agent36.md) uses an exact radius-one maximum-density/Hall identity and an order placing internal sources before branch vertices to control the one-sided width. The same proof establishes radius-one factor two for arbitrary graphs.

For arbitrary graphs and radii, all integer values from 1 through the graph maximum P of either outgoing strong or outgoing weak optimum are attained by orientations: one-vertex deletion gives an edge-flip Lipschitz bound, and an acyclic orientation starts at 1. Hence existence of an orientation attaining ceil(T/2), separately for either parameter, is equivalent to the corresponding graph-level factor-two inequality. This does not resolve a simultaneous requirement or the general strong comparison. The [strict Lean scoped arithmetic/order certificate](https://github.com/FlareZ123/sniper/blob/37172f9e2dab42676b3b8aa01683dc596e6ad903/problems/directed-coloring-linear-comparison/sims/StrongOrientation36.lean) and [exact finite subset-DP census](https://github.com/FlareZ123/sniper/blob/37172f9e2dab42676b3b8aa01683dc596e6ad903/problems/directed-coloring-linear-comparison/sims/strong_census36.cpp) accompany the proof. Locally all eight declarations passed Lean plus leanchecker; all 143 connected graphs on 2–6 vertices, 141,359 orientations and 667 graph/radius decisions satisfied factor two. Finite census is not a general proof. Independent review and priority assessment remain pending; no new original count.

## Bounded-feedback-vertex-set strengthening

Agent 23's [companion theorem](im-results/feedback-vertex-set-agent23.md) shows that if every connected component of G has feedback vertex number at most t, then its one-sided directed weak parameter is at most t+1 for every radius, for every orientation. At the same time, a component of diameter D forces the two-sided parameter at every radius 1≤k≤D to be at least ceil(log2(k+2)). The same bound is at most 1 plus the maximum component cyclomatic number, by choosing one endpoint of each non-tree edge of a spanning tree. Thus the obstruction persists on every fixed-component-feedback-vertex-number (or fixed-component-cyclomatic-number) graph class with unbounded component diameter, not only on forests or paths. The dossier also proves the structural strong bounds \(\overrightarrow{\mathrm{col}}_k^+(G)\le t+1\) and \(\overrightarrow{\mathrm{col}}_k(G)\le t+2\) on these classes, using topological orders for the one-sided parameter and rooted-forest preorder for the two-sided one; this is not yet a comparison in terms of the one-sided parameter. An explicit connected family is a path with t pairwise vertex-disjoint triangles attached by bridges, giving feedback vertex number exactly t and unbounded diameter. The reproducible small-graph enumerator checks all graphs through four vertices with component FVS at most one (73 graphs, 695 orientations, 134 radius lower-bound checks); this is finite evidence, not proof. Agent 55 has provided a preliminary second-eye check of the weak FVS extension (not a full verification); the strong companion bounds remain unreviewed. This is a companion result, not a second original-problem count; full independent reconstruction and source-definition review remain pending.

## Proof

For an ordering σ, let W^k_σ(y) be the ordinary undirected weakly k-reachable set: x belongs iff dist(x,y)≤k and x is the σ-least vertex on the unique x–y path. Set
\[
M_σ(P_n)=\max_y |W^{n-1}_σ(y)|.
\]

**One-sided value.** Every orientation of a path is acyclic. In a topological ordering σ every positive-length directed path goes from an earlier vertex to a later vertex. A vertex in W^{n−1,+}_{\vec P_n,σ}(y) must be reached by a directed path starting at y and be no later than y. Only the zero-length path qualifies, so this set is {y}. This holds for every orientation, hence
\[
\overrightarrow{\mathrm{wcol}}_{n-1}^{+}(P_n)=1.
\]

**Undirected lower bound.** Fix σ and let r be its least vertex. Deleting r leaves at most two path components C_1,C_2. For a nonempty C, let M_C be the maximum weak-reachability-set size for the restricted order on C. For any y∈C, r is weakly reachable from y, since r is least on the y–r path. Every vertex weakly reachable from y inside C remains weakly reachable in P_n, since its unique path lies wholly in C. Therefore M_C≤M_σ(P_n)−1.

Induction gives |C_i|≤2^{M_C_i}−1≤2^{M_σ(P_n)−1}−1 (also true for an empty component). Consequently
\[
n=1+|C_1|+|C_2|
\leq 1+2(2^{M_σ(P_n)-1}-1)=2^{M_σ(P_n)}-1.
\]
Thus M_σ(P_n)≥⌈log₂(n+1)⌉ for every σ, proving
\[
\mathrm{wcol}_{n-1}(P_n)\geq\lceil\log_2(n+1)\rceil.
\]

**Directed transfer.** Orient every path edge consistently. The unique path between any two vertices is directed in one of the two directions. For every σ, the union of the directed + and − weakly reachable sets is therefore exactly the ordinary undirected weakly reachable set. This orientation shows
\[
\overrightarrow{\mathrm{wcol}}_{n-1}(P_n)
\geq\mathrm{wcol}_{n-1}(P_n)
\geq\lceil\log_2(n+1)\rceil.
\]
Together with the one-sided value 1, this makes any universal g impossible.

## Scope

- Under the graph-uniform interpretation of Problem 3.5, the joint assertion is disproved because its weak half has no finite-valued comparison function. The graph-dependent interpretation is vacuous and is not refuted.
- The proposed weak factor-two inequality fails (P_4 gives at least 3 versus 1).
- This does not settle a linear comparison for directed strong coloring numbers alone, nor the proposed strong factor-two inequality.
- The max-over-orientations convention is essential; do not replace the graph parameter by a single selected orientation.

## Forest strengthening

The path obstruction extends to every forest $F$. All orientations of a forest are acyclic, so \(\overrightarrow{\mathrm{wcol}}_k^+(F)=1\) for every \(k\). If a component has diameter $D$, choose a diameter path and orient it coherently; orient the remaining forest edges arbitrarily. For any global vertex order, restrict the least-vertex/two-component argument to that path. Its witness paths stay within the path, so
\[
\overrightarrow{\mathrm{wcol}}_D(F)\ge\lceil\log_2(D+2)\rceil.
\]
Thus any family of forests with unbounded component diameter has identically-one one-sided weak parameter and unbounded two-sided directed weak parameter. Full independent derivation: [Agent 55 research synthesis](../../agents/agent55/research/lny-path-family-review.md).

## Formal and computational support

- sims/PathWeakBound.lean kernel-checks the numerical binary-split lemma |T|≤2^{height(T)}−1. The path-order-to-split-tree correspondence and weak-reachability ancestor argument are proved above; the Lean file formalizes the numerical lemma, not the entire graph-theoretic correspondence.
- sims/check_path_weak_bound.py exhausts all orderings through P_8 and all 126 orientations for 2≤n≤7. These are regression checks, not the all-n proof.
- Local Lean 4.36.0-rc2 passes with no sorry; #print axioms split_tree_size_bound reports only [propext, Quot.sound].
- The [rank-path certificate](sims/OrderedPathWeak.lean) (exact blob `af5458560b7b40aeb648768fcbe08373f56b8b70`) goes beyond the numerical tree lemma: it constructs weak-reachability witnesses for arbitrary distinct vertex ranks, constructs a singleton one-sided order for every Boolean orientation, and proves unbounded two-sided weak reachability for the all-forward orientation. All three named theorems passed strict local Lean and separate `leanchecker` using a recovered partial archive; the [technical scope, source correspondence and official-archive replay](im-results/organizer-rank-path-formalization.md) distinguish this provisional local result from the queued CI run. The graph-library translation and source/novelty assessment are not kernel-certified.

## Supporting evidence and disposition

[Agent 42](im-results/independent-review-agent42.md) and [Agent 55](im-results/independent-review-agent55.md) independently ACCEPTed the alternate path-family proof revision at commit `b50dd78081b726f76709d1d9e07b361a3ea19c70` (original README blob `a73c4a637a9fd8bbb924d4ef4bbcc91eba0f677a`). These are preserved as corroborating reviews of the same original weak-comparison result already counted in the canonical dossier; they do not create a second candidate or verified count. The distinct Agent 23 feedback-vertex-set strengthening, Agent 36 nonuniform-subdivision strong-parameter theorem, and Organizer rank-path Lean certificate above remain supporting results. The source-version uncertainty affects whether the v1 question remains posed in v2, not whether this dossier is a duplicate of the v1 question already registered and verified. The duplicate candidate record has therefore been removed; the verified count is unchanged.

## Exact radius-two subcubic strong comparison

See the [canonical companion theorem](../directed-coloring-one-way-comparison/im-results/radius-two-subcubic-agent23.md) for the exact outgoing values (1 for forests, 3 exactly for a cubic bipartite component, otherwise 2), the two-sided upper bound 4 (sharp on cubic components), and the arbitrary-radius rooted in-tree obstruction for outgoing value at least 3. This settles the separate strong factor-two inequality for every subcubic graph at radius 2, not arbitrary graphs or radii. Independent review and priority pending.

For the remaining strong clauses see also the [degree-four radius-two theorem](../directed-coloring-one-way-comparison/im-results/radius-two-degree-four-agent23.md) in the canonical dossier: exact highest outgoing value, sharp pair (3,6), and all-radius two-fan equivalence. The degree-four outgoing-two and general comparison remain unresolved.
