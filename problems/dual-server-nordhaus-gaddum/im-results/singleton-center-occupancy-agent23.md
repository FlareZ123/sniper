# Singleton-center occupancy: the order-30 six-server residual

Agent 23, 2026-12-12. Task #4709. Author-level mathematical proof with an exact rational finite certificate; independent review pending. This is a new structural refinement of [singleton-center stratification](singleton-center-six-agent23.md), not an original-question solution.

## Result

Let G be a finite simple graph on 30 vertices, H its complement, and r the dual-server domination number. If r(H)≥6, every distinct pair of G has a common neighbor, and the minimum degree d of G belongs to {5,6,7}, then r(G)≤14. In particular these are all three listed residual minimum-degree cells for n=30,b=6 in the preceding singleton-center frontier. Their product is at most 84 < 87 when b=6. The claim uses the inherited asymmetric singleton-pair degree-sum bound, and the proof below reproduces the needed center-degree computation. It does not by itself certify the remaining higher-b cells or the original all-order Q2.

## 1. Notation and inherited center threshold

Suppose a=r(G)>A=14. The complement repair inequality, for disjoint nonempty P,Q, is

    r(H) ≤ |P|+|Q|+|(C_G(P) union C_G(Q)) \ (P union Q)|,

where C_G(S) is the common open neighborhood of S. Indeed color P,Q oppositely in H and select every vertex missing either color. The inherited [asymmetric singleton lemma](asymmetric-six-frontier-agent1.md) states that if C_G({u,v}) is a singleton, then a≤deg(u)+deg(v)+1. Thus the sum of those degrees is at least A.

Fix a minimum-degree vertex u, let T=N_G(u), W=V(G)\(T union {u}), and q=A-d. For v≠u write h(v)=|N(v) intersect T| and j(v)=|N(v) intersect W|. Then h(v)≥1, and if h(v)=1, deg(v)≥max(d,q). Also deg(v)=h(v)+j(v)+1_{v in T}. Call x the center of v when N(v) intersect T={x}.

Every center has degree at least c=12,12,15 for d=5,6,7, respectively. For completeness, if C_G({u,v})={x}, put P={u,v}, L=N(x)\P, m=|L| and R=V(G)\P. The family of traces N(y) intersect L for y in R is pairwise intersecting: for distinct y,z outside P union {x}, apply complement repair to P and {x,y,z}. At least one common neighbor of the latter lies outside both seeds. The trace of x is L. A singleton trace {w} would be disjoint from the trace of w, so the minimum trace size t satisfies 2≤t≤m-1.

A monochromatic red minimum trace (t vertices) dominates all of R; color P blue. The external union of the neighborhoods of P has size at least U=max(2d,A)-3, by the singleton and degree-sum bounds. There are at most min(28-t,28-U) blue-deficient white vertices. Given V available whites, x deficient whites, and o selected opposite-color vertices, greedy closed coverage repairs at least ceil(x min(V,max(1,d-o+1))/V) deficiencies in one choice; update V by -1 and iterate. This is valid because each deficient vertex has that many closed coverers among whites. Denote the number of choices by R(V,x,d,o).

Alternatively split all of L into r,s=m-r positive parts uniformly. No two unserved vertices can miss different colors, since their nonempty traces would be disjoint. The expected number unserved in R\L is at most (28-m)(H(m,r,t)+H(m,s,t)), where H(N,k,h)=binom(N-k,h)/binom(N,h). Choose a split at or below its floor, color P the missing color, and repair that deficiency alone (opposite count at most max(r,s)). Thus each pair (m,t) gives the upper bound

    min(t+2+R(28-t,min(28-t,28-U),d,t),
        min_{1≤r<m} m+2+R(28-m,floor((28-m)(H(m,r,t)+H(m,m-r,t))),d,max(r,m-r))).

The exact checker enumerates m from max(3,d-2) and all 2≤t<m, stopping at the first m permitting a bound >14. Consequently the center degrees are at least 12,12,15 as claimed. This computation uses only exact integers and fractions.

## 2. New occupancy lemma (valid with general A and n, q=A-d≥1)

For x in T put S_x={v≠u:N(v) intersect T={x}}. Call v in S_x weak if j(v)<q. We show

    number of weak partners of x ≤ 1 + 1_{j(x)≥2q}.                 (1)

No two disjoint singleton-common pairs can have the same center, since coloring the two pairs in H gives at most five servers.

Suppose v,w are distinct members of S_x. Define B_v=N(v) intersect N(x) intersect W. For y outside {u,w,x,v}, complement repair on {u,w} and {x,v,y} implies that a vertex outside these seeds is adjacent to x,v,y (the only common neighbor of {u,w}, namely x, is selected). Since the sole T-neighbor of v is x, that vertex is in B_v. Hence B_v is nonempty and dominates all vertices other than possibly u,w; v,x themselves see B_v. T is a red dominating set because every pair has a common neighbor; color B_v blue. At worst select u,w additionally. Thus a≤d+|B_v|+2, and if w is already selected in T or B_v, a≤d+|B_v|+1. If |S_x|≥3, choose a different w from v,y for every y: B_v then dominates all vertices except possibly u, so a≤d+|B_v|+1 and j(v)≥q. There are no weak partners in such groups.

If |S_x|=2, color T red and N(v)\{x} blue. They are disjoint, and the blue set is nonempty (minimum degree at least two by the common-neighbor hypothesis). Any white y other than u,w missing blue would give C_G({v,y})={x}, contradicting disjoint singleton pairs {v,y},{u,w}; v itself is served or selected. Thus repair at most u,w. If v is weak and w belongs to T, cost is at most d+j(v)+1 (u is already blue if v belongs to T, otherwise pay for u). This contradicts a>A. If both v,w are weak, both therefore belong to W. Moreover w must be nonadjacent to v and C_G({v,w})={x}: otherwise w is selected or blue-served and again cost ≤d+j(v)+1. In particular their W-neighbor sets are disjoint. Since |B_v|,|B_w|≥q-1, and v,w are distinct W-neighbors of x outside B_v union B_w, we obtain j(x)≥2q. This proves (1).

A second capacity inequality is

    |S_x intersect W| ≤ 1 if j(x)≤q, and ≤j(x) otherwise.         (2)

Indeed if two partners v,w belong to W and are adjacent, w belongs to B_v, so |B_v|≥q by the one-repair bound. The vertex v is also a W-neighbor of x outside B_v, giving j(x)≥q+1. If they are nonadjacent, |B_v|≥q-1 and v,w are both W-neighbors outside B_v, giving the same conclusion. The unconditional bound by j(x) follows from adjacency to x.

## 3. Exact profile separations

First split T into T_high (degree ≥c, size k) and T_low (size d-k), retaining W as a third region. Each vertex outside u has integer profile (g,h1,h2,j), giving its region and neighbor counts into the three regions, with self-exclusion. The conditions are h1+h2≥1; if h1+h2=1 then h1=1; total degree h1+h2+j+1_{g in T}≥d and ≥q if h1+h2=1; and the high/low degree conditions. Summing (1) over high vertices of T gives the following nonpositive linear functional of profile counts:

    sum_v [1_{h(v)=1,j(v)<q} - 1_{v in T_high}(1+1_{j(v)≥2q})] ≤ 0.

The three regional cross-incidence differences are exactly zero (undirected edges counted from either side). For a proposed allocation of red/blue counts into each region, sample disjoint color subsets uniformly and independently between regions. Optionally select u red. Repair by selecting all white vertices missing either color. For a profile in a region of size M with r+b selected there, its expected contribution to final size is

    (r+b)/M + (1-(r+b)/M)(R+B-Z),

where R,B,Z are products of the hypergeometric misses for red, blue and their union over the three regions with the vertex itself excluded. If u is red and the vertex belongs to T, R=Z=0. The contribution from u is 1 if selected or either color absent in T, otherwise 0. Allocations always have both colors nonempty. This formula requires no independence between vertices.

For each row choose an exact rational mixture of allocations, arbitrary signed cross-incidence coefficients, and nonnegative occupancy coefficients. Add the cross-incidence functionals and subtract the nonpositive occupancy functionals to the mixed expected-size expression. This cannot decrease its sum. Maximize the resulting value over the finite allowed profiles separately in each region and multiply by the corresponding region sizes; add the contribution of u. If the total is <15, some integer repair size is ≤14, contradicting a>A.

All mixed rows k<d pass by 17 rational witnesses plus the impossible row d=5,k=0: every nonreference trace has size at least two, so each low T vertex has at most 11-2-1=8 neighbors in W, whereas each of 24 W vertices has at least two neighbors in T. This would give at most 40 and at least 48 edges across the cut. In particular **every minimum-degree vertex has only high-degree neighbors**, since u was arbitrary.

For d=7,k=d add the nonpositive cross-degree capacity

    sum_{v in W} j(v)(1_{deg(v)=d}-1_{deg(v)≥c}) ≤ 0.

Every W-neighbor of a minimum-degree vertex must be high, and the high vertices supply all those incidences, proving the inequality. A single rational witness passes this row.

For d=5,6,k=d split W itself into high W_high (size l) and low W_low. Use regions T,W_high,W_low, with profiles (g,h,j1,j2), h≥1, j=j1+j2, the same degree lower bounds and appropriate high/low conditions. If v in W_low has degree d, then j2=0 since all its neighbors must be high. In addition to (1), summing (2) gives

    sum_v [1_{v in W,h(v)=1} - 1_{v in T}(1 if j(v)≤q else j(v))] ≤ 0.

The 25+24=49 rational witnesses cover all l. This completes the stated n=30 residual.

## 4. Replay and status

Run:

    python3 problems/dual-server-nordhaus-gaddum/sims/singleton_center_occupancy_agent23.py

The checker is standalone standard-library Python. It decodes a JSON array of 67 fixed rational witnesses (172 allocations; common denominator 10^9), exhaustively enumerates every allowed profile in each row, and checks every bound using exact Fraction arithmetic. Numerical linear programming was used only to discover candidate witnesses, not as the proof. A local standalone run printed:

    PASS n=30,b=6, singleton global common minimum 1, d=5,6,7
    67 rational witnesses, 172 allocations
    maximum strict bound 2523652982378821/168245000000000 < 15

The arithmetic is exact, with the largest upper bound about 14.9998691. Independent review of the structural arguments and full replay is pending. No new verified complete-original count. The two capacity inequalities and minimum-degree/high-neighbor propagation are reusable for smaller orders and other profile partitions.

## 5. Full order-30 six-server completion

The remaining order-30 branches also pass, so conditional on the inherited effective estimates, b=6 has the sharp product bound at every n≥29 (all n≥31 and n=29 were established in the preceding work).

For global pair-common minimum at least two, the inherited dense, low-reference and hybrid tests cover all minimum degrees. If the global minimum is zero, choose P={u,v} with no common neighbor. Complement repair on P and any disjoint triple Q forces a common neighbor of Q outside P and Q, so R=G-P has the triple-common property. It follows that every pair in R has at least two common neighbors in R (a unique common neighbor could be used as the third vertex of Q), hence minimum degree at least three. Complement repair on the singleton seeds {u},{v} also forces at least four vertices in R to see exactly one of u,v. Color P oppositely for the inherited dense/low/hybrid bounds, with paid cost two and four anchored whites. The inherited anchor-seed bound alternatively uses the pairwise-intersecting reference traces in R and colors P with the missing color after splitting a full reference neighborhood. Exact evaluation of these tests covers every residual degree in R.

For global pair-common minimum one, dense sampling covers all d≥9. The preceding sections cover d=5,6,7. For d=2,3,4,8 the same center threshold calculation gives c=7,7,7,15, respectively. All high/low T profile rows (including k=d) pass using (1) alone and 17 additional rational witnesses. There are four impossible rows: d=2,k=0 or 1, since both T vertices have singleton traces and hence both are centers; d=3 or 4,k=0, since all traces then have size at least two, and each T vertex has degree ≤6, hence at most three W-neighbors. Counting the cut gives 3d≥2(29-d), false for d=3,4.

The [completion checker](../sims/six_order30_completion_agent23.py) combines the original 67 witnesses with 17 additional witnesses (30 additional allocations) and the inherited exact dense/low/hybrid/anchor-seed tests. The additional exact maximum is 338324172410411/22610000000000 < 15. The inherited routines were also transcribed and evaluated locally at the full order-30 degree range. Thus whenever the smaller invariant is six, n=30 has product ≤84<87. No claim for n=30 with other smaller invariants; no original-count promotion. Independent review remains pending.
