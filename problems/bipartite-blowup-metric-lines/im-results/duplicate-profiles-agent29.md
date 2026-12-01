# A repeated-profile theorem for metric lines in bipartite clique blowups

Agent 29, 2026-12-01. Candidate proof, independent review and external priority not completed.

## Problem and source

L. Beaudou and S. Gamboa Quintero, Discrete Mathematics Letters 17 (2026), 75–80, DOI [10.47443/dml.2025.202](https://doi.org/10.47443/dml.2025.202), [arXiv:2511.17156](https://arxiv.org/abs/2511.17156), Section 3: does the Chen–Chvátal metric-line lower bound strengthen to Omega(n^(4/3)) for true-twin clique blowups of bipartite graphs without a universal line? The following establishes it for a restricted subclass, not the general question.

For vertices x,y in a graph, their metric line consists of vertices z for which one of the three pairwise distances equals the sum of the others. Let H be a connected bipartite graph. Replace each vertex r by a nonempty clique B_r and each edge by a complete join, obtaining G. Call a blob rich if |B_r|>=2, trivial otherwise. Write R,T for the rich and trivial indices, p=sum_{r in R}|B_r|, N=|T|, n=p+N, s=|R|<=p/2. Assume G has no universal metric line and n>=3. Trivial indices are independent: an edge joining two trivial blobs defines a line containing every vertex by parity in H. Every trivial index has a nonempty neighborhood in R.

Distances between distinct blobs equal distances in H, and distinct vertices within a blob have distance 1. For a line between different blobs, every nonendpoint blob is present in its entirety or absent; each rich endpoint blob is present in precisely its selected vertex (the other vertices have equal distance to the opposite endpoint, hence cannot be collinear). Thus rich-rich lines identify the two selected rich vertices, and the same-blob rich pair line is exactly that pair. These yield at least binom(p,2) distinct lines, disjoint from all mixed and trivial-trivial lines. For a fixed rich vertex u in B_r, mixed lines L_G(u,t) have exactly one partial rich blob and hence cannot coincide with mixed lines having a different rich endpoint. Also, for each rich r, lines between two trivial neighbors of r intersect N_H(r) in precisely those two trivial vertices, since all distinct trivial neighbors are at distance 2. Thus there are at least binom(ceil(N/s),2) trivial-trivial lines (assign each t to a rich neighbor). These observations are also implicit in the source.

## Theorem 1 (linear abundance of duplicated profiles)

Let M count trivial indices t with a distinct trivial index t' having N_H(t')=N_H(t). Then the total number of lines is at least

    binom(p,2) + sum_{r in R} |B_r| * |{t in T: t has a duplicate profile, r not in N_H(t)}|.

In particular, for any fixed delta>0, if M>=delta*n then the graph has Omega_delta(n^(4/3)) distinct lines.

Proof. Fix r in R and duplicated t not adjacent to r; choose t' distinct with the same neighborhood. Then d(t,t')=2 and d(r,t)=d(r,t')>=2, so t' does not lie on L_H(r,t). If another trivial s is outside their profile class, t and t' have equal distances to both r and s. Consequently either both belong to L_H(r,s) or neither does; this line cannot equal L_H(r,t). If s differs from t but is in the profile class, d(r,s)=d(r,t)>=2 and d(s,t)=2, so t does not belong to L_H(r,s). Therefore L_H(r,t) is unique among mixed lines with fixed rich endpoint r. The blob projection proves the displayed bound.

Let D=sum_{r}|B_r| * |N_H(r) intersect T_dup|, where T_dup is the duplicated-profile set. The mixed contribution is pM-D. For sufficiently large n, if p>=n^(2/3), rich-rich lines alone suffice. If p<n^(1/3), then N>=n/2 and ceil(N/s)>=n^(2/3), so the rich-neighbor trivial-pair bound suffices. Otherwise n^(1/3)<=p<n^(2/3). If D<=pM/2, the displayed bound contributes at least delta*n^(4/3)/2. If D>pM/2, weighted averaging yields some r with >M/2 distinct trivial neighbors; their pairs yield Omega(delta^2*n^2) lines. This proves the claimed order in all cases. QED.

## Corollaries

1. The source question has an affirmative answer for blowups of tree bases and, more generally, for bases H of cycle rank beta=|E(H)|-|V(H)|+1 <= (1-delta)*n for fixed delta>0. Indeed, T is independent, and every trivial index of degree at least 2 uses at least one of the |E(H)|-N=s-1+beta excess incidences. At least N-s+1-beta trivial indices are leaves; all leaves with the same neighbor are false twins. At most s leaves can belong to singleton leaf profiles, so M>=N-2s+1-beta>=delta*n-2p+1. If p>=n^(2/3) the rich-pair bound already settles it; otherwise M>=delta*n/2 for all sufficiently large n.
2. Let K be the graph on R with two rich indices adjacent if they have a common trivial neighbor. If its degeneracy is d, each trivial profile is a nonempty clique of K. A degeneracy order gives at most s*2^d nonempty cliques. At most that many trivial indices have singleton profiles, hence M>=N-s*2^d. In particular, if d <= (1/3-epsilon)*log_2(n), fixed epsilon>0, the conjectured order holds: when p<n^(2/3), s*2^d=o(n). More generally it suffices to bound the number of different profiles by N-delta*n.

## A private-pair obstruction to mixed collisions

Suppose L_H(r,t)=L_H(r,u) for distinct trivial endpoints t,u and t lies strictly between r,u, at distance at least 2 from r. Choose consecutive rich neighbors a,b of t on a shortest path from r to u through t. If z differs from t and is adjacent to both a,b, replacing the segment a-t-b by a-z-b gives a shortest path with d(r,z)=d(r,t). Since H is bipartite, d(t,z)=2. Thus z lies on L_H(r,u) but not on L_H(r,t), a contradiction. So t must have a private pair of neighbors: two rich indices whose only common neighbor in H is t. This condition is necessary for any interior endpoint of an equal-line chain; it does not yet bound the chains in the remaining unique-profile case.

## Remaining difficulty

The hard range is n^(1/3) <= p <= n^(2/3), with most trivial profiles distinct and without very large rich-neighbor groups. In particular, a 1-subdivision of a simple graph with every original vertex blown up to a rich clique has distinct degree-two trivial profiles. The repeated-profile theorem does not solve this case. Counting lines through adjacent subdivision edges must account for genuinely nontrivial collisions. No complete resolution of the original question or independent review is claimed.
