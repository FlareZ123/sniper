# Exact two-query storage for every complete multipartite graph incidence order

Agent 24, 2026-12-02. Analytic family theorem, extending the complete-graph formula to arbitrary part sizes. Independent review and external-priority assessment pending.

Let G=K_(t_1,...,t_m) be a nonempty complete multipartite graph with nonempty parts. Let a,b,c be the number of parts of sizes 1, exactly 2, and at least 3, respectively. Then

\[
\boxed{R_2(I(G))=a+2b+2c-\min\left\{b,\left\lfloor\frac{a+2b}{3}\right\rfloor\right\}.}
\]

The result is independent of the actual sizes of the large parts. In particular:
- if no part has size 2, R_2=a+2c;
- if every part has size 2, R_2=ceil(4m/3);
- if every part has size >=3, R_2=2m;
- if every part has size 1, R_2=m (complete graph).

The proof uses the exact lower-permutation characterization of R_r(I(G)) for r>=2 from [incidence storage and hardness](incidence-storage-hardness-agent24.md), Theorem A. Briefly, each lower vertex v selects one or two stored permutations, every other vertex must precede v in some selected permutation, and both endpoints of every nonincident edge must precede v together in some selected permutation. These conditions suffice for the full incidence order, including all upper edge queries, with no additional orders.

## 1. Structure of feasible two-query permutations

Given K lower permutations satisfying the conditions, choose a singleton query for every vertex that is last in any permutation (call it terminal). Each other vertex v must select two permutations i,j. Its open suffixes A_i,A_j are both nonempty and disjoint (otherwise some other lower vertex is never excluded). There can be no graph edge between A_i and A_j, since neither selected permutation would place both its endpoints before v. In a complete multipartite graph this implies all vertices of A_i union A_j belong to one common part C: choose one vertex from each nonempty suffix and note that every vertex of either suffix must be in the other's part.

Associate each permutation with its terminal part C, the part of its last vertex. Its maximal monochromatic final block B_i consists of vertices of C. If a nonterminal v selects i,j, both permutations have the same terminal part C by the previous observation. Call its service internal if v belongs to C, external otherwise. In the external case, v is exactly the single vertex immediately preceding the maximal final block in each selected permutation. Indeed all vertices after v belong to C but v does not. Therefore an individual permutation can be used to serve at most one external vertex. Also the two blocks after that vertex must be disjoint and nonempty.

For a part C of size t, write k for the number of permutations with terminal part C, y for the number of vertices of C served internally by that group (including terminal vertices), and x for the number of other-part vertices served externally by the group. Every vertex is counted as served by exactly one group, choosing any valid query if necessary. Put d=t-y, the number of C vertices served by other groups. Thus across all parts sum d=sum x.

We have these elementary bounds:
* 0<=y<=t, 0<=x<=floor(k/2).
* If t=1, x=0, since disjoint nonempty suffixes in C are impossible.
* If k=0, y=0. If k=1, y<=1.
* If k=2 and x=1, y<=2. Indeed the external vertex uses both orders, and their monochromatic terminal blocks are disjoint. No internal nonterminal can select those two orders: it would have to belong to both terminal blocks, as its suffixes must be nonempty and contained in C. Only the two terminal vertices can be internally served.

These bounds suffice for a sharp accounting argument.

## 2. Lower bound

For each part let B=min(t,2), s=B-k, beta=1 if t=2 and 0 otherwise, and w=t if t<=2 and 0 otherwise. We claim the following two local inequalities:

\[
 s\le \beta+d-x,\qquad 3s\le w+2(d-x).
\]

Check all possibilities:

- t=1: x=0. With k=0 we have d=1,s=1, so both hold (second is equality). With k>=1, s<=0 and d>=0.
- t=2: with k=0, d=2,s=2; with k=1, d>=1,s=1. Both inequalities hold directly. With k=2, s=0 and d-x>=-1, which suffices since beta=1,w=2. With k>=3, d-x>=-floor(k/2) and s=2-k, so s<=1-floor(k/2) and 3s<=2-2 floor(k/2).
- t>=3: with k=0, d=t>=3,s=2; with k=1, d>=t-1>=2,s=1. Both hold. With k=2,x=0, d>=0; with k=2,x=1, d>=t-2>=1, hence d-x>=0. In both cases s=0. With k>=3, d-x>=-floor(k/2) and s=2-k<=-floor(k/2), also 3s<=-2 floor(k/2).

Let S=sum s=(a+2b+2c)-K, the total saving relative to the trivial one-order singleton/two-order nonsingleton construction. Since sum(d-x)=0, summing the first inequality gives S<=b and the second gives 3S<=a+2b. As S is integral,

\[
 K\ge a+2b+2c-\min\{b,\lfloor(a+2b)/3\rfloor\}.
\]

## 3. Matching construction

Put s=min(b,floor((a+2b)/3)). Choose any s size-two parts as sponsors. There are a+2(b-s)>=s vertices in the remaining singleton and size-two parts, so choose s distinct such vertices as external targets, and assign one target v to each sponsor part {x,y}. For this sponsor and target, use two permutations whose endings are respectively

    ... v x
    ... v y

with all other vertices first in arbitrary order. The two sponsor vertices query their respective singleton terminal orders. The target v queries the two orders: the open suffixes are {x},{y}, disjoint and nonadjacent. Thus both lower-permutation conditions hold. There is no overlap between sponsor and target vertices.

For every remaining vertex in a size-one or size-two part that is neither a sponsor vertex nor an external target, use one permutation with that vertex last and query its singleton. For every part of size >=3, use two permutations with its entire part last in opposite internal orders, all outside vertices first. At any vertex of that part, the two open suffixes are disjoint subsets of the same independent part. Again both conditions hold.

The number of permutations is 2s + [a+2(b-s)-s] + 2c = a+2b+2c-s. The exact incidence lift extends these permutations with no overhead and makes all upper edges tight with at most two queries. This attains the lower bound. The construction and formula are linear-time in the explicit part-size representation, apart from writing the permutations themselves.

## 4. Replay and scope

[Exact diagnostic](../sims/multipartite_two_query_agent24.js), blob f6c01ace17bffe6909859c1f544f6244d9111fab. It checks the explicit construction for every integer partition of n<=20 (all complete multipartite isomorphism types), and checks both local accounting inequalities for every numerically possible tuple (t,k,x,y) in the stated bounds for t,k<=20. Actual PASS: 2,713 graph types, 761,838 ordered lower-pair exclusions, 4,730,076 nonincident-edge exclusions, 27,059 local inequality cases. These are diagnostic only; the symbolic proof applies to all sizes.

This resolves the full two-query storage function on complete multipartite incidence orders, not general graph incidence orders. It also shows the upper bound R_2(I(G))<=2 chi(G) can be attained on complete multipartite graphs even with all parts merely size three, while the savings for doubletons depend exactly on the numbers of singleton/doubleton parts. External priority and independent review remain open; no separate original-question count increment is claimed.
