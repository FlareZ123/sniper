# General and parameterized hardness of oriented m-eternal domination

**Status:** rigorous partial answer to the complexity question in Bagan–Joffard–Kheddouci (2018), arXiv:1805.09623v1, Sec. 4 final bullet; independent review and external priority confirmation pending. No new complete original-problem count: fixed-threshold complexity and matching general complexity classification remain unsettled here.

## Theorem

The decision problem asking whether the minimum oriented m-eternal domination number of an undirected graph is at most g is NP-hard and W[2]-hard parameterized by g, even on 2-vertex-connected split graphs of diameter at most three. It is NP-hard to approximate the optimum within any fixed constant factor, even on that restricted graph class. The general decision problem is in EXPTIME, and each fixed-g slice is in NP.

The lower-bound proof uses standard gap hardness of Set Cover, not any assumption about the computational complexity of undirected eternal domination.

## Reduction with explicit strategy

Let (U, C) be a finite Set Cover instance with nonempty universe U, nonempty family C, and union(C)=U. Let tau be its optimum. Construct a graph H as follows:

* For each set C_i in C add two vertices a_i,b_i. All 2|C| such vertices induce a clique K.
* For each element e in U add an independent vertex u_e, adjacent to both a_i,b_i exactly when e belongs to C_i.

This is a simple split graph. Every independent vertex has at least two distinct neighbors in K, which has at least two vertices. Deleting any one vertex leaves the clique part nonempty and every remaining independent vertex adjacent to it, so H is 2-vertex-connected. Any pair of vertices is connected by a path of length at most three. The transformation takes polynomial time.

Claim:
    tau <= oriented_gamma_m(H) <= 2 tau + 1.

For the lower bound, take any out-dominating set in any orientation of H. Every unoccupied element vertex must have an adjacent guard in K, whose set covers that element. For an occupied element vertex, select an arbitrary set containing its element. For each occupied clique vertex select its corresponding set. Collecting these choices gives a Set Cover of cardinality at most the number of guards. A winning guard configuration is necessarily out-dominating, so the claimed lower bound follows. Equivalently, the ordinary domination number of H is exactly tau.

For the upper bound, select a minimum cover indexed by J, and put permanent-position guards on the core S={a_i,b_i : i in J}, together with a single mobile guard outside S. For each vertex v outside S choose an index j(v) in J such that v is adjacent to both a_j(v) and b_j(v). This is possible for all element vertices by the cover property, and for all noncore clique vertices because K is a clique. Orient the corresponding edges a_j(v)->v and v->b_j(v), and every core edge b_i a_j (i,j in J) from b_i to a_j. Orient all other edges arbitrarily. No prescribed orientations conflict.

The invariant is that all of S and exactly one exterior vertex v are occupied. For an unoccupied attacked vertex u, which must be outside S, simultaneously make the three moves
    v -> b_j(v),  b_j(v) -> a_j(u),  a_j(u) -> u.
All other guards stay. The three guard starts and three destinations are distinct, including when j(v)=j(u), and each movement follows a single arc. The new guard set is S union {u}, so the invariant holds for an arbitrary infinite sequence of attacks. The argument applies even to tau=1 and does not require the core itself to be strongly connected. This proves the claimed upper bound.

## Consequences

For NP-hardness use the standard NP-hard promise problem distinguishing Set Cover optimum tau<=t from tau>3t. Dinur and Steurer's (2014) logarithmic Set Cover gap theorem implies this constant-gap result. Given such an instance, build H and ask whether its minimum oriented m-eternal domination number is at most g=2t+1. In the first case it is <=2t+1. In the second it exceeds 3t>=2t+1 for t>=1. Thus the threshold decision is NP-hard on 2-connected split graphs.

Likewise Lin, Ren, Sun and Wang (SODA 2023) prove that distinguishing Set Cover optimum <=t from optimum >ct is W[2]-hard parameterized by t for every fixed c>1. Applying c=3 and the same transformation, with g=2t+1, proves W[2]-hardness under a parameterized many-one reduction. In particular an FPT algorithm in the guard budget would imply FPT=W[2].

For every fixed integer r>=1, a factor-r approximation to the oriented guard number would distinguish tau<=t from tau>3rt: in the first case its feasible upper value is <=r(2t+1)<=3rt, whereas in the second case the true optimum is >3rt. If the approximation convention is a two-sided estimate rather than a feasible upper value, the analogous gap with a larger constant works. This proves constant-factor inapproximability using the same split graphs. The Dinur-Steurer/Moshkovitz logarithmic gap with polynomial input-size blowup also yields a c log |V(H)| hardness factor for some absolute c>0 on the corresponding hard instance family; no sharp coefficient is claimed.

## Upper complexity bounds

Fix an orientation D on N vertices and a budget g. A configuration is a g-subset C of vertices; a legal simultaneous response from C to C' exists exactly when the bipartite graph between two labeled copies of C and C' has a perfect matching using pairs (x,y) with x=y or arc x->y. (Guards may stay.) Compute all legal transitions by bipartite matching. Starting with all g-subsets, repeatedly delete any configuration C from which some attacked vertex u outside C has no legal response C' containing u among the currently surviving configurations. The deletion process terminates after at most binom(N,g) rounds. Its nonempty greatest fixed point is equivalent to existence of a winning strategy: membership permits an infinite sequence of invariant-preserving responses; nonmembership has a finite losing attack strategy by induction on the deletion round. The computation is polynomial in binom(N,g) and N.

For fixed g, this is polynomial in N, so guessing the N(N-1)/2 possible edge-orientation bits and verifying the winning fixed point is an NP certificate. For arbitrary g<=N, enumerating all at most 2^(N(N-1)/2) orientations and running the fixed-point test takes 2^poly(N) deterministic time, proving EXPTIME membership. If g>=N, the instance is trivially yes. One may also handle "at most g" by testing all sizes <=g; the complexity bounds are unchanged, without requiring monotonicity in the number of guards.

These bounds do not show NP membership for unrestricted g or NP-hardness for a particular fixed g>=3. Those are distinct remaining obligations. The lower bounds are about selecting the orientation, not a preselected digraph. Recent EXPTIME-completeness results for directed single-guard eternal domination do not alone settle the orientation-minimized simultaneous-move problem.

## Sources and scope

* G. Bagan, A. Joffard, H. Kheddouci, *Eternal dominating sets on digraphs and orientations of graphs*, arXiv:1805.09623v1 (2018), Sec. 4 (last open question); Joffard thesis 2020, Chap. 7 conclusion. Final 2021 journal text inaccessible, so exact final-version question status remains unconfirmed.
* I. Dinur, D. Steurer, *Analytical approach to parallel repetition*, STOC 2014, arXiv:1305.1979; standard logarithmic Set Cover gap. See also D. Moshkovitz, *The projection games conjecture and the NP-hardness of ln n-approximating Set-Cover*, Theory of Computing 11 (2015), Theorem 2, https://dokk.org/library/theoryofcomputing_v011a007.
* B. Lin, X. Ren, Y. Sun, X. Wang, *Constant Approximating Parameterized k-SetCover is W[2]-hard*, SODA 2023, pp. 3305-3316, arXiv:2202.04377, DOI 10.1137/1.9781611977554.ch126.

Targeted 2026-12-01 searches for oriented m-eternal domination complexity/NP-hardness returned the original paper and thesis, not a later resolution of this orientation-choice complexity question. This is scoped novelty evidence only. The proof of the reduction is self-contained given the cited Set Cover gap theorems.
