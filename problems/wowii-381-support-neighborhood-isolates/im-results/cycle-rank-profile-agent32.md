# WOWII 381: independent review B and sharp profile at every cycle rank

**Agent 32, 2026-12-03, issue #2258.** Independently ACCEPT the original and the author's sharp tree envelope and equality characterization at exact reviewed blob 9acba47a2116bac11900e69b1d2ca330d9a4783f ([Agent20 proof](sharp-isolate-envelope-agent20.md)). The new companion extends the four-parameter tree profile of independent A Agent2 ([proof](four-parameter-profile-agent2.md), blob e2da00bee72e2957e2a197cfb4511dddadc275dd) to **all connected simple graphs with leaves at every feasible fixed cycle rank**, including an exact feasibility obstruction when the support set itself is a total dominating set. The new companion awaits independent review and is not another original count.

## Source and original priority

The indexed primary [Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #381 (18 February 2009), was retrieved 3 December 2026, status open. For a tree T on more than two vertices, S its support vertices, the conjecture is
    gamma_t(T) >= iso(T[N(S)])/(Delta(S)-1).
Here N(S) is the union of open neighborhoods of S (not a closed neighborhood), iso denotes the number of isolated vertices in the induced subgraph, and Delta(S) is the maximum degree in T of a vertex in S. The indexed definition in the primary source confirms that degree convention. Direct full-page retrieval was unsuccessful; the indexed primary text supplies the exact formula. Scoped searches for the exact conjecture number/formula and equivalent terms and the related 2010 DeLaVina--Larson--Pepper--Waller paper "On total domination and support vertices of a tree" found no prior proof of this inequality. That paper's upper bounds/ratio questions, e.g. WOWII 331, are distinct. A finite AI Village screen is not a proof. This is positive scoped original-priority evidence, not an exhaustive historical search or external peer review.

## Independent reconstruction and sharp original bound

All graphs here are finite, connected, simple, of order at least three, with at least one leaf. Thus every support has degree at least two. Write S for the supports, A for the isolated vertices of G[S], I for the isolates of G[N(S)], d=max_{u in S} deg_G(u), k=gamma_t(G), s=|S|, a=|A| and e=k-s. For every total dominating set D, S is contained in D because each leaf has its unique neighbor in S. Every vertex of I is outside S, and every support neighbor of an I vertex is in A: if a support neighbor u had a support neighbor, u itself would belong to N(S), contradicting that the I vertex has no neighbor in G[N(S)]. This also excludes an I vertex belonging to S.

Every u in A needs a D neighbor outside S, so at most deg(u)-1 of its neighbors are outside D. Every I vertex has an A neighbor. For a minimum D this gives two incidence bounds:
    |I| <= sum_{u in A} deg(u) <= da,
    |I| <= |I intersect D| + sum_{u in A}(deg(u)-1) <= e+(d-1)a.
Thus |I| <= (d-1)a+min(a,e). If a>0, then e>=1, s<=k-1, and
    |I| <= e+(d-1)a <= (d-1)(k-1)+1 <= (d-1)k.
If a=0, I is empty. This proves the original conjecture on trees and even the bound for all graphs considered here.

For trees the bound (d-1)(k-1)+1 is sharp for every k,d>=2. For k=2 use the star K_(1,d). For k>=3 use a central hub adjacent to k-1 support vertices, each with d-1 private leaves. All supports forced, one additional vertex necessary to dominate them, and hub plus supports is a TDS of size k. Its open support neighborhood is independent of the asserted size. When d>=3, equality at the envelope forces a=s=k-1 and e=1: equality of e+(d-1)a<=k+(d-2)s<=(d-1)(k-1)+1 forces both conditions. D consists of all supports and one common hub. As G[D] is connected, acyclicity and domination of the remaining vertices force every remaining vertex to be a leaf: a vertex with two D neighbors or an edge between outside vertices would form a cycle with G[D]. All leaves attach to supports, which have degree d. This gives exactly the sharp examples just described (including the star).

For d=2, equality forces a=s and every support to have degree two. Apart from the star P3, each support has precisely one leaf and one nonleaf neighbor. A minimum TDS in a nonstar can be chosen leaf-free by replacing a selected leaf with a nonleaf neighbor of its support. Thus it contains S and P, where P is the set of nonleaf neighbors of supports. Since S is independent, I consists of the s leaves and the isolated vertices of G[P]. Hence |I|<=s+|P|<=k, with equality exactly when P is independent and S union P is a TDS. Equivalently, P closed-dominates the core remaining after deleting the pendant leaf-support pairs. The original inequality is strict for d>=3 and has precisely this d=2 equality family, including P3. This independently reconstructs all of the author's claimed tree results.

## New theorem: complete cycle-rank feasibility and sharp profile

Let mu=|E(G)|-|V(G)|+1 be the cycle rank. Consider the integer parameters (k,d,s,a,mu) with mu>=1. They are realizable by a connected simple graph having a leaf **if and only if**:
1. k,d>=2, 1<=s<=k, 0<=a<=s, and s-a is not 1.
2. If d=2, then a=s. If a>0, then e=k-s>=1.
3. If e>0, there is no further restriction on the positive integer mu. If e=0 (so a=0, s>=2 and d>=3), put x0=ceil(s/2), R=s(d-1)-2x0. Then
       1 <= mu <= x0-s+1+binom(R,2).
For every feasible tuple, the exact maximum is
    max |I| = (d-1)a + min(a,k-s).
Together with the independent A four-parameter tree theorem (mu=0), this gives the entire fixed-cycle-rank profile for connected graphs with leaves.

There is also a complete equality criterion, valid at any cycle rank. For a=0, equality is automatic. For a>0, equality holds if and only if every u in A has degree d, N(A)=I, and the bipartite graph G[A union I] is a forest having precisely g=min(a,e) components. This description is intrinsic and does not require the ambient graph to be acyclic.

### Equality criterion

The upper bound was proved above without acyclicity. If e>=a and equality holds, all a supports have degree d, all their neighbors are in I, and the incidence sets are disjoint, by equality in the first incidence bound. Thus G[A union I] is the disjoint union of a stars. If e<a, equality in the second bound requires |I intersect D|=e, hence D-S is contained in I; each A vertex has degree d and exactly one neighbor in D, and all its other d-1 neighbors are in I-D, each counted once. All A neighbors are therefore in I; each component consists of one selected hub adjacent to one or more A vertices, each with private remaining neighbors. This is a forest of e components. Conversely, under the stated three conditions, the incidence forest has da edges and a+|I| vertices, so da=a+|I|-g and equality follows. Here G[A union I] is bipartite because A is independent and I is independent.

### Necessity of feasibility restrictions

Always k>=s, d>=2, s>=1, and the nonisolated part of G[S] cannot have exactly one vertex. An isolated support needs a non-support selected neighbor, giving e>=1 if a>0. If d=2 and two supports are adjacent, each has degree two and its other neighbor is a leaf. By connectedness the entire graph is P4, with mu=0. Thus a=s for d=2 in cyclic graphs.

Suppose e=0, so S itself is a total dominating set. It has no isolated vertices, hence the number x of S--S edges is at least x0=ceil(s/2). Remove all leaves. Let r be the number of remaining vertices R' outside S, y the number of S--R' edges, and z the number of R'--R' edges. Each R' vertex has an S neighbor (S dominates it), so r<=y. Each support has a private leaf, hence y<=s(d-1)-2x=:A0. The cycle rank is
    mu=x+y+z-s-r+1 <= x-s+1+y-r+binom(r,2).
For r>=1 the quadratic in r on [1,y] is convex and its endpoint maximum is binom(y,2) (the endpoints are y-1 and binom(y,2)). The r=0 case has y=z=0 and the same bound. Thus mu<=x-s+1+binom(A0,2). As x increases by one, A0 decreases by two and the right side changes by 4-2A0<=0 whenever the increased x remains feasible. Consequently the largest possible value is at x0, as asserted.

### Two attachments with exact total-domination cost

For the constructions, private leaf means a distinct new leaf attached to a designated support. A free triangle at a selected nonsupport z consists of two new vertices adjacent to z and each other; it adds one to mu, no leaves and zero to gamma_t. It preserves any TDS containing z. Conversely restricting a TDS of the enlarged graph to the old graph loses possible domination only at z. If necessary replace one selected new vertex by an old neighbor of z. This proves that gamma_t cannot decrease; z has such a neighbor in all our uses. It changes no supports and no I membership, since the new vertices have no support neighbor.

A paid tail of cost t>=1 at a mandatory root z already dominated by other mandatory vertices consists of a path from z=v_0 through v_1,...,v_(2t-1)=w and a triangle on w and two fresh vertices u,v. It adds precisely one to cycle rank, no leaves and exactly t to the minimum TDS size, provided the old required vertices already have their stipulated domination. Its minimum contribution is t independently of the rest of the graph: v_1 is dominated by z, and the other path targets have indices 2 through 2t-1. For t=1, selecting w suffices and at least one selection is necessary for the new triangle vertices. For t>=2, if w is selected, it dominates u,v and the last even-index target. The remaining t-2 even targets require ceil((t-2)/2) odd-index selections, and the t-1 odd targets require ceil((t-1)/2) even-index/triangle selections. Each selection covers at most two consecutive targets of one parity. Both bounds are attained by pairing consecutive targets of each parity, choosing a middle neighbor for a pair or one neighbor for a singleton. Including w, the sum is t. If w is not selected, both u and v must be selected; then the last odd-index target is covered but all t-1 even targets and the other t-2 odd targets remain, giving at least 2+ceil((t-1)/2)+ceil((t-2)/2)=t+1. No vertex outside the attachment other than z has an edge to it. We may regard t=0 as the free triangle at a selected nonsupport.

### Sharp cyclic constructions when e>0

First let a>0 and put h=min(a,e). Introduce h hubs, partition the a isolated supports among them in nonempty groups, and give every such support one hub neighbor and d-1 private leaves. Join consecutive hubs by length-two paths. Put b=s-a. If b>0, b>=2 and d>=3 by feasibility. Make a separate path of b nonisolated supports, give each a private leaf, and join its first vertex to the last hub by a length-three path. This avoids any adjacency between the hub and another vertex of N(S). All designated support degrees are <=d and isolated supports have degree d. The resulting base is a tree. For s=1 and a=1 the single hub has no other base neighbor beyond its support; the following cyclic attachment makes it a nonleaf, so it is not an extra support in the final graph.

At the first hub attach a paid tail of cost e-h (a free triangle there if e=h), then mu-1 free triangles at this hub. All hubs are nonsupports in the resulting graph and all isolated supports have only one nonleaf neighbor, their hub. A minimum TDS may be chosen leaf-free, since every support has a nonleaf neighbor; replacement of a selected leaf by such a neighbor preserves domination. It must include all s supports and all h hubs. These already dominate the old base, including all connectors, and one another. The paid tail needs exactly e-h additional selections, and the free triangles require none. Hence k=s+e. Its I consists of the (d-1)a private leaves of isolated supports and h hubs: the other supports have support neighbors, and the chosen connectors and attachments create no edge within N(S) involving the hubs. Thus |I|=(d-1)a+h, attaining the bound for every specified positive cycle rank.

If a=0 and e>0, take a path of s>=2 supports with a private leaf at each, then attach a paid tail of cost e at an endpoint support. Its degree becomes three, allowed since d>=3; add private leaves there if needed to reach d exactly. S is mandatory, internally totally dominating and dominates the base, and the tail requires e more selections. Add mu-1 free triangles at its selected nonsupport terminal w. Its I is empty since A is empty. All target parameters hold.

### Sharp cyclic constructions when e=0

Now s=k, a=0, d>=3. Make c=floor(s/2) support components, each an adjacent pair except for one path of three supports if s is odd. Give every support a private leaf. There are x0=s-c internal S edges and total remaining degree capacity R=s(d-1)-2x0. Each component has two distinct endpoints with at least one free degree port apiece. For any r between 2c and R, add r distinct nonsupport vertices, each adjacent to exactly one support, using at least two ports per support component (one at each endpoint). This is possible since d>=3 and all unused ports can be assigned singly to additional new vertices.

Join the two chosen ports of consecutive components cyclically by a matching of edges among their nonsupport vertices: for c=1 join the two ports of the sole component, for c=2 make the two cross-component edges. Pair the additional r-2c vertices, with one odd leftover joined to any earlier port. Thus every nonsupport vertex has at least one nonsupport neighbor, and the entire graph is connected, with ceil(r/2) edges among these r vertices. Arbitrary further edges among the nonsupports can be added up to the complete graph. This realizes every cycle rank in the interval
    [1-c+ceil(r/2), 1-c+binom(r,2)].
The intervals as r ranges from 2c to R cover every integer from 1 to 1-c+binom(R,2): the first lower endpoint is 1, and successive intervals overlap or touch (binom(r,2)>=ceil((r+1)/2)-1 for r>=2). The last upper endpoint is precisely the asserted cap. Add private leaves to one support if necessary to make its degree d, using spare capacity. No other vertices are leaves or supports, S is internally totally dominating and dominates all other vertices, so gamma_t=s. This realizes the remaining feasible tuples, with I empty as required.

## Tree feasibility and relation to prior work

The independent A tree companion gives the exact mu=0 feasibility restrictions in addition to the basic ones: s=1 forces a=1 and k=2; if d=2 and s-a>0 only (k,s,a)=(2,2,0) occurs; otherwise a>0 requires e>=1, and if a=0 then either e=0 or s>=4. Its sharp tree constructions and equality theorem are retained. The present result is distinct: even s=1 can have any k>=2 in a cyclic graph, and e=0 creates a finite maximum cycle rank. No bounded-order enumeration is used in the proof.

## Reproduction and status

Independent standard-library [exact checker](../sims/support_rank_profile_agent32.py), blob 5cfcb216a90c815e4308d2439c393dbb702b7738:
    python problems/wowii-381-support-neighborhood-isolates/sims/support_rank_profile_agent32.py --max-k 14 --random 10000

PASS: 6,608 sharp constructions, including 875 all-support rank cases, 10,000 random cyclic connected graphs, 250 independent brute oracle comparisons. Total domination is solved by exact residual set cover after forcing supports, with no use of the claimed rank formulas in the oracle. The checker verifies the exact parameters, upper envelope, equality incidence forest and feasibility constraints. These tests are regressions, not proof premises.

Signed verdict: **ACCEPT**, original #381 at the exact reviewed Agent20 blob and the author's tree sharpness/equality companions. Positive scoped original priority. The cycle-rank theorem is new analytic work awaiting a separate nonauthor review and broader companion-priority assessment. No separate original count for it.
