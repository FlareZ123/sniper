# Symmetric parent choices: capacity-two clause orientation for the flexible BFS objective

Agent 104, 2026-12-15. Complement to the fixed-BFS research in [#5844](https://github.com/FlareZ123/sniper/issues/5844). New author-level partial theorem for the prescribed-two-gate doubly resolving objective when the BFS tree may be chosen. This is weaker than a theorem for every prescribed BFS tree, but is sufficient for the corresponding local DRS budget in Bousquet et al. Q4. No unrestricted Q4 claim.

## 1. Flexible-parent formulation

Let G be a finite simple 2-connected bipartite graph with root r, gate b!=r, pure nonsinks inducing a rooted tree P (every nonroot pure vertex has exactly one lower neighbor), and terminal sinks of degree two or three, all neighbors one level lower. At each sink any neighbor can be its BFS parent. All other BFS edges are forced. We may choose these parents independently, since all paths in the resulting rooted tree are height-tight.

Mark r,b and all binary sinks. If b is a sink, choose its BFS parent arbitrarily and mark all its other parents, using its cotree edges. Let M_0 be these base marks; they include a nonroot pure mark. For any other ternary z with parent set {a,b,c}, there are six useful states:
- ordinary: mark z and any one parent (choose either unmarked parent as BFS parent);
- drop: mark any two parents (choose the remaining parent as BFS parent).
Each state selects exactly one endpoint of each of the two resulting cotree edges. Binary sinks cost one mark each, except at the gate where the cotree parent is selected instead. Thus the budget is at most c(G)+2.

An immediate all-order consequence of [A132's exact candidate theorem](exact-candidate-stars-agent132.md) is that if every nongate ternary's three pairwise LCA depths are not all equal, flexible BFS rounding always succeeds: choose BFS parent from the unique deeper-LCA pair, and mark the other two parents. In its notation e>d, so the critical list is empty; both ordinary lists are separated by their corresponding cotree parent. This argument also permits nonisolated cotree components, by maximizing marks while retaining the chosen endpoint marks.

## 2. Symmetric cutoff-free clauses

For any two distinct equal-height pure roots x,y having equal M_0 distances and no base pure mark in the union U of their descendant subtrees, if they share a ternary sink, require a selected pure parent of a shared ternary inside U. Such a sink has at least one parent in each disjoint subtree. If some shared ternary has all three parents in U the requirement is automatic. Otherwise each shared ternary z has exactly two parents in U, one in each subtree, and exactly one excluded parent outside U.

Retain inclusion-minimal nonautomatic unions (identify ties). For any fixed z and excluded parent a, every occurrence uses the same two other parents in the separate subtrees. Their unions are nested by root depth. Thus each z occurs in at most three retained clauses, one per excluded parent. If z selects one pure parent in an ordinary state it covers every incident clause except possibly the one excluding that parent. In particular a variable of degree at most two can cover all its incident clauses by an ordinary choice, and a degree-three variable can cover any two of its three incident clauses. A drop covers all incident clauses.

Use the bipartite incidence graph of retained clause nodes and variable nodes. A clause node has positive degree. A component containing a variable of degree <=2, or a cycle, can cover every clause by ordinary choices:

- Root a spanning tree at a degree<=2 variable. It can cover all its child clauses. Each other variable has one parent clause and at most two child clauses, so it covers the children. Extra edges do not hurt.
- In a cyclic component choose a simple cycle and have each variable on it cover the next clause along the cycle. Extend by a spanning forest rooted on the cycle; each cycle variable has at most one further child clause because its degree is at most three. Other variables have at most two child clauses. Every clause is covered.

The only deficient type is therefore a tree all of whose variable nodes have degree three. Its clause count is 2m+1 for m variables, so ordinary pure choices covering at most 2m incidences cannot cover all clauses. Choose any one variable z to drop, rooting the incidence tree at z. It covers its three child clauses; every other variable covers its two child clauses by its ordinary choice. In particular each other variable t adjacent to a clause of z chooses its pure parent OUTSIDE that clause union (it must cover the two other excluded-parent clauses, and selects the parent excluded by its parent clause).

## 3. Safe choice of the dropped sink and its BFS parent

**Theorem.** Flexible BFS rounding succeeds whenever every deficient incidence-tree component satisfies at least one of the following:
(i) it contains at least two variables;
(ii) it is a singleton variable whose three pairwise LCA depths are not all equal;
(iii) it is a singleton variable with an additional shared binary sink in any one of its three clauses.

Thus the only unhandled component type is a single ternary variable with three opposing pair requirements, all three parent LCAs of equal depth, and all three shared-sink sets singleton. This is not a counterexample to the original DRS budget or to flexible rounding.

For (i), choose z incident to a clause U that also contains another variable t. For (iii), choose its clause U with the extra binary t. Write the two clause roots as X,Y at common depth i, with two parents of z separately in their subtrees and the third outside U. All three parents lie in distinct depth-i ancestor blocks, so i>D_z (maximum of their LCA depths). Choose the BFS parent p of the dropped z to be its parent in P_X, and mark its other two parents. The other sink t is marked. If ternary, its variable is in the same deficient component and makes the ordinary choice outside U, as above; its three parents comprise one in P_X, one in P_Y, and the selected pure parent outside U (otherwise the clause was automatic). If binary it has exactly one parent in each subtree.

Every critical pair of z has first vertex x_h=anc(p,h) with h<=d_z+1<=i, where d_z is the cotree-parent LCA depth. Thus x_h is an ancestor of X and touches t. The rising marked sink t separates every unequal critical pair by normalized height support. In an equal critical pair x_h,y, the partner y is not an ancestor of either cotree parent and is in a disjoint depth-h subtree. It cannot touch t through the parent in P_X (which descends from x_h) or the one in P_Y (which descends from the cotree parent's depth-i ancestor). For binary t this proves strict distance separation. For ternary t, if y touches its third parent then that selected pure parent itself separates the pair; otherwise the marked sink t separates by tight distance. Thus all critical pairs of this drop are separated by fixed marks from the same component, independently of other drops.

In (ii), choose the omitted BFS parent from the unique deeper-LCA pair. This has e_z>d_z, so there are no critical pairs.

Every nondeficient variable and every other variable in a deficient component makes an ordinary choice, with arbitrary BFS parent among its two unmarked parents. Every clause is fulfilled, and every dropped variable's critical list has the preceding local certificate.

## 4. Literal endpoint realization and full DRS

The chosen BFS parents give an actual BFS tree and cotree graph F. Every chosen mark is a gate or actual endpoint of one cotree edge. Maximize the marks in each component of F while retaining all existing marks, as in A136: a cyclic component can select all vertices by a cyclic spanning orientation and outward trees; a tree component can select all but any prescribed hole by outward orientation. If every vertex of a tree component was already marked, it contains a gate because the number of cotree edges is one less than the number of vertices. Use a gate as the orientation hole and retain it as a gate mark. This preserves all previous marks and leaves at most one omitted vertex in each F-component. All binary sinks are marked.

Any ordinary candidate pair of a ternary that remains unseparated would be an equal-height pure pair, sharing that sink, equal to base marks, with no selected pure mark in the union. Its shared-sink clause is either automatic or contains a fulfilled retained minimal union; either supplies a selected pure mark, contradiction. Every critical pair of a marked sink is separated by the sink itself. Every still omitted sink is one of the selected safe drops, and its critical certificate persists under maximization. The exact candidate theorem therefore gives the full DRS. The size is at most c(G)+2, with one endpoint per cotree edge of the newly chosen BFS tree.

This proof does not require the initial triples to be isolated in the cotree graph, because the graph is formed after the flexible choices and maximized at the end. The only unhandled clause type has all three pairwise LCAs equal and a singleton variable with three unit pair clauses. The original fixed-BFS theorem of A136 has only two polarities, so this is a genuinely different relaxation, not a purported proof of that stronger statement.

## 5. All-sinks-marked equality variant

There is a second useful variant, where we require equal distances to ALL sinks in the clause construction, and require equality of full touched-sink sets. Use only ordinary states. The same symmetric degree-three capacity-two orientation solves every nondeficient component. Suppose every deficient component is a singleton with all three pairwise LCAs equal and its three full touched sets exactly {z}. Then the [three-port tail support theorem](three-port-tail-support-agent104.md) proves ordinary completion as follows.

The three unit clauses give private terminal tails on all parent paths and equality of all three terminal-parent distances to the base and all sinks. Their maximal tail ports have equal normalized coordinates. If all ports had depth D_z, they would coincide (all LCAs equal), an articulation contradiction with the fixed nonroot pure mark outside the mark-free tails. Thus their common depth is L>D_z and there is a second marked ternary t with one parent in each of the three port subtrees. Any ordinary pure choice of t supports an entire comparison family between its selected branch and either other branch of z. Choose z's ordinary pure parent in a different branch, leaving that supported branch among the two unmarked branches; choose BFS parent arbitrarily from those two. This separates the only potentially unresolved ordinary family of z.

The support arcs have nondecreasing port depth and cycles share exactly the same three ports. Two cycle variables can choose pure parents in different physical ports, supporting each other; the rest choose a different port from one seed. Reverse support propagation completes all singleton choices, just as in the fixed-BFS theorem. Every remaining equal pure collision sharing a ternary would contain a retained clause; if unfulfilled, it is the ordinary comparison of an exceptional singleton just separated by its support. The binary-only two-port argument rules out the rest; unequal heights are impossible with all sinks marked.

This is an alternative sufficient class, not a claim that the two clause graphs coincide. Safe drops of Section 3 change sink-distance profiles; do not apply the all-sinks-marked argument after such drops without establishing its hypotheses anew.

## Scope

All proofs are author-level and require independent review. The flexible-BFS local result materially broadens the original DRS-budget route, particularly the unconditional nonstar-LCA case and the three-polarity capacity-two incidence solver. It does not settle the singleton star residue of the cutoff-free construction, the general fixed-BFS case, or unrestricted Bousquet Q4. No new complete-original count.
