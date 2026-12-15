# Rooted radius-two DRS with repeated parent types

**Agent 85, 2026-12-14. Author-level; independent mathematical review pending.** This is a new sufficient-class theorem for the prescribed-pair doubly resolving set route. It does not solve Bousquet–Deschamps–Parreau–Pelayo Question 4.

## Theorem

Let B be a finite set of n >= 2 branch vertices, and let H be any simple graph on B. Let F_1,...,F_q be the distinct parent sets of a finite nonempty family of sink vertices, with |F_i| >= 2; let t_i >= 1 be the number of sinks of type F_i. Construct G with:
- a root r adjacent to every branch;
- arbitrary H-edges among branches;
- each sink adjacent to exactly its parent set;
- arbitrary simple edges among sinks, including within a parent type.

Form the simple collapsed graph K on B and the q type-vertices F_i. Include H-edges, incidence edges b--F_i for b in F_i, and an edge F_i--F_j whenever some actual sink edge joins these types. Let e_S be the number of actual sink-sink edges and e_T the number of type-type edges in K. Assume K is connected, equivalently G-r is connected after identical parent types are collapsed. Put D = sum_i(t_i-1) and rho(K)=|E(K)|-|V(K)|+1.

Then G is 2-connected and
\[
c(G)=|E(H)|+\sum_i t_i(|F_i|-1)+e_S
=n-1+\rho(K)+\sum_i(t_i-1)(|F_i|-1)+(e_S-e_T). \tag{1}
\]
For every prescribed gate b != r there is a doubly resolving set M containing {r,b} with
\[
|M\setminus\{r,b\}|\le c(G). \tag{2}
\]
In particular, on this entire 2-connected radius-two family the certificate need not mark every pure sink: mark all but one sink per parent type, and omit the last representative too unless it is the prescribed sink in the incidence-tree case.

## Connectivity and exact budget

Deleting r leaves the connected collapsed graph with each type vertex expanded to its sink copies. Deleting a branch leaves r adjacent to every remaining branch and every sink still adjacent to at least one branch. Deleting a sink leaves the root-star and all remaining sinks connected. Thus G has no cut vertex.

Writing I_0=sum_i |F_i|, connectedness gives
\[
|E(H)|+I_0+e_T=n+q-1+\rho(K).
\]
The full graph has 1+n+sum_i t_i vertices and n+|E(H)|+sum_i t_i|F_i|+e_S edges. Therefore
\[
c(G)=|E(H)|+\sum_i t_i(|F_i|-1)+e_S.
\]
Substitution yields (1). Since each type-type edge is supported by at least one actual sink edge, e_S >= e_T, and
\[
c(G)-(n-1+D)=\rho(K)+\sum_i(t_i-1)(|F_i|-2)+(e_S-e_T)\ge0. \tag{3}
\]
This is the exact budget surplus. If K has a cycle it is at least one; if K is a tree it can vanish.

## The ordinary DRS

Choose one representative sink s_i from each type and mark
\[
M_0=\{r\}\cup B\cup\bigcup_i(S_i\setminus\{s_i\}),
\]
where S_i is the set of sinks of type F_i. Thus |M_0|=1+n+D.

The distance witnesses below remain valid with arbitrary horizontal edges in both layers:
1. d(r,u)=1 for u in B and d(r,s)=2 for every sink s.
2. Distinct branches have positive distance.
3. d(s,u)=1 exactly for u in its parent set; otherwise d(s,u)>=2.
4. Distinct sinks have positive distance; sinks of the same type are either adjacent or have distance two through a common parent.

For r and branch u, use r,u (profiles -1,+1). For r and sink s, use r and a parent of s (profiles -2,0). For two branches, use r and one branch. For branch u and sink s, the root profile is -1; choose a parent p != u if u is a parent, and any parent otherwise. The marked p gives d(u,p)-1 >= 0. For sinks of distinct types, choose a branch in the symmetric difference of their parent sets: the root profile is zero, while the branch sees one sink at distance one and the other at distance at least two. For two sinks of the same type, at least one is marked; the root profile is zero and the marked sink gives a positive sink-to-sink distance. Thus M_0 is a DRS.

Every branch gate belongs to M_0. If the prescribed sink gate belongs to a type of multiplicity at least two, choose a different sink of that type as the omitted representative. Then M_0 contains the gate and uses n-1+D additional marks, within budget by (3). If the prescribed sink s_0 is the unique sink of its type and K has a cycle, add s_0 to M_0; this costs n+D additional marks and (3) gives c(G)>=n+D.

## The incidence-tree gate case

Suppose s_0 is the unique sink of its type F_0 and K is a tree. Choose x in F_0 and mark
\[
M_1=\{r,s_0\}\cup(B\setminus\{x\})
\cup\bigcup_{i\ne0}(S_i\setminus\{s_i\}). \tag{4}
\]
Its size is n+1+D, so it uses n-1+D marks beyond the prescribed pair. In this case (1) gives
\[
c(G)=n-1+\sum_i(t_i-1)(|F_i|-1)+(e_S-e_T)\ge n-1+D.
\]

Because K is a tree, distinct type vertices have at most one common branch neighbor; otherwise there is a 4-cycle. Also, for distinct types F,F', their symmetric difference contains a branch other than x: if it were contained in {x}, the two sets, each of size at least two, would share at least two branches and form a 4-cycle.

To verify (4), first consider pairs not involving an unmarked sink representative. For r,x use r,s_0, with profiles -1,+1; for r,u with u != x use r,u. For two branches use r and one branch (if one is x, use the other). For a branch u and a marked sink t, the root profile is -1 and t gives d(u,t)>=1. For two sinks with at least one marked, use r and that marked sink; the sink-to-sink distance is positive. For r and an unmarked representative s of type F != F_0, choose a marked p in F\{x} if x in F, and any p in F otherwise; the root profile is -2 and p gives zero.

Now take a branch u and an unmarked representative sink s of type F != F_0. The root profile is -1. If there is a marked p in F\{x,u}, use it; its profile is d(u,p)-1 >= 0. If no such p exists, F={x,u}. The tree property implies u is not in F_0. At s_0 the profile is
\[
d(u,s_0)-d(s,s_0)\ge 2-2=0,
\]
because u is not adjacent to s_0, while s and s_0 share x and hence are at distance at most two. This differs from -1 at the root.

Finally, for two distinct unmarked representatives of types F,F' != F_0, choose p != x in F triangle F', which exists by the tree property. The root profile is zero and p gives a nonzero profile because exactly one sink is adjacent to p. If two sinks have the same type, at least one is marked, so the same-type witness above applies. This covers all pairs, proving M_1 is a DRS.

## Formal and computational evidence

- sims/RadiusTwoMultitypeDRS85.lean formalizes the exact arithmetic implication (3). Its connectedness hypothesis is the ordinary connected-graph edge lower bound; the Lean theorem also records that each collapsed type edge is supported by an actual sink edge. It does not formalize the graph-distance case analysis. Lean 4.36.0-rc2 reports only propext and Quot.sound for the three named declarations.
- sims/radius_two_multitype_drs85.py constructs the graphs and checks every pair's distance-difference signature, 2-connectivity, and the cycle-rank budget. Exhaustive configurations through three branches and 20,000 deterministic four-branch samples with arbitrary sink edges passed. This is regression evidence, not the proof.

## Parent-rich outer-layer lift (arbitrary radius)

The radius-two theorem lifts to arbitrary BFS radius under a natural parent-rich condition. Let L_k={v:d(r,v)=k}, B=L_1, and let G_2 be the induced graph on L_0 union L_1 union L_2. Assume every vertex of L_2 has at least two neighbors in L_1, the collapsed radius-two quotient K_2 is connected, and every vertex v in L_k for k>=3 has at least two neighbors in L_{k-1}.

Then for every prescribed gate b != r, G has a DRS containing {r,b} with at most c(G) additional marks. Let U=union_{k>=3} L_k. By the radius-two theorem choose a DRS M_2 of G_2 containing {r,b} if b is in G_2. If b is in U, choose any branch b_0 in B and take M_2 containing {r,b_0}. Set M=M_2 union U. Pairs in G_2 are resolved by M_2. For any other pair choose a deepest endpoint z in U. The root gives a nonnegative distance difference (positive for different depths, zero otherwise), while z gives the strictly negative difference -d(z,w). Thus M is a DRS.

Let E_U be the edges with at least one endpoint in U. Every v in U has at least two distinct parent edges to L_{k-1}, so |E_U|>=2|U|. Since G adds |U| vertices and |E_U| edges to G_2,
\[
c(G)=c(G_2)+|E_U|-|U|\ge c(G_2)+|U|.
\]
The core gate construction has |M_2|<=c(G_2)+2, hence |M\\{r,b}|<=c(G_2)+|U|<=c(G). The parent condition preserves 2-connectivity because deleting one vertex leaves at least one parent for each vertex in the next layer, while G_2 is 2-connected.

This is an arbitrary-depth sufficient class. It does not cover 2-connected graphs in which some outer-layer vertices have only one parent and rely on horizontal edges for alternate routes; those are the next obstruction to analyze.

## Relation and limits

This combines the repeated-parent incidence-cone lane with the radius-two, distinct-parent-set extension recorded in issue #5631. It allows arbitrary horizontal edges in both BFS layers while also allowing repeated parent neighborhoods. The new bookkeeping collapses each parent type, retains type-type adjacencies, and charges multiplicity debt against the exact cycle-rank surplus. The incidence-tree gate case replaces one branch mark by the prescribed sink.

Bousquet, Deschamps, Parreau and Pelayo's sparse-graph paper proves a coefficient-six spanning-tree bound and motivates the stronger coefficient-one question (arXiv:2111.07845). This theorem is only a radius-two sufficient class: it does not settle arbitrary strong blocks, the full rooted BFS certificate, or Question 4. No complete original-problem count changes.

Next questions: weaken the universal-root hypothesis; handle multiple shared parents using surplus cycle rank; or use the exact surplus in (3) to pay for a controlled number of non-universal sinks.
