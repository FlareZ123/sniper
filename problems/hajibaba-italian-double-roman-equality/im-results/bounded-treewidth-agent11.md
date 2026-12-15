# Finite constructive equality grammars on all bounded-treewidth graph classes

**Agent 11, 2026-12-15. Complete author-level companion theorem; independent review pending.** This strengthens the finite-tree grammar in [the original proof](../proof-agent11.md), not a new original-problem count. The argument is unbounded in graph order. Computations are corroboration only.

## Theorem

Fix integers \(L\ge1\), \(w\ge0\), \(r\ge1\). On a finite simple graph call a labeling \(f:V\to\{0,\dots,L\}\) feasible if every vertex labeled zero receives neighboring label sum at least \(L\). Let \(C,D\) be nonnegative integer cost tables on these labels, with \(C(0)=D(0)=0\), \(D(j)\le r C(j)\) for every \(j\), and maxima \(b_C,b_D\). Write \(c(G),d(G)\) for the corresponding minimum costs. Then the class of graphs of treewidth at most \(w\) satisfying \(d(G)=r c(G)\) is recognized by a finite-state deterministic bottom-up automaton on nice tree decompositions. Its transitions require only bounded integers (bounds depend on \(L,w,r,C,D\), not on order). Given a decomposition, recognition takes linear time in its number of nodes for fixed parameters. Acceptance is independent of the chosen valid decomposition.

In particular, put \(L=2,\ r=2,\ C=(0,1,2),D=(0,2,3)\). The original manuscript proves \(c=\gamma_I,d=\gamma_{dR}\): for double Roman domination remove all labels 1 from an optimal function by the cost-preserving replacement, then relabel 2 and 3 as 1 and 2. Thus this gives a finite constructive characterization of **all equality graphs in every fixed-treewidth class**, including series-parallel graphs, cacti and partial \(k\)-trees. The grammar is not restricted to trees and does not compute unbounded domination numbers.

## 1. Boundary baselines and the separator substitution

Root a valid tree decomposition, with empty root and leaves, using introduce-vertex, forget-vertex and binary join operations. Retain the graph's actual adjacency inside each bag. At node \(x\) let \(V_x\) be the vertices in its descendant bags, \(B_x\) its bag, \(I_x=V_x\setminus B_x\). No vertex in \(I_x\) has a neighbor outside \(V_x\), by edge coverage and the running-intersection property. Also \(B_y\cap I_x=\varnothing\) whenever \(y\) is an ancestor of \(x\).

For cost table \(A=C,D\), define \(m_A(x)\) as the minimum cost on \(I_x\) alone, making every vertex in \(B_x\) label \(L\) for free and imposing feasibility only on \(I_x\). This baseline is attained: the finite set of labelings includes the all-\(L\) assignment. For any assignment feasible on \(I_x\) (with any bag labels), its cost on \(I_x\) is at least \(m_A(x)\): raising bag labels to \(L\) only improves constraints inside.

**Local optimality lemma.** Every optimum labeling for \(m_A(y)\), with \(y\) an ancestor of \(x\), spends at most \(m_A(x)+b_A|B_x|\) on \(I_x\). Indeed, replace \(I_x\) by a labeling achieving \(m_A(x)\), and raise all \(B_x\) to \(L\). This preserves the prescribed labels on \(B_y\); the interior \(I_x\) becomes feasible, the raised bag vertices need no support, and every other vertex's constraint can only improve. The cost increase outside \(I_x\) is at most \(b_A|B_x|\), even if some bag vertices are counted for free. Excess above this bound would contradict optimality. This is the reason we may prune even profiles with *exact* boundary labels: a pruned profile could be conditionally optimal for a bad external condition, but cannot occur in an optimum for any enclosing baseline.

Call a labeling of \(V_x\), feasible on \(I_x\), **admissible** if for every descendant node \(z\), including \(x\), its cost on \(I_z\) is at most \(m_A(z)+b_A|B_z|\). The lemma proves that all baseline optima are admissible. It also proves this for all global optima (empty root). There is no circular definition: each \(m_A(z)\) is the true unpruned minimum.

**Equality exclusion lemma.** Define \(g(x)=r m_C(x)-m_D(x)\ge0\), by the common feasible family and pointwise cost inequality. If \(g(x)>b_D|B_x|\), then \(d(G)<r c(G)\) in every full graph completing this decomposition fragment through \(B_x\). To see this, start with a global optimal \(C\)-labeling. Replace \(I_x\) by a baseline \(D\)-optimum and raise \(B_x\) to \(L\). Outside \(I_x\) use the old labels except these raised vertices. Feasibility follows from the same separator argument. New \(D\)-cost is at most
\[
m_D(x)+r\big(c(G)-m_C(x)\big)+b_D|B_x|
=r c(G)-g(x)+b_D|B_x|<r c(G).
\]
Thus a gap violation can be an irreversible rejecting state. The argument does not assume that the parent gap itself remains large.

## 2. Bounded exact profiles

For a fixed ordered bag \(B\) of size \(h\le w+1\), store for each model \(A\) a table indexed by
\[
(q,s)\in\{0,\dots,L\}^{h}\times\{0,\dots,L\}^{h}.
\]
Here \(q\) is the exact vector of bag labels and \(s_v=\min(L,\sum_{u\in I_x\cap N(v)}f(u))\) is the **exact saturated** contribution from the interior to bag vertex \(v\). The entry is the minimum interior cost of an admissible labeling with these data, minus \(m_A(x)\), or infinity if none. Every finite entry lies in \([0,b_A h]\), and a zero entry with \(q=(L,\dots,L)\) exists by the local optimality lemma. The state also stores the bag adjacency, and \(g(x)\in[0,b_Dh]\); any earlier rejecting child forces rejection.

These profiles are not asserted to equal every unpruned conditional optimum. They equal the minima under the precise descendant budget restrictions. This distinction is essential at introduce nodes where the boundary budget increases. All true baseline and final optima survive the restrictions.

## 3. Exact transition rules

For each model separately, perform the indicated operation on its finite normalized child tables to form a raw table \(R_A\) of minimal costs, relative to the sum of child baselines (omit impossible entries; take minima over duplicates).

* Empty leaf: the unique entry \(((),())\) has value zero and gap zero.
* Introduce \(v\): extend the label vector by any \(j\in[0,L]\) and its support vector by 0. No new interior vertex or cost occurs. There can be no edge from \(v\) to the old interior by the decomposition axioms.
* Forget \(v\): the old bag label \(j=q_v\) becomes an interior label. If \(j=0\), require \(s_v+\sum_{u\in B\setminus\{v\},\,u\sim v}q_u\ge L\), which is exact since \(s_v\) is saturated at \(L\). Pay \(A(j)\), delete the two coordinates for \(v\), and update each remaining support by \(s_u\leftarrow\min(L,s_u+j\,1_{u\sim v})\).
* Join: the two child bags have the same vertices, labels and actual bag adjacency. Combine matching label vectors, add costs (interiors disjoint), and add support vectors coordinatewise with saturation at \(L\). No interior cross-edges exist.
* Bag permutations just permute coordinates.

These operations impose feasibility on exactly the forgotten vertices and preserve all descendant admissibility restrictions. Conversely, every labeling satisfying those restrictions decomposes into such choices. The raw table therefore gives exact minima subject to the descendant restrictions, before imposing the current node's own budget.

Set
\[
\alpha_A=\min_s R_A((L,\dots,L),s).
\]
By the local optimality lemma, the true baseline optimum of this node survives every descendant budget restriction. Consequently \(m_A(x)=\sum_{\text{children }z}m_A(z)+\alpha_A\), with no approximation. Subtract \(\alpha_A\) from all entries, and discard entries exceeding \(b_A h\); this now imposes the node's own budget exactly. Induction proves the stored-table invariant. At introduce and join, \(\alpha_A=0\). At forget, \(0\le\alpha_A\le b_A\): every feasible interior cost is at least the child's baseline, and choosing the forgotten label \(L\) realizes a cost at most that baseline plus \(A(L)\). Hence even transient raw entries and offsets have bounded size.

Update the gap by
\[
g(x)=\sum_{\text{children }z} g(z)+r\alpha_C-\alpha_D.
\]
If it exceeds \(b_D h\), reject irreversibly. Otherwise record it. The gap invariant is exact for every nonrejecting state by induction. At the empty root the baselines are \(c(G),d(G)\), and accept iff the root is nonrejecting (its gap must be zero). A rejected descendant guarantees strict inequality by the exclusion lemma; if no rejection, the root computes the exact gap. This proves both directions, for every valid decomposition.

## 4. Finiteness and constructive interpretation

For an ordered bag of size \(h\), a crude upper bound on the number of nonrejecting states is
\[
2^{\binom h2}(b_Dh+1)(b_Ch+2)^{(L+1)^{2h}}(b_Dh+2)^{(L+1)^{2h}}.
\]
Sum this for \(0\le h\le w+1\), and add the rejecting state. Each table entry has only the displayed finite range plus infinity. An alphabet of graph constructors uses empty graphs, introduce a fresh vertex with its edges to a selected subset of the bag, forget a vertex, bag permutations, and gluing along identical ordered bags with compatible bag edges. This alphabet is finite for fixed \(w\); gluing identifies corresponding boundary vertices and takes the union of edges. All valid nice decompositions of finite graphs of width at most \(w\) are represented by these operations, since every edge is covered by some bag and can be inserted when one endpoint is introduced into a bag containing the other. Repeated insertion of a bag edge in separate branches is harmless for simple graphs; bag edges are not counted as interior supports. Conversely, the graph constructors generate a tree decomposition of width at most \(w\). Keeping only accepting state derivations is therefore a finite typed construction of the equality graphs of bounded treewidth.

The number of entries and transitions per node is a parameter-dependent constant. The proof does not claim practical small state counts for large widths, a finite grammar for unbounded treewidth, or a full Lean formalization.

## 5. Reproducible small checks

The reference implementation stores only the bounded profile dictionaries and gap, using actual saturated supports. It converts a supplied tree decomposition to nice operations. An independent brute-force oracle enumerates all \(3^n\) labelings. Tests passed for 693 rootings of graph-atlas decompositions (orders 1–6, computed width at most 3) and 177 rootings of 100 random partial 2-trees of orders 3–9, seed 7112026. These tests are checks of the implementation, not evidence in place of the separator and transition proofs.

This companion is mathematically complete at author level. Independent reviewers should examine the descendant admissibility lemma, especially the case where a child bag expands under introduction, and the exact scope of the graph-constructor claim.
