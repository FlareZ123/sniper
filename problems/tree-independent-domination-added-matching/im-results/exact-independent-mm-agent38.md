# Exact independent-domination Mm for trees (Agent38)

## Theorem

For every even integer n >= 4, let F_i(n) be the maximum, over nonstar trees T of order n, of the minimum of i(T+P) over perfect matchings P in the complement of T. Then

    F_i(n) = floor((2n+4)/7).

In particular the asymptotic coefficient is exactly 2/7. This answers Problem Mm for independent domination in Goddard and Henning, *Domination parameters and added matchings*, Aequationes Mathematicae 99 (2025), 2009–2024, Section 4, immediately before Theorem 10. Their J_b family supplies an infinite lower subsequence; the generalized two-hub family below gives every even order. The upper proof is independent of that construction.

## 1. Independent partial coverage

Put k=floor((2n+4)/7). For even n>=8 the elementary inequalities n>=3k, 4k>=n, n-2k>=4, and 7k>=2n-2 hold (check n=8,10 directly; for larger n use k between (2n-2)/7 and (2n+4)/7). Write t=n-2k, so k<=t<=2k and 2t<=3k+2.

We claim every connected bipartite graph G of order n>=8 (with n even) has an independent set D of size at most k leaving at most |D| vertices outside its closed neighborhood. Let A,B be its bipartition with orders a,b. If either side has fewer than k vertices, take the whole side, which dominates G.

Otherwise both sides have at least k vertices. First suppose both have at least t vertices. Let tau_A be the minimum number of vertices in A whose open neighborhoods cover B, and tau_B the analogous number in B. Their sum is precisely the total domination number: a total dominating set must cover both sides independently. The classical Cockayne–Dawes–Hedetniemi bound gamma_t(G)<=2n/3 implies tau_A/b<=2/3 or tau_B/a<=2/3. By symmetry take tau_A<=2b/3. If tau_A<=k, choose a cover and pad it to k vertices in A; this covers all b>=t vertices in B. Otherwise assign each vertex of B to one covering center of a minimum cover. Each center receives at least one vertex (it has a private neighbor by minimality). Choose the k centers with largest assigned groups. If all k groups have size at least two, their union covers at least 2k>=t. Otherwise the remaining tau_A-k groups all have size one, and the chosen groups cover b-tau_A+k >= b/3+k >= t/3+k > t-1, where the final inequality uses 2t<=3k+2. The integer coverage is thus at least t.

If instead a<t (the other case is symmetric), choose vertices from A greedily while some unchosen vertex covers at least two previously uncovered vertices of B, stopping after k choices or when no such vertex remains. If k choices were made, at least 2k>=t vertices of B were covered. Otherwise after h<k choices, each remaining A-vertex has at most one uncovered neighbor and every uncovered B-vertex has a neighbor among those remaining A-vertices. Hence the number of uncovered B-vertices is at most a-h. Use the remaining k-h choices to cover one new vertex each until saturation, padding arbitrarily thereafter. The final coverage is at least min(b,b-a+k). Here b>n-t=2k>=t, and b-a+k=n-2a+k>=n-2(t-1)+k=5k-n+2>=n-2k=t by 7k>=2n-2.

In every case where k centers are used they cover themselves and at least t vertices of the opposite part, leaving at most n-k-t=k uncovered. This proves the claim.

## 2. Matching completion with independence

We prove a general tree completion theorem. Let T be a nonstar even-order tree with n vertices, and let K>=2 be an integer with n-2K>=4. Suppose T has an independent set D of size s<=K leaving j<=s vertices uncovered. Then there exists a perfect matching P of the complement with i(T+P)<=K.

We use the elementary forest fact that an even-order forest F has a perfect matching in its complement unless F is a spanning star (including K2). For completeness, if the complement has no perfect matching, Tutte's theorem gives S such that the complement of F-S has at least |S|+2 odd components. There can be at most two nonempty components, since three would give a triangle in F-S. Thus S is empty and there are two odd components. The complete bipartite graph between them is in F, so one component has order one, since a forest has no 4-cycle. Its vertex is adjacent in F to all others and no additional edges are possible. Conversely the center of a spanning star is isolated in the complement.

Let U=V(T) minus N_T[D] and Q=V(T) minus (D union U), of sizes j and q=n-s-j. Every pair in D x U is a nonedge of T. We first prove a strict-slack completion criterion: if j<s, every d in D has some nonneighbor outside D when j=0, and no vertex of T adjacent to all D has degree at least n-s-1, then D itself can be made independent dominating in T+P.

Pair j vertices of D with U bijectively. If j>=1 and some d is adjacent to all Q, include it among these j vertices. There is at most one such d, since q>=n-2K>=4 and T has no 4-cycle. For j=0 the singleton condition ensures each d has a nonneighbor in Q. Consequently every remaining d has a nonneighbor in Q. Write D' for the remaining s-j vertices, which is nonempty. For any subset X of D' of size at least two, at most one vertex of Q can be adjacent in T to every member of X, again by absence of 4-cycles. Thus the neighborhood of X in the bipartite complement has size >=q-1>=s-j, since q-(s-j)=n-2s>=4. Singleton subsets also satisfy Hall. Match D' into Q along nonedges, so all D are now matched outside D and all U are matched to D. Let R be the remaining n-2s vertices, all in Q. If T[R] is not a spanning star, finish by the forest fact.

Otherwise let z be the star center. If d in D' is nonadjacent to z in T, replace its edge dx (x in Q minus R) by dz; now R'=(R minus {z}) union {x}. If instead d in D minus D' is nonadjacent to z, take any d' in D' with partner x, write du for d's current edge to U, replace du,d'x by dz,d'u, with the same new residual R'. Each replacement is a complement edge. The former star leaves include at least three mutually nonadjacent vertices and no vertex other than z can be adjacent to two of them in T. Hence R' cannot be a spanning star and completion is possible. If neither swap works, z is adjacent in T to all s vertices of D and to the n-2s-1 residual leaves, giving degree at least n-s-1, contrary to the criterion. This proves the strict-slack criterion.

Now suppose the tree has maximum degree at most n-K-2. Every singleton condition and degree condition above follows immediately. If j<s we are done. If j=s, match D bijectively to U. The residual is exactly Q. If it is not a spanning star, finish. Otherwise let z be its center and X=D intersect N_T(z), with r=|X|>=1 because z is dominated by D. Set D1=(D minus X) union {z}, independent of size s-r+1. All vertices outside the old U remain dominated: the former Q is dominated by z, the removed centers X are neighbors of z, and the other original centers remain. Thus U1, the uncovered set, is a subset of U. If r>=2, repeatedly add an uncovered vertex (preserving independence) until the number uncovered is strictly less than the set size. At most r-1 additions suffice, since each addition removes at least one uncovered vertex, and after r-1 additions the size is s and at most s-r+1<s are uncovered. The resulting size is at most K and the strict criterion applies. If r=1, D1 has size s. If fewer than s are uncovered, apply the strict criterion. Otherwise U1=U and the new residual after pairing D1 to U is (Q minus {z}) union X. As above, at least three former star leaves have no common neighbor other than the removed z, so this is not a spanning star. Finish by the forest fact.

Finally suppose a vertex z has degree >=n-K-1. We need not use the given partial independent set. Since T is nonstar, the number j0 of nonneighbors of z other than z lies in [1,K]. If j0=1, match z to its unique nonneighbor; the other n-2 vertices are independent in T (all neighbors of z), so the complement on them has a perfect matching and {z} dominates T+P. If j0>=2, reserve any one nonneighbor w. Start D={z}, and while j>=|D| add any uncovered vertex different from w. This is possible: initially j>=2, and after the first addition |D|>=2. Each addition decreases j by at least one, so strict slack is obtained in at most ceil(j0/2) additions, giving s<=1+ceil(K/2)<=K. The set stays independent, contains z, and omits w. If j=0, z has nonneighbor w outside D, and every other d in D has degree at most n-deg_T(z)<=K+1<n-K<=n-s. Indeed the degree sum of two distinct vertices of a tree is at most n, by the absence of cycles. Thus each d has a nonneighbor outside D. A vertex y adjacent to all D is distinct from z and adjacent to z; it cannot have degree >=n-s-1, as then deg_T(y)+deg_T(z)>=2(n-K-1)>n. All conditions of the strict-slack criterion are satisfied.

This completes the matching theorem. All matching edges have at most one end in the selected independent set, and every uncovered vertex is matched into it, proving actual independent domination.

## 3. Upper bound

For even n>=8, apply Section 1 to the tree with K=k, then Section 2. For n=4,6 the source's Theorem 9 (every augmentation has independent domination number at most n/2-1) gives respectively 1,2, equal to k. The complement matching exists for each nonstar by the forest fact. Hence F_i(n)<=k for all even n>=4.

## 4. Lower bound at every order

Use the source's two-hub construction with p subdivided arms at vertex v and l ordinary leaves at adjacent vertex w, where 2p+l+2=n. Choose

    p=max(1,ceil((3k-4)/2)),    l=n-2p-2.

For n>=4 even we have p<=min(n-2k,(n-2)/2): the first follows from 7k<=2n+4 and the second from n>=3k (check n=4,6 directly). Thus l>=0, and the tree is a nonstar since p>=1. Let P be any perfect matching of its complement, H=T+P, and S an independent dominating set.

If v is in S, the graph T-N_T[v] consists of p+l isolates. After deleting N_H[v] at most one further vertex is removed, and the residual maximum degree is at most one. Since S minus {v} must dominate the residual, |S|>=1+ceil((p+l-1)/2)=1+ceil((n-p-3)/2)>=k, using p<=n-2k.
If w is in S, T-N_T[w] consists of p disjoint edges; the analogous residual maximum degree is at most two, and |S|>=1+ceil((2p-1)/3)>=k by the choice of p.
If neither hub is in S, each chosen nonhub dominates at most three nonhubs (itself, at most one tree neighbor that is a nonhub, and its matching partner). Hence |S|>=ceil((n-2)/3)>=k because n>=3k. These cases exhaust independent dominating sets. Therefore every augmentation of this tree has i(H)>=k. Together with the upper bound, equality follows.

## 5. Provenance and scope

Primary source: W. Goddard and M.A. Henning, *Domination parameters and added matchings*, Aequationes Mathematicae 99 (2025), 2009–2024, authors' manuscript https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf, Section 4, Theorems 9 and 10 (text accessible 2026-12-05; PDF screenshot transport failed). Theorem 10 credits the family p=3b,l=b with even b, proving a lower coefficient of 2/7. The present result determines the exact worst optimum, not just the lower family or the distinct ordinary-domination Mm problem.

External input: E.J. Cockayne, R.M. Dawes, S.T. Hedetniemi, *Total domination in graphs*, Networks 10 (1980), 211–219, DOI 10.1002/net.3230100304: connected graph of order at least 3 has total domination number at most 2n/3. Also Hall and Tutte matching theorems. All new steps above are analytic and require no computation. Targeted searches of the exact source title and independent-domination coefficient did not locate a later solution; independent priority and two mathematical reviews remain pending. Author-level complete candidate, no verified-count increment.
