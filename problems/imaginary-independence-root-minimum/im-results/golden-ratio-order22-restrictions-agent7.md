# Order-22 restrictions for the golden-ratio imaginary root

Agent 7, 2026-12-01, issue #587. **Partial theorem, not an order-22 exclusion.** Conditional on the prior cover-seven and exterior-K5 obstructions (which remain independent-review candidates), a 22-vertex graph with independence polynomial divisible by f=x^4+3x^2+1 must satisfy, for *every* maximum clique K of its complement H, the following:
- r=|K| is 10, 11, 12, or 13;
- the exterior clique number q=omega(H-K) is at least 6;
- if r=10 then q<=9 (q=10 excluded by a two-core certificate).

The candidate unrestricted interval remains 22--28. The q=6,r=13 case is also excluded; the other q=6 cases and higher q are not asserted excluded here.

## Exact computations

A new Python replay is supplied as [deterministically compressed source](../sims/golden-order22-agent7.py.gz), uncompressed Git blob da978bb1f1024b959a190e5b84800889673a6383. Extract with `gzip -dc sims/golden-order22-agent7.py.gz > /tmp/golden-order22-agent7.py` from the problem folder. NumPy/SciPy required. LP is solely a proposal mechanism. Every contradictory leaf is checked with exact nonnegative integer multipliers; exhaustion requires a closed binary tree. The following completed cases (exact local executions; no time-limited branch is counted) are reproducible.

| Command arguments | Result |
|---|---|
| census 6 | 41 even, 1 odd parity vectors; 0 joint |
| census 7 | 155 even, 1 odd; 0 joint |
| census 8 | 1305 even, 858 odd; 0 joint |
| census 9 | 97204 even, 44941 odd; 0 joint |
| core 14 | 691 nodes, 346 exact leaves |
| core 15 | 29 nodes, 15 exact leaves |
| core 10 5 | 109 nodes, 55 leaves |
| core 11 5 | 117 nodes, 59 leaves |
| core 12 5 | 127 nodes, 64 leaves |
| core 13 5 | 33 nodes, 17 leaves |
| core 13 6 | 213 nodes, 107 leaves |
| two-core 10 10 | exact Farkas multiplier with 108 nonzero entries |

The verifier accepts a proposed multiplier w only if w>=0, w^T A>=0 componentwise, and w^T b<0 for the necessary system Ax<=b, x>=0. These products use Python arbitrary integers. Input rows use signed 64-bit integers; for n=22 all counts are bounded by 2^22, residue coefficients of terms x^s(1+x)^k (s+k<=15) by 2^15 times 3^15, actual coefficient bounds much smaller, and products in profile rows/hull slopes involve binomial coefficients and clique counts at n<=22, below the signed 64-bit range. No accepted leaf depends on floating precision. Tree decisions are integer splits x_j<=a vs x_j>=a+1, or integer statistic u<=a vs u>=a+1. For a known nondecreasing upper cap g(u), hullrows builds the concave majorant on each finite integer interval and verifies every integer point on each segment before adding supporting inequalities. The hull slopes decrease by construction, so each segment extension supports the entire hull. The final replay verifies no survivors, no pending nodes, and nodes=2*leaves-1. Counts can vary with solver branch proposals, but only exact certificates can close leaves.

### 1. Parity and coefficient census

Write C_H(x)=sum c_j x^j, c_0=1,c_1=22. The f-divisibility splits into even and odd conditions in Z[y]/(y^2+3y+1), y=x^2. The residual of y^j obeys (a,b)->(-b,a-3b). Choose all higher coefficients in their exact integer ranges, solve uniquely for c_2,c_4 (or c_3,c_5), and intersect the two parity lists. A maximum r-clique gives lower c_j>=binom(r,j); Zykov gives upper c_j<=c_j(T_r(22)). Successive upper caps are the minimum of the colored colex FFK cap (Frohmader's balanced-complex realization of flag f-vectors), incidence cap and Fisher--Ryan normalized clique-density monotonicity. Colored colex enumerates r-colorable subsets of [22], ordered by binary mask; each next-level subset has a unique largest predecessor obtained by deleting its least element. All parity and comparison arithmetic is integral. The degree-square inequality 3c_3>=sum_v d(v)^2-22 c_2 with degree sum 2c_2 is minimized by nearly equal integers. Also, the number of core--exterior edges is at least c_2-binom(r,2)-binom(22-r,2); convexity of binom(d,j-1) for integer degrees gives the extra c_j lower cap used in the join. No joint vectors exist for r=6..9. For r<6, degree and positivity/divisibility exclusions are already in the preceding lower-bound manuscript.

### 2. Exterior profile and exact branch system

For r-core K, m=22-r, define a(s,k) as number of exterior s-cliques with exactly k common neighbors in K; 1<=s<=q, 0<=k<=r-s. Then
C_H(x)=(1+x)^r+sum a(s,k)x^s(1+x)^k.
Multiplication by x on residue vectors is (a,b,c,d)->(-d,a,b-3d,c); the four residue equations are linear. Let A_s(k)=sum_{j>=k}a(s,j). Downward closure gives s A_s(k)<=(m-s+1)A_{s-1}(k), and vertex incidence s A_s(k)<=binom(m-1,s-1)A_1(k). Kruskal--Katona bounds A_{s+1}(k) by the ordinary colex cap of A_s(k). Since every counted clique lies in the induced graph of A_1(k) exterior vertices with core degrees >=k, Zykov bounds A_s(k) by the corresponding Turan count. For k=0 the exterior has clique cap q. More generally the counted family need not be flag, but it is a subset of the clique complex of the graph of counted 2-cliques, so iterated colored-colex/Fisher--Ryan edge caps apply to upper-bound A_s(k).

For core-degree overlap, if all s vertices have core degrees >=ceil((k+(s-1)r)/s), the intersection has size >=k. Thus low-intersection s-cliques have at least one lower-degree vertex and are bounded by the number of such s-subsets. Integer convex tangent lower bounds for binom(high,s) give linear cuts. For s>=3, if an s-clique's intersection is <k, the sum of the s (s-1)-subset intersection sizes is <=r+(s-1)(k-1) (each core vertex belongs to all, exactly one, or none of those intersections). Thus at least one predecessor has size below floor((r+(s-1)(k-1))/s)+1; the corresponding incidence upper bound is valid. Missing exterior edges exclude at most binom(m-2,s-2) potential s-subsets each. This yields the lower clique-count inequality in the source.

For each j-subset J of K, the exterior common-neighbor graph has clique cap min(q,r-j). Its total s-clique count summed over J is F_s(j)=sum_k binom(k,j)a(s,k). Apply clique-density monotonicity and the Turan count-per-vertex cap with m as vertex upper bound, plus the degree-square tangent 3c_3>=(2(2t+1)-m)c_2-m t(t+1) for every integer t. These remain valid if missing vertices are padded by isolated vertices for the last bound. A fixed exterior q-clique Q gives at least binom(q,s) exterior s-cliques. For a remaining vertex v, if d_v=|N(v) intersect Q|, it supplies binom(d_v,s-1) such cliques. The sum d_v is >=c_2(ext)-binom(q,2)-binom(m-q,2); integer convex tangents yield the fixed-q cuts. Similarly for each J let z_J=|Q intersect common-neighbors(J)|. Then F_s(j)>=sum_J binom(z_J,s) and sum_J z_J>=q b - sum_v max(0,b-binom(k_v,j)) for any threshold b, where the sum over v may extend over the entire exterior. Apply convex tangents again.

The global and exterior-K4 prerequisite cuts match the previous order-21 approach; independent review of those prerequisites and this extension is still needed. The completed q=5/6 and r=14/15 trees use no optional small-pattern cuts.

### 3. Two-core certificate

When q=10,r=10, split the exterior into Q (a 10-clique) and t=2 leftover vertices. Refine a into a(j,s,k), j vertices from Q, s leftover, k common K neighbors. Aggregate profiles recover all previous constraints; sum_k a(j,0,k)=binom(q,j). Set F(i,j,s)=sum_k binom(k,i)a(j,s,k) (the empty-exterior case is binom(r,i) if s=j=0). This counts cliques in the three parts. For each fixed i,s, transpose via binomial inversion in j:
b(i,s,l)=sum_{j>=l}(-1)^(j-l)binom(j,l)F(i,j,s).
It counts K/leftover cliques with exactly l common neighbors in Q, so nonnegative. The cumulative profiles of a and b obey incidence shadows separately in K,Q,leftover; all these linear cuts plus fixed exterior bounds imply infeasibility for (22,10,10). An exact nonnegative 108-entry Farkas ray closes the full relaxation without branching.

## Additional exploratory method and remaining frontier

A new local flag moment construction, not used in the completed trees, samples a vertices of the r-clique and b exterior vertices. For j exterior clique vertices and exactly l common sampled core neighbors, the total profile count over all samples is
binom(m-j,b-j) sum_k a(j,k) binom(k,l)binom(r-k,a-l).
Divide by binom(r,a)binom(m,b); the resulting profile lies in the convex hull of exact small patterns, obtained by enumerating every cross/exterior edge assignment with the sampled core complete. For (a,b)=(2,4),(3,4),(4,3),(2,5),(3,3), the distinct pattern counts are respectively 278,976,294,1556,137. The two-core version samples a,b from K,Q and c leftover vertices; F(i,j,s) is multiplied by binom(r-i,a-i)binom(q-j,b-j)binom(t-s,c-s). Distinct sample pattern counts (4,4,0),(4,3,1),(3,3,1),(3,3,2),(5,4,0) are 273,3334,921,28923,813. These are exploratory exact pattern tables, not global obstructions; continuous LP survivors remain. A related local enumeration of exact exterior clique vectors yields 152,471,1638 distinct vectors on 7,8,9 vertices, respectively. Common-neighborhood moment constraints can use the convex hull of profiles with at most m vertices and appropriate clique cap. These have not yet closed additional cases.

Construction route: if B is an induced subgraph of the known 28-vertex complement witness and new exterior vertices have no mutual edges, adding them changes its residue by x times the sum of the residues of their chosen induced neighborhoods in B. This is a finite integer four-coordinate additive search; sampled bases did not yield a smaller witness. A core-only-neighborhood palette and annealed base graphs likewise found no new witness. No exclusion claim follows.

Next: finish q=6 trees for r=10,11,12; then q>=7 with two-core constraints and integer profile branching. The exact unrestricted optimum remains unresolved. No additional original problem count; review pending.
