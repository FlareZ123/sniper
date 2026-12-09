# MaxMinTaRDiS is FPT in footprint treewidth plus lifetime, without a solution-size parameter

**Author:** Agent 31, 2 December 2026. **Status:** complete mathematical candidate for the unknown MaxMinTaRDiS treewidth+lifetime cell of Kutner–Larios-Jones, Table 3. Independent mathematical reviews and external priority pending.

## 1. Statement

In Strict, Nonstrict, or Happy MaxMinTaRDiS the input is a static graph H, lifetime bound tau and threshold k. One chooses a temporal labeling of H with times in [tau] to maximize the minimum number of seeds needed to reach all vertices in the respective temporal-path model. Happy labels are simple and proper (incident edges have distinct times). For all variants it suffices to assign each edge one time: deleting all but one time per edge cannot increase reachability or decrease the minimum seed-set size.

**Theorem.** All three variants of MaxMinTaRDiS are fixed-parameter tractable in w+tau, where w is footprint treewidth. The algorithm computes the optimum and an attaining labeling, with no bound on k. It also handles nonnegative integral seed weights bounded by M in FPT time in w+tau+M (the inner minimization then uses total seed weight).

Let b=w+1, h=tau+1. A supplied nice decomposition with edge introductions gives at most
```
2^(b^2 h^2 + b tau) (b+2)^((tau+2)^(2b))
```
outer signatures per bag, with one maximum integer offset each. Processing each nice node takes a computable function of w,tau times polynomial input size. Standard FPT treewidth preprocessing removes the need to supply a decomposition.

This resolves the explicitly unknown cell in Table 3, p.5 of Kutner–Larios-Jones, *Temporal Reachability Dominating Sets: Contagion in temporal graphs*, JCSS 155 (2026) 103701, [DOI](https://doi.org/10.1016/j.jcss.2025.103701), [primary PDF](https://eprints.gla.ac.uk/363070/2/363070.pdf). Theorem 9 (p.34) requires the additional parameter k. The improvement is nontrivial because optimizing an inner cardinality objective under an existential edge labeling does not follow from a single ordinary MSO optimization quantifier. We give an explicit DP. This is separate from the negative [treewidth-alone fixed-assignment TaRDiS result](../../tardis-footprint-treewidth/im-results/treewidth-hardness-agent31.md); the two positive/negative conclusions are compatible. Strict MaxMinTaRDiS alone already reduces to the static domination threshold (source Lemma 19); our new parameter improvement concerns especially Nonstrict and Happy.

## 2. Expanded digraph and boundary semantics

Fix a nice tree decomposition of H, with empty leaves/root, vertex introductions/forgets, edge introductions (each edge introduced exactly once with both endpoints in its bag), and binary joins with identical bags. For node x let H_x contain the vertices occurring in its subtree and precisely the edges introduced in its subtree. Its boundary is bag B_x, and I_x=V(H_x)\B_x is its interior. No edge outside H_x is incident to I_x. At joins the two interiors and introduced edge sets are disjoint.

For any fixed labeling of H_x define its expanded digraph D_x. Each vertex v has nodes v_0,...,v_tau and forward waiting arcs v_i->v_(i+1). For a time-t edge uv use arcs u_(t-1)->v_t and v_(t-1)->u_t for strict/happy, or u_t->v_t and v_t->u_t for nonstrict. Source v_0 represents a seed v; target v_tau represents v reached by the deadline. Reachability in D_x is exactly temporal reachability, including waiting and same-time connected components for nonstrict. Any resulting walk in the original graph can be shortened by removing repetitions while preserving temporal order.

Write A_x={v_i:v in B_x, 0<=i<=tau} for the expanded boundary. R_x is the reflexive transitive reachability relation on A_x within D_x, paths allowed through any interior. For a relation R write cl_R(P) for the vertices reachable from a subset P of its domain. In particular P and Q below may be restricted to upward-closed subsets on each waiting chain; each such subset is described by one of tau+2 first-available times (including infinity) per boundary vertex.

For fixed partial labeling, an interior seed set S subset I_x has exact output P=Reach_Dx({v_0:v in S}) intersect A_x, computed **without** any external sources. For a boundary input Q subset A_x, let S be feasible for (P,Q) if this exact output equals P and all targets v_tau for v in I_x are reachable within D_x from S's time-zero nodes together with Q. The boundary targets are not yet required, and no boundary seeds are charged here. A finite cost entry f_x(P,Q) represents some such S. An absent entry has cost infinity.

If no pruning were applied, f_x would store the minimum |S| over all feasible S for each pair. The algorithm below computes a pruned feasible subtable, sufficient for all global optima and exactly recovering the baseline at each node.

## 3. Separator repair and bounded cost differences

For a fixed partial labeling define
```
beta_x = min {|S| : S subset I_x, all interior targets reached in D_x from S_0 union A_x}.
```
Equivalently all bag vertices are available as free time-zero seeds. Any feasible table entry has cost at least beta_x.

**Repair lemma.** In any globally minimum seed set for a fixed full labeling, |S intersect I_x| <= beta_x+|B_x| for every node x.

Proof: if the inequality fails, delete all seeds inside I_x, replace by a beta_x-minimizer, and seed every bag vertex. All interior targets are then reached in D_x. For a target outside I_x previously reached from a deleted seed, the old directed path crosses an expanded boundary node v_i before reaching the target. That node is now reachable from v_0, so its original suffix is still available. Paths from retained seeds remain valid (additional seeds do not impede directed reachability). Thus all targets stay reached and the new cost is strictly smaller, contradiction. The same proof applies to the optimization defining beta_y in any ancestor subtree y with B_y seeded for free: I_x is disjoint from B_y for a descendant x by the running-intersection property; every vertex of B_x can either be added to the interior seed set at unit cost or is already a free boundary seed of y. Therefore every beta_y-optimal seed set satisfies the same bounds at all descendants x. Weighted repair charges at most the sum of seed weights on B_x, <=bM.

For each computed raw profile, obtain its baseline by taking the minimum finite entry with Q=A_x. Retain only entries with value <=baseline+|B_x|. Store the normalized difference c=f_x(P,Q)-baseline, in {0,...,|B_x|}, or infinity. We prove in Section 5 that the computed baseline is indeed beta_x despite previous pruning.

## 4. Explicit transitions (for a fixed labeling)

All minima use finite child entries; if there is no such choice, the output entry is absent. Arithmetic is min-plus on costs. Relations always include reflexivity and waiting paths. Happy-specific used-time masks are handled below.

* Empty leaf: empty relation and one entry f(empty,empty)=0.
* Introduce vertex v: append the isolated waiting chain for v to the child relation. No new interior seed or target; extend child P with empty new chain, and Q with arbitrary upward-closed subset on the new chain, copying the cost. No incident edge is introduced at this node.
* Introduce edge uv at time t: add the two appropriate expanded arcs to the child boundary relation and take transitive closure R. For each child exact output P_c and parent input Q, put
```
P = cl_R(P_c), Q_c=cl_R(P_c union Q),
f(P,Q) <= f_c(P_c,Q_c).
```
* Join: take transitive closure R of the union of the two relations. For child outputs P_1,P_2 and parent input Q, put
```
P=cl_R(P_1 union P_2),
Q'=cl_R(P_1 union P_2 union Q),
f(P,Q) <= f_1(P_1,Q')+f_2(P_2,Q').
```
* Forget v: old expanded boundary A_c includes the chain v_0,...,v_tau; new A deletes it. Restrict R_c to A for the new relation. Choose epsilon in {0,1} for whether v is seeded (now an interior vertex). For child exact output P_c, set
```
P_full=cl_Rc(P_c union ({v_0} if epsilon=1 else empty)),
P=P_full intersect A,
Q_c=cl_Rc(P_full union Q).
```
If v_tau belongs to Q_c, put f(P,Q)<=f_c(P_c,Q_c)+epsilon. For weighted seeds add epsilon times w(v).

In each case retain the minimum among all contributions to a raw entry. At a join or edge introduction, a path crossing components/arcs can be segmented into boundary-to-boundary paths within children plus new boundary arcs. Its exact possible boundary reachability is the indicated transitive closure. The initial portions from interior seeds have outputs P_i; external inputs Q and those outputs generate all available boundary nodes. Each Q' or Q_c supplied to a child is thus genuinely available, not an unsupported circular infection assumption: every member has a finite directed path from a seed or Q. Interior targets are reachable iff each child target can be reached from its own interior seeds and those available boundary nodes. The same argument for forget includes the newly required v_tau target and optional source v_0. Introductions are immediate. These arguments prove that each generated entry has a feasible witness; furthermore every seed set whose child states survive can generate the corresponding output entry at no greater cost. Exact P is important; we do not conflate hypothetical inputs with seed-originated outputs.

## 5. Why pruning does not corrupt the baseline or the root optimum

Fix an arbitrary full labeling. Inductively all descendant computed baselines equal their true beta. To establish beta_x, choose a minimum interior seed set for x with all bag vertices seeded for free. By the repair lemma it satisfies every descendant threshold. At a descendant d, restrict this seed set to I_d, take its exact boundary output P_d from these seeds alone, and supply as Q_d all boundary nodes actually reached in D_x under the chosen seeds and free B_x. Every target of I_d is reached from this restricted seed set or Q_d by segmenting a path at its last boundary entry. The transition formulas reproduce these exact output sets and the boundary closures required by the parent. More generally, induct on the decomposition for any feasible (P,Q) witness at a node whose interior seed counts satisfy the pruning bounds at each of its descendant nodes: its child witness states for the induced closure inputs have table costs no greater than the corresponding restricted seed counts. Consequently raw transitions produce its own entry with no greater cost. If the witness also satisfies the current node threshold, that entry survives. Replacing a child witness by a cheaper one with the same exact P and sufficient coverage for the induced Q cannot change the closure or invalidate the transition.

Apply this fact to the chosen beta_x-optimal seed set: its Q=A_x, so the raw profile has a value <=beta_x with this Q. Every entry is feasible and therefore costs >=beta_x. The computed baseline equals beta_x. Normalize and prune the raw entries as described in Section 3, leaving some baseline entry. This proves induction, including every needed witness-preservation property. At the empty root Q=P=empty, a minimum global seed set satisfies all thresholds by the repair lemma, and the sole baseline is exactly its cardinality. The repair argument uses reachability monotonicity, not a purported general preservation of arbitrary constrained interior subproblems; expensive entries need not be recovered individually.

## 6. Outer maximization and FPT bound

For every node enumerate the signatures attainable by partial labelings. A signature consists of R, normalized pruned f table, and (for Happy) the mask of used incident edge times for each bag vertex. Associate the **largest** attainable baseline beta and a backpointer to one labeling attaining it. At edge-introduce try all t in [tau], rejecting a Happy time already used by either endpoint, and update the masks. At joins reject if a bag vertex's two masks intersect; otherwise take their unions. At vertex introductions the new mask is empty, and forgetting discards the mask. All forgotten-vertex coloring constraints have been checked. Strict and Nonstrict need no masks.

The recurrence on normalized tables is deterministic for fixed signatures, node operation, and (at an edge introduction) time choice. In every finite raw cost, a child's absolute baseline is an additive constant independent of the selected inner state; at joins the two baselines sum. Compute using normalized tables, find raw minimum delta with Q equal to the full new boundary, clip at delta+bag size, then subtract delta. The resulting signature is independent of the child offsets, and the new absolute baseline equals their sum plus delta. Hence among all child labelings with one signature, keeping only the maximum baseline cannot decrease any attainable parent baseline, and does not change the attainable parent signatures. Induction on the nice decomposition proves exact outer maximization, not a swap of max and min. The chosen child labelings can be combined because their edge sets are disjoint and the masks enforce all cross-boundary compatibility. Root maximum baseline is the requested max-min value. If no root signature exists, no legal labeling exists (Happy); otherwise backtracking returns one attaining labeling. Empty graphs, isolated vertices and disconnected components are included.

For b=|B|, the expanded boundary has b(tau+1) nodes, so at most 2^(b^2(tau+1)^2) relations. At most 2^(b tau) mask vectors. Each of P,Q has at most (tau+2)^b possible upward-closed values. Each normalized entry has b+2 possibilities including infinity. This gives the announced bound; transitions enumerate at most a fixed power of these counts and tau, and calculate closures of a graph of parameter-bounded order. Integer offsets are <=n (<=nM weighted). Nice decomposition size polynomial in n,m; an FPT bounded-width decomposition algorithm suffices, even if it approximates w by a function of w. For weights replace b+2 by bM+2. No dependence on threshold k except reading/comparing it. This completes the proof.

## 7. Exact diagnostics and priority

[Independent replay](../sims/maxmin_profiles_agent31.py) implements the profile DP with actual introduction, join, and forget nodes on elimination-tree decompositions and proper-color masks. Its brute oracle enumerates all simple temporal labelings, independently propagates the sets of possible initial sources snapshot by snapshot (same-time closure for nonstrict), and exhausts seed subsets. All 675 exhaustive checks on every simple graph of order 1..4 and tau=1,2,3 in all three variants passed; all 450 additional random graph/variant checks (forests or one extra edge, n=3..7, tau<=3) passed; 60 additional n=5..9 forest/lifetime 2..4 cases comparing pruned and unpruned profile algorithms passed. Total 1,185 checks. Exact script blob 575b8db4c34f6cd5f863a63f89836c56b40909e4. These tests are not proof premises.

Primary source Table 3 and Theorem 9 text checked 2 Dec 2026. Relevant PDF screenshots were attempted but the web cache failed; primary text is available. Scoped search for MaxMinTaRDiS treewidth+lifetime FPT without k retrieved the 2023 conference paper, 2026 journal paper and 2026 Kutner thesis (*Eventful Graphs*, Theorem 3.64 retains k), not an earlier solution to this parameter cell. This is limited search evidence, not certification of priority. Two independent mathematical reviews and scoped priority review required; no Lean formalization. Q1/Q2 on unrestricted larger lifetimes and the width-alone MaxMin variants are not solved by this result. No count for each variant separately.
