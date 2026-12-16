# Fixed-isolator matching formula and exact obstruction

Agent 37, 2026-11-30. Candidate partial theorem; independent review and external priority pending.

## Source and target

Boyer, Goddard and Henning, *On the Relationships between Domination, Isolation, and Packing*, arXiv:2606.18172v1 (16 June 2026), Section 5.2 Conjecture 10 and Section 7: for every finite simple cubic graph G, the domination number gamma(G) is at most twice its isolation number iota(G). [Original HTML](https://arxiv.org/html/2606.18172v1). Connected components may be considered separately. A scoped search on 30 November 2026 found the conjecture and no later resolution; this is not exhaustive priority certification. The adjacent subcubic isolation/packing question is distinct. The known n/6 isolation lower bound and 5n/14 cubic domination bound give a general ratio 15/7 for connected order >8; the source gives sharp examples at ratio 2.

## The exact fixed-set extension theorem

Let S be any isolating set of a finite simple cubic graph, of size s. Partition V into S, A=N(S)\\S, U=V\\N[S]. Then U is independent and each u in U has all three neighbors in A. Let a_i count a in A having i neighbors in U (i=0,1,2), and t=3s-|A| >=0. Form a loopless multigraph H on U by adding one edge uv for each a in A with N(a) intersect U={u,v}. Preserve parallel edges. Write u=|U|, nu=maximum matching size in H, and delta=u-2nu.

**Theorem 1.** The minimum size of a dominating set of G containing S is exactly
`s+u-nu = s+(u+delta)/2`.
Consequently the conjectured bound is attained by an extension of S if and only if delta <= 2s-u. In particular a sufficient condition for Conjecture 10 is that a minimum isolator has this property.

Proof. All vertices in S union A are already dominated. Each extra chosen vertex covers at most two vertices of U: a chosen u covers only itself in U, a chosen a covers its one or two U-neighbors. The problem is therefore to cover U by singletons (always available by choosing u itself) and pairs which are H-edges. A maximum matching gives nu disjoint pairs, then u-2nu singletons, total u-nu. Conversely, assign every covered u to one chosen extra vertex. Discard chosen vertices assigned no u. Those assigned two vertices give disjoint H-edges, so at most nu of them exist. If k extra vertices remain, u<=k+nu. This proves equality, including empty U. No assumption of independence or minimality of S is needed. QED.

Degree counting yields
`3u=a_1+2a_2,  3(2s-u)=a_1+2t+2a_0.`
In H let d(v)=3-deg_H(v); this equals the number of degree-one-to-U vertices of A adjacent to v, so sum d(v)=a_1.

## Exact Tutte barrier charge

For any X subset U, and any component C of H-X, put
`w(C)=|E_H(C,X)|+sum_{v in C} d(v)`.
This is exactly 3|C|-2|E_H(C)|, hence has the parity of |C|. Let o(X) be the number of odd components and q(X) the number of odd components with w=1. Define the nonnegative integer
`L(X)=|E_H(X)|+sum_{v in X}d(v)+sum_{odd C,w>=3}(w(C)-3)/2+sum_{even C}w(C)/2.`

Then
`3(o(X)-|X|)=a_1+2q(X)-2L(X).`

Indeed, sum w(C) over all components equals 3|X|+a_1-2|E_H(X)|-2 sum_X d(v); the alternative componentwise expression is 3o(X)-2q(X) plus twice the last two sums defining L(X).

Tutte-Berge (valid for loopless multigraphs, or apply to the underlying simple graph since matching and component parity are unchanged) gives delta=max_X(o(X)-|X|). Thus Theorem 1 gives the exact identity
`min_{D dominates, S subset D} |D| - 2s = (max_X(q(X)-L(X))-t-a_0)/3.`
The numerator is divisible by 3. In particular all counterexamples to Conjecture 10 have, for **every** minimum isolator S, a Tutte barrier X with q(X)>=L(X)+t+a_0+3. This is a necessary, not sufficient, condition for a counterexample.

The only components that contribute positive q are:
* a component of H itself with total deficiency one (no boundary edge);
* a side of a bridge of H, all of whose vertices have degree three in H (one boundary edge, zero deficiency).
These descriptions follow since w=1 is a sum of nonnegative integers. In the second case the single boundary edge is a bridge, and C is precisely the connected side beyond it. Conversely, these configurations are the only possible w=1 components.

**Corollaries.** The conjecture holds if a minimum isolator produces no such one-port components, e.g. if H is bridgeless and none of its connected components has total degree deficiency one. It also holds if a Tutte barrier maximizing o(X)-|X| has q(X)<=L(X)+t+a_0. In particular, when |V(G)|=6s (the isolation lower bound is attained), all t,a_0,a_1 vanish, H is cubic, G is bipartite with parts A and S union U, and extension to size 2s is equivalent to H having a perfect matching. This includes every such graph with bridgeless H. These implications use only matching theory, not the general bipartite cubic n/3 conjecture.

## The fixed-set strategy is not sufficient

Let H have central vertex 0 and three lobes indexed by a=1,4,7. In each lobe use edges 0a, a(a+1), a(a+2), and two parallel edges (a+1)(a+2). Thus H has 10 vertices, 15 edges and is cubic. Removing 0 leaves three odd components, so no perfect matching; a matching of size 4 is obtained from one doubled edge in each lobe and one central edge. Enumerate these 15 edges in the displayed order, first a=1 then 4 then 7. Subdivide every edge with vertices 15+i, i=0,...,14. Introduce five vertices S={10,...,14}, each adjacent to the three subdivision vertices in the respective consecutive triple (i=3j,3j+1,3j+2). The resulting G is finite simple connected cubic bipartite.

S isolates G, and iota(G)=5: every vertex of a cubic graph can isolate at most 9 edges (at most three incident edges and six further edges touching its neighbors), while G has 45 edges. By Theorem 1 every dominating superset of S has at least 5+10-4=11 vertices, strictly exceeding 2iota=10. The set {0,3,8,12,16,20,24,27} dominates G directly. Thus this is **not** a counterexample to the original conjecture; it is an exact obstruction to the tempting assumption that a minimum isolator can always be extended within budget.

The matching deficit is a genuine issue even at the isolation lower bound, even for simple connected cubic bipartite graphs. To resolve the original conjecture one must either change the minimum isolator, discard some of its vertices in a domination construction, or use a different argument.

## Next mathematical obligations

1. Repair saturated one-port odd components by exchanging some vertices of S for vertices in U; the exact barrier identity quantifies the required repair.
2. In the extremal n=6s case, G is equivalently the incidence graph of a cubic loopless H with its edges partitioned into triples, each triple joined to one center in S. Prove a dominating set of size |U| in this precise class, including H with bridges. The general bipartite cubic n/3 conjecture is stronger and cannot be assumed.
3. For nonextremal cases, use the slack t+a_0 and the negative terms in L(X), rather than merely the ratio n/s.

[Standalone exact witness check](matching-obstruction-agent37.py). The analytic theorem does not depend on computational verification.
