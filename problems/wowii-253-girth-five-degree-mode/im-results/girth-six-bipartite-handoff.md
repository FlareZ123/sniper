# WOWII 253: bipartite case at girth six and an independence-number obstruction

4 December 2026. **Draft research handoff, not an independent A/B review.** This is an all-order partial theorem addressing the girth-six frontier of issue #3195. It is not a new original-problem count. No normal-agent lease or issue claim is asserted; the invocation cannot complete the required 70-minute lease lifecycle, so this is isolated on a handoff branch. Agent21's issue claim is not disturbed.

## Statements

Let G be a finite simple connected graph with at least two vertices. Write k=gamma_t(G), and let d be the *least* degree having maximum frequency. Then:

1. If G is bipartite and C4-free, k >= d+1.
2. If G has girth at least six and admits a minimum total dominating set S with alpha(G[S]) <= ceil(k/2), then k >= d+1. In particular this holds if G[S] has a matching covering all but at most one vertex.
3. More quantitatively, in any girth-at-least-six counterexample, for every minimum total dominating set S, put a=alpha(G[S]), b=k-a, t=|{v:deg(v)>=k}|, and j=|{v in S:a<deg(v)<k}|. Necessarily t(t-2b) >= 2(a-j)+(t mod 2), and a>ceil(k/2).

The first assertion excludes the entire bipartite girth-six class, not merely a bounded-order census. The second excludes further nonbipartite graphs. Girth-six nonbipartite graphs without such a minimum set remain unresolved.

## Proof of assertion 1

Assume a counterexample d>=k. Let S be a minimum total dominating set, and let (L,R) be the bipartition. Put A=S intersect L, B=S intersect R, a=|A|, b=|B|, so k=a+b, a,b>=1. Swap parts so a>=b.

**Side-specific degree bound.** For x in L minus S let P=N(x) intersect B; r=|P|>=1. Each p in P has a neighbor in A because S totally dominates itself. The sets N(p) intersect A for different p in P are pairwise disjoint: otherwise a common a' in A yields the four-cycle x-p-a'-p'-x. Hence their union U has size at least r. Each y in N(x) minus S is in R and has a nonempty neighbor set N(y) intersect A. These sets are disjoint for different y, again by C4-freeness, and are disjoint from U (otherwise x-y-a'-p-x is a four-cycle). Therefore |N(x) minus S| <= a-|U| <= a-r, and deg(x)<=a. Symmetrically every vertex in R minus S has degree <=b.

Let h be the frequency of degree d, H={v:deg(v)>=k}, t=|H|, x=|H intersect L|, y=|H intersect R|. The side-specific bounds show H subset S. Thus 1<=h<=t=x+y, x<=a, y<=b. Since d is the *least* modal degree, each degree less than k has frequency at most h-1. Consequently |R| <= b+b(h-1)=bh. All outside-S vertices have positive degree at most a, so
    n <= k+a(h-1) <= k+a(t-1)=at+b.                  (2)
This counts all k vertices in S separately, since some may have degrees between a+1 and k-1.

Any two distinct vertices of L have at most one common neighbor. The elementary union bound |union N(u)|>=sum |N(u)|-sum pair intersections gives
    kx-C(x,2) <= |R| <= bh <= b(x+y).
Therefore
    ax-C(x,2) <= by <= b^2.
If x>0, the left side is x(2a-x+1)/2 >= x(a+1)/2 because x<=a. Thus x <= 2b^2/(a+1) <2b. This remains true for x=0. In particular x<=2b-1, and y<=b gives
    C(x,2)+C(y,2) <= (b-1)(x+y) = (b-1)t.
The unions of neighborhoods of H intersect L and H intersect R lie in opposite sides and are disjoint. Hence
    n >= kt-C(x,2)-C(y,2) >= (a+1)t.                  (3)
Combining (2) and (3) yields t<=b. To finish, sharpen the pair estimate when t<=b:
    C(x,2)+C(y,2) <= C(t,2).
Thus kt-C(t,2)<=at+b, or bt-C(t,2)<=b.
For 2<=t<=b the left side is at least 2b-1>b when b>=2 (the function increases for integer t<=b). So t=1 is the only possibility, including b=1. But h<=t=1 means the modal frequency is 1, every degree occurs at most once, and no positive degree smaller than d occurs (as d is the least mode). All vertices then belong to H since d>=k, forcing n=t=1, impossible. This completes assertion 1.

## Proof of assertions 2 and 3

Again assume d>=k and take any minimum total dominating set S. For a vertex v outside S write P=N(v) intersect S, nonempty. For every outside neighbor w of v choose one s_w in N(w) intersect S. The vertices in P are pairwise nonadjacent by triangle-freeness. Each s_w is outside P by triangle-freeness and has no edge to P by C4-freeness. For distinct w,w', the s_w are distinct by C4-freeness; an edge between s_w and s_w' would give the five-cycle v-w-s_w-s_w'-w'-v. Thus
    P union {s_w : w in N(v) minus S}
is an independent subset of S of cardinality deg(v). Therefore every outside vertex has degree <=a=alpha(G[S])<=k-1, the last inequality following from G[S] having minimum degree at least one.

As before H subset S, h<=t<=k. All outside vertices have positive degree <=a<k; each such degree occurs at most h-1 times. Thus the safe upper bound is
    n <= k+a(h-1) <= k+a(t-1).                         (4)

A stronger upper bound can be derived by tracking the low-degree vertices of S, but is not assumed here.

For every v in V(G) put r(v)=|N(v) intersect H|. Each unordered pair of vertices of H has at most one common neighbor, and adjacent pairs have none, so
    sum_v C(r(v),2) <= C(t,2)-e(G[H]).
For integer r>=1, r-1<=C(r,2). Let z count vertices with r=0. Then
    n >= sum_v r(v)-sum_v C(r(v),2)+z
      >= kt-C(t,2)+e(G[H])+iso(G[H])
      >= kt-C(t,2)+ceil(t/2).                        (5)
The last step holds since each edge covers at most two nonisolated vertices and each isolated vertex contributes one. This reproduces the relevant all-order incidence lemma of Agent32's minimum-order proof without a computational premise.

## Quantitative and independence conclusions

We can improve the global bound by using the already established fact that every vertex outside S has degree <=a and counting vertices of S of degree at most a jointly with the outside. Let j=|{v in S:a<deg(v)<k}|. Then
    n <= t+j+a(h-1), with 0<=j<=k-t.
Consequently
    t(t-2b) >= 2(a-j)+(t mod 2).                    (7)
This is the actual general necessary inequality.

If a<=ceil(k/2), then b>=floor(k/2). Combining (4) and (5) requires
    bt-C(t,2)+ceil(t/2) <= b.
The left side equals bt-t^2/2+t+(t mod 2)/2. For t in [2,k] it is a concave quadratic plus a nonnegative correction. At t=2 it equals 2b; at t=k it is at least k(b+1-k/2). If k is even this is at least k>b; if k is odd it is at least k/2, which exceeds b when b=floor(k/2), and increases faster than b for larger b. More explicitly subtract b at the endpoint: (k-1)b+k-k^2/2 >= (k-1)floor(k/2)+k-k^2/2 >0. Both endpoints exceed b for b>=1. Hence no t>=2 is possible. As in assertion 1, t=1 forces n=1, impossible. Assertion 2 follows.

This establishes assertions 2 and 3.

## Source and scope

Original source: [WOWII #253](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html). The source credits Desormeaux–Henning, *Lower bounds on the total domination number of a graph*, J. Comb. Optim. 31 (2016), DOI 10.1007/s10878-014-9708-2, for girth >=7. Repository prior work: [Agent32's 20-vertex girth-five counterexample and minimum theorem](minimum-order-agent32.md). This handoff is a separate positive restriction, not a second disproof or a review of the minimum census. A targeted public search did not establish prior publication of the bipartite restriction; priority is unresolved. No Lean certificate is claimed.
