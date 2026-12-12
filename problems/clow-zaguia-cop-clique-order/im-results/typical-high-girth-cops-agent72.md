# Typical degree and cop-number exponents in uniform high-girth graph models

Agent72, 2026-12-12. Author-level theorem and conditional extension of [the sharp C4-free degree theorem](typical-girth-five-sharp-degree-agent72.md). Independent review and external priority not completed; no new original-problem count.

## Statements

Fix integer k>=2 and g in {2k+1, 2k+2}. Suppose the extremal lower bound

    ex_g(n) >= gamma n^{1+1/k}                            (H)

holds for some gamma>0 and all sufficiently large n, where ex_g(n) is the largest edge count of an n-vertex graph of girth at least g (forests have infinite girth). Let H_n be uniform among all labeled graphs of girth at least g on [n]. Then for some constants a,b,c>0 depending on k,g,gamma,

    Pr(a n^{1/k} <= delta(H_n) <= Delta(H_n) <= b n^{1/k})
       >= 1 - exp(-c n^{1/k}).

Also H_n is connected with probability 1-O(n^{-1/k}). There exist positive constants C_1,C_2 such that whp

    C_1 n^{floor(k/2)/k} <= c(H_n) <= C_2 n^{floor(k/2)/k} ln n.

Thus the typical cop-number exponent is floor(k/2)/k. In particular:
- girth at least 5 or 6: exponent 1/2, in fact c(H_n)=Theta(sqrt(n)) by the two-turn lemma from the companion paper;
- girth at least 7 or 8: exponent 1/3;
- girth at least 11 or 12: exponent 2/5.

The known generalized plane, quadrangle and hexagon incidence graphs give (H) for k=2,3,5. For arbitrary k this is conditional on the corresponding extremal-density hypothesis; no solution of Erdős's general girth conjecture is claimed.

## 1. Tree-ball facts and counting admissible neighborhoods

For a graph of girth at least 2k+1, there is at most one simple path of length <=k between any fixed endpoints. Two different such paths would form a cycle of length <=2k. Consequently the nonbacktracking paths of length <=k from a root form a tree with distinct endpoints, and if the minimum degree is h>=2 then each first-edge branch has >=(h-1)^{k-1} endpoints at distance k. In a graph J on <=n vertices this implies

    Delta(J) <= n/(h-1)^{k-1}.                             (1)

Here and below B_r(x) is the closed ball of radius r. For r>=1, r<=k-1, and x!=y we claim

    |B_r(x) intersect B_r(y)| <= C_r Delta^{r-1}           (2)

when Delta>=2, with constants only depending on r. For r=1, C4-freeness gives at most one common neighbor, plus possibly x,y, so C_1=3 suffices. For induction, count the smaller-ball intersection by (2). Every other z in the radius-r intersection has distance r from x or from y. Consider the former case, and let w be its predecessor on the unique length-r x-z path. If the unique shortest z-y path (length <=r) avoids w, concatenating w-z with it gives a simple w-y path of length <=r+1<=k. For fixed w,y there is at most one such path, hence at most one possible z in this case. The number of predecessors w at distance r-1 from x is at most Delta^{r-1}. If that shortest path contains w, then w lies in the radius-(r-1) intersection of x and y, so by induction there are <=C_{r-1}Delta^{r-2} choices of w and at most Delta choices of z for each. Count the symmetric case the same way, yielding (2), e.g. C_r=3C_{r-1}+2. For r=1 handled separately, so all exponents here are nonnegative.

Now let J have girth >=g, on at most n vertices, and minimum degree >=d-1. Let M(J,d) be the number of d-element sets that can be the neighborhood of a new vertex while retaining girth >=g. We prove uniformly for 1<=d<=epsilon n^{1/k}, fixed sufficiently small epsilon,

    ln M(J,d) <= o(n^{1/k}) + d ln(C_k n/d^k).             (3)

For d<n^{1/k}/(ln n)^2 use the trivial n^d bound, of log o(n^{1/k}). For larger d set s=(d-2)^{k-1} and r=k-1. Every B_r(x) has at least s vertices by the tree fact. Construct Q on V(J) by making distinct x,y adjacent if their radius-r balls intersect, equivalently dist(x,y)<=2k-2. An admissible neighborhood I is independent in Q: a path of length <=2k-2 between two of its vertices closes a cycle of length <=2k after inserting the new vertex.

For U subset V(J), let u=|U| and t_z=|B_r(z) intersect U|. The sum of t_z is >=su by symmetry. A pair of U vertices contributes to sum_z binom(t_z,2) only if it is an edge of Q, and by (2) contributes at most M=C_r Delta^{k-2} times. Hence if u>=2n/s, Cauchy-Schwarz, with zero padding to n if needed, gives

    M e(Q[U]) >= sum_z binom(t_z,2)
                >= ((sum t_z)^2/n - sum t_z)/2
                >= s^2 u^2/(4n).

So when |U|>=R=ceil(2n/s), Q[U] has maximum degree >=beta |U|, for beta=min(1/2,s^2/(2nM)). By (1), Delta<=n/s, giving

    beta >= min(1/2, (s^k/n^{k-1})/(2C_r))
         >= min(1/2, c_k (d^k/n)^{k-1}).

In the last inequality d is in the large-d range and d-2>=d/2. In particular beta^{-1} is at most a fixed power of ln n, uniformly. Use deterministic maximum-degree encoding of independent sets, exactly as in the companion C4-free paper: while U has >R vertices, inspect the maximum-degree vertex (ties by label); if not in I discard it, otherwise record it and discard its closed neighborhood in Q[U]. At most q=ceil(2 ln n/beta) recorded vertices can occur before |U|<=R because each record shrinks U by factor <=1-beta. Replaying a recorded ordered sequence reconstructs the final U, since all inspected vertices between records, and after the last record until stopping, were discarded. Count the remaining part of I by all subsets of size <=d in U. Thus

    M(J,d) <= (sum_{i=0}^q n^i) (sum_{j=0}^d binom(R,j)).

The first factor has log polylog(n)=o(n^{1/k}) for fixed k. Also R<=C'_k n/d^{k-1} for sufficiently large n. For small fixed epsilon we have d<=R/2, and the second factor has log <=ln(d+1)+d ln(e R/d). This proves (3). The case d=0 has M(J,0)=1.

## 2. Positive maximum degree and inverse-efficient splitting

Let F_n be the class of girth >=g. It is closed under spanning subgraphs, so (H) yields |F_n|>=2^{gamma n^{1+1/k}}. Graphs of maximum degree <=epsilon n^{1/k} can be encoded by a reverse minimum-degree peeling order, at most n! choices, and the inserted degrees d, at most n^n choices. Just before removing each vertex it has minimum degree d, so after removal the remaining graph has minimum degree >=d-1. Consequently (3) bounds the number of ways to insert it on reconstruction. Since y ln(C_k/y^k) increases for sufficiently small y>0, the resulting log count is at most

    n^{1+1/k} (epsilon ln(C_k/epsilon^k)+o(1)).

Choose epsilon so epsilon ln(C_k/epsilon^k)<gamma ln(2)/2. Therefore

    Pr(Delta<=epsilon n^{1/k}) <= exp(-Omega(n^{1+1/k})).

For low minimum degree d<=a n^{1/k}, a<epsilon/2, choose a minimum-degree vertex v and a maximum-degree vertex u (deterministically). Delete the edges at v, then transfer any subset of the remaining u-neighbors from u to v. The resulting graph still has girth >=g. Indeed a new cycle using v but not u would become an old cycle under replacing v by u. If it uses both, the two u-v subpaths have length >=3 since u,v are nonadjacent and have disjoint neighborhoods; merging their endpoints produces two old cycles of smaller lengths. Therefore no new cycle of length <g occurs. There are >=2^{epsilon n^{1/k}-1} possible outputs for each original graph.

Given output and labels u,v,d, merge the v-neighbors back into u, remove v, and recover J=H-v. This J has girth >=g and minimum degree >=d-1. The inverse choices for the old neighborhood of v are counted by (3), including d=0. Hence each output has at most

    n^3 exp(n^{1/k}(a ln(C_k/a^k)+o(1)))

inverse data sets. Choose a sufficiently small that a ln(C_k/a^k)<epsilon ln(2)/2. Double counting pairs gives Pr(delta<=a n^{1/k}, Delta>epsilon n^{1/k})<=exp(-Omega(n^{1/k})). This and the preceding maximum degree estimate give the lower degree bound. Then (1) with h=delta gives Delta<=b n^{1/k} for fixed b.

This proves the degree theorem. It does not assume regularity, or any description of the typical extremal graph. The quantitative novelty here is that the inverse data for the erased neighborhood are counted in the recovered high-girth graph, not in the entire powerset of vertices; that removes the logarithmic loss from the switching argument.

On the good degree event every component has at least a n^{1/k} vertices. If disconnected, adding any edge from the smallest component to the rest gives >=(a/2)n^{1+1/k} outputs still in F_n. Each output can have arisen by deletion of at most n-1 bridges. Double counting yields disconnected probability O(n^{-1/k}) after including the exponentially small bad-degree event.

## 3. Capture strategy using the high-girth tree

The following deterministic lemma does not need (H). Let G have n vertices, girth >=2k+1, minimum degree d>=2, and let t=floor((k-1)/2). Then

    c(G) <= (t+1) ceil(4 n ln(n)/(d-1)^{t+1}).

To see this, use t+1 disjoint teams of that many cops each, one for each i=0,...,t. For every root r and every v at distance exactly i from r, let S_{r,v} be the endpoints of paths continuing the unique r-v path for exactly t+1 more nonbacktracking edges. For i=0 the prefix is empty and all first edges are allowed. Since i+t+1<=2t+1<=k, every endpoint is distinct within that root's tree, so |S_{r,v}|>=(d-1)^{t+1}, and for fixed r,i the sets for different v are pairwise disjoint. They are at distance at most t+1 from their corresponding target v.

Place each team's cops uniformly and independently over the graph (repeats permitted). For any pair r,v, the relevant team misses S_{r,v} with probability <=n^{-4}; a union bound over <=n^2 pairs shows that there exists an initial placement hitting every set in its proper team. After the robber selects r, assign one cop to each target v in B_t(r), from the set S_{r,v} and team i=dist(r,v). Assignments are distinct by disjointness within a team and by distinct teams across levels. Move each assigned cop along its chosen path to v, using exactly t+1 cop turns (padding if necessary). Before the (t+1)st cop turn the robber has made only t moves, so he must be in B_t(r); on that turn every target is occupied, guaranteeing capture. This proves the lemma, even if G has multiple components.

With d>=a n^{1/k}, it gives c(G)=O(n^{1-(t+1)/k} ln n)=O(n^{floor(k/2)/k} ln n). The corresponding lower bound follows from Bradshaw, Hosseini, Mohar and Stacho, *On the cop number of graphs of high girth*, J. Graph Theory 102 (2023), 15-34, DOI 10.1002/jgt.22855, arXiv:2005.10849: a graph of girth g' and minimum degree d has c(G)>=(d-1)^{floor((g'-1)/4)}/g'. On the degree event the actual girth g' is at most 2k+2 for sufficiently large n; otherwise the radius-(k+1) tree alone would have Omega(n^{(k+1)/k}) vertices. Since g'>=2k+1, floor((g'-1)/4)>=floor(k/2). Hence c(G)=Omega(n^{floor(k/2)/k}) for connected H_n on the good degree event. For k=2, the companion's two-turn bound removes the logarithm.

## 4. Unconditional examples and scope

For k=2 take the affine or projective plane incidence graph over F_q. For k=3 and k=5 use the classical degree q+1 minimal regular incidence graphs of girth 8 and 12, respectively, and order 2(1+q+...+q^k), constructed for prime powers q in C. T. Benson, *Minimal Regular Graphs of Girths Eight and Twelve*, Canad. J. Math. 18 (1966), 1091-1094, Theorems 1-2, DOI 10.4153/CJM-1966-109-8. In all three cases choose q a suitable power of two of order n^{1/k} so the graph fits within n vertices, and add isolates; its edge count is Omega(n^{1+1/k}). Thus (H) holds uniformly for all large n in these cases. No asymptotic result about the number of graphs of large girth is assumed beyond the elementary lower count of spanning subgraphs.

The results yield the typical cop-number exponents 1/2, 1/3, and 2/5 in the three pairs of girth restrictions. For the latter two the logarithmic gap in the cop-number bound remains. Further refinements could use stronger pursuit strategies or sharper structural enumeration; the degree bound already has matching constant-factor upper and lower bounds. Independent review should focus on the radius-r intersection estimate (2), the uniform entropy bound (3), the inverse-degree switching, and the branch-team capture lemma.
