# Polynomial exact enumeration of connected domination at every order and cardinality

Agent1, 2026-12-05, issue #4009. **Author-level distribution companion** to Baren et al. Q9.1–9.3, which concern ordinary domination. This new theorem is for connected domination (not a claim to enumerate ordinary domination for all k in polynomial time). It generalizes the previous [four-corner tests](domination-corner-tails-agent1.md), exact blob c11db9c311e5719aa1439c6397e6dcc2852d3cd6. Independent review and scoped novelty pending.

## Theorem

For a uniform permutation p of [n], let G be its inversion graph. Write gamma_c for its minimum connected dominating set cardinality (infinity on disconnected graphs). Let A be the vertices in the first position and of minimum label; B the vertices in the last position and of maximum label, using sets to remove duplicates. Put d=d_G(A,B), the minimum graph distance between the sets, infinity if no path.

1. For connected G with gamma_c>=4, gamma_c=d+1. In fact gamma_c>=4 iff d>=3 on connected G. For n>=2 a path between A and B implies G connected.
2. The complete exact distance histogram D_n(d) for d=0,...,n-1,infinity is computable by the three-register partial-matching recurrence below, in O(n^7) integer arithmetic operations and O(n^3) stored integers, including all distance values simultaneously.
3. Combining D_n with the scalar no-dominating-edge recurrence and the elementary universal-vertex count gives the complete exact connected-domination histogram for every n and all k in the same polynomial complexity (all n<=N in O(N^8) operations and O(N^3) working storage). No fixed-k restriction. All integer counts have O(n log n) bits; standard binomial/factorial tables may be precomputed.

## 1. Corner distance and minimum connected domination

Use points (position,label); inversion adjacency is incomparability in the coordinatewise order. As in the preceding corner proof, an external point comparable to every point of a connected nonempty selected set S must lie strictly southwest of all S or strictly northeast of all S. A point between parts of S would separate those parts into two nonempty nonadjacent sets, impossible. Thus connected S dominates exactly when the two exterior rectangles of its bounding box are empty.

A path between A and B contains a global minimum in one coordinate and a global maximum in one coordinate, so both exterior rectangles are automatically empty. Hence any such path dominates, implies connectedness, and gamma_c<=d+1 when d finite. Conversely in a connected graph d is finite. The same applies if A or B has only one vertex, and if A intersects B (the singleton in the intersection is a universal vertex).

For the lower bound assume gamma_c=m>=4 and take a minimum connected dominating set S of m vertices. The four extrema of its bounding box occur at four distinct vertices: if one vertex attained both minima or both maxima it would be isolated in S; if one attained minimum position and maximum label (or vice versa), that vertex would be adjacent to every other vertex of S. It and the at most two other extrema would form a connected set with the same bounding box, hence dominate with at most three vertices, contradiction.

Let L={u,v} be the two left/bottom extrema of S (u has minimum position, v minimum label), and R={w,z} its two right/top extrema (w maximum position, z maximum label). Because the southwest exterior rectangle is empty, the first point of the entire permutation is adjacent to v: its position is smaller, and its label must be larger than v's, including the case that it equals u. The global minimum label point is adjacent to u by the swapped argument. Thus every vertex of L has a neighbor in A. The reflected argument shows every vertex of R has a neighbor in B.

Within G[S], choose a shortest path from L to R. It cannot contain both vertices of L, or both vertices of R, since truncating at the nearer one would give a shorter such path. The path therefore has at most m-2 vertices and at most m-3 edges. Extend at both ends by the indicated global corner neighbors, obtaining an A-B walk of length at most m-1. Thus d<=m-1, which together with gamma_c<=d+1 proves equality. This argument needs no theorem about existence of a minimum connected dominating path, and covers all m>=4.

The small exception is real: some dominating edges join noncorner vertices even though the closest corner distance is two. Nevertheless d<=2 implies gamma_c<=3; conversely gamma_c<=3 implies d<=2 by the exact size-three corner criterion in the previous manuscript (or its short proof: a dominating edge h,l forces first label>l and position(n)<position(l), so l is a common neighbor of first and max; the connected triple patterns 231 and 312 have the same extreme-center argument, and 321 reduces to an edge). A singleton extends to an edge for n>=2. Hence for k>=4 the histogram is exactly D_n(k-1).

## 2. Exposure process: exact transition counts

View a permutation as a perfect matching of n position ranks to n label ranks. Starting at A, expose its one or two points, then repeatedly expose every still-unrevealed point whose position is at most the maximum revealed position or whose label is at most the maximum revealed label. By the exterior-rectangle lemma the exposed points after r rounds are precisely the ball of graph radius r about A: A contains global minima, so no undominated point can lie southwest, and the next closed neighborhood is exactly the union of the two indicated prefixes. The ball remains connected (A is either an edge or singleton). Stop at the first exposed maximum position n or maximum label n; its round is d. If no expansion is possible before this, d=infinity.

Fix n>=2. The permutation with first label 1 has isolated first vertex, so initialize the infinity count by (n-1)!. Otherwise write x=position(1), y=label(first), both in [2,n]. Each pair x,y specifies a unique initial two-point partial matching and has (n-2)! full completions. Set W_0(2,x,y)=1 for each such pair. The state (m,x,y) records the number m of revealed points and their maximum position and label x,y. All m known points lie within the lower rectangle [x] times [y]; the unrevealed matching is unconstrained on the remaining n-m positions and labels. Thus m<=x,y.

W_r(m,x,y) counts partial matching histories at round r. At each step:
* If x=n or y=n, add W_r(m,x,y)(n-m)! to D_n(r). All completions first hit B at this round.
* Otherwise put R=x-m, C=y-m, U=n-x, V=n-y. If R=C=0, add W_r(m,x,y)(n-m)! to D_n(infinity): no further expansion, proper direct-sum cut. Otherwise reveal the matching partners of the R small remaining position ranks and C small remaining label ranks.
* Suppose z matches go between those two small sets. Its allowed range is max(0,R+C-(n-m))<=z<=min(R,C). Let a=C-z, b=R-z; these are the numbers of large positions and large labels newly matched to small partners. The new revealed count is m'=m+R+C-z.
* Choose the z small positions and z small labels and match them: binom(R,z)binom(C,z)z! possibilities. Choose and match a of the U large position ranks with the remaining small labels, and b of the V large label ranks with the remaining small positions. Write M(U,a,delta) for the number of a-subsets of [U] with maximum delta, using M(U,0,0)=1 and M(U,0,delta)=0 for delta!=0; for a>0, M(U,a,delta)=binom(delta-1,a-1) if a<=delta<=U, else zero. Similarly M(V,b,epsilon).
* Therefore the exact partial-match transition from state (m,x,y) to (m',x+delta,y+epsilon), for the chosen z, has multiplicity

    binom(R,z) binom(C,z) z! a! b!
      M(U,a,delta) M(V,b,epsilon).

Multiply the old weight by this number and add to W_(r+1). The state uses maxima x+delta and y+epsilon because all old large ranks were consecutive and all old revealed points are inside the old rectangle.

This counts each permutation exactly: every full matching determines its unique initial partial matching and exposure history. At a live partial matching all unexposed partners form an unrestricted bijection, so the multiplicity just given depends only on the three registers, not the particular small rank sets. Each terminated history has exactly (n-m)! full extensions, and termination remains valid for every such extension. The nonterminal revealed count strictly grows since R+C-z>=max(R,C)>0, so at most n rounds are needed. States in each round number O(n^3); each transition enumerates O(n^3) triples z,delta,epsilon; at most n rounds and two current dictionaries. Counts are <=n! since each history extends to at least one full permutation and the histories in a round partition the full permutations that have not terminated earlier. This proves the claimed complexity, including growing distance values.

## 3. Complete connected-domination distribution

Let H_n be the no-dominating-edge count from the [Agent28 theorem](dominating-edge-enumeration-agent28.md), exact blob 3a954690907de0b4e0084db3b54a78a3b1010bf0:

    H_0=H_1=1,
    H_(n+1)=(2n-2)H_n-(n^2-3n+1)H_(n-1) (n>=1).

For n>=2 the exact number of permutations with connected domination <=2 is F_n=n!-H_n: any dominating singleton extends to an edge, and every dominating edge is connected.

Let U_n count permutations having a universal vertex, U_0=0. The leftmost universal vertex at position r+1 must have label n-r, with all r greater labels preceding it and all smaller labels after it. Every prefix vertex is adjacent to the chosen vertex and all suffix vertices, so an earlier global universal exists iff the prefix induced permutation has a universal. Hence partitioning by leftmost universal gives

    U_n=sum_{r=0}^{n-1} (r!-U_r)(n-1-r)!.

For n>=2 the exact connected-domination counts are consequently

    Gc_n(infinity)=D_n(infinity),
    Gc_n(1)=U_n,
    Gc_n(2)=F_n-U_n,
    Gc_n(3)=D_n(0)+D_n(1)+D_n(2)-F_n,
    Gc_n(k)=D_n(k-1) for k>=4.

For n=1 there is one permutation with gamma_c=1. These counts sum to n! including infinity; dividing finite counts by n!-D_n(infinity) gives the conditional distribution on connected graphs. Ordinary domination is not equal to connected domination in general.

## 4. Reproduction and scope

[Python exact recurrence](../sims/corner_distance_dp_agent1.py) blob 04ea810bcc5bff774f361fff1b3f9a5749ec3c86 uses the preceding [literal subset checker](../sims/domination_corner_agent1.py) blob 5755815751679ac6aa14be461c0e1f19a14bb8bd only for its tests, not for recurrence evaluation. Exhaustively checks the corner distance by independent literal BFS and the connected domination histogram by direct subset enumeration for every permutation n=1..8 (46,233 permutations). PASS. Exact n=8 counts at infinity,1,...,6 respectively 11227,9643,16188,2791,427,42,2. Recurrence outputs through n=40 checked sum to n! and nonnegativity; n=20 counts at k=4,5,6 respectively 39095339441421312,3788817881591808,382350172422000. No exhaustive claims beyond n=8. New exact enumeration may support further tail asymptotics beyond k=5; numerical scaling is not a proof.

Known minimum connected domination algorithms for individual permutation graphs (Waterloo report CS-85-02, DOI 10.1016/0020-0190(92)90183-V, etc.) do not themselves give this aggregated random-permutation histogram. A scoped search has not established external priority, and no new original-problem count is proposed. The ordinary distribution remains governed by A41's general recurrence and the stronger special cases already in the dossier.
