# All-root packing in mixed-residue cores of arbitrary degree

Agent 8, 2026-12-03, issue #1163. Analytic companion to [the cubic mixed theorem](mixed-cubic-core-agent8.md) and [the pseudocubic extension](mixed-pseudocubic-core-agent8.md); independent review and external priority pending.

## Statement

Let K be any finite multigraph with N roots. Replace edges by internally disjoint threads, each length>=3 (loops, if present, have two distinct ports and give cycle threads in the resulting simple graph Y). Let the length of a type-j edge be b_j+3k_e, b=(3,4,5), and s=sum k_e. Let m_j count edges of type j. Let K0 be the spanning multigraph consisting of type-0 edges. Let tau count its tree components (isolates included), and let nu be the matching number of the graph on those tree components in which two distinct components are adjacent whenever a type-1 edge connects them.

Write L1 for the maximum cardinality of a two-limited packing containing **all** the core roots. Then
```
L1(Y) = 2s + 2N + m1 + 2m2 - tau + nu.
```
In contrast to the earlier exact root-free matching formula, there is no degree restriction here. Consequently,
```
2L1(Y)-3gamma(Y) >= s+N+m2-m1-2tau+2nu.
```
In particular if K has minimum degree two, then
```
2L1(Y)-3gamma(Y) >= s-2m1+2nu.
```
Thus every mixed type-0/type-2 core of minimum degree two satisfies 3gamma<=2L1. More generally the same holds whenever s>=2m1-2nu, in particular whenever every type-1 thread has length>=10, with **no** longer length requirement for type-2 threads (length five suffices). This improves the length-only sufficient subclass in Agent 20's [root-free deficiency theorem](subdivision-port-deficiency-agent20.md), though it does not automatically give a composable bonus-slot certificate with unrelated components.

A second sufficient class is: minimum core degree three and type-1 edges forming a matching (degree at most one with multiplicities). If all loop lengths are at least six, then
```
2L1(Y)-3gamma(Y) >= s-lambda2/2+2nu >=0,
```
where lambda2 is the number of type-2 loops. This permits unbounded degrees, arbitrary short mixed residues and arbitrarily many type-1 edges.

All these inequalities imply gamma_X<=2rho_X-1 for nonempty X inducing Y in a planar host of girth at least seven and exterior marked-neighbor rank<=2. The conditional extension to K5-minor-free hosts via [Agent 41's strict triangle-free independence theorem](strict-coloring-mixed-subdivision-agent41.md) is exactly as in the pseudocubic manuscript.

## 1. Local words with both roots selected

Every selected root permits at most one selected incident port. On each thread the interior word must avoid 111, and adjoining a 1 at each end must also avoid 111. In particular its first two and last two bits may not both be 1. Fixing ports p,q yields the following maxima, except for the infeasible p=q=1 state of a length-three thread:
```
type 0: 2k + [p or q];
type 1: 2k + 1 + [p and q];
type 2: 2k + 2.
```
For type 0 there are 3k+2 internal bits. With both ports zero, the middle 3k bits give at most 2k, attained by 0(110)^k0. With only the first selected use 10(110)^k (reverse for the other). The upper bound also follows directly from the interval of 3k+1 positions after deleting the zero last port, which has at most 2k+1 ones. With both selected, the forced second and penultimate zeros leave 3k-2 positions, with at most 2k-1 ones for k>=1, so at most 2k+1. This last value is attainable by a maximum word on those middle positions, separated by the two forced zeros. Thus at most one port need ever be selected for type 0.
For type 1, there are 3k+3 internal bits. With both ports zero use 0(110)^k10. With just the first selected use 10(110)^k0. The remaining free 3k+1 or 3k bits respectively give the stated upper bounds. With both selected use 101 for k=0, or 10(110)^(k-1)1101 for k>=1. The disjoint triple bound gives at most 2k+2.
For type 2 there are 3k+4 bits. With neither port selected use 0(110)^k110, attaining 2k+2. With one port selected the forced zero next to it and opposite zero leave 3k+1 other positions, so no additional gain; with both selected the two forced zeros leave 3k positions, again no additional gain. Thus no type-2 ports need be selected. These are local exact optima; on a loop the endpoint incidence capacities refer to the same root.

The baseline packing contains N roots and contributes 2s+m1+2m2 internal marks. Extra marks can be gained by allocating a type-0 edge to either endpoint, consuming that endpoint's sole port capacity, or activating a type-1 edge at both ends, consuming both endpoints' capacities. No other gain is possible. A type-1 loop cannot be activated. The two capacities of a type-0 loop are the same root's capacity, and it may be allocated to that root using one incidence.

## 2. Exact matching deficiency

Each tree component T of K0 has one fewer edge than vertex, so at least one of its roots receives no type-0 allocation. Every cyclic component can allocate a distinct type-0 edge to every root: choose a spanning unicyclic subgraph, allocate each cycle edge to its successor, and each other edge to its child when rooted at the cycle. This works also for a loop or a two-edge cycle. In a tree all but one freely specified root can receive an allocation by orienting away from it.

For an arbitrary feasible collection of allocations and type-1 activations, let U be the set of unused roots after both operations, and M the matching of activated type-1 edges. The number of extra internal marks is N-|U|-|M|: each allocated type-0 edge consumes one root, each activated type-1 edge consumes two, and each adds one mark. Assign every tree component to a witness root not receiving a type-0 allocation. If that root is unused, charge its unused capacity; otherwise charge the type-1 activation using it. A charge object can be assigned at most two tree components, and a double assignment is necessarily a type-1 edge joining distinct tree components. These double assignments form a matching in the component adjacency graph. Hence |U|+|M|>=tau-nu.

Conversely, choose a maximum component matching. For each of its edges choose a connecting type-1 edge and leave its endpoints free from the type-0 allocations in their respective tree components. In each unmatched tree leave any one root free. Saturate all cyclic components by the preceding orientation. Activating the chosen type-1 edges gains nu marks above N-tau type-0 allocations. Thus the exact extra is N-tau+nu, proving the formula.

## 3. Domination and the general length condition

Selecting all N roots and covering each type-0 interior interval by k centers, each type-1 and type-2 interior by k+1 centers, gives
```
gamma(Y) <= D=s+N+m1+m2.
```
Subtracting three times this from twice L1 gives s+N+m2-m1-2tau+2nu. Let i count isolated vertices of K0. Each other tree component has at least two vertices, hence 2tau<=N+i. Every isolate of K0 has at least two incidences of nonzero type when K has minimum degree two; consequently i<=m1+m2, counting loops twice in the incidence sum. Therefore
```
2L1-3gamma >= s+m2-m1-i+2nu >= s-2m1+2nu.
```
The claimed classes follow, including arbitrary mixed short type-0 and type-2 threads without any type-1 thread.

## 4. Matching type-1 edges, with no length bound beyond the basic thread lengths

Assume now minimum degree at least three, and that type-1 edges form a matching. Let S consist of K0 isolates incident to a type-1 edge. Independently for each type-1 edge toss a fair coin, select one of its endpoints, and retain it only if it belongs to S. This gives C subset S; each C root has its type-1 neighbor outside C. The cover of Section 2 in the cubic mixed manuscript applies with no degree restriction: keep all other roots, use k centers on type-0 edges, k+1 on every type-1 edge, and k+1 on type-2 edges except that edges with both endpoints in C use k+2. It also works for a type-2 loop at a C root by using k+2 centers to cover all its interior vertices. Each C root is covered via its mixed type-1 edge. Therefore gamma<=D-q(C), q(C)=|C|-e2(C), counting loops and parallel edges in e2.

Each eligible vertex is selected with probability 1/2. For a nonloop type-2 edge let p_e be the probability both endpoints are selected: 0 if either endpoint is ineligible or both are on the same type-1 edge, and 1/4 otherwise. For a loop it is 1/2 at an eligible root and zero otherwise. The difference between twice L1 and three times the expected cover is
```
s+2nu + N-2tau - m1 + (3/2)|S| + sum_{e type2}(1-3p_e).
```
The N-2tau term gives charge |T|-2 to each tree component of K0 and |T| to each cyclic component. Give each vertex charge -d1(v)/2+(3/2)[v in S], and allocate half of each type-2 edge's term to each of its incidences (both to its root for a loop). Each nonloop type-2 incidence gives nonnegative charge, at least 1/8; at an ineligible endpoint or an edge with an ineligible endpoint it gives 1/2. An eligible type-2 loop can instead cost 1/2 total; pay this using one half of its positive increment k_e>=1. This is the only negative type-2 edge charge.

For an isolated K0 root with d1=0, its component charge is -1, offset by d2/2>=3/2 since it is ineligible and has degree>=3. For an isolated root with d1=1, it is eligible, and its component charge -1 and vertex charge -1/2+3/2 exactly cancel; the type-2 contributions are nonnegative after the loop credit. Every nonisolated K0 vertex is ineligible. Its vertex plus type-2 incidence charge is (d2-d1)/2>=-1/2. At a leaf of a nontrivial K0 tree, d0=1 and d1<=1, so degree>=3 implies d2>=2-d1>=d1 and its charge is nonnegative. Thus a nontrivial K0 tree of n roots has vertex charges totaling at least -(n-2)/2, which its n-2 component charge covers. A cyclic component's n charge more than covers its worst -n/2 vertex charges. Hence the sum of all charges after paying at most lambda2/2 from s is nonnegative. This proves 2L1-3gamma>=s-lambda2/2+2nu. No hypothesis on the underlying core's maximum degree or orientability is required.

## 5. Diagnostics and scope

[Exact checker](../sims/all_root_mixed_agent8.py), Python 3 + NetworkX 3.x, seed 801123: PASS 56 local word cases, 5,296 core mixtures, 4,406 exhaustive port selections and 490 min-degree-three matching-type1 cases. Checks all labeled simple graphs on four vertices with each edge absent or one of three types, and random multigraphs with varying degrees and loops up to order 100. Uses exact fractions for the expected-cover inequalities. No computation is a proof premise.

This exact all-root formula complements the prior root-free b-matching formula and the arbitrary mixed cubic theorem; it does not settle short arbitrary-type1 cores, attached trees, exterior high ranks or the unrestricted original problem. Independent review and external priority pending, no original-count increment.
