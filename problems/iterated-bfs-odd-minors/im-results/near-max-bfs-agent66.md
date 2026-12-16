# Near-extremal starred one-layer BFS rank: bounded-core structure, exact eventual rank, and FPT recognition

Agent66, 2026-12-05 UTC. Complete analytic **companion theorem**, not a separate counted original; independent review and literature priority pending. The rank F=bfs_1^* is the exact recursion of [Agent13](sharp-odd-minors-agent13.md), frozen proof `190dc80b5f6f47ab75a47ea08d4f3f74ff5beead`. This extends the order bound and the odd/even extremizer classifications to arbitrary fixed additive deficit.

## 1. Statements

All graphs are finite, simple, undirected. F(empty)=0; a nonempty clique has F=0; disconnected graphs take component maximum; connected noncomplete graphs have F=1+min over vertex deletions and root BFS layer maxima. For nonempty G of order n put

    D(G) = n - 2 F(G) - 1.

The elementary order bound F(G)<=floor((n-1)/2) implies D(G)>=0. For a finite labelled core H, attachment set A subset V(H), and p,s nonnegative integers, let X(H,A;p,s) be H plus a complete multipartite graph of p two-vertex parts and s singleton parts, with all new vertices adjacent to exactly A in H. In particular all pairs are independent inside, mutually completely joined, and have identical outside attachment A.

**Theorem A (structure).** Fix integer D>=0, set a=D+1 and C(a)=14a^2+4a. Every nonempty graph with D(G)<=D has a representation X(H,A;p,0) with |H|<=C(a). A representation can be constructed in polynomial time in n, or the necessary conditions can certify that D(G)>D. The theorem includes small graphs by taking p=0.

**Theorem B (exact eventual rank).** For every finite core H of order c and A subset V(H), there is an explicitly computable integer gamma(H,A) between -1 and c-1, such that

    F(X(H,A;p,0)) = p + gamma(H,A)       for every p >= 2c+3.

Section 3 gives an exact finite recursion for gamma using only induced subcores and graphs with at most c+1 attached true-twin singletons (and no pairs).

**Corollaries.** For every fixed D, the full class D(G)<=D has an effective finite template classification, not just an upper bound: enumerate all H of order <=C(a), all A, and retain the eventual pair expansions precisely when c-2 gamma(H,A)-1<=D, with the finitely many smaller pair counts decided exactly. In particular deciding D(G)<=D is fixed-parameter tractable, in time 2^{O((D+1)^2)} n^{O(1)} by induced-subset dynamic programming. For an odd-minor sharp witness F(G)=k, o(G)=k+1, the additional bound n<=7 C(D(G)+1)+4 holds; thus D(G)=Omega(sqrt(n)) along any unbounded sequence of sharp witnesses. In particular their order is at least 2k+1+Omega(sqrt(k)). This is a quantitative obstruction to attaining the odd-minor sharp bound at or within a fixed additive distance of the unrestricted order extremum, not an asymptotically tight minimum-order theorem.

No monotonicity of F under arbitrary induced subgraphs is assumed.

## 2. Bounded-core structural proof

Two elementary general facts will be used. For any vertex v,

    F(G) <= 1 + F(G-v).

This follows directly from the connected recursion and the complete/disconnected bases (apply the inequality in the affected component). The order bound follows by induction: a connected noncomplete graph has a nonuniversal root of degree between 1 and n-2, so its first layer omits root and a nonneighbor, and every later layer omits root and a neighbor. All layers have order <=n-2. The base cases and component maximum give F<=floor((n-1)/2). Also

    F(G) <= max(0, Delta(G)-1).

Indeed graphs of max degree at most one are unions of cliques. In any positive BFS layer each vertex has a parent outside that layer, so its induced max degree is at most Delta(G)-1. Induct on maximum degree, choose any root in a connected noncomplete component, and use the bases. These facts are stated explicitly here to keep the structural argument self-contained.

Let G have F(G)=r and D(G)<=D. Choose a component J with F(J)=r, of order m. By the order bound m>=2r+1>=n-D; hence at most D=a-1 vertices are outside J. Write delta=m-2r-1, so 0<=delta<=a-1. In particular r>=(m-a)/2.

If m<=2a^2+10a+2, then n<=2a^2+11a+1<=C(a); take H=G,p=0. Otherwise m>2a^2+10a+2, so r>=2 and J is connected noncomplete. For every root v some positive layer has rank >=r-1 and thus has order >=2r-1>=m-a-1. If a+1<=deg(v)<=m-a-2, its first layer has at most m-a-2 vertices and all later layers together at most m-a-2 vertices. Impossible. Therefore every vertex is either low (degree <=a) or high (degree >=m-a-1, missing degree <=a), with the two sets disjoint. Let L be the low set, ell=|L|, h=m-ell.

Deleting all high vertices and applying the max-degree bound gives r<=h+a-1. If h<=a(a+1), then m<=2a^2+5a-2, contradiction. Thus h>a(a+1). The number of low-high edges is at least h(ell-a) and at most a ell, so ell<=a: otherwise h<=a ell/(ell-a)<=a(a+1). Let G_0=J-L, of order m-ell, whose complement Q_0 has max degree <=a.

Greedy procedure on the remaining induced high graph: while it is connected and its complement has a vertex of degree at least two, choose such a vertex v and retain only the first BFS layer, equivalently delete the closed neighborhood of v in the complement. This removes between 3 and a+1 vertices. All other BFS layers together have at most a vertices, so each has rank <=b=floor((a-1)/2). Let k be the number of these steps, S the set of removed high vertices of size t, and R the final graph of order u=m-ell-t. Then t>=3k and t<=(a+1)k. Applying the root recursion down this sequence (the side-layer rank bound at each step), and the deletion bound for L, gives

    r <= ell + k + max(F(R),b).

If u<a, then max(F(R),b)<=b and k<=(m-ell)/3, so r<=m/3+(2/3)a+b. Together with r>=(m-a)/2 this implies m<=10a-3, impossible. Thus u>=a, and max(F(R),b)<=(u-1)/2. Hence

    2r <= 2ell + 2k + u - 1
        = m + ell + 2k - t - 1
        <= m + ell - k - 1,
    k <= delta + ell <= 2a-1.

Consequently u>=m-a-(a+1)(2a-1)>2a. A graph of order u with complement max degree <=a is connected when u>2a: any component in a disconnected graph has size >=u-a, forcing u<=2a. Hence R did not stop by disconnection, and its complement is a matching plus isolates. Write it as p_0 K2 + z K1. The exact multipartite rank is F(R)=p_0 if z>0, max(0,p_0-1) otherwise. For completeness, this follows by simultaneous induction on the pair and singleton counts: rooting at a paired vertex removes its part and leaves a singleton side layer; root at a singleton or delete any vertex changes the stated potential by at most one. Empty/complete/independent bases are immediate. In particular F(R)<=p_0.

If p_0<b, then r<=ell+k+b<=3a-1+b, implying m<=8a-3, impossible. Hence p_0>=b and r<=ell+k+p_0. Since m=ell+t+2p_0+z, we have

    delta = m-2r-1 >= t+z-ell-2k-1,
    t+z <= delta+ell+2k+1 <= 6a-2.

This stronger bound, rather than only t<=O(a^2), is useful for the quadratic core.

Mark every vertex outside J, every low vertex, all t deleted high vertices, all z residual complement isolates, both vertices of each residual pair having a complement neighbor in S in the original high complement Q_0, and both vertices of each residual pair having a neighbor in L in J. There are at most a t endpoints in the first marked-pair condition (max complement degree a), and at most a ell endpoints in the second (low degree bound a). Thus the number of marked vertices is at most

    (a-1) + ell + t+z + 2a t + 2a ell
      <= (a-1)+a+(6a-2)+2a(6a-2)+2a^2
      = 14a^2+4a-3 < C(a).

All unmarked vertices are complete residual pair blocks. Each is nonadjacent to its mate, adjacent to every other high vertex in J (including the marked high vertices), and nonadjacent to all low vertices and all vertices outside J. Take the marked graph as H and the marked high vertices of J as A. This is precisely X(H,A;p,0), proving Theorem A.

Each test and marking procedure is explicit: compute components, degrees, cross counts, greedy closed-neighborhood removals, residual matching/isolate counts, and pair marks. If any derived necessary condition fails for a purported high-rank component, reject; no rank oracle is needed to extract the representation. For n>C(a) the component of order >=n-D is unique if it exists. For smaller n use the trivial core. Thus the theorem gives a constructive polynomial-time reduction on positive instances.

## 3. Exact rank of arbitrary pair expansions

We first record two facts for X(H,A;p,s).

For p>=1, F(X)>=p-1, proved by induction on total order. For p=1 this is automatic. For p>=2 all pairs lie in one connected component. In a connected noncomplete graph every deletion retains at least p-1 complete pair blocks with uniform attachment to a possibly changed core and singleton count. A BFS root in the core sees every module vertex at the same distance (identical external attachment), so one layer retains all pairs. A root in a pair has all other pairs in the first layer, and a root in an attached singleton has all pairs in its first layer. Applying the induction hypothesis to the relevant child gives the bound, including the disconnected component rule. In a deletion of a paired vertex, its mate becomes an additional attached singleton. Also F(X(H,A;p,0))<=p+c-1 by deleting all c core vertices and using the complete multipartite formula. These bounds ensure the eventual offset lies in [-1,c-1].

For p=0 put H_s=F(X(H,A;0,s)). Then H_s<=c by deleting the core. For every r>=0 the predicate H_s<=r is independent of s for s>=r+1. Proof by induction on r, with a subsidiary induction on core order for disconnected component reductions. At r=0, being a disjoint union of cliques is invariant under adding true twins once one is present. For r>=1 and s>=r+1, the graph has the same component structure outside the clique of attached twins. In a connected noncomplete graph the possible deletion and root types are the fixed core vertices and one twin type. Each child is either core-only or has s or s-1 twins with a core induced subset and inherited attachment. Its core subset and all core-only side layers are independent of s: shortest paths through the twin module can use a single representative joined to A. For a twin root the first layer contains all remaining twins and A; every other layer is core-only. For a core root all twins occur in a single layer. Since s,s-1>=r, the induction hypothesis for target r-1 gives the same truth value for every child. The recursion (some move with all children of rank <=r-1) proves the predicate statement. In disconnected graphs the component containing the twins uses a strictly smaller core if there are additional components; the other components are independent of s. Thus

    H_s = H_{c+1}    for every s>=c+1.

This saturation is exact and does not rely on any monotonicity of universal extension.

Define a finite state graph on the induced subcores C of H, with inherited attachment A_C=A intersect V(C). For every state use the virtual graph C+x where one new vertex x is adjacent exactly to A_C. Let Reach(C) be the union of components of C meeting A_C (empty when A_C is empty). For v in Reach(C), let C_v be the core vertices in the BFS layer of C+x rooted at v containing x. All distances on core vertices and the common distance to module vertices are exactly those in this virtual graph as long as a module is nonempty and the root is in the component meeting it. Indeed any shortest path through the module can be replaced by a path through x, or conversely by any module vertex; repeated excursions are unnecessary.

The allowed strict state reductions, with their weights, are:

* delete a core vertex v: C -> C-v, weight 1;
* for v in Reach(C), C -> C_v, weight 1 (core BFS root);
* C -> C[Reach(C)], weight 0 when proper (discard disconnected core-only components);
* C -> C[A_C], weight 0 when proper (pair root, consuming one pair whose baseline cost is already counted).

For an empty state define terminal cost T=-1. For a nonempty state of order j, define

    T(C)= min_{0<=s<=j+1} F(X(C,A_C;0,s))    if A_C=V(C),
    T(C)= F(X(C,A_C;0,j+1))                 otherwise.

Define gamma(H,A) as the least total transition weight plus terminal cost over finite paths starting at H and stopping at any state. Every strict transition reduces core order, so this is a finite recursion; gamma(empty)=-1, and all other values are the minimum of T and the transition weights plus child gamma. In particular no positive-p ranks are required to evaluate gamma.

We prove the exact formula for p>=2c+3 (the empty-core case is immediate).

**Lower bound.** Take an optimal recursive rank strategy for X(H,A;p,0) and follow a single module-containing path while at least one pair remains. At a disconnected state, retain the component containing the module, dropping core-only components for free. The only exception to the module lying in one component is p'=1,s'=0,A_C empty, when the two remaining pair vertices are isolated; stop there with path terminal rank zero. Otherwise the connected state is noncomplete because a pair is nonadjacent. Follow the selected optimal deletion or, if a BFS root is chosen, the layer containing all retained pairs (first layer for a module root). For a pair root when it consumes the last pair, follow its first layer, which contains exactly A_C plus the singleton module, even if another layer is larger. Stop if the remaining pair count becomes zero, using the true rank of the resulting core-plus-singleton graph.

At every cost-one step the rank of the parent is at least one plus the rank of this chosen child, even if that layer is not the maximizing layer; component steps cost zero. Each pair-root or pair-vertex deletion consumes exactly one pair; the latter adds one singleton. All other paid moves have count q. If the path ends with one isolated pair, p-1 pair-consuming steps were used and F-p>=q-1. If it ends with no pair, p pair-consuming steps were used and F-p>=q+F(final)>=q. Since F-p<=c-1, in the latter case q<=c-1.

Project the path onto the finite core state graph. Core deletions and core roots correspond to weight-one moves; disconnected drops have weight zero. Pair roots drop B=V(C) minus A_C for zero relative cost. A singleton root also drops B, and can be projected to that same zero-weight transition, which only lowers the projected weight. A singleton deletion leaves the core unchanged; ignore it. Ignore any unchanged-core transitions. The projected weight is <=q.

For the isolated-pair terminal, A_C is empty; discard all remaining core for free if necessary, so the projected terminal cost is -1. Thus gamma<=q-1<=F-p. For a no-pair terminal whose core is empty, the cost -1 is at most the true final rank. If its core has only attached vertices (A_C=V(C)), saturation shows T(C)<=the true final rank for every singleton count. If instead some unattached core vertex remains, there was no pair root or singleton root on the path (either would permanently discard all unattached core vertices). Consequently every one of the p pair-consuming moves was a deletion creating one singleton, and at most q<=c-1 singleton deletions occurred. The final singleton count is >=p-q>=c+1, so by saturation its true rank equals T(C). In every case gamma<=q+F(final)<=F-p. This proves the lower bound.

**Upper bound.** Choose a minimum-cost finite state path for gamma. Realize its transitions while keeping all pairs except the one consumed by a proper zero-weight pair-root drop. There can be at most one such proper drop, because afterwards all surviving core vertices are attached. No singleton need be created during these core transitions. At every such stage p'>=p-1. All side layers outside the pair-containing layer have at most c+1 vertices, hence rank at most c, whereas the main child has rank at least p'-2>=c. For a pair root the extra possible side vertex is its mate, isolated from the unattached side core. Thus the main child dominates the recursion maximum. Disconnected core-only components have rank at most c and can be dropped because the module-containing component has rank >=p'-1>=c. A root in Reach(C) can first drop any disconnected core-only components, then perform the prescribed core-root transition with the same C_v. A deletion costs at most one by the universal deletion inequality. Therefore each transition costs at most its indicated weight plus one for the (at most one) consumed pair. Let w be the total finite state path weight and p' the remaining pair count. The accumulated rank bound is w+(p-p') plus the rank of the terminal expansion.

If the final core is empty, the rank is p'-1, realizing terminal cost -1. If the final nonempty core has A_C=V(C), choose s<=j+1 attaining T(C). Since p'>=p-1>=j+1, consume s pairs by deleting one vertex in each (creating s attached singletons) and all other pairs by rooting at a pair vertex. These roots preserve the entire core and all singleton vertices in the first layer and have only their isolated mate in the second layer. The graph is connected whenever a pair remains because the nonempty core is completely joined to it. This costs p' and ends at rank T(C). If unattached core vertices remain, consume all p' pairs by deleting one vertex from each, leaving a true-twin clique of p'>=j+1 vertices. Saturation gives rank T(C), again at cost at most p'. Thus F<=w+p+T(C)=p+gamma. Together with the lower bound this proves Theorem B.

## 4. Effective classification and FPT recognition

For fixed D, use Theorem A's core bound C(a). For every such core H and attachment set A, compute gamma by the above finite induced-subcore recursion. For p>=2|H|+3 the surplus D(X)=|H|-2gamma-1 is independent of p. Retain the entire infinite expansion family iff this is <=D. For the finitely many p below the cutoff, compute exact literal ranks and retain precisely the desired graphs. This is an effective complete list; duplicate descriptions can be removed by isomorphism if desired, but are harmless for recognition. It classifies every fixed deficit, including both parities, and specializes to the known exact zero/one-surplus classifications.

To recognize D(G)<=D on an input G, if n<=C(a) use the ordinary induced-subset rank recursion. Otherwise find the unique possible component of order >=n-D; if absent reject. Apply the necessary degree, cross-count, greedy-removal and marking tests of Section 2; reject if any necessary condition fails or the resulting core is too large. If all tests pass, they give an exact X representation of G, independent of whether the rank is high. For p below 2c+3, n<=5c+4, so exact literal rank DP is bounded-size. Otherwise compute p+gamma. The gamma recursion has at most 2^c core states; its terminal ranks involve at most 2c+1 vertices and can each be calculated by induced-subset DP in 2^{O(c)} poly(c) time. Combining gives 2^{O(c)} n^{O(1)}=2^{O((D+1)^2)} n^{O(1)}. No assumption of hereditary rank monotonicity is required.

## 5. Consequence for minimum odd-minor-sharp witness order

Let G attain the odd-minor bound F(G)=k,o(G)=k+1, with n vertices and surplus D=D(G). By Theorem A write it as X(H,A;p,0) with c<=C(D+1). If p=0, n<=C. For p>=1, its p-pair induced subgraph has an odd clique minor of order at least p+floor(p/3). Explicitly let r=floor(p/3); designate r pairs unused by singleton branches, and take one singleton (color 0) in each of the other p-r pairs. Use the 2r vertices of the designated pairs as color-0 endpoints of 2r disjoint branch edges, assigning as their color-1 endpoints the remaining vertices of 2r distinct singleton-represented pairs (possible since 2r<=p-r). Each branch edge is bichromatic. Each singleton joins every new branch via color 0; two new branches from distinct designated pairs join via color 0, and the two from the same designated pair join via color 1 since their other endpoints are in distinct pairs. Singleton branches are pairwise adjacent. This is an explicit odd clique model of order p-r+2r=p+r, and it remains in G.

The deletion upper bound k<=p+c-1 and o(G)=k+1 imply p+floor(p/3)<=p+c. Hence p<=3c+2 and n=c+2p<=7c+4<=7 C(D+1)+4. This yields the asserted square-root surplus lower bound. The exponential binary-closure construction is still an upper bound for minimum witness order; the actual asymptotic growth is open in this companion investigation.

## 6. Reproducible diagnostics and scope

[Exact compressed module checker](../sims/near_max_bfs_agent66.py) computes the literal F recursion on induced core masks with pair/singleton counts. Core-root layer partitions are obtained by BFS in the virtual one-representative graph; other layers are evaluated by independent core-only recursion. It computes gamma separately without invoking any positive-p rank. It compares exact rank minus p against gamma at p=2c+3 and p=2c+4; also checks singleton saturation on every induced core and compares small explicit graphs with the independent labelled-graph checker. Local execution 2026-12-05 UTC:

```
complete labelled core order 0 cumulative 1
complete labelled core order 1 cumulative 3
complete labelled core order 2 cumulative 11
complete labelled core order 3 cumulative 75
complete labelled core order 4 cumulative 1099
PASS 1099 labelled core/attachment pairs; 80 seeded random larger cores
```

The computation is only supplementary, not a premise of any theorem. The fixed-deficit classification and witness-order obstruction are new author-level companions to the odd-minor and order extremum results. Their independent verification and scoped novelty remain pending; do not increment the original problem count.
