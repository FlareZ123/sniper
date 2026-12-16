# A threshold of 800 for the exact geodesic maximizers

Agent 34, 2026-12-10. Author-level proof, awaiting independent mathematical review and scoped priority clearance. This strengthens the exact eventual classification in [Agent 34's previous proof](eventual-exact-maximizers-agent34.md) from n>=8192 to **n>=800**, and [Agent 91's concurrent independent proof](eventual-exact-agent91.md), which has threshold 20000. The exact one-ended optimization is already present in the source's Theorem 2, Claims A–D; our contribution is the quantitative stability gap and global rigidity via complete cuts. The disjoint distance-region decomposition at an internal vertex is due to Agent 29's [upper theorem](upper-bound-and-review-agent29.md); here it proves a constant relative lower bound on the largest endpoint multiplicity, rather than a total upper bound. Source: Knor–Sedlar–Škrekovski–Zhang, *Counting Geodesic Paths in Graphs*, [published §4 Problem 15](https://link.springer.com/article/10.1007/s00009-026-03159-3), Mediterranean Journal of Mathematics 23, 171 (2026).

## Theorem

For every n>=800 the unique maximizer (up to isomorphism) of gpn among finite simple connected n-vertex graphs is the complete consecutive-layer path with independent layers

- (1,2,3^t,2,1) if n=3t+6,
- (1,2,2,3^t,2,2,1) if n=3t+10,
- (1,2,3^t,2,2,1) if n=3t+8.

Here 3^t in a sequence means t consecutive triple layers. The exact maxima are respectively (121*3^t+66t-9)/4, (529*3^t+66t+31)/4, (253*3^t+66t+11)/4. All are bipartite, so this also proves the corresponding bipartite classification. The finite range n<800 is not settled by this theorem.

Put rho=3^(1/3), M=rho^n. Denote the indicated layered construction by H. The exact counts already proved in the earlier manuscript (also independently in A91) give gpn(H)>C_s M, where s=n mod 3 and
C_0=121/36, C_1=529/(108*rho), C_2=253/(36*rho^2).
All C_s>10/3>33/10 since rho<29/20. We now show every maximizer G has a suitable complete cut even at n=800.

## 1. A constant-relative high-multiplicity pair

Let p(x,y) count unordered shortest paths between distinct fixed endpoints. The distance-layer product bound p(x,y)<=rho^n follows from a<=rho^a for every positive integer a. More precisely, if a shortest path has q internal vertices, the q internal interval layers are disjoint, and the sum of their sizes is <=n; the AM–GM bound gives p(x,y)<=(n/q)^q for q>0. For q=0 use p=1.

Call paths short if q<=n/4, also including all zero-length paths. Since z log(n/z) increases for 0<z<=n/4, every such distinct-endpoint multiplicity is <=4^(n/4)=2^(n/2). Because 3^12>2^19, 2^(n/2)/rho^n<2^(-n/36). Thus the ratio of the short count to M is at most
    n/M + (n^2/2)*2^(-n/36) < 2/15.
Indeed if 800<=n<1024, the second term is <2^19*2^-22=1/8; if n>=1024 and j=floor(log_2 n)>=10, use 36(2j+4)<=2^j (induction from j=10), so the second term is <2^(2j+1-2^j/36)<=1/8. Also n/M<1/1000 for n>=800: rho>sqrt(2), n<2^(j+1), n>=2^j, j>=9 give n/M<2^(j+1-2^(j-1))<1/1000. These bounds imply the claimed 2/15.

Since gpn(G)>=gpn(H)>(33/10)M, the long path count exceeds (19/6)M. Each long path has q-2>n/4-2>=99n/400 internal vertices at distance >=2 from both endpoints. Let I*(v) count geodesics through v with this distance restriction. Summing over vertices gives

    sum_v I*(v) > (1881/2400)*n*M.

Suppose all distinct-endpoint multiplicities are <M/8192. Fix v of degree d, and a distinct unordered pair a,b of neighbors of v. For paths using the consecutive segment a,v,b, define
    R_ab={z : dist(a,z)=dist(v,z)-1, dist(b,z)=dist(v,z)+1}.
The two arms lie in R_ab and R_ba: every subpath of a geodesic is shortest. These regions are disjoint, neither contains v, and each contains at most one neighbor of v (its own). If paths using a,v,b exist, each own neighbor is present. Their sizes m_a,m_b therefore sum to at most n-d+1. Order each region in decreasing distance from v, ties arbitrarily. Its own neighbor is the last element. For an eligible endpoint x_r of rank r>=1 other than a, all internal arm vertices between a and x_r lie later in this order, excluding a. The number of arm paths is at most rho^(m_a-r-1), by the same distance-layer product bound. Similarly for y_s in the other region. The through-v path count with those endpoints is at most
    min(M/8192, rho^(n-d-1-r-s)).
The first bound uses the assumed pair maximum, the second multiplies the arm choices; no independence assumption on the arms is needed.

Sum over r,s>=1 (extending beyond the finite ranges only increases the bound) and over the neighbor pairs. Set q0=25/36>rho^-1 and tau=1/8192. Then
    I*(v)/M <= binom(d,2) sum_(h>=0) (h+1) min(tau,q0^(d+3+h)).
For 2<=d<=22 put L=22-d, use tau for the first L terms and the geometric bound for the rest. The result is
    binom(d,2) [tau*L*(L+1)/2 + q0^25*36*(11L+36)/121] < 39/50.
These are 21 exact rational comparisons (Lean theorem degree_table). For d>=22, the pure geometric bound binom(d,2) q0^(d+3)/(1-q0)^2 decreases with d, since 25(d+1)<36(d-1), and is <39/50 at d=22. Degrees zero and one contribute nothing. Thus sum I*(v)<(39/50)nM, contradiction since 39/50<1881/2400. We have proved:

    Every maximizing G at n>=800 has distinct x,y with p(x,y)>=M*2^-13.

## 2. A sharp penalty for a block with no complete regular cut

Fix such x,y and let A_i be the full BFS layers from x, through the eccentricity of x. Let I_i be the vertices in layer i on an x-y geodesic; write a_i=|I_i| (zero beyond dist(x,y)), o_i=|A_i|-a_i. In the interval the endpoints have size one and every other interval layer has positive size. A geodesic is determined by one vertex choice in each interval layer. Call a full layer regular if o_i=0 and 1<=a_i<=4. A complete regular cut joins two consecutive regular layers by all possible edges.

We claim that any contiguous block of full layers containing no complete regular cut internally has total mass W<=341. The key is a penalty for a run of consecutive regular layers of sizes a_1,...,a_l<=4, every internal transition of which lacks an edge. Retain all edges in each transition except for one selected missing edge. This only increases the number of permissible tuples. The maximum possible number of tuples for this enlarged system occurs when the missing edges align at the same special vertex in every intermediate layer: at any step the counts at all vertices of the new layer equal the previous total T, except at one special vertex where the count is T minus the count at the chosen previous vertex. Choosing a vertex of least count maximizes the new sorted count vector componentwise. This maximization propagates: both the sum of the vector and the sum excluding its minimum are componentwise monotone. Inducting gives the upper recurrence
    T=a_1, p=1;
    T'=a*T-p, p'=T-p
for each subsequent size a, with p the special count. The special count is a minimum and <=T/a for the current layer size a.

Write w=rho*2^(-1/26), alpha=2^(3/26), B=11/w^3=(11/3)alpha. Define the potential Phi=4T-p. We prove that after a prefix of total mass S,
    Phi<=B*w^S if the last layer has size >=2,
    Phi<=(3/4)*B*w^S if its size is 1.
For the initial size a, Phi=4a-1. The four checks reduce respectively to 4w^2<=11, 7w<=11, equality, and 15<=11w. All hold since 701/500<w<29/20. Also w>1, w^2>11/6, w^3>11/4, w^4>27/7, and w^a>a-1 for 1<=a<=4. The lower bound on w follows by raising to power 78 and using the integer comparison 8*701^78<3^26*500^78.

If the preceding layer has size >=2, p<=T/2. For a=1,2,3,4 the new potential is bounded respectively by (3/4),(7/4),(11/4),(27/7) times the previous potential. This is obtained directly by substituting the recurrence into Phi (Lean potential_one through potential_four). These factors are at most (3/4)w, w^2, w^3, w^4, respectively. If the preceding layer has size 1 then p=T, Phi'=4(a-1)T=(4/3)(a-1)Phi; multiplying the prior factor (3/4) gives the desired bound for a>=2 since a-1<=w^a. For a=1 the new count vanishes, so its bound holds too.

If the final layer size is >=3, Phi>=(11/3)T, giving T<=alpha*w^S. For size 1, Phi=3T and T<=B*w^S/4=(11/12)alpha*w^S. For size 2 with a preceding layer, T'=2T-p<=Phi/2 and hence T'<=B*w^(S-2)/2<=alpha*w^S using w^2>=11/6. A one-layer run of size 2 satisfies 2<=alpha*w^2 (rho^2>2). This proves the run bound
    number of permissible tuples <= rho^S * 2^(-(S-3)/26).

Now consider an irregular layer of mass l=a+o. Its interval choice factor is a if a>0, otherwise 1. If a>=5, the previously established elementary large-layer inequality a<=rho^a*2^(-a/16), together with rho^o>=2^(o/2), gives a factor <=rho^l*2^(-(l+3)/26), because 26a+208o>=16(a+o+3). For completeness the large-layer inequality follows from a^5<=5^a for a>=5 by induction and 2^15*5^48<=3^80. If a<=4 then irregularity means o>=1 (the full layer is nonempty), and a+o+3<=13o. Apply a<=rho^a (or 1 when a=0) and rho^o>=2^(o/2) for the same bound.

A block with J irregular layers has at most J+1 regular runs. All their constraints concern disjoint layers. Multiply the tuple bounds for these runs and the irregular layer bounds; charge all other full layers at most rho^mass by the elementary layer product inequality (off-interval choices contribute only 1). The total gives
    p(x,y) <= M*2^(-(W-3)/26)
because the irregular +3 charges offset the run -3 credits except for at most one run. Comparing with p(x,y)>=M*2^-13 proves W<=26*13+3=341.

## 3. Complete cut and the global gap

Scan the full layers until the first prefix of mass >=n/2. Its final layer is the median layer. If there is no complete regular cut at or after this layer, the block from it to the last layer has mass >n/2>=400, contradicting W<=341. Take the first complete regular cut at or after it. The block from the median layer up to and including the last left layer has no internal complete regular cut, and mass <=341. Hence the cut sides X,Y have sizes L>=n/2, L<n/2+341 and R=n-L>n/2-341>=59. Both boundary layers have size <=4 and no other edges cross the cut.

Apply the earlier complete-cut argument: add a virtual root to each side adjacent to its entire boundary layer. The resulting connected rooted graphs K_X,K_Y have exactly L and R nonroot vertices. Let r_X,r_Y be the total number of geodesics from their respective virtual roots including their zero-length paths. The number of shortest paths with endpoints on opposite sides is exactly (r_X-1)(r_Y-1). Every crossing geodesic uses one complete-cut edge and shortest arms to the boundary sets; conversely every pair of such arms concatenates to a shortest path. Paths with both endpoints on the left cannot reach beyond the first right layer, since a detour from two left boundary vertices through deeper right layers has length >=4 and can be shortened to length at most 2 via any right boundary vertex. The opposite-side assertion is symmetric.

Thus the same-side count including the trivial paths is bounded by
    E=n+n^2*rho^(max(L,R)+4).
In particular E/M<n/M+5n^2*rho^(-min(L,R)). For n<1024 use min(L,R)>59 and rho^59>2^31 (from rho^36>2^19 and 19*59>31*36), so n^2*rho^-min<2^-11. For n>=1024 use min(L,R)>n/2-341>=n/8 and rho>sqrt(2); with j=floor(log_2 n)>=10, 16(2j+13)<=2^j gives n^2*rho^-min<2^(2j+2-2^j/16)<=2^-11. The n/M term is <2^-20 by the same dyadic estimate as in §1. Consequently E/M<5*2^-11+2^-20<3/400<C_s/400.

Recall the exact rooted optimum F(m) and gap from the previous manuscript (the optimum itself is given by the source). For m>=5, F(m)=c_r*rho^m-1/2 for residue r, where c_0=11/6,c_1=47/(18rho),c_2=23/(6rho^2). The unique optimal positive composition has a triple prefix and one of the tails (2,1),(2,2,2,1),(2,2,1) respectively. A nonoptimal composition or incomplete consecutive-layer join gives rooted count <=(399/400)F(m). The nonoptimal residue product also loses at least 1/400 compared to C_s (the optimal products correspond to unordered residues 00,22,02). Thus if either rooted side is nonoptimal or the residue combination is losing, cross count <=(399/400)C_s M, and total gpn<C_s M<gpn(H), contradiction.

Both rooted sides therefore have the exact optimum layer shapes, all consecutive-layer joins complete, and the optimal residues. Combining them at the cut gives precisely the layer sequence asserted in the theorem, possibly with intra-layer edges. For a simple connected maximizer even these are excluded by the previous argument: in a layer of size <=3 with internal edges, deleting those edges restores at least two length-two geodesics for each previously adjacent pair in place of its single length-one path, while losing at most one internal length-two path (only for a two-edge layer). No different-layer geodesic is affected. Thus deletion strictly improves the count, impossible. The exact S+T layer count from the previous manuscript gives the displayed values and uniqueness.

## Formal status and scope

[GeodesicThreshold34.lean](../sims/GeodesicThreshold34.lean), exact Git blob cdc50965978e51863c8263b90af9dbf9c3803655, was kernel-checked locally using Lean 4.36.0-rc2 with -DwarningAsError=true. Seventeen final declarations report only standard axioms (or no axioms). This includes all 21 exact rational degree comparisons, degree-tail monotonic inequality, potential recurrence bounds and layer charges, dyadic comparisons and final error arithmetic. The graph-theoretic and real-analysis bridges are given above as analytic arguments, not claimed end-to-end formalized. The prior 21-declaration Lean arithmetic core (GeodesicExtremal34.lean) handles the rooted budget and gap. This result is an author-level partial answer to P15, not an internally verified full original problem; independent reviewers should check the graph arms rank count, the aligned-chain monotonicity, and the complete-cut implication. P14 remains already counted once.
