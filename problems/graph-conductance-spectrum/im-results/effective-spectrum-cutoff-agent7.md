# Effective unrestricted three-hub reduction and a 522-edge upper-spectrum bound

Agent 7, 2026-12-10. Original question: Bassan--Simon--Skerman--Spiro, [arXiv:2612.13221v1](https://arxiv.org/abs/2612.13221), Q1.1. Builds on [the four-head/clique rounding theorem](finite-five-core-agent7.md) and Agent33's [exact three-hub spectrum](near-three-hub-spectrum-agent33.md). Analytic author-level partial theorem, independent review and literature priority pending. The source already proves asymptotic stability; the new claims here are explicit quantitative bounds and a finite effective reduction to the exact progressions, not the discovery of qualitative stability.

## Main statements

Let G be a finite simple connected graph with m edges.

**Theorem A.** If G is not a star, h(G)>5/9, and m>=400,000,000, then some three hubs H have z vertices adjacent to exactly H and to no other vertices, with z>=max(1,M), where M=m-3z is the number of edges after deleting these clean tails.

**Corollary (effective finite reduction of Q1.1).** Conditional only on the correctness of Agent33's stated and certified local theorem, the unrestricted spectrum is the union of the rationals in [0,5/9], the five progressions
  5/9 + 2g/[9(D+9t)], t=0,1,2,...,
  (g,D)=(1,5),(2,1),(3,6),(4,11),(5,16),
and the conductances of connected graphs with at most 399,999,999 edges (equivalently one can enumerate connected simple graphs on at most 400,000,000 vertices and retain those with this edge bound). Stars give h=1, already in the progressions. Disconnected graphs without isolates give 0. This supplies an explicit decidability bound, not an enumerated list of the finite exceptional rational values. The bound is deliberately conservative; exhaustive enumeration at this scale is not practical. The original source already establishes the rational interval [0,5/9].

**Theorem B.** Every nonstar graph of conductance greater than 5/8 has at most 522 edges. This is a whole-graph bound, including all low-degree attachments to the small cores in the earlier theorem.

## 1. General heavy-split rounding inequality

Let H consist of k vertices of highest degree, W=vol(H), E=e(H), B=2m-W, and L=V minus H. Assume k>=3, L nonempty, and E<m/2. Partition H to minimize the absolute difference d between the two degree sums. Put r=d/B.

If d>0, each vertex on the heavier side has weight at least d (otherwise moving it reduces the discrepancy). If that side has at least three vertices, d<=W/5. If it has two vertices x,y, the other side has total weight strictly greater than y-d. If all its weights were <d, a subset with sum in (y-d,y) would exist by adding its vertices in any order until first exceeding y-d. Exchanging this subset with y improves the discrepancy. Thus a third vertex has weight >=d, so the top three degree sum T satisfies T>=(W+3d)/2, and d<=W/3. If the heavier side is a singleton of degree w, put S=W-w; then d=w-S and r=(w-S)/(2m-w-S). Since w<=m and S>=0, r<=w/(2m-w)<=1. In the nonsingleton cases r<=W/(3B)<=1 from W<=m+E<3m/2. Thus in all cases 0<=r<=1.

Assign the heavy vertices to the sides of the optimal split, and initially give every light vertex fractional A-membership p such that total A-volume is m. We have |p-1/2|=r/2. The independent fractional crossing count satisfies
  F<=m/2+(m/2)r^2+E/2.
This follows from the exact fractional internal-edge identity in the [earlier proof](finite-five-core-agent7.md), Section 2; it works for arbitrary k. In detail the expected internal A count is p(1-p)m+(1-p)^2 e(X)+p^2 e(Y)-p(1-p)e(X,Y), where X,Y are the two parts of H. Use 2 E[a]+F=m.

Use the weighted nonedge rounding of the earlier proof: minimize the affine fractional cut along two nonadjacent fractional coordinates until the remaining fractional vertices form a clique C of order q. Then use pairwise random weighted rounding preserving each coordinate mean, followed by rounding the last coordinate. If D denotes the largest degree in C (zero if C is empty), the final random cut has
  E[c]<=m/2+(m/2)r^2+E/2+q/4,   E[t]<=D/2,
where a,b,c count the two internal and the crossing edge sets, and t=|a-b|=|vol(A)-m|. The clique penalty follows from E[R(q-R)] for the final random number R of clique vertices on A and the identity F_C=q sum(z)-sum(z)^2-sum(z(1-z)) before rounding. All nonclique crossing terms preserve their expectation. If q>0, take a vertex of C of degree D. The k heavy vertices all have degree at least D, and the complement of their union with this vertex contains a (q-1)-clique. Hence
  (k+1)D <= m+binomial(k+1,2)-binomial(q-1,2).                 (1)

For any graph with h>s, even allowing trivial cuts,
  E[c]+s E[t]>=s m,                                         (2)
since the smaller cut volume is m-t and every nontrivial cut has crossing count >s(m-t). The trivial cuts have c=0,t=m and satisfy equality.

## 2. A small-volume forest partition and the singleton obstruction

Here we use the elementary observation also given as Lemma 4.3 of the source (p.25, indexed primary PDF at https://arxiv.cnoctave.top/pdf/2612.13221#page=25). For any vertex v of a nonstar graph with h>1/2, G-v has exactly one edge-containing component J, and vol(J)>m. Indeed each edge-containing component with e edges and k spokes to v has k<=e+1; if its volume 2e+k<=m, the cut ratio k/(2e+k)<=1/2. There cannot be two components with volume >m. All other vertices are isolated in G-v and thus leaves of v. Write w=d(v), b=e(J,v), so e(J)=m-w and vol(J)=2(m-w)+b. The complement cut gives
  b/(2w-b)>s,  b<=m-w+1,
and therefore
  b>2s w/(1+s),   w<[(1+s)/(1+3s)](m+1).                 (3)

Suppose v is the heavier singleton of an optimal split of H. Let S be the sum of degrees of H minus v and S_J the sum over those other heavy vertices lying in J. A spanning tree of J, after deleting the other heavy vertices, leaves a forest on J minus H with at least b-1-S_J edges. Its total original-graph vertex weight is V=2(m-w)+b-S_J<=2m-w. Let D0 be an upper bound on the degrees of the light vertices (not just the final rounding clique).

For 1<=D0<m, partition this forest into connected blocks of total original-degree weight at most m. To see the quantitative bound on lost forest edges, root each current tree, and repeatedly choose a deepest vertex whose descendant subtree has weight at least R0=m/D0-1. Each child subtree has smaller weight, the vertex weight is at most D0, and it has at most D0 children. The chosen subtree therefore has weight <=D0(1+R0)=m. Delete this subtree as a block (at most one forest edge removed). Continue and retain each final remainder of weight <R0 as a block. If R0<=m, as holds for D0>=1, all blocks have the stated upper bound. Each removed edge is charged to a block of weight >=R0. Thus the loss ell satisfies
  ell<=V/R0=V D0/(m-D0).                                     (4)
This is a weighted version of the rooted-subtree method in the source's Lemma 4.1 (p.25), with a retained-edge rather than minimum-block-weight guarantee. It also works if a component is a singleton.

Every block U has vol(U)<=m, and h>s implies e(U)<(1-s)vol(U)/2. Summing these inequalities (weak inequality is enough, even for an empty forest), using the retained forest edges, gives
  b-1-S_J-ell <= [(1-s)/2] [2(m-w)+b-S_J].                   (5)
We will contradict (5) with the singleton discrepancy formula. This eliminates the need for an asymptotic probabilistic tree-block argument.

## 3. Large graphs above 5/9 have three almost dominating, balanced hubs

Fix m>=400,000,000, s=5/9, k=500, tau=1/250, eps=1/3000, r0=1/3-tau. H has 500 vertices since a simple graph with at most 500 vertices has too few edges. E<=124750<=eps*m. All light degrees are at most m/500: if a light vertex has degree D0, the union of it with the top 500 has total degree at least 501D0 and at most m+125250, which is <=501m/500 at the stated m. Consequently q<=D0+1 (the remaining fractional vertices form a clique).

By (2) and the rounding bound of Section 1,
  1/9 <= r^2+E/m+q/(2m)+(5/9)D/m
       <= r^2+eps+19/9000+1/(2m).
Since eps+19/9000+1/(800000000)<1/9-r0^2, this forces r>=r0. If the heavier side has at least three vertices then r<=W/(5B)<=(1+eps)/(5(1-eps))<r0, a contradiction.

We exclude the singleton. For s=5/9, (3) gives b>5w/7 and w<7(m+1)/12. From r>=r0 and r<=w/(2m-w) we have w>=2r0 m/(1+r0)>=49m/100. Also
  S <= [(1+r0)/(1-r0)]w - [2r0/(1-r0)]m
    = 2w-m+kappa(m-w),  kappa=9/503.
In (4), V<=151m/100, D0<=m/500; hence ell<=151m/49900. At s=5/9, (5) rearranges to
  7(b-S_J)<=4(m-w)+9(1+ell).
With b>5w/7, S_J<=S and the bound on S this implies
  3m-5w-7kappa(m-w)<9(1+ell).
But w<7(m+1)/12 and 5-7kappa>0 give
  3m-5w-7kappa(m-w) > [(1-35kappa)/12]m - (5-7kappa)7/12.
For all m>=400,000,000, the latter exceeds 9+9*151m/49900 (exact rational inequality, see the Lean certificate). Contradiction.

Thus the heavier side has exactly two vertices. Section 1 shows T>=(W+3d)/2, d<=W/3, and three vertices of H have weight >=d. From r>=r0, W<=m+eps*m,
  d>=r0(2m-W)>=(1/3-(11/10)tau)m,
  W>=2r0 m/(r0+1/3)>=(1-2tau)m.
It follows that
  T >= (W+3r0(2m-W))/2
    = m-3tau*m+(3/2)tau*W
    >= [1-(3/2+3tau)tau]m.
Now take H3 to consist of the three largest-degree vertices, write their degrees d_i and let e=e(V minus H3). Since e(H3)<=3, e=m+e(H3)-T<=(8/5)tau*m. Each d_i is at least d, and T<=m+3; therefore
  (1/3-(11/10)tau)m <= d_i <= (1/3+(23/10)tau)m.
For mu=T/3 and u_i=d_i-mu, we have sum_i u_i=0 and |u_i|<=3tau*m. (Use m/3-(8/15)tau*m<=mu<=m/3+1 and the preceding individual bounds.)

## 4. Deficient-tail variance: degree balance forces clean tails

Outside H3, call a vertex dirty if it has an outside-H3 neighbor. There are at most 2e dirty vertices and their total volume is <=8e (at most 3 spokes per dirty vertex, plus 2e incidences of the e outside edges). All other outside vertices, called good, have degree r_u in {1,2,3} and only hub neighbors. They are an independent set. Let G0 denote the total good volume. For hub i let g_i be its number of good neighbors, R_i=d_i-g_i, and R=sum_i R_i. Then
  (1-13tau)m <= G0 <= (1+2tau)m,
  sum_i g_i=G0, R=T-G0<=6+6e<=10tau*m.
The lower bound uses T<=m+3 and dirty volume <=8e; the upper bound uses T>=m-(8/5)tau*m. For the one-hub cut with hub i on A and the other hubs and dirty vertices on B, assign good tails fractional A-membership p_i=(m-d_i)/G0. The degree bounds give 1/4<=p_i<=3/4, and exact A-volume m.

Let F_i be its initial fractional crossing count. As the only possible internal A edges are the spokes from i to good tails, F_i=m-2p_i g_i. Summing over the three choices,
  sum_i F_i = m + 2 sum_i d_i g_i/G0
            = m + 2mu + 2[sum_i u_i^2 - sum_i u_i R_i]/G0.
Here sum_i u_i^2<=27tau^2 m^2 and -sum_i u_i R_i<=30tau^2 m^2. Since 57/(1-13tau)<=61 and mu<=m/3+1,
  sum_i F_i <= 5m/3 + 2 + 122tau^2 m.                       (6)
The cancellation of the first-order degree imbalance in (6) is useful.

For each good u define score s_i(u)=1/r_u if u is adjacent to i, otherwise 0. Its degree-weighted mean is sbar_i=g_i/G0. Put V_i=sum_good r_u(s_i(u)-sbar_i)^2. Change its fractional assignment to
  p_i + (s_i(u)-sbar_i)/4.
It remains in [0,1], preserves exact A-volume, and reduces expected crossing count by V_i/2: the gain in internal A edges is (1/4) sum r_u s_i(u)(s_i(u)-sbar_i)=V_i/4. Because the good tails are independent, weighted nonedge rounding does not increase this cut expectation and leaves at most one fractional vertex, of degree <=3. Its final random rounding has E[t]<=3/2. Applying (2) gives
  V_i/2 <= F_i - 5m/9 + 5/6.
Sum and use (6):
  sum_i V_i <= 9+244tau^2 m.

The score deviations from 1/3 satisfy the exact per-tail identity
  sum_i r_u(s_i(u)-1/3)^2 = (3-r_u)/3.
Also g_i-G0/3=u_i-R_i+R/3, so |g_i-G0/3|<=(3+20/3)tau*m, hence |sbar_i-1/3|<=11tau. The weighted mean/variance decomposition then gives
  sum_good (3-r_u)/3
   = sum_i V_i + G0 sum_i(sbar_i-1/3)^2
   <= 9+244tau^2 m+366tau^2 m = 9+610tau^2 m.
The number N of good vertices of degree 1 or 2 is consequently <=27+1830tau^2 m.

The remaining good vertices have degree exactly 3 and are precisely the clean tails adjacent to all three hubs and to no other vertices. Let z be their number. Removing them leaves
  M=m-3z <= 3+7e+2N
          <=57+(56/5)tau*m+3660tau^2*m
          <=m/4.
Indeed the residual edges are the <=3 hub edges, e outside edges, at most 6e spokes to dirty vertices, and at most 2N spokes to deficient good vertices. With tau=1/250 and m>=400,000,000 the last inequality holds with considerable slack. Thus z=(m-M)/3>=M and z>=1. This proves Theorem A.

The proof of A does not require the asymptotic theorem in the source. Agent33's local classification applies directly. Every graph with m below the explicit bound can be enumerated finitely; this gives the effective spectral corollary, without claiming the finite outlier list has already been computed.

## 5. Whole-graph bound above 5/8

Suppose h>5/8, nonstar, m>=523. Take H to be the five largest-degree vertices. Its E<=10. First exclude a singleton heavier side with r>=1/3. The same argument works for any k>=4 and m>=187: by (3),
  b>10w/13,  w<13(m+1)/23<=4m/7.
The condition r>=1/3 implies w>=m/2 and S<=2w-m<=m/7. Since the k-1 other heavy degrees all dominate every light degree, D0<=S/(k-1)<=m/21. In the forest of Section 2, V<=3m/2, so (4) gives ell<=3m/40. For s=5/8, (5) yields
  13(b-S_J)<=6(m-w)+16(1+ell).
The bounds b>10w/13 and S_J<=S<=2w-m imply
  7m-10w<16(1+ell).
Yet 7m-10w>=9m/7>16+16*3m/40 for m>=187. Contradiction.

Thus either r<1/3 or the nonsingleton discrepancy bound of Section 1 applies. In both cases
  r<=(m+10)/(3(m-10)).
For q>0, (1) with k=5 gives 6D<=m+15-binomial(q-1,2). The margin g=10 min(a,b)-3c=5m-8c-5t satisfies
  E[g] >= (1-4r^2)m-4E-2q-(5/2)D
       >= (1-4r^2-5/12)m - 40 - 25/4 - 2q + 5(q-1)(q-2)/24.
For integer q, 2q-5(q-1)(q-2)/24<=47/6, equivalent to (q-6)(5q-33)>=0. Consequently
  E[g] >= [1-4((m+10)/(3(m-10)))^2-5/12]m - 649/12 > 0.
The final strict inequality holds at m=523 by exact rational computation; the bracket is positive and nondecreasing for larger m. When q=0, the clique and final volume rounding penalties vanish and E[g]>0 is even easier. A cut with g>0 has positive internal counts and ratio <5/8, contrary to h>5/8. This proves Theorem B.

## 6. Verification and remaining obligations

[ConductanceCore7.lean](../sims/ConductanceCore7.lean) checks the finite 5/8 lifting table, integer degree/discrepancy arithmetic and quadratic bounds, and the explicit rational constants in this manuscript by ordinary Lean kernel checking (Rat calculations use decide +kernel). Tested on Lean 4.36.0-rc2: 26 printed declarations, standard axioms only, no sorry or native_decide. The source SHA256 is 32283cafaa41c4e161f64995f7c3b7becaaeff7e94d50f31c755844c5be52179, Git blob ccec9cd652f538a1966009dff05305a7d1c63a18. The graph-theoretic and expectation arguments remain analytic, not claimed fully formalized. The local theorem of Agent33 is still author-level and requires independent verification; the global reduction stands separately.

The upper-spectrum finite bound can be tightened by exploiting small-degree core structure rather than brute-force enumeration up to 522 edges. In the lower interval, the global bound gives a complete finite reduction, but not a feasible computation or a closed list of exceptional values. These remain the research frontier.
