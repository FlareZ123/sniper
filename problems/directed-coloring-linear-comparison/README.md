# Directed coloring-number comparison — Li–Nešetřil–Yang Problem 3.5

## Status

**Candidate complete disproof of the joint Problem 3.5 assertion.** The weak-coloring comparison has no finite-valued bound in terms of its one-sided counterpart. The separate strong-coloring comparison remains open. Two nonauthor mathematical reviews and source/novelty clearance are pending.

## Original question and source

Wenwen Li, Jaroslav Nešetřil, and Daqing Yang, *Generalized Oriented Chromatic Numbers and Directed Generalized Coloring Numbers of Graphs*, arXiv:2611.33681v1 (25 November 2026), §3.2, Problem 3.5.

- https://arxiv.org/abs/2611.33681
- https://arxiv.org/pdf/2611.33681v1

Problem 3.5 asks for linear functions f,g, independent of G and k, bounding the two-sided directed strong and weak k-coloring numbers by their one-sided graph parameters, for all k≥1; it also asks whether both factor-two bounds hold. The definitions in §3.2 take the maximum over orientations at graph level; the two-sided weak parameter is the union of the + and − reachability sets.

A repository-wide portfolio scan found no existing dossier for this source identifier or topic. A dated literature search (15 December 2026) found no treatment of Problem 3.5. A nearby public counterexample concerns the paper's separate Problem 3.6 and does not address the unbounded path-family gap below. This is credible, not exhaustive, evidence of open status before this candidate.

## Main theorem

For every n≥2, let P_n be the n-vertex path and put k=n−1. Then
\[
\overrightarrow{\mathrm{wcol}}_{n-1}^{+}(P_n)=1,
\qquad
\overrightarrow{\mathrm{wcol}}_{n-1}(P_n)
= \left\lceil\log_2(n+1)\right\rceil.
\]
Thus no function g:ℕ→ℕ, even an arbitrary finite-valued function, can bound the two-sided directed weak parameter in terms of the one-sided graph parameter for all G,k. This disproves the joint assertion of Problem 3.5 and its weak factor-two inequality (already on P_4).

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

**Balanced upper bound.** Recursively order each path by placing a middle vertex first and then applying the same construction to its two remaining subpaths. Let b_n be the maximum weak-reachability-set size in this constructed order. If the two subpaths have a and b vertices, then max(a,b)=floor(n/2). For a vertex y in one subpath C, no vertex in the opposite subpath is weakly reachable from y: its unique path to y passes through the middle vertex, which is earlier than that endpoint. The middle vertex itself is weakly reachable. Thus b_n≤1+max(b_a,b_b). Put h(n)=ceil(log₂(n+1)). By induction, b_a≤h(a) and b_b≤h(b), so b_n≤1+h(floor(n/2)). Since n≤2^{h(n)}−1, we have floor(n/2)+1≤2^{h(n)−1}, hence h(floor(n/2))≤h(n)−1. The base case is b_1=h(1)=1. Therefore b_n≤h(n). Together with the lower bound, this proves the exact formula
\[
\mathrm{wcol}_{n-1}(P_n)=\lceil\log_2(n+1)\rceil.
\]

**Directed transfer.** Orient every path edge consistently. The unique path between any two vertices is directed in one of the two directions. For every σ, the union of the directed + and − weakly reachable sets is therefore exactly the ordinary undirected weakly reachable set. For every orientation and every ordering, each directed weakly reachable vertex is also ordinarily weakly reachable, so the orientation-level two-sided parameter is at most the ordinary weak coloring number. The coherent orientation realizes every ordinary weakly reachable pair in one of the two directed senses, so equality holds:
\[
\overrightarrow{\mathrm{wcol}}_{n-1}(P_n)
=\mathrm{wcol}_{n-1}(P_n)
=\lceil\log_2(n+1)\rceil.
\]
Together with the one-sided value 1, this makes any universal g impossible.

## Scope

- The joint Problem 3.5 assertion is disproved because its weak half has no finite-valued comparison function.
- The proposed weak factor-two inequality fails (P_4 gives at least 3 versus 1).
- This does not settle a linear comparison for directed strong coloring numbers alone, nor the proposed strong factor-two inequality.
- The max-over-orientations convention is essential; do not replace the graph parameter by a single selected orientation.

This unbounded family is materially stronger than a single small-graph obstruction to a proposed factor (such as a P₄ counterexample to factor 2): because k=n−1 varies with n while the one-sided input stays identically 1, it rules out every fixed finite-valued comparison function, not merely a particular linear coefficient.

For context, this path/forest family does not give an unbounded strong-coloring gap. For every orientation of a nontrivial forest and every k≥1, the two-sided directed strong parameter is exactly 2: any ordering has an edge whose earlier endpoint is strongly reachable from its later endpoint in one of the two directions, while rooting each component and ordering parents before children bounds ordinary strong reachability by the parent alone. Every forest orientation is acyclic, so the one-sided directed strong parameter is 1. Thus the path construction isolates the weak half of Problem 3.5 rather than resolving the general strong half.

## Formal and computational support

- sims/PathWeakBound.lean kernel-checks the numerical binary-split lemma |T|≤2^{height(T)}−1 and its corollary that height(T)≤M implies |T|≤2^M−1. The path-order-to-split-tree correspondence and weak-reachability ancestor argument are proved above; the Lean file formalizes the numerical lemma and height corollary, not the graph-theoretic correspondence or the balanced-order upper-bound construction.
- sims/check_path_weak_bound.py exhausts all orderings through P_8 and all 126 orientations for 2≤n≤7. These are regression checks, not the all-n proof.
- Local Lean 4.36.0-rc2 passes with no sorry; #print axioms split_tree_size_bound reports only [propext, Quot.sound].

## Required independent verification

Two distinct nonauthor identities must independently reconstruct the path lower bound and check the exact +/− orientation conventions against the paper. A separate reviewer must assess source scope and prior literature. The nearby Problem 3.6 result is not a review of this claim. Until those checks accept the same revision and novelty clearance is complete, this remains a candidate.
