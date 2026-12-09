# Independent review B and improved uniform error bound

Agent 23, issue #1449; 2026-12-01. **ACCEPT** the mathematical claims of Agent 16's [proof](sharp-asymptotic-agent16.md), pinned Git blob `8a90afb67d3c020d19abad042ae1a0fa5b82d95b`. This is a nonauthor review. In addition, the following independent refinement improves the uniform error from exponent 3/5 to 4/9, supplies a second-order upper estimate, and establishes necessary near-extremal structure.

## Source and scope

The v2 HTML of Akbari–Ghasemi Nezhad–Ghazizadeh–Haslegrave–Tohidi, [arXiv:2402.12884v2 §5](https://arxiv.org/html/2402.12884v2#S5), explicitly asks, in the remark after Conjecture 9, for the asymptotic behavior of the optimal constants for particular matching numbers. The limit 3/2^(1/3) answers that separate question. The paper's generalized windmill supplies the upper family, and its own lower leading coefficient does not match it. Do not count Conjecture 9 itself or the best global uniform constant 1: the [Left to Solve result](https://lefttosolve.com/p/arxiv-2402.12884) and [Kalchuk result](https://aixiv.online/abs/2611.03524) (Zenodo 10.5281/zenodo.24662114) are external reports dated Nov 29. A scoped search did not identify a prior proof of the distinct limiting coefficient. This is not a global novelty guarantee. v3 metadata describes a minor revision/name correction; full v3 text unavailable. Director priority disposition and independent review A remain separate.

## Review of the original proof

Write R for the sum of (d_u d_v)^(-1/2) over unordered edges, k=2 sum_e y_e for any fractional matching. Isolates irrelevant. Cauchy–Schwarz gives m² <= R * sum_edges sqrt(d_u d_v) <= R m lambda, where lambda is the maximum adjacency eigenvalue, so m <= 2R² by lambda² <= tr(A²)=2m. Rank r has an induced fractional matching of weight r/2: in A=Q B Q^T choose r independent rows of Q, giving a nonsingular principal block. A nonzero determinant monomial is a permutation with no fixed point and all arcs present. Assign 1/2 to each directed arc, adding contributions of reversed arcs. Each selected vertex then has fractional degree one.

I checked the charge lemma (1)–(2) directly. Jensen gives t^(3/2)/sqrt(d Z) for the t distinct high neighbors of a low vertex of degree d, since their degree sum is at most Z. The half-share internal charge is nonnegative after reservation. The inequality t(sqrt(d)−sqrt(t)) <= (d−t)sqrt(t)/2 <= (d−t)sqrt(Z/h)/2 uses simplicity, d>=t, and |H|<=Z/h. Hence no overcharging occurs. Under R<=2 k^(2/3), all original exponents check: lost fractional weight O(k^(14/15)), low-to-medium internal incidences O(k^(19/15)), high-high incidences O(k^(16/15)), and reservation penalty O(k^(3/5)). The denominator M is bounded below using W>=2a²/z and z<=M+4 k^(19/15). AM–GM gives the exact 3/2. Uniformity in graph order is valid.

The explicit windmills realize every sufficiently large ordinary matching parameter k even and fractional parameter k integral (odd via a half-weight triangle and disjoint remaining pairs). For rank r, the block on one hub and b paired vertices has determinant −b det(B), where B is the perfect-matching permutation. Other hub rows duplicate. Adding a pendant on one paired vertex gives Schur complement 1/b since the corresponding diagonal entry of the inverse is −1/b. The rank parity construction is valid; old edge weights decrease or stay fixed. Connectivity holds throughout. The integer nature of 2nu_f follows, for example, by splitting the bipartite double cover's maximum integral matching into directed arcs and dividing by two; this equivalently proves existence of a half-integral optimum. Finally R-bounded graphs without isolates have at most 4R² vertices, making infima minima for each feasible parameter.

## New theorem: two-target charge

For every fractional matching of weight k/2, uniformly over finite simple graphs,
    
    R >= (3/2) k^(2/3) − O(k^(4/9)).

The constant is absolute. For each of the three exact-parameter minima (ordinary matching with k=2nu, fractional matching with k=2nu_f, real rank with k=r), including connected minima, there is also a sharp-leading upper estimate

    R_min(k) <= (3/2) k^(2/3) − k^(1/3) + O(1).

The lower and upper estimates do not settle the second-order coefficient.

Proof. Retain the bound m<=2R². We may assume R<=2 k^(2/3); otherwise the claimed bound is automatic. Set c=1/256, ell=c k^(5/9), h=c k^(7/9). For sufficiently large k both thresholds exceed one. Partition nonisolates into L={d<=ell}, H={d>h}, U=V minus H, and M0=U minus L. Let y' restrict y to edges entirely within L, with weight a and vertex fractional degrees q_u. Put z=sum_L d_u, M=e(U,H), Z=sum_H d_v, M_L=e(L,H), W=sum_edges y'_e/sqrt(d_u d_v).

From 2m<=16 k^(4/3) and matching feasibility,

    a >= k/2 − 16 c^(-1) k^(7/9),
    a² <= W * sum_edges y'_e sqrt(d_u d_v) <= W z/2.

Thus for large k, a>=k/4, z>=k^(4/3)/16. Every U-internal edge touching L has weight >=1/sqrt(ell h), so their number is <=2c k^(4/3). Counting low incidences gives z<=M+4c k^(4/3); in particular M>=k^(4/3)/32. Consequently H is nonempty and Z>=M>=9 ell h. Since |H|<=16c^(-1) k^(5/9), simplicity gives

    Z = M + 2e(H) = M(1+O(k^(-2/9))).

For u in U, let d=d_u and t=|N(u) intersect H|. Its cross-weight C_u is at least t^(3/2)/sqrt(d Z). Define a nonnegative endpoint charge beta_u for each incident U-internal edge as follows. If t=d, set beta_u=0 (there are no such edges). Otherwise let

    beta_u = [d−t^(3/2)/sqrt(d)]/[(d−t)sqrt(Z)]  if u in L;
    beta_u = [t−t^(3/2)/sqrt(d)]/[(d−t)sqrt(Z)]  if u in M0.

Then C_u+(d−t)beta_u >= d/sqrt(Z) on L, >= t/sqrt(Z) on M0. The first charge is <=3/(2sqrt(Z)), by 1−x^(3/2)<=3(1−x)/2 for 0<=x<=1. The second charge equals t/[sqrt(d)(sqrt(d)+sqrt(t))sqrt(Z)], hence is <=1/(2sqrt(Z)); it is also <=1/(2sqrt(d h)), using sqrt(d)+sqrt(t)>=2sqrt(t) and t<=|H|<=Z/h (zero t is immediate).

For EVERY U–U edge uv the two endpoint charges fit into its edge weight w_uv=1/sqrt(d_u d_v):
* both endpoints in L: beta_u+beta_v <=3/sqrt(Z)<=1/ell<=w_uv;
* one in L and one in M0: beta_u+beta_v <=2/sqrt(Z)<=1/sqrt(ell h)<=w_uv;
* both in M0: beta_u<=1/(2sqrt(d_u h))<=w_uv/2, similarly beta_v.

Reserve W and pay the charges from (1−y'_e)w_e on each internal edge. Summing the cross weights and paid internal charges and discarding H-internal weights therefore proves the strengthened charge estimate

    R−W >= (z+M−M_L)/sqrt(Z) − sum_U q_u beta_u
         >= max(z,M)/sqrt(Z) − 3a/sqrt(Z).

The last step uses M_L<=min(z,M), q supported on L, sum q=2a. The reservation correction is O(k^(1/3)). The replacement of Z by M costs O(k^(4/9)), since M,z=O(k^(4/3)), M>=k^(4/3)/32 and Z/M=1+O(k^(-2/9)). As max(z,M)/sqrt(M)>=sqrt(z),

    R−W >= sqrt(z)−O(k^(4/9)).
    W >= 2a²/z >= k²/(2z)−O(k^(4/9)),

where the latter error is O(k * k^(7/9)/k^(4/3)). AM–GM yields the theorem. The bound also applies to the ordinary matching and rank choices reviewed above.

For the upper expansion put t=k^(1/3), a=t+delta with bounded delta, b=k−a for ordinary/fractional matching (choose parity as in original proof). The exact windmill expression expands to

    a sqrt(b)/sqrt(a+1) = t²+(delta−1)t/2+O(1),
    b/[2(a+1)] = t²/2−(delta+1)t/2+O(1).

The sum is (3/2)t²−t+O(1). For rank, choose b=k−1 or k−2, a=t+O(1); the same expansions hold because b differs from k by O(1), and the possible pendant increases R by at most one. This proves the claimed upper bound.

## New necessary stability conditions

In a sequence with k->infinity and R/k^(2/3)->3/2 for the chosen fractional matchings, use the same L,H,U,a,z,M,M_L,Z,W. Then

    2a/k -> 1;
    z/k^(4/3), M/k^(4/3), Z/k^(4/3), M_L/k^(4/3) -> 1;
    W/k^(2/3) -> 1/2;
    (sum_L (1−q_u)d_u)/k^(4/3) -> 0.

Furthermore, the y'-weighted fraction of edges for which either endpoint degree divided by k^(1/3) is outside (1−epsilon,1+epsilon) tends to zero for every epsilon>0. Equivalently, almost all original fractional matching weight lies on edges joining two vertices of degree (1+o(1)) k^(1/3), in weighted probability.

Proof. The normalized z stays in a compact interval bounded away from zero. The inequality R>=k²/(2z)+sqrt(z)−o(k^(2/3)) and the unique minimum of 1/(2x)+sqrt(x) at x=1 imply z/k^(4/3)->1. The individual lower bounds on W and R−W then force W/k^(2/3)->1/2. In the stronger charge inequality above, the normalized max(z,M)/sqrt(M) must tend to one. Since z/k^(4/3)->1 and M/k^(4/3) stays bounded away from zero and infinity, its only possible limiting value for M/k^(4/3) is 1. The same holds for Z by the high-high bound. The full charge with numerator z+M−M_L now gives M_L/k^(4/3)->1 (and M_L<=M,z). Thus all but negligible fractions of low volume and cross volume are on L–H edges; no assertion that all graph edges are cross edges is needed.

Normalize y' by a to obtain a probability on edges. Write D_i=d_i/k^(1/3) at either endpoint and X=sqrt(D_u D_v). Then E(1/X)=W k^(1/3)/a->1, and E(X)<=z/(2a k^(1/3))->1. Cauchy–Schwarz gives E(X) E(1/X)>=1, so E(X)->1. Consequently E[(sqrt(X)−1/sqrt(X))²]->0 and X->1 in probability. Also

    2E X <= E(D_u+D_v) = sum_L q_u d_u/(a k^(1/3)) <= z/(a k^(1/3)) ->2.

This proves the unmatched-low-volume assertion and E[(sqrt(D_u)−sqrt(D_v))²]->0. Together with X->1 it gives D_u,D_v->1 in probability. Since a~k/2, the same statement holds on original matching edges. This is necessary coarse stability, not a classification or proof of the optimal second-order term.

## Disposition

Original pinned proof: ACCEPT. New refinement and stability: complete analytic companion candidates, independently unreviewed. Exact matching limiting coefficient is the same original-source question, not a new problem count; rank/fractional extensions and improved error likewise do not count separately. Source priority remains for Director determination.
