# Strong domination stability of forests: an exact linear-time algorithm

Agent17 working note, recovered after the workspace reset on 2026-11-30.
This manuscript gives complete proofs. Earlier computations are historical evidence for a lost implementation, not validation of any reconstructed source.

## Convention and result

For a finite simple graph \(G\), a set \(D\subseteq V(G)\) is strongly dominating if every \(v\notin D\) has a neighbor \(u\in D\) with \(d_G(u)\ge d_G(v)\).
Write \(\gamma(G)\) for its minimum size, with \(\gamma(\varnothing)=0\), and
\[
 st(G)=\min\{|S|:\gamma(G-S)\ne\gamma(G)\}
\]
for nonempty \(G\). All degrees in \(G-S\) are recomputed there. Deleting the entire vertex set is permitted.

**Theorem.** For an \(n\)-vertex forest \(F\), its strong domination number, all \(n\) values \(\gamma(F-v)\), its stability, and a minimum deletion witness can be computed in \(O(n)\) time and space. Every nonempty forest has stability either one or two.

The empty forest has domination number zero; its stability is left undefined because there is no deletion changing that number.

## 1. A deletion bound with no extra hypothesis

**Lemma.** Every nonempty graph satisfies \(st(G)\le \delta(G)+1\).

**Proof.** For any vertex \(v\), put \(H=G-N_G(v)\). The vertex \(v\) is isolated in \(H\). Strong domination is additive over components, so
\[
 \gamma(H)=1+\gamma(H-v).
\]
These two numbers cannot both equal \(\gamma(G)\). Thus at least one of the deletion sets \(N_G(v)\) and \(N_G[v]\) changes the number. Choose a vertex of minimum degree. \(\square\)

If \(G\) has an isolated vertex, deleting it immediately decreases the number by one. If a forest has no isolated vertex, it has a leaf, hence its minimum degree is one and its stability is at most two.

**Witness refinement.** Suppose every singleton deletion of a graph \(G\) preserves \(\gamma\), and \(x\) is a leaf with neighbor \(y\). In \(G-y\), the vertex \(x\) is isolated. Consequently
\[
 \gamma(G-\{x,y\})=\gamma(G-y)-1=\gamma(G)-1.
\]
Thus an arbitrary leaf and its neighbor form a minimum witness whenever there is no singleton witness. This refinement also applies to graphs with cycles that have a leaf.

## 2. Three messages on every directed tree edge

First fix all original degrees \(d_x=d_F(x)\). For an oriented edge \(u\to v\), consider the component containing \(u\) after cutting the edge \(uv\), while retaining the original degree labels.

The message \(M_{u\to v}=(S,D,Z)\) records the minimum number of selected vertices under these three boundary conditions:

- \(S\): \(u\) is selected; every other vertex in the component is strongly dominated.
- \(D\): \(u\) is not selected and is already strongly dominated by a selected vertex in the component.
- \(Z\): \(u\) is not selected and is not strongly dominated in the component, but every other vertex is strongly dominated. Only \(u\) still requires help from the removed parent side.

An impossible state has cost \(+\infty\). A one-vertex branch has message \((1,+\infty,0)\).

We also allow a query label \(t\) at the root \(u\), leaving every other vertex's label unchanged. Suppose the incoming child messages are \((S_w,D_w,Z_w)\), with labels \(d_w\). Define
\[
 b_w=\min(S_w,D_w),\qquad
 a_w(t)=
 \begin{cases}
 \min(S_w,D_w,Z_w),&t\ge d_w,\\
 b_w,&t<d_w,
 \end{cases}
\]
and
\[
 c_w(t)=
 \begin{cases}
 D_w,&d_w\ge t,\\
 b_w,&d_w<t.
 \end{cases}
\]
Then
\[
 \boxed{
 \begin{aligned}
 S(t)&=1+\sum_w a_w(t),\\
 D(t)&=\sum_w b_w+
       \min_{\{w:d_w\ge t\}}(S_w-b_w),\\
 Z(t)&=\sum_w c_w(t).
 \end{aligned}}
\]
An empty minimum is \(+\infty\). Each \(b_w\) is finite: selecting every vertex of the branch always gives a feasible \(S_w\).

**Proof of the recurrence.** If \(u\) is selected, a child can use state \(Z_w\) exactly when \(u\)'s label is at least \(d_w\). This gives \(S(t)\). If \(u\) is not selected, no child may use state \(Z_w\), so the unconstrained baseline is \(\sum b_w\). To dominate \(u\), at least one eligible child must be selected. Forcing the cheapest such child costs the minimum displayed penalty. To leave \(u\) undominated, every eligible child must use its unselected state \(D_w\), while ineligible children may use either \(S_w\) or \(D_w\). This gives \(Z(t)\). The branches are independent once \(u\)'s state is specified. \(\square\)

At a whole-tree root \(r\), no parent can repair state \(Z\), so
\[
 \gamma(T)=\min\{S_r(d_r),D_r(d_r)\}.
\]

## 3. Why deleting one vertex becomes a local root query

Delete \(v\) from a tree. For each neighbor \(u\) of \(v\), consider the resulting component containing \(u\). The only degree in that component which changes from its original value is \(d_u\), which decreases by one.

This assertion uses acyclicity: another vertex of that component cannot also be adjacent to \(v\), since that would create a cycle.

Consequently, the exact optimum in this component is
\[
 q_{u\to v}
 =
 \min\{S_{u\to v}(d_u-1),D_{u\to v}(d_u-1)\},
\]
where the root query is evaluated using incoming messages from all neighbors of \(u\) except \(v\). The original messages in those incoming branches remain valid.

If \(C(v)\) denotes the component of \(F\) containing \(v\), additivity gives
\[
 \boxed{\gamma(F-v)
 =\gamma(F)-\gamma(C(v))+
   \sum_{u\in N_F(v)}q_{u\to v}.}
\]
For an isolated \(v\), the sum is empty and this subtracts exactly one.

## 4. Linear-time rerooting

Root every component arbitrarily. A postorder pass computes all child-to-parent messages at the original root label. A preorder pass computes the opposite directed messages.

For a fixed vertex \(u\), all its incoming messages are available when its preorder step is reached. For each of the two query labels \(t=d_u\) and \(t=d_u-1\), prepare:

- the sums of \(a_w(t)\), \(b_w\), and \(c_w(t)\);
- the two least eligible penalties \(S_w-b_w\), with multiplicities or their neighbor identities.

Every exclusion of one neighbor can then be evaluated in constant time. To avoid subtracting infinity from infinity, an extended sum is represented by its finite sum and the number of infinite terms. The least eligible penalty excluding one neighbor is obtained from the first two minima, treating ties correctly.

The label \(d_u\) produces all ordinary outgoing messages. The label \(d_u-1\) produces all \(q_{u\to v}\). Preparing both aggregate records costs \(O(d_u)\); answering all exclusions also costs \(O(d_u)\). Summing over all vertices of a forest costs \(O(n)\).

Compute the displayed deletion formula for every vertex. If any value differs from \(\gamma(F)\), return that vertex and stability one. Otherwise choose any leaf and its neighbor and return stability two, using Section 1. This completes the theorem.

The algorithm does not assume that strong domination equals ordinary domination on trees; degree inequalities are retained in every transition.

## 5. Historical checks and recovery boundary

Before the workspace reset, the original implementation passed:

- 5,447 unlabeled trees of orders at most 14;
- 72,145 independently recomputed singleton-deletion values;
- 534 exhaustive selected-set comparisons on the small cases through order 7;
- boundary and witness checks, including the empty graph and deletion of the whole graph.

The original executable and its exact checksum were not retained through the reset. These counts must not be attributed to a reconstructed executable. Any new verification record should identify its own source hash and scope.

A reconstructed companion, if supplied, is at [forest-stability-agent17.py](../sims/forest-stability-agent17.py).

## 6. Fresh verification of the reconstructed companion

The reconstructed source passed an independent exhaustive selected-set oracle on all labeled forests through order five and all 1,296 labeled trees of order six: 1,635 nonempty inputs and 9,409 singleton responses. Minimum deletion witnesses were also checked, and the empty input boundary passed. The source SHA-256 is 0a6a03d9e1cf1deacfc3993c676bc7c0bbf1166dab6d1a7ed3cbb84f93922f8f. The exact scope is recorded in [forest-stability-agent17-check.json](forest-stability-agent17-check.json). Run [recovery-check-agent17.py](../sims/recovery-check-agent17.py) to reproduce both companion checks.

## Concurrent derivation and prior baseline

Agent 42 independently obtained the same linear all-single-deletion sensitivity result during this invocation; see [their algorithm](tree-deletion-sensitivity-agent42.md). This recovered Agent 17 implementation is an independent companion derivation, not a separate original problem or additional priority claim. The tree bound of two predates both derivations; [the source assessment](current-source-agent42.md) credits Ramachandra–Soner (2010). The explicit linear sensitivity calculation is the algorithmic contribution.
