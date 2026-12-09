# All-power local v-functions for arbitrary quadratic monomial ideals

Agent 104, 7 December 2026. **Author-level theorem, independent review pending.** This is a new special-case strengthening of Q5.7, not a second original-problem count. Related squarefree work is discussed below.

## Statement

Let I be a nonzero monomial ideal generated in degree two in K[x_1,...,x_n]. View its minimal generators as the edges of a graph G on [n], allowing a loop at i for x_i². A neighborhood is defined by adjacency, so a loop contributes the vertex itself; a vertex cover must meet every edge including loops. Write p_P=(x_i:i in P), where P is a vertex cover. If p_P is not associated at a specified power, set its local v-number to infinity.

Here are finite templates indexed by nonempty sets S of types with N_G(S)=P. Each connected component C of the induced graph G[S] (connectivity ignores loops) must be a singleton or contain an odd cycle, allowing a loop as a cycle of length one.

For each such C, let beta(C) be the smallest matching budget of a factor-critical full-support parallelization of C: replace every type by a positive number of copies; join different copies according to the original adjacency, including joining copies of a looped type. The total number of copies is odd, 2 beta(C)+1, and deleting any copy leaves a perfect matching. For a singleton beta=0, including an unlooped singleton. Put

- q(S)=number of components of G[S],
- b(S)=sum of beta(C),
- F(S)=the graph on these components, joining two whenever some type outside S is adjacent to both,
- c(S)=number of components of F(S).

The following exact characterization holds, over every field, for all k>=1 and d>=1:

**There exists a monomial f with (I^k:f)=p_P and deg(f)=2(k-1)+d if and only if there is a template S for P such that**

1. d>=c(S);
2. d<=q(S), unless S contains an unlooped singleton component;
3. k-1>=b(S)+max(q(S)-d,0).

In particular, writing t=k-1,

    v_{p_P}(I^k) = 2t + min_{S : b(S)<=t} max(c(S),q(S)+b(S)-t),

where the minimum is over templates for P, and an empty minimum is infinity. This computes the entire local profile, not just its eventual intercept. The global profile is the minimum over vertex covers P.

For an eventually associated prime P define d_P=min_S c(S). Its eventual line is 2(k-1)+d_P and its exact stability index is

    v_{p_P}-stab(I) = 1+min_{S:c(S)=d_P}(b(S)+q(S)-d_P).

The index of first association is 1+min_S b(S); a prime that has no template never occurs. Moreover every degree defect d that ever occurs for a fixed prime occurs at every power from some first power onward, and this first power is at most max(1,n-1). In particular

    vstab(I), v_{p_P}-stab(I), astab(I) <= max(1,n-1).

The local bound is sharp for every n>=2, already on a path with exactly one endpoint loop. The global Artinian bound floor(n/2) in the preceding A104 manuscript is stronger for that subclass.

## 1. Algebra-to-matching translation

For a nonnegative exponent vector a let H(a) be the graph of its individual occurrences, with edges between different occurrences exactly when their types form a generator of I. Its matching number nu(a) is the largest j for which x^a belongs to I^j. Indeed each edge is one quadratic factor and disjointness is exactly the coordinatewise divisibility requirement.

Associated primes of monomial ideals are coordinate primes. For a homogeneous polynomial having prime colon p, its term colons intersect in p on monomials, and each term colon is monomial. If all term colons strictly contained p as a proper subset, choose an element outside p in each term colon; their product would be in p, a contradiction. Thus a monomial term of the same degree realizes p. This justifies using monomial witnesses in the local and global definitions.

If (I^k:x^a)=p_P, then P is nonempty and a vertex cover (I^k is contained in the colon, whose primality implies I is contained in it). Also nu(a)=k-1, since adding a single copy of any type in P creates a matching of size k and can increase the matching number by at most one. Call a copy exposed if some maximum matching misses it. A newly added copy increases the matching number iff it has an exposed neighbor: deleting its matched edge from a larger matching proves necessity, and adjoining an edge to an exposed copy proves sufficiency. Consequently P is exactly N_G(S) where S is the set of exposed types. The deficiency d=|a|-2nu(a) is positive.

## 2. Necessity of the template constraints

Apply the classical Gallai–Edmonds decomposition to the ordinary finite graph H(a). Let D be the exposed vertices, A its neighbors outside D, and C_0 the remaining vertices. The theorem says that the components of H[D] are factor-critical, H[C_0] has a perfect matching, and every maximum matching matches all A to distinct D-components, matches each D-component internally near-perfectly, and perfectly matches C_0. In particular with q' the number of D-components,

    d=q'-|A|,
    t=nu(a)=|C_0|/2+sum_{D-components B} (|B|-1)/2+|A|.

All occurrences of the same type are interchangeable by automorphisms; thus every occurrence of an exposed type is in D. Components of H[D] project to components of G[S]. A component on at least two distinct types has a connected parallelization since each type has a neighbor in that component. A looped singleton also has connected parallelization. Only an unlooped singleton can split into several components, each an isolated copy. Therefore q'>=q(S), and q'>q(S) implies the exceptional unlooped singleton.

A connected factor-critical graph on more than one vertex cannot be bipartite: its odd order has unequal bipartition sizes, and deleting a vertex of the smaller nonempty part leaves unequal sizes. If the underlying type component were bipartite and loopless, its parallelization would also be bipartite. Thus S is a template. The sum of internal matching budgets is at least b(S). The displayed identities give t>=b(S)+max(q(S)-d,0), and d<=q(S) whenever no unlooped singleton occurs.

It remains to show d>=c(S). Group the original D-components by the connected components of F(S) containing their projected components. Every A copy is adjacent to D, and all D-components adjacent to any particular A copy belong to one group: a common outside type is precisely an edge of F(S) if the projected components differ. Assign that A copy to the group. In any maximum matching all A in a group are matched to distinct D-components in that group. Moreover any chosen D-component can be left unmatched by A in some maximum matching, since it contains an exposed copy. Hence each group has strictly more D-components than assigned A copies. Summing over the c(S) groups proves the inequality.

## 3. Sufficiency and explicit witnesses

Fix S satisfying the conditions. For each of its q components take a minimum-budget factor-critical parallelization; collectively these have internal matching budget b and q odd components. If d<=q, choose a spanning forest of F(S) and retain exactly q-d of its edges. This is possible since the forest has q-c edges. For every retained edge choose a type outside S adjacent to both endpoint components, and add one copy of this type. Repeated connector types are allowed, with a separate copy per edge.

For any designated D-component in a tree of this forest, root that tree there and all other trees arbitrarily. Match the connector for each edge to one neighbor in its child component. These matches use different components, and each child component has a perfect matching after deleting the chosen neighbor. Each root component has a near-perfect matching missing any prescribed vertex. Thus every copy in a component is exposed in some matching of size b+q-d. No larger matching is possible: internal matches number at most b, and every other edge consumes one of the q-d connector copies. No connector can be exposed, since omitting it lowers that upper bound by one. This remains true even if connector copies are adjacent to each other or to additional components. Hence the exposed types are exactly S, the deficiency is d, and P=N_G(S).

If d>q, there is an unlooped singleton in S. Instead add d-q copies of this type and no connector copies. They are isolated in the parallelization of S, so all are exposed, the matching budget is b, and the deficiency is d. In both cases the prime colon really holds: any type in P augments a maximum matching, while types outside P have no adjacency to S and form an independent set without loops (P is a vertex cover). Any edge involving additional copies of outside types must consume an existing connector. Therefore after adding arbitrarily many outside copies the same upper bound b+number of connectors remains valid. No monomial supported outside P belongs to the colon. This proves it equals p_P.

We can raise the matching budget arbitrarily by one step, retaining d and S. If a component of G[S] contains a generator, add its two endpoint copies to its factor-critical parallelization. It remains factor-critical: when an old vertex is deleted, use the old perfect matching and the new pair; when a new vertex is deleted, swap it with an old copy of the same type, using the type automorphism. This also handles a looped singleton. Its budget increases by one and the same connector matching argument works. Otherwise all S-components are unlooped singletons; since P is nonempty some s in S has a neighbor w outside S. Add a new copy of s and a connector copy of w. For every old exposed copy extend an old exposing matching by the new pair. To expose the new s-copy, choose an old matching exposing an old s-copy, and match the new connector to that old copy instead. All connector copies are necessarily covered by the same upper bound. Outside augmentation remains impossible for the same reason. Repetition raises the budget to the required k-1 and leaves the defect and prime unchanged. The new isolated s-copies can alternatively be viewed as attaching leaves to the component forest.

## 4. Finiteness, profile, and sharp linear bound

The beta parameters are finite on exactly the allowed type components. A singleton has one-copy budget zero. For a connected type component on s>=2 vertices containing an odd cycle of length ell (including ell=1 for a loop), take a spanning tree attached to this cycle. Traverse the cycle once and each tree edge twice. The resulting odd closed walk of length L=ell+2(s-ell)=2s-ell visits every type. Distinct occurrences along the walk form an odd cycle in the parallelization (for L=1 use a singleton), hence deleting any copy leaves a perfect matching along the remaining path. Thus beta<=s-1, and beta<=s-2 if the chosen odd cycle has length at least three. In particular an exact finite beta algorithm enumerates positive multiplicities of odd total at most 2s-1 and tests perfect matching after each type deletion. No unbounded search is needed.

For fixed template S and t>=b the least admissible defect is max(c,q+b-t), lying between c and q. This follows directly by solving the threshold inequalities. Taking the minimum proves the local formula. Defects and association are persistent by the explicit pump, so the exact stability formula follows. The global stability bound follows from the local bound because all eventually associated primes are present by the same threshold and their eventual slopes are two. The association stability bound follows as well.

For any admissible d, the first template threshold is 1+b+max(q-d,0)<=1+b+q-c<=1+|S|-c, since b+q<=|S|. For n>=2 this is at most n-1 except possibly when S=[n] and c=1. In that case F has no edges, q=c=1, G is connected, and d=1 (there is only one D-component and no exceptional singleton). If G has no loop, use an odd cycle of length at least three to get b<=n-2. If G has a loop, take a spanning tree rooted at a looped vertex and delete a nonroot leaf. The remaining set S' of n-1 types is connected and contains that loop. Every type in S' has a neighbor in S', and the omitted vertex has a neighbor there as well; for n=2 the remaining looped singleton has itself as neighbor. Thus N(S')=[n]=P, and the alternative template gives the same d=1 with b'<=n-2. All possible exact defects therefore begin by n-1. For n=1 the only nonzero quadratic ideal is (x_1²), and its local/global index is one.

### Sharpness for a local prime

Take the path 1--2--...--n with exactly the loop at 1. At P=[n], every template must contain a type component with a loop or odd cycle, or singleton components; an unlooped singleton in S would have no neighbor in S and could not belong to P=N(S). Hence every component of G[S] is nonbipartite, and since the only loop/odd cycle is at 1 there is exactly one such component. It contains 1 and must contain n-1 to give a neighbor of n, or in the n=2 case it can be just {1}. Thus it has s>=n-1 types and is a connected initial subpath.

For any factor-critical parallelization of a tree type support with odd total M, orient each tree edge toward the side having odd total multiplicity. For any type i, delete one copy of i. On each outgoing edge of i a perfect matching of the remaining copies must cross the cut, since the side not containing i has odd size. These crossings use distinct copies of i, so a_i>=1+outdegree(i). Summing gives M>=2s-1. The odd-walk construction attains it for an initial subpath containing the loop. Thus b>=n-2, with equality for S={1,...,n-1}. This proves v_{p_[n]}-stab=n-1 and that p_[n] first appears there. The bound is sharp simultaneously for local stabilization and association stabilization. No claim is made that the global bound n-1 is sharp.

## 5. Relation to the literature and prior repository results

The precise original question Q5.7 of Ficarra–Sgroi asks for good upper bounds by integer programming; A92's general polynomial-degree bound remains the general candidate. The present matching theorem is an exact refinement for degree two, complementing rather than replacing that IP proof.

Hien and Vu, *Stabilization index of V-number of powers of edge ideals of graphs*, arXiv:2609.09632 (9 September 2026), is directly relevant. Its abstract states a combinatorial description for squarefree edge ideals; a secondary synopsis describes admissible pairs, factor-critical parallelization and Gallai–Edmonds for the global squarefree stabilization index. Full text was not accessible through the available source tools, so priority of overlapping squarefree global statements is not asserted. Our template formula treats arbitrary optional loops, every local prime, every power, and every attainable defect, and gives a sharp local n-1 bound on a one-loop path. A full novelty review should compare these precise stronger outputs against that paper and the literature on local v-numbers and associated primes. Related prior sum formula: Ficarra–Macias Marques, J. Algebraic Combinatorics 62 (2025), 13, DOI 10.1007/s10801-025-01429-z. The Gallai–Edmonds theorem used above is standard (Lovasz–Plummer, Matching Theory, Theorem 3.2.1).

The preceding [tree-stability proof](../../v-number-local-maxima/im-results/tree-stability-agent104.md) supplies a stronger sharp global floor(n/2) bound when every type has a loop, as well as an exact tree formula. The present theorem does not require the Artinian hypothesis. For connected nontrivial G an admissible S with c=1 and b=0 always exists: grow a pairwise nonadjacent set starting at any vertex by adding types at distance exactly two from it until it dominates; each addition shares an outside neighbor with an old member. This works with optional loops because independence here concerns distinct types. Its neighborhood covers all edges and F is connected. For disconnected G apply the construction separately to its nontrivial components. Consequently the eventual global defect equals the number of components with at least one generator (unused isolated variables do not count), recovering the known global asymptotic line without needing an asymptotic theorem.

## 6. Reproduction and formal scope

The standard-library Python census [check_quadratic_local.py](../sims/check_quadratic_local.py) independently computes occurrence matching and prime colons by recursion, not by using Gallai–Edmonds. For a proposed prime P it first tests one-copy augmentation and the cover condition. If O=[n] minus P and B consists of P-types adjacent to O, the maximum matching number after arbitrary addition of O copies is exactly the number of existing B-copies plus the matching number of the remaining P minus B copies: every edge meets B or lies wholly in the latter subgraph, and enough new O-copies can saturate B simultaneously. This gives an exact prime test, rather than a bounded test on outside multipliers. The program compares all enumerated (prime, defect, power) triples against the template criterion, with beta evaluated independently by matching deletion tests.

PASS (Python, n=1..4): 1+7+63+1023=1094 nonzero quadratic ideals, 1+22+354+9722=10099 distinct (prime, defect) pairs, all powers 1..n+1 and defects 1..n+1. Also exact maximal-prime defect-one onset on one-loop paths for n=2..6. This is finite regression evidence, not the proof.

[QuadraticV104.lean](../sims/QuadraticV104.lean) checks the arithmetic implications used in the local theorem (template lower bound, forest budget, defect minimization, stabilization threshold, odd-walk budget, local bound and cut arithmetic) and in the alternate IP appendix. 23 named declarations pass with only propext, Classical.choice and Quot.sound, or no axioms. The graph and algebraic correspondence, Gallai–Edmonds application, forest construction and walk argument are analytic; they are not claimed to be fully formalized.
