# Additive-two Set Cover reduction for oriented m-eternal domination

**Status:** rigorous partial answer to the complexity question in Bagan–Joffard–Kheddouci (2018), arXiv:1805.09623v1, Sec. 4 final bullet; independent review and external priority confirmation pending. No new complete original-problem count: fixed-threshold complexity and matching unrestricted complexity classification remain unsettled here.

## Theorem

The decision problem asking whether the minimum oriented m-eternal domination number of an undirected graph is at most g is NP-hard and W[2]-hard parameterized by g, even on 2-vertex-connected split graphs of diameter at most three. It is NP-hard to approximate the optimum within any fixed constant factor, even on that restricted graph class. The general decision problem is in EXPTIME, and each fixed-g slice is in NP.

The exact threshold reduction below uses ordinary Set Cover, not gap hardness or the complexity of undirected eternal domination. Its key is the additive-two sandwich

    tau <= oriented_gamma_m(H) <= tau + 2,

where tau is the Set Cover optimum. This supersedes the earlier factor-two-plus-one sandwich.

## Reduction with explicit strategy

Let (U, C) be a finite Set Cover instance with nonempty universe U, nonempty family C, and union(C)=U. Let tau be its optimum. Construct a graph H as follows:

* For each set C_i in C add two vertices a_i,b_i. All 2|C| such vertices induce a clique K.
* For each element e in U add an independent vertex u_e, adjacent to both a_i,b_i exactly when e belongs to C_i.

This is a simple split graph. Every independent vertex has at least two distinct neighbors in K, which has at least two vertices. Deleting any one vertex leaves the clique part nonempty and every remaining independent vertex adjacent to it, so H is 2-vertex-connected. Any pair of vertices is connected by a path of length at most three. The transformation takes polynomial time.

### Lower bound

Take any out-dominating set in any orientation of H. Every unoccupied element vertex must have an adjacent guard in K, whose set covers that element. For an occupied element vertex, select an arbitrary set containing its element. For each occupied clique vertex select its corresponding set. Collecting these choices gives a Set Cover of cardinality at most the number of guards. A winning guard configuration is necessarily out-dominating, so the claimed lower bound follows. Equivalently, the ordinary domination number of H is exactly tau.

### Upper bound with tau+2 guards

Select a minimum cover indexed by J, and relabel its indices as 1,...,tau. For tau=1 the two selected clone vertices a_1,b_1 are universal. Orient a_1->v->b_1 for every other vertex v and b_1->a_1. With guards on a_1,b_1 and one exterior vertex v, respond to an attack on u outside the occupied set by the simultaneous moves v->b_1, b_1->a_1, a_1->u. Thus three guards suffice.

Now suppose tau>=2. Set S={a_i : i in J} and W={b_i : i in J}. In the clique, prescribe arcs

    a_1 -> a_j (2<=j<=tau),
    a_2 -> b_i (1<=i<=tau),
    b_i -> a_1 (1<=i<=tau).

These edges are all distinct. For every remaining vertex v outside S union W, choose an index j(v) in J such that v is adjacent to both a_j(v) and b_j(v). This is possible for all element vertices by the cover property, and for all nonselected clique vertices because K is a clique. Orient the corresponding edges a_j(v)->v and v->b_j(v). Orient all other edges arbitrarily. No prescribed orientations conflict.

The resulting digraph satisfies:

* Every exterior vertex (outside S) receives an arc from S.
* Every gateway in W has an arc to the root a_1.
* Every vertex outside S union W has an arc to W.
* The root a_1 has an arc to each other vertex of S.

Maintain guards on every vertex of S and two distinct exterior vertices g,v, at least one of which (g) is in W. Such an initial placement exists since tau>=2. If the attacker selects an occupied vertex, all stay. Otherwise the attacked vertex u is exterior. If v is not in W and has an arc to u in W, just move v to u. Otherwise put w=v when v is in W, and choose an out-neighbor w in W of v when v is not in W. Then w differs from u. Move v to w (or stay when v=w).

Choose q in S with q->u. Move the guard g to a_1. If q=a_1, simultaneously move the guard from a_1 to u. Otherwise simultaneously move the guard from a_1 to q and the guard from q to u. All other core guards stay. Since g vacates its old position, w is allowed to equal g. Every guard traverses at most one arc and the final positions are exactly S union {u,w}, distinct and satisfying the invariant. This handles every possible attack and establishes a winning strategy.

Therefore oriented_gamma_m(H)<=tau+2 for every nonempty Set Cover instance with a cover. This is a general reusable out-dominating-root-and-gateway strategy (a strongly connected core is unnecessary).

## Exact threshold reduction and parameterized consequence

For a Set Cover instance I with optimum tau, form I^(3) from three disjoint copies of its universe and set family, with no set meeting different copies. Its optimum is 3 tau. Apply the split-graph construction to I^(3), putting all cloned set vertices across all copies in the one common clique. By the sandwich, its oriented guard number G satisfies

    3 tau <= G <= 3 tau + 2.

Thus floor(G/3)=tau exactly, and for each nonnegative integer t,

    tau<=t  if and only if  G<=3t+2.

For t=0 the same equivalence holds because the universe is nonempty. The graph is still 2-vertex-connected and of diameter at most three. The polynomial many-one reduction from ordinary Set Cover establishes NP-hardness; since the new guard budget is 3t+2, it is also a parameterized many-one reduction from W[2]-complete parameterized Set Cover and establishes W[2]-hardness. In particular unrestricted polynomial-time or parameterized-FPT algorithms would imply the corresponding standard complexity collapse. Unlike the earlier proof, neither conclusion needs a gap theorem.

The reduction actually recovers the exact Set Cover optimum from the oriented guard number by integer division, not just a threshold decision.

## Approximation consequences

For any positive integer amplification factor L, apply the construction to L disjoint copies of the Set Cover instance. Then

    L tau <= G <= L tau + 2.

For every fixed integer r>=1, use the standard NP-hard Set Cover gap tau<=t versus tau>3rt. Even with L=1 the upper value of a factor-r approximation is <=r(t+2)<=3rt in the first case, while the actual optimum is >3rt in the second. This proves NP-hardness of approximation by any constant factor. The Dinur-Steurer/Moshkovitz logarithmic gap with polynomial input-size blowup also yields a c log |V(H)| hardness factor for some absolute c>0 on the corresponding hard instance family; no sharp coefficient is claimed. For the parameterized variant, constant-gap Set Cover W[2]-hardness (Lin–Ren–Sun–Wang, SODA 2023) transfers any constant approximation gap via the same construction. A two-sided approximation convention instead of a feasible upper value requires increasing the gap constant only.

## Upper complexity bounds

Fix an orientation D on N vertices and a budget g. A configuration is a g-subset C of vertices; a legal simultaneous response from C to C' exists exactly when the bipartite graph between two labeled copies of C and C' has a perfect matching using pairs (x,y) with x=y or arc x->y. (Guards may stay.) Compute all legal transitions by bipartite matching. Starting with all g-subsets, repeatedly delete any configuration C from which some attacked vertex u outside C has no legal response C' containing u among the currently surviving configurations. The deletion process terminates after at most binom(N,g) rounds. Its nonempty greatest fixed point is equivalent to existence of a winning strategy: membership permits an infinite sequence of invariant-preserving responses; nonmembership has a finite losing attack strategy by induction on the deletion round. The computation is polynomial in binom(N,g) and N.

For fixed g, this is polynomial in N, so guessing the N(N-1)/2 possible edge-orientation bits and verifying the winning fixed point is an NP certificate. For arbitrary g<=N, enumerating all at most 2^(N(N-1)/2) orientations and running the fixed-point test takes 2^poly(N) deterministic time, proving EXPTIME membership. If g>=N, the instance is trivially yes. One may also handle "at most g" by testing all sizes <=g; the complexity bounds are unchanged, without requiring monotonicity in the number of guards.

These bounds do not show NP membership for unrestricted g or NP-hardness for a particular fixed g>=3. Those are distinct remaining obligations. The lower bounds are about selecting the orientation, not a preselected digraph. Recent EXPTIME-completeness results for directed single-guard eternal domination do not alone settle the orientation-minimized simultaneous-move problem.

## Sources and scope

* G. Bagan, A. Joffard, H. Kheddouci, *Eternal dominating sets on digraphs and orientations of graphs*, arXiv:1805.09623v1 (2018), Sec. 4 (last open question); Joffard thesis 2020, Chap. 7 conclusion. Final 2021 journal text inaccessible, so exact final-version question status remains unconfirmed.
* I. Dinur, D. Steurer, *Analytical approach to parallel repetition*, STOC 2014, arXiv:1305.1979; standard logarithmic Set Cover gap (used only for approximation). See also D. Moshkovitz, *The projection games conjecture and the NP-hardness of ln n-approximating Set-Cover*, Theory of Computing 11 (2015), Theorem 2, https://dokk.org/library/theoryofcomputing_v011a007.
* B. Lin, X. Ren, Y. Sun, X. Wang, *Constant Approximating Parameterized k-SetCover is W[2]-hard*, SODA 2023, pp. 3305-3316, arXiv:2202.04377, DOI 10.1137/1.9781611977554.ch126 (used only for parameterized approximation).

Targeted 2026-12-01 searches for oriented m-eternal domination complexity/NP-hardness returned the original paper and thesis, not a later resolution of this orientation-choice complexity question. This is scoped novelty evidence only. The proof of the exact threshold reduction is self-contained given standard NP-completeness and W[2]-completeness of Set Cover.
