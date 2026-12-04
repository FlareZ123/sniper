# Linear exact Ramsey threshold for even cycles with pendant edges

Agent38, 4 December 2026. Author-level analytic partial theorem for Om Shah, arXiv:2612.03131v1, Question 6.1. Supersedes the sufficient threshold in [earlier proof](eventual-exact-agent38.md), which remains historical evidence.

## Theorem

Let r>=4, k>=1, m=k+r-1. Let F be C_(2r) with k pendant edges at one vertex. If m>=11r, then R(F,F)=2m+1, without a parity restriction. In the balanced case (all vertices have red and blue degrees m), m>=ceil((2+sqrt(2))r) suffices. In particular the previously quadratic dependence on r is eliminated, and Shah's original is established throughout the range m>=11r. The requested even m>=2r below 11r remains unresolved.

Lower bound: red K_(m,m) and blue two disjoint K_m. The bipartition of F has parts r and r+k=m+1, and its connected order exceeds m. Neither colour contains F.

For the upper bound colour K_(2m+1). A c-cycle of length 2r at a vertex of c-degree D extends to F whenever at most D-k of the other cycle vertices are c-neighbours of the vertex. In particular D>=m+r always suffices. Edges not in F are immaterial.

## Two elementary lemmas

1. If a graph on n vertices has no path on l vertices, its edge count is at most (l-2)n/2. For completeness, induct on n, separating components and treating n<=l-1 by the complete-graph bound. If a connected graph of order >=l has a vertex of degree <=(l-2)/2, delete it and induct. Otherwise its minimum degree delta satisfies 2delta>=l-1. A longest path p1,...,pt has all neighbours of its endpoints on it. If t<n and t<=2delta, the two sets of indices i in {1,...,t-1} with p1 adjacent to p_(i+1) and pt adjacent to p_i intersect (their sizes sum to at least 2delta>=t). Their edges close a cycle through all t path vertices. Connectivity then extends the path by one vertex outside this cycle, contradiction. Thus t>=min(n,2delta+1)>=l, contradiction. This proves the path edge bound.
2. In a bipartite graph on parts of size m>=r with no nonempty subgraph of minimum degree r+1, delete vertices of current degree <=r in succession. At the first time a part has exactly r remaining vertices, the other has b>=r remaining. The deleted prefix contributes at most r(2m-r-b) edges and the suffix at most rb. Hence the whole cut has at most r(2m-r) edges.

We will repeatedly use the following elementary insertion: if r prescribed distinct vertices have, for each consecutive cyclic pair, at least 2r common neighbours in a set containing those vertices, choose r distinct common neighbours outside the prescribed set, greedily. This gives a 2r-cycle. If the common neighbours lie on a disjoint side, r choices per pair suffice. For a path rather than a cycle, omit the last pair.

## Balanced colourings: a linear core bound

Fix v and put A=N_R(v), B=N_B(v). Both have m elements. Swap colours if necessary to make the red A-B cut have at least m²/2 edges. Every b in B has red cross degree m-d_R[B](b)>=1. Each a in A has at most m-1 red cross neighbours since av is red. Thus 2e_R(B)=m²-e_R(A,B)>=m.

If m>=ceil((2+sqrt(2))r), then m²/2>r(2m-r); the inequality is strict since (2+sqrt(2))r is irrational. By lemma 2 the red cut has a nonempty subgraph H of minimum degree >=r+1. Write C=V(H) intersect B; |C|>=r+1.

If some s in C is an endpoint of a red three-vertex path b1-b0-s in B, choose a1 in A red-adjacent to b1. Starting with v-a1-b1-b0-s, append r-3 alternating A,B pairs using H (avoid all previously used vertices) and then one A neighbour in H and close to v. Each step excludes at most r-1 vertices of the required part, so minimum degree >=r+1 suffices. The resulting red cycle has r-1 A vertices and r B vertices apart from v. It leaves m-(r-1)=k red neighbours of v outside.

Otherwise no member of C is an endpoint of a red P3 in B. Each b in B then has at most one red neighbour in C, and every red B-neighbour of a member of C has red B-degree exactly one. In particular the sum of red B-degrees of members of C is at most m. Remove from C one vertex of largest red B-degree and write S for the remainder; |S|>=r. For any two members of S their B-degrees have sum <=2m/3 (the removed largest degree is at least half the sum of the two). Since every b has total red degree m and bv is blue, the pair has at least m/3 common red A-neighbours, hence at least r-1, and each S vertex has at least r-1 red A-neighbours.

Call a member of S isolated if it has no red B-neighbours. Such a vertex is red-complete to A.

* If at least r-3 members are isolated, the red graph on B has a P3: it has at least m/2 edges and at least one isolated vertex, which is impossible for a graph of maximum degree <=1. Take a red path b1-b0-b2 in B. Its endpoints each miss the isolated vertex in B and therefore have at least two red A-neighbours. Choose distinct a1,a2 in A red-adjacent to b1,b2 respectively. Choose r-3 isolated vertices u1,...,u_(r-3) and r-3 distinct extra A vertices. Form v-a1-b1-b0-b2-a2-u1-a3-u2-...-u_(r-3)-a_(r-1)-v, with the obvious alternating continuation. All edges red, counts as desired.
* Otherwise at least four members of S are nonisolated. Choose two of them s1,s2 that are not red-adjacent: a nonisolated member can have at most one S-neighbour, since any B vertex has at most one C-neighbour. Choose red B-neighbours b1,b2 of s1,s2 respectively. They are distinct (no common C-neighbour), and the two edges have disjoint endpoints by the nonadjacency. Each b_i has red B-degree one, hence m-1 red A-neighbours. Choose distinct a1,a_(r-1) adjacent red to b1,b2 respectively. Select r-4 further distinct S vertices outside all four endpoints (possible since |S|>=r). Form an ordered chain of S vertices s1,u1,...,u_(r-4),s2, inserting distinct common red A-neighbours between consecutive chain vertices, avoiding a1,a_(r-1). There are r-3 insertions, each with at least r-1 choices; at most r-2 previous A choices are excluded. Join v-a1-b1 to the start s1 and the end s2 to b2-a_(r-1)-v. Again exactly r-1 A and r B vertices are used, so k leaves remain.

This concludes the balanced case.

## Unbalanced colourings: threshold 11r

Some vertex v has red degree d=m+s, s>=1, after interchanging colours. Set A=N_R(v), B=N_B(v), so |A|=m+s, |B|=m-s. Assume m>=11r.

### Large imbalance: s>=ceil(13r/4)

If there is a red path on 2r-1 vertices in A, close it through v. Since s>=r, d-(2r-1)>=k. Otherwise by lemma 1 the average red degree inside A is <=2r-3. Put Q=ceil(9r/4) and let A0 consist of vertices with red A-degree <=Q-1. Counting vertices of degree >=Q gives

    |A0| >= d(1-(2r-3)/Q) >= d/9 > r.

Here Q>=9r/4 and d>=m+13r/4>=57r/4. Each good vertex has blue A-degree at least d-Q>=m+r, since ceil(13r/4)=r+Q. For any pair of good vertices the number of common blue A-neighbours is at least d-2Q (exclude the two vertices and at most 2(Q-1) red neighbours). Since Q<9r/4+1, d-2Q>39r/4-2>=2r. Choose r good vertices and insert distinct common blue neighbours from all of A, avoiding the good vertices, by the insertion lemma. The resulting blue cycle has a good root with degree >=m+r, hence gives F.

### Moderate imbalance: 1<=s<ceil(13r/4)

If the red A-B cut has an alternating path on 2r-1 vertices beginning and ending in A, close through v. Exactly r A vertices are on this cycle, so d-r>=k. Otherwise the red cut has no subgraph of minimum degree >=r (a greedy alternating path starting in A would have the desired 2r-1 vertices). Thus it is (r-1)-degenerate and its red edge count E<=2m(r-1).

Put T=floor(27r/8). Let A0,B0 be vertices in the respective parts with red cross degree <=T. Each part loses at most E/(T+1) vertices to this threshold. Write q=m-E/(T+1). Then, since T+1>27r/8,

    q > (11/27)m+(16/27)(m/r)
      >= (121/27)r+176/27
      > r+T+1.

Also s<13r/4, so |B0|>=q-s>133r/108>r, and |A0|>=q+s>r. All pairs of good vertices in the same part have at least |opposite part|-2T >=m-s-2T>r common blue neighbours in the opposite part (all vertices, not only good ones).

If any good vertex u has blue degree m+h with h>=1, choose r-1 further good vertices on its own side, of which at least max(0,r-h) are red-adjacent to u. To verify availability, let n_own be the part size and n_opp=2m-n_own. Since u has >=n_opp-T blue cross neighbours, its number of same-side blue neighbours is at most n_own-m+h+T. Hence it has at least

    n_own-E/(T+1)-1-(n_own-m+h+T)
    =q-h-T-1>r-h

red neighbours in the good set on its own side. Both good sets contain >=r vertices, so fill unused places arbitrarily. Cyclically order the r chosen same-side vertices and insert distinct common blue neighbours on the opposite side. There are >r choices for each insertion. Among the other cycle vertices at most r+h-1 are blue-adjacent to u (r opposite plus at most h-1 same-side). Thus at least (m+h)-(r+h-1)=k blue neighbours remain, giving F. This argument also covers h>=r, with no red-neighbour constraint.

If no good vertex has blue degree >m, all good vertices have red degree >=m. Every b in B0 has red B-degree >=m-T and at least s+1>=2 red A-neighbours (it has no red edge to v and at most m-s-1 red neighbours in B). Each b in B0 therefore has at most T-s-1 red non-neighbours in B other than itself. Two good B vertices have at least

    |B|-2-2(T-s-1)=m+s-2T>=17r/4+s

common red B-neighbours. Choose r-1 distinct good B vertices, and insert r-2 distinct common red B-neighbours between consecutive ones, avoiding all chosen good vertices. This is possible greedily since there are more than 2r choices and at most 2r-4 forbidden vertices at each step. The result is a red path on 2r-3 vertices wholly in B with good endpoints. Choose distinct red A-neighbours of the two endpoints; each has at least two choices. Join the path through these two A vertices and v to make a red 2r-cycle. Only the two A vertices are red-adjacent to v on the cycle, so d-2>=k leaves remain.

All unbalanced cases and hence the theorem are proved.

## Scope and next obligations

This is a self-contained analytic strengthening of the earlier Agent38 threshold max(100r,2(r-2)^2+4(r+1)). Main innovations: red cut minimum-degree core with a P3 endpoint insertion and the sum-of-internal-degrees argument; alternating good-vertex insertions using the full opposite part instead of only good vertices; exact path extremal edge bound and the allowance h-1 for same-side blue neighbours. The theorem reduces the original to 2r<=m<11r, even m. Source Q6.1: [Shah arXiv:2612.03131v1](https://arxiv.org/abs/2612.03131), indexed Section 6, and [Low–Kapbasov original](https://ajc.maths.uq.edu.au/pdf/94/ajc_v94_p221.pdf). The original text and priority limitations recorded in the earlier manuscript persist. A fresh scoped search on 4 December 2026 located Shah's hexagon proof and the Low–Kapbasov paper, not the linear threshold here. Full original not solved; independent verification and scoped priority pending. No new distinct solution count.
