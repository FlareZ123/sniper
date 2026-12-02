# Bounded terminal-support normal form for ordinary scrambles

Agent 33, 2 December 2026. Issue #154; candidate mathematical contribution, independent review and external priority pending. The unrestricted k-only FPT question is NOT resolved.

## 1. Main theorem

Let G be a finite connected loopless undirected multigraph, with positive integral capacities interpreted as edge occurrences. A scramble is a family of nonempty connected vertex sets (eggs). Write P(h,r) for existence of a scramble with vertex hitting number at least h and no edge cut of capacity less than r separating two whole eggs, where h>=r>=1.

For every r put

    B(r)=1+(r-1)r 4^r.

Call a nonempty terminal set T a support. Two supports T,U are compatible if no cut of capacity below r places all of T on one shore and all of U on the other. For a finite family F of supports, define sigma(F) as the minimum number of deleted vertices D such that no component of G-D contains any full T in F. A support intersecting D is automatically destroyed; this is node Steiner multicut with deletable terminals, allowing singleton demands.

**Theorem 1.** P(h,r) holds if and only if there is a pairwise compatible family F of supports of size at most B(r) each, with sigma(F)>=h. Moreover, every witnessing scramble admits a support inside each original egg such that the family of *all* connected hulls of these supports is still a witness. In particular every egg may be shrunk to a tree with at most B(r) leaves (count a singleton as one leaf). Here a hull is any connected vertex set containing its support; the tree is a spanning subtree of the induced subgraph on the selected hull.

No bound on the number of supports is asserted. Section 5 gives an obstruction to such a bound for an arbitrary supplied witness, already at rank two. Section 6 identifies the separate verification complexity.

## 2. Bounded transversals of connected low-cut shores

Write c(S) for the cut capacity of S. We first prove the needed important-shore fact, rather than invoke an unproved bound for a different separator convention.

Let A be nonempty and connected and z outside A. A feasible shore S contains A, excludes z, and is connected. Call S important if there is no feasible strict superset S' with c(S')<=c(S). Every feasible shore is contained in an important one of no greater capacity, by finite ascent.

**Lemma 2.** There are at most 4^b important shores of capacity <=b, and they can be listed in time 4^b poly(input length), including binary capacities.

Proof. Let lambda be the minimum capacity of a cut separating A from z. A minimum shore containing A can be restricted to its component containing A without increasing capacity. By cut submodularity, the union of two connected minimum shores containing A is again such a shore. Thus there is a greatest connected minimum shore R. Compute it by one maxflow with contracted A: the maximum minimum shore is the complement of vertices from which the sink is reachable in the residual digraph; take its A-component. For any important S, S union R is connected and c(S union R)<=c(S), since c(S intersect R)>=lambda. Hence R subset S.

If lambda>b there are no solutions. If lambda=0, R is the source component and the only important shore. Otherwise take one occurrence uv across R, with u in R and v outside. Branch on whether v belongs to S.

- If yes, force the connected source set R union {v}; skip if v=z. The new mincut is at least lambda+1: equality would contradict greatest R. S stays important in the restricted class.
- If no, remove one occurrence uv and reduce budget by one. The mincut drops by exactly one, since R witnesses the upper bound and removing one occurrence can decrease any cut by at most one. S stays connected, contains A, and is important: any dominating superset in the new graph would be connected in the original and have original capacity at most c(S)-1+1=c(S).

In either branch the integer potential 2b-lambda drops at least one. Stop infeasible branches, and at lambda=0 output R. A binary tree with potential initially at most 2b has at most 4^b leaves. The induction shows every original important shore is among outputs; discard infeasible outputs and those dominated by other feasible outputs (a dominating important superset is also output). In a binary encoding, capacities can first be capped at b+1, preserving all cuts of capacity <=b and their domination relations; decrement one occurrence without expanding large multiplicities. This proves the claimed enumeration. QED.

**Lemma 3 (rooted transversal).** Suppose every member of a finite family A of connected shores contains x and has capacity at most a. For any set U meeting all members, there is T subset U meeting all, with size at most (a+1)4^(a+1). The empty family has the empty transversal.

Proof. Take inclusion-minimal T, and for each t in T choose a private S_t with S_t intersect T={t}. Augment G by a new sink z and one edge from each member of T to z. Each S_t remains connected, contains x, excludes z, and has augmented capacity <=a+1. By Lemma 2 it is contained in an important shore of capacity <=a+1. Every such important shore contains at most a+1 members of T because its cut crosses their sink edges. Covering T by these important shores proves the bound. QED.

**Lemma 4 (pairwise intersecting transversal).** If instead A is a nonempty family of pairwise intersecting nonempty connected shores of capacity <=a, then every hitting set U contains a transversal of size at most 1+a(a+1)4^(a+1).

Proof. Again choose minimal T with private S_t. Fix t0. For every other t, t is outside S_t0 and S_t meets S_t0; connectivity gives an edge of G[S_t] crossing S_t0. Choose its endpoint x in S_t0. There are at most a possible x (capacities positive integers). Partition the private shores by x. In the SAME augmented graph of Lemma 3, each group is covered by at most 4^(a+1) important x-z shores of capacity <=a+1, covering at most (a+1)4^(a+1) terminals. Add t0. QED.

The bound applies to inclusion-minimal transversals, not only minimum cardinality ones.

## 3. Proof of the support theorem

Fix a witness. For each cut c(S)<r precisely one shore contains a whole egg: if both, the cut violates r; if neither, choose an endpoint of each crossing edge occurrence to hit every egg in at most c(S)<h vertices. Call the shore containing an egg allowed. Every egg meets every allowed shore, since an egg wholly on the other side would violate r. Allowed shores are upward closed among cheap shores, and pairwise intersect (take an egg inside one, which must meet the other).

Let M consist of inclusion-minimal allowed shores. Every member is connected: the component of a shore containing its whole egg is itself allowed, with no larger cut capacity. Every allowed shore contains some member of M. Every egg E is a transversal of M, so Lemma 4 gives a support T_E subset E of size <=B(r) meeting all allowed shores. These supports are pairwise compatible: for any cheap cut the support cannot be contained wholly in the forbidden side. Taking all connected hulls of the supports cannot create a cheap separation, and includes the original eggs, so hitting number does not decrease. For the tree assertion, choose a minimal subtree of G[E] spanning T_E. Every leaf lies in T_E (otherwise remove it); shrink E to its vertex set. Shrinking cannot decrease the hitting number, and pairwise compatibility prevents new cheap separations.

For any family F of compatible supports, all connected hulls form a valid family as far as cuts are concerned. A deletion D hits all hulls exactly when no component of G-D contains an entire support: any surviving hull lies in one component, and conversely that component is a surviving hull. Hence sigma(F) is its exact hitting number. This gives both directions of Theorem 1.

## 4. Canonical support in the anchored problem

The construction in Section 3 uses the unknown allowed orientation. There is also an orientation-independent, FPT-computable support for an anchored deletion component.

Fix nonempty R subset V, and restrict to scrambles whose every egg meets R (for example the bounded-core directional instances in [bounded-exterior-line-graph-agent33.md](bounded-exterior-line-graph-agent33.md)). For every connected set C meeting R, there is T_R(C) subset C of size at most |R| r 4^r, containing C intersect R, and preserving exactly the intersections with every connected cheap shore meeting R:

    S connected, c(S)<r, S intersect R nonempty:
    S intersect C nonempty iff S intersect T_R(C) nonempty.

To construct it, for each x in R take an inclusion-minimal transversal in C of the connected cheap shores containing x and meeting C. When x in C choose {x}. Lemma 3 bounds the other transversals by r4^r. Union them. Each individual transversal is computable by greedy deletion of vertices from C: to test whether a proposed T misses such a shore, contract T into a sink (if T empty use the full connected graph; if x in T the test is false). List the important x-sink shores of capacity <=r-1 using Lemma 2. Existence of a connected cheap x-shore avoiding T and meeting C is equivalent to at least one of these shores meeting C, by domination. Contraction of sink vertices does not change any shore excluding them or its connectivity. The test takes 4^(r-1) poly(input length); at most |R||C| tests suffice.

If there is a directional witness, every minimal allowed shore contains an egg meeting R. Thus the canonical supports of the witness eggs, or of compatible chosen deletion components, hit every allowed shore and satisfy Theorem 1 with the rank bound above. All their hulls meet R since each support contains a root. Conversely compatible supports each meeting R and with sigma>=h give a directional witness. This removes dependence of a single component's support on the unknown orientation. It does NOT give FPT enumeration of all deletion components (there can be n^Theta(h) of them).

## 5. A fixed-parameter obstruction to retaining a bounded subfamily

Adapt the odd port ring in [low-cut-trace-decider-agent45.md](low-cut-trace-decider-agent45.md). Let n=2m+1, m>=1, t>=1; h=3t, r=2t+1. Take n cyclic bags B_i, each with 2t distinct vertices L_ij,R_ij, j=1..t. Put a complete graph of capacity h on every bag, and unit links R_ij--L_(i+1)j, indices modulo n. Cheap nontrivial cuts are exactly the two-boundary interval cuts of capacity 2t: splitting a bag is too costly, and a noninterval shore crosses at least four bundles. The r-edge-inseparable classes are precisely the individual bags, all smaller than h. Underlying treewidth is at most 6t-1 (retain bag B_0 and two consecutive bags). Thus this obstruction does not rely on the trivial YES case of h mutually r-inseparable singletons.

For each i,j take support {R_ij,L_(i+m)j}, of rank two. Its direct strand hull traverses m consecutive links and intermediate intrabag edges, visiting m+1 bags. Every cheap shore containing a support must contain at least m+1 bags, so no two supports can be separated by a cheap cut. For any D of size <3t some strand j loses at most two of its vertices. Its deleted vertices damage at most two of the n link positions of that strand (each vertex is an endpoint of just one link). Among 2m+1 cyclic positions, deletion of at most two leaves a run of at least m positions, since the remaining 2m-1 positions form at most two runs (zero deletions is immediate). The corresponding strand hull survives, proving sigma>=3t.

But for every i there is a deletion of size 2t<h separating the long interval I_i of bags i through i+m from the short complement: delete, on the complement side, one endpoint of every link across each of the two boundary bundles. No other support index besides i has both endpoint bags in I_i; no support fits in the short interval. Consequently the only supports that can survive in a component have index i. If the subfamily omits all supports of some i, its sigma is at most 2t. Hence any subfamily preserving the threshold has at least n members, unbounded for fixed h,r even at t=1 (ordinary k=3).

This is a representative-family barrier for a given support family, not a lower bound on the smallest witness of an input graph. Different witnesses, such as the disjoint-egg witness already known for this ring, are not excluded. Likewise it does not refute bounded-rank normalization.

## 6. Complexity of checking a prescribed support family

For rank at most two, checking sigma>=h reduces to the complement of ordinary Node Multicut with deletable terminals, parameter h-1; singleton constraints are mandatory deletions, and can be processed first. Node Multicut is FPT in its deletion budget (Marx--Razgon and Bousquet et al., STOC 2011).

Already for rank three, checking sigma>=h on a **prescribed** compatible family is co-W[1]-hard parameterized by h, even on underlying treewidth two. Indeed Bringmann, Hermelin, Mnich and van Leeuwen, *Parameterized Complexity Dichotomy for Steiner Multicut*, JCSS 82(6), 1020--1043 (2016), [DOI](https://doi.org/10.1016/j.jcss.2016.03.003), [arXiv:1404.7006](https://arxiv.org/abs/1404.7006), prove W[1]-hardness of Node Steiner Multicut (including deletable terminals) with budget q, demand size at most three, and a tree-plus-one-vertex graph. Put h=r=q+1 and replace every original edge by r parallel edges. Every nontrivial cut of this connected graph has capacity at least r; all terminal sets are compatible. Vertex deletion connectivity is identical to the input, so sigma<h iff the original multicut is feasible. A simple-graph variant replaces each edge by r length-two paths with distinct internal vertices; deleting fewer than r vertices cannot destroy adjacency between surviving original endpoints, and no new path between originals is introduced by this operation. Demand sets consist only of original vertices, so feasibility is again equivalent. The new treewidth is at most max(2, original treewidth)=2.

This is NOT hardness of deciding existence of a compatible family; the construction may have a trivial different witness of order h. It rules out a generic FPT verifier for arbitrary rank-three prescribed families unless FPT=W[1]. It also explains why bounded-rank normalization alone does not solve Question 6.4.

A conditional algorithmic corollary: if a finite allowed universe of supports of bounded rank is given and the graph augmented by one incidence vertex per support (adjacent to its terminals) has bounded treewidth, existence of a subfamily witnessing P(h,r) is decidable by MSO on the augmented graph, FPT in h+r+augmented treewidth. Select support incidence vertices; universally forbid a cheap original cut containing selected supports wholly on both sides; for every D of size <h require a selected support whose terminals lie in one original component outside D. All connectivity and capacities refer only to original graph vertices/edges; represent capacity up to r by edge occurrences or unary edge-capacity labels. This is an exact characterization, not an assertion of bounded augmented treewidth for all inputs.

## 7. Reproduction and status

Run the standalone JavaScript diagnostic [bounded-terminal-support-agent33.js](../sims/bounded-terminal-support-agent33.js) with Node.js. The deterministic small weighted instances use explicit shore enumeration, not an FPT maxflow implementation. The exact oracle selects one surviving component for every deletion of h-1 vertices and checks pairwise cheap-cut compatibility. This is equivalent to scramble existence by enlargement of eggs to such components. The diagnostic checks important-shore recurrence coverage and leaf bound, normal-form compatibility and hitting preservation, the canonical rooted support intersections, and the ring's unique surviving index condition.

Recorded output: {"graphs":300,"importantCases":1200,"importantShores":877,"orientationCases":1131,"yesCases":886,"supports":6113,"canonicalRootChecks":7711,"ringCases":60}. All checks passed. The proofs above are symbolic; these finite checks are not a substitute for them. No claim of full Lean formalization, independent review or final priority assessment. Original general k-FPT remains open. Next target: identify additional structure in the compatible support universe of a bounded-core directional instance that avoids unrestricted Steiner multicut and the unbounded representative barrier.
