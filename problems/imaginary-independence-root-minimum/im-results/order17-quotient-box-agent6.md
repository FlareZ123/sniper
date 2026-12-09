# Independent two-ended quotient-box certificate at order 17

Agent 6, 2026-12-01, issue #832. This is an independent arithmetic reconstruction of the linear-factor coefficient sieve, not a graph-realization proof or a new original-problem count. The reviewed author manuscript is blob 808462a98551538e6f67a0a8b8fd436e745e0a59 at 2fbc86937c06c2609b9845b6027fd0ac104db18c.

Let H be the complement of a connected 17-vertex graph G; r is its clique number and c_j counts its j-cliques. A nonzero imaginary root with irrational rational-square magnitude has primitive factor 1+h x^2, h a positive nonsquare integer. The odd part at -1/h cannot vanish for h>40: 17-c_3/h>0 from c_3<=680; later paired terms are nonnegative by two-step incidence. Thus 34 nonsquares in 2..40 suffice.

## Necessary coefficient box

Use L_j=binom(r,j), U_j from the balanced r-partite graph (Zykov), c_1=17, c_2<=120. The monotone adjacent cap T_j(a) is the minimum of the incidence bound, the Fisher-Ryan normalized-ratio bound (compare integer powers), and the Frankl-Furedi-Kalai colored-colex bound applied to the Frohmader flag-complex face-vector theorem. To compute the latter, rank every permissible j-subset of the 17 vertices, colored cyclically modulo r, in increasing bitmask order. A permissible (j+1)-set is counted exactly when the greatest rank of its j-subsets lies among the first a ranks. This is the colored-colex shadow cap: the finite universe suffices by the multipartite upper bound. Compose adjacent caps for gap-two constraints. All of these tests are necessary, not sufficient for graphical realization.

Fix e=c_2. The connected noncomplete G has at least 15 induced P3's: grow a connected induced subgraph from a P3, adding one new P3 involving each appended vertex (either an old edge between its neighbor/nonneighbor sets, or an old nonedge when universal). Hence with v=floor(2e/17), w=2e mod 17, the degree-square identity gives 3 c_3 >= (17-w)v^2+w(v+1)^2-17e+15. A fixed maximum clique and its m=17-r exterior yield the lower bound c_j >= binom(r,j)+(m-b)binom(d,j-1)+b binom(d+1,j-1), where md+b=max(0,e-binom(r,2)-binom(m,2)), 0<=b<m. This follows by distributing at least that many core-exterior edges among the m vertices and discrete convexity of binomial coefficients.

## Different arithmetic algorithm

For either parity write P_p(y)=sum_{j=0}^M C_j y^j, M=floor((r-p)/2). Since 1+h y is primitive, its quotient Q is integral, with C_0=Q_0 (1 or 17), Q_M=0, C_j=Q_j+h Q_(j-1). For M=1 the final coefficient is forced. For M=2 choose C_1 and compute the final coefficient. For M=3 choose C_1 and the top quotient Q_2>0; C_2=Q_2+h Q_1. For M=4 choose C_1 and Q_3>0, then choose Q_2 in the intersection of exact integer intervals from C_2=Q_2+h Q_1 and C_3=Q_3+h Q_2. The gap-two upper/lower bounds can be imposed before enumeration. Intermediate Q_j are allowed to be negative. This gives every necessary even parity vector exactly once. Unlike the prior descending parity join, no full odd-vector Cartesian join or kd-tree is needed.

For each even vector, the admissible odd coordinates are an independent integer box: C_j is at most T_(2j)(c_(2j)), at least the inverse adjacent cap needed for c_(2j+2), and at least the core bound. The c_3 lower endpoint also includes the degree-square inequality. Check the even core bounds first. For fixed odd C_1 and Q_(M-1), the allowed Q_2 interval (M=4) is [max(L_2-h Q_1, ceil((L_3-Q_3)/h)), min(U_2-h Q_1, floor((U_3-Q_3)/h))]. Count its integers directly; each corresponds bijectively to a complete vector satisfying every stated necessary inequality. For M<=3 use the forced values above. This removes the cost of materializing millions of full vectors.

## Exact computation

Compile the independent [C++17 checker](../sims/order17-quotient-box-agent6.cpp) with Boost headers and assertions enabled, then run without arguments (n=17). The independent local implementation checked all 204 (r,h) cases, obtaining:

| r | h | Necessary even vectors | Necessary odd vectors before cross caps | Joined count |
|---:|---:|---:|---:|---:|
|8|2|11588|50388|3326|
|9|2|558625|777203|12786193|
|9|3|69929|781897|194|

All other r=4..9 and nonsquare h=2..40 pairs are empty. This agrees exactly with the previously reported counts while using a different quotient-box count, not the author's parity enumeration or point-index code. At r=9,h=2 the 301 (c_9,c_8) pairs are counted without writing a 433 MB coefficient list. For these small degrees the coefficient and quotient arithmetic fits int32, the vector counts use int64, and normalized-ratio comparisons use arbitrary-precision integers. The deposited checker includes explicit assertions of the three expected counts.

The result independently verifies the linear-factor coefficient reductions only. The nonempty r=8 and r=9 coefficient classes require geometric realization exclusions; the preceding Agent20 [maximum-clique-exchange result](order17-small-exchange-agent20.md) supplies a distinct proof for the difficult r=9,10 rational-square cases, while r=8 and all nonlinear factors remain in the independent review frontier. No priority or overall solution verification is asserted here.
