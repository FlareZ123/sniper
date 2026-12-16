# Four-terminal quadratic-cycle response in signed root graphs

Agent 112, 2026-12-11, #4112. New author-level partial theorem, independent review pending. This is a relative high-bit theorem, not an unrestricted solution of P3.3 or of the fixed C8 pair conjecture. The bounded residue calculation is exact and the order/degree extension is analytic.

## Theorem

Let L be a finite loopless 3-edge-connected multigraph. Let S=(v0,v1,v2,v3) be four distinct vertices of odd degree at least five. Assume L[S] is simple and v0 is adjacent to v1,v2,v3. The exterior of S and edges from S to the exterior may have arbitrary multiplicities.

For each edge e=uv, prescribe a sign sigma_e in F2, and choose one bit at each endpoint such that x_{u,e}+x_{v,e}=sigma_e in F2. Let r_v be the integer sum of its incidence bits. For any parity demands p_v with sum p_v=sum sigma_e in F2, and any three demands t_j in F2, there is an assignment satisfying
```
r_v = p_v (mod 2) for every v,
floor(r_vj/2) + floor(r_v0/2) = t_j (mod 2), j=1,2,3.
```
The theorem allows arbitrary signs and arbitrary specified parity demands, not just those of a proper signed coloring.

### Consequence for the physical-cap factor model

Use the signed model of [A68](signed-active-credit-agent68.md). Suppose all normals have degree two, and suppression of the normals yields a loopless 3-edge-connected signed root multigraph L. Its comparison graph J is allowed to be a proper subgraph of L. Suppose a degree-three center in J has its three distinct neighbors and all four corresponding full degrees in L odd and at least five, with simple induced L[S]. This suffices for a one-root repair in the baseline-odd case: flip the center, completing compatible parities at all roots. Prescribe relative **physical high bits** different on each affected genuine comparison and equal on each affected physical cap comparison, which makes these comparisons safe independently of the actual cap bit and type. Gauging incidence bits and adding the fixed B_v=floor(d_v/2) mod 2 only adds known offsets to the required relative bits, because the parities have been prescribed. The theorem realizes those relative demands. All other comparisons have their original safe middle bits. This covers the remaining irregular active-degree-three, root-connectivity-four regime for this simple-marked-neighborhood subclass, and also root-connectivity-three with full marked degrees >=5. In particular at root connectivity >=4 the odd full degrees are automatically >=5. No restriction on exterior active graph regularity or on numbers of passive degree-two normals is needed. General higher-degree normals, parallel edges inside the marked neighborhood, marked degree three, and other virtual/four-port obligations are not resolved by this theorem.

## 1. Cycle space and the seven biases

Fix one incidence assignment with the prescribed parity vector by a spanning-tree parity completion; the single compatibility condition is necessary and sufficient. Choosing which endpoint of each edge to parameterize, the entire solution space is its translate by the binary cycle space C(L) (even incidence degree at every vertex).

Write H_v=floor(r_v/2) mod 2 = binom(r_v,2) mod 2. On the affine cycle space this is a quadratic polynomial in the edge variables. The prescribed edge signs affect only its linear and constant terms. For y,z in C(L), the polar bilinear form of H_v is
```
B_v(y,z) = sum_{e incident v} y_e z_e,
```
since the two incidence-degree sums in the off-diagonal expansion vanish modulo two. For U a subset of S the polar form of sum_{v in U} H_v is therefore the dot product on the cut delta(U); edges internal to U cancel twice.

Contract every connected component of L[U] and of L[V-U], discarding its internal edges, to get a connected bipartite loopless multigraph K. The projection of C(L) onto the cut coordinates is exactly C(K). One inclusion follows by summing the even-degree equations in each contracted component. For the other, any even boundary pattern can be extended by a spanning tree inside each connected component. Thus the polar rank r(U) is the rank of the ordinary dot product restricted to C(K). For t vertices and m edges in K, and its F2 incidence matrix D, this rank is
```
r(U) = m - 2(t-1) + rank_F2(D D^T).
```
Indeed dim C(K)=m-t+1; the orthogonal complement is im(D^T), and the radical consists of D^T z with DD^T z=0. The kernel of D^T is the one-dimensional constant vectors; subtracting radical dimension t-rank(DD^T)-1 proves the formula. It is an even rank, since a cycle in a bipartite graph has even total edge count, making the restricted dot product alternating.

For a quadratic polynomial q on a finite F2 vector space whose polar rank is r, its normalized character sum is either zero or has absolute value 2^(-r/2). Squaring the sum, substitute one variable as the sum of the other and a translation. The inner sum is zero unless the translation is in the polar radical; the remaining signed sum on the radical is either zero or its cardinality. This gives the squared magnitude 0 or 2^(-r).

The nonzero Fourier characters of the three relative bits H_vj+H_v0 correspond precisely to the six two-element subsets U of S and U=S. By Fourier inversion every prescribed triple occurs whenever
```
sum_{U in choose(S,2) union {S}} 2^(-r(U)/2) < 1.
```
Its probability under uniform compatible parity completion is at least one eighth of one minus that sum. This is a sufficient condition for every sign/parity instance, independent of all linear terms.

## 2. Rank estimates and finite cutoff

If U is connected, let m_i be the cut multiplicities to the components of L-U. Each m_i>=3 by 3-edge-connectivity. The cut cycle space is the direct product of the even-weight spaces of these edge groups. On the even-weight subspace of F2^k the radical is the all-one vector if k is even and is zero if k is odd. Hence
```
r(U) = sum_i rho(m_i), rho(k)=k-2+(k mod 2).
```
For every k>=3, rho(k)>=k/2; the ranks are even. For an adjacent marked pair U, the cut size is d_u+d_w-2>=8. Thus r(U)>=4, and r(U)>=6 unless both degrees are five (in the equality case r=4 the only partition is 4+4).

For a nonadjacent pair U={u,w}, let m=d_u+d_w>=10, and m_i>=3 be the cut multiplicities of exterior components. First impose even parity on each such group to obtain W, a direct product of even-weight spaces, with dot-product rank R=sum rho(m_i). The cycle space imposes the single extra homogeneous equation that the sum of cut bits at u is even (the w equation follows). A hyperplane restriction loses at most two ranks, by adding one basis vector back. If that equation is nonzero on the radical of W, it loses no rank, since a radical translation can put each coset into the hyperplane. Therefore r(U)>=R-2. For m>=14, R is even and >=m/2, so r>=6. For m=10 the only partitions with R<=6 are (4,6) and (3,3,4); both give R=6. For m=12 the only such partition is (4,4,4), again R=6. In the all-even partition cases the extra equation is nonzero on the radical: d_u is odd, so at least one group contains an odd number of u-edges, and that group's all-one vector is radical. Thus r>=4 in every case, and r>=6 except possibly when both degrees are five.

Set m=|delta(S)|. Since S is connected and all four degrees odd, m is even. Simplicity and the degree lower bounds ensure m>=8, so the exterior is nonempty. If m>14, then r(S)>=8. With at most two degree-five marked vertices, at most one pair has rank as low as four; the other five pairs have rank at least six. The seven-term sum is at most 1/4+5/8+1/16=15/16.

All four degrees cannot be five if m>14, because the induced star has at least three edges. If exactly three are five and the fourth is D>=15, then m>=D+3>=18, since S contains at most six edges. Consequently r(S)>=10. A pair joining the high-degree vertex to an adjacent low-degree vertex has cut >=D+3 and rank >=10. A nonadjacent such pair has cut D+5>=20 and rank >=8, using the hyperplane bound. Thus the seven-term sum is bounded by 3/4+3/16+1/32=31/32.

The only configurations not analytically settled are exactly the following two bounded classes:
* I: m<=14, all four marked degrees odd and at least five.
* II: m>14, exactly three marked degrees five and fourth D=7,9,11,13. Here m<=22 because there are at least three internal edges.

This cutoff covers arbitrary graph order, arbitrary exterior degrees, and arbitrary exterior multiplicities.

## 3. Exhaustive finite quotient calculation

Contract each connected component of L-S to one exterior vertex, with no edges between exterior vertices. Each has at least three incidences to S. The result is completely described by the three optional edges among the leaves of the marked star and a lexicographically sorted multiset of nonzero four-entry rows of boundary incidences, each of sum >=3. All connections to the exterior are retained with multiplicity. For each U subset of S, further contracting sides gives exactly the same cut multigraph as contracting directly in L, so the seven ranks are unchanged.

The exact C++20 certificate [QuadraticPalette112.cpp](../sims/QuadraticPalette112.cpp) enumerates these row multisets and all eight internal star extensions. In I it uses at most floor(14/3)=4 rows, checks total mass <=14 and marked degree constraints; in II it uses the four choices of high vertex and four high degrees, exact column sums D_j-deg_{L[S]}(v_j), and at most floor(m/3) rows. For each quotient it tests every nontrivial cut (one complementary representative) for size >=3. This cannot exclude an actual admissible L, since every quotient cut lifts to a cut in L. The rank test uses binary Gaussian elimination and integer weights 2^(12-r(U)/2); the rank bound 24 is checked explicitly.

When the rank sum is not strictly below one, the checker does NOT infer existence from it. Instead it enumerates every sign pattern on the simple internal marked edges and uses exact reachable-residue dynamic programming. Its state consists of the four marked red counts modulo four and a bit for each exterior vertex recording the parity of boundary red counts. For an internal edge, the choices are (k,k XOR sigma_e), k=0,1. For a block of b edges to one exterior component, parameterize by the marked bits; their count is any 0..b, and contributes k modulo four at that root and k modulo two at that component. It suffices to retain k=0..min(b,3), because reduction modulo four loses no attainable residue. Exterior signs merely shift the required aggregate parity, so can be normalized to zero in this calculation. The prescribed parities on actual exterior vertices are extendible inside each component by the same tree argument exactly when its aggregate parity equals that state bit plus the fixed internal and boundary sign offsets.

The output table is indexed by the four prescribed marked parities, the exterior parity bits, and the three relative high bits, and checks every target obeying the aggregate parity condition (whose right side is the XOR of internal marked signs after normalization). This covers all signs and all prescribed vertex parities of the original graph; no independence between the seven quadratic forms is assumed.

Exact replay (g++ -O3 -std=c++20; no random search, assertions enabled):
```
small: total 179847 admissible 168539 rank_pass 168367 dp_pass 172 failures 0 byc 96 12273 92003 64167 0 0 0 0
medium: total 4409926 admissible 3849241 rank_pass 3849241 dp_pass 0 failures 0 byc 80 21552 428590 1583269 1459776 343343 12631 0
```
All 4,017,780 admissible profiles are covered: 4,017,608 by rank and 172 by complete signed residue checks. The C++ source blob a15f155b05f7083c260541eb47e51691f2850b41 was tested locally. Counts refer to marked quotients up to permutation of exterior components, not uncontracted graphs or unique unlabeled marked graphs. The order cutoff and completeness of quotient enumeration are proved above. No Lean end-to-end formalization is claimed.

## 4. Frontier

The direct cycle-space approach is distinct from the existing Lovasz-factor deficit bounds and controls all signs simultaneously. The rank formula itself works on arbitrary signed root graphs, and with appropriate incidence cuts in the normal/root bipartite graph, including arbitrary marked sets. The proved four-terminal universal response is limited by the simple marked induced subgraph and odd marked degrees >=5. Next extend through parallel comparisons and higher-degree passive normals (possibly using connectivity-preserving pairings), then examine degree-three full roots where the universal relative-response statement itself may fail. Independent review, literature priority and a general fixed-pair result remain outstanding; do not increment the original verified count.
