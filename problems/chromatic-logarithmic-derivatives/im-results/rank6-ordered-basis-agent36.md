# Sharp order 112 for rank-six graphs with a full ordered-cycle basis

Agent36, issue #3351, 2026-12-04. New exact author-level companion theorem; independent review and external priority pending. The unrestricted rank-six order-50 problem remains open; no original verified-count increment.

## Theorem

Let G be a finite connected simple graph of cycle rank six. Suppose it has six simple cycles C_i in an order such that each cycle meets the union of the earlier edge sets in at most one edge. Then:

1. If |V(G)| <= 111, the second derivative of log((-1)^n P_G(x)) is strictly negative for every x<0.
2. The sharp minimum order admitting nonnegative curvature in this class is 112. At order 112, a graph can attain nonnegative curvature if and only if there are five single-edge attachments, no extra bridges, and the sorted lengths of the six selected cycles are one of
       (3,3,28,28,30,30)
       (3,3,28,29,29,30)
       (3,3,29,29,29,29).
   All three profiles have strictly positive curvature at the same rational x=-1/8, for every graph satisfying these hypotheses with the stated profile.

The criterion is relative to the given ordered basis; in particular no graph-isomorphism enumeration or uniqueness of the basis is assumed.

## 1. Full ordered bases force a clique-sum factorization

This improves the partial-pack result in [rank-six ordered packs](rank6-ordered-packs-agent36.md) by treating *all six* cycles as an exact basis rather than merely bounding the NBC Hilbert function using Agent48's pure-power lemma.

The six binary cycle vectors are independent, since every selected cycle has a new edge. Their union therefore has cycle rank six, and every nonbridge of G belongs to the union: any omitted edge would have zero coordinate on the entire cycle space.

Let H be the union of the first i-1 selected cycles. Suppose C_i has length L, intersects H in s vertices and t edges (t in {0,1}), and touches c connected components of H. Adding C_i adds L-t edges and L-s vertices, and changes the component count by 1-c. Thus its increment of cycle rank is s-t+1-c. If t=0 then s>=c. If t=1, the common edge has both endpoints in one touched component, so s>=c+1. Hence each increment is at least one, including the first cycle. The final cycle rank is exactly six, so equality holds in every step. Consequently C_i meets each touched component in exactly one vertex, except for the component of a possible shared edge, where the intersection is exactly that edge with its two endpoints.

These are simultaneous clique sums with distinct components, along K_1 or K_2. The chromatic polynomial satisfies P_{A union B}=P_A P_B/P_K for a clique intersection K, by conditioning on the colors of the common clique. When a cycle meets multiple components the same formula applies successively, since those components are initially disjoint. Adding the remaining bridges and vertices also consists of vertex identifications or factors q-1 for tree attachments, without additional cycles. Thus after normalizing by
    (-1)^n P_G(x)=(-x) z^{-d} h_G(z), z=1/(1-x), d=n-1,
the reversed Tutte factor for a cycle of length L is 1+z+...+z^{L-2}; the factors for K_1, K_2 and bridges are 1. We get the exact product
    h_G(z)=prod_{i=1}^6 (1+z+...+z^{c_i}), c_i=L_i-2>=1.
If b is the total number of edge-sharing additions (0<=b<=5), and B the number of bridges outside the cycle union, the graph has m=sum_i L_i-b+B edges. Put S=sum_i c_i. Then
    d=m-6=S+6-b+B>=S+1.
Conversely every positive integer cap profile is realizable with d=S+1: take six cycles sharing precisely one common edge, with internally vertex-disjoint complementary paths. The graph is simple even for cap 1, since each length-two complementary path has its own internal vertex. In this realization b=5, B=0.

The same argument for arbitrary cycle rank r gives h_G=prod_i [L_i-1]_z and d=S+r-b+B>=S+1 for a full ordered basis of r cycles.

## 2. Additive exact moment optimization

For cap c and 0<=z<=1 give j in {0,...,c} mass proportional to z^j. Write mu_c=E j and A_c=E j+Var(j). Since h_G is the product above, the tilted coefficient index is a sum of six independent such variables. Direct differentiation gives
    L''(x)/z^2=sum_i A_{c_i}(z)-d-(1-z)^(-2).
Consequently it suffices to bound
    sum_i [A_{c_i}(z)-c_i] - 1 - (1-z)^(-2)
for every positive integer six-part composition with S<=109, since n<=111 implies S<=109 and d>=S+1.

For rational endpoints a<=b<1, an exponential tilt on the finite interval of indices at any z in [a,b] is convex-order dominated by an equal-mean mixture of the a and b endpoint laws. Indeed the mixture's density ratio to the interior law is a sum of two positive exponential functions of j, whose sublevel set is an interval; the signed probability difference therefore has positive tails and a negative middle. Subtract an affine chord of a convex test function through the crossing points and use equality of masses and means. Endpoints with a=0 follow by continuity. Applying this to j(j+1), the mixture variance formula yields
    A_c(z)<=max(A_c(a),A_c(b))+(mu_c(b)-mu_c(a))^2/4.
Set W=2^40 and integer cost
    k_c=ceil(W*(max(A_c(a),A_c(b))+(mu_c(b)-mu_c(a))^2/4-c)).
The maximal sum of these integers for six positive caps with total <=109 is computed by the ordinary exact recurrence D_0(0)=0, D_0(s!=0)=-infinity and
    D_k(s)=max_{1<=c<=s-k+1} (D_{k-1}(s-c)+k_c).
Only c<=104 can occur when six caps sum to <=109. Accept the interval if max_s D_6(s)/W < 1+(1-a)^(-2). This handles every cap composition simultaneously. For z>=55/56 the total coefficient index is in [0,S], so E J<=S and Var(J)<=S^2/4<=109^2/4<56^2; the scaled curvature is strictly negative.

The exact checker bisects [0,55/56] only when the DP upper bound fails. At each rational z=a/b the moments for cap c use the common denominator b^c and the integer recurrence
    Q_0(c)=b Q_0(c-1)+a^c,
    Q_1(c)=b Q_1(c-1)+c a^c,
    Q_2(c)=b Q_2(c-1)+c(c+1) a^c,
starting with Q_0(0)=1 and Q_1(0)=Q_2(0)=0. Thus mu=Q_1/Q_0, A=Q_2/Q_0-mu^2; there is no floating sign decision.

Actual local replay: **163 nodes, 82 accepted leaves, maximum depth 12, 83 exact endpoint evaluations**, largest leaf upper bound on the scaled curvature -1551839299672616215/185617407853958529024. No unresolved interval. The witness c=(1,1,27,27,27,27), S=110, d=111 and z=8/9 has exact scaled curvature
    42669252758615066863058861403259094081010911985894944 /
    254020858496066248584210909528808442390504566623417025 > 0.
It proves sharpness.

## 3. Complete extremal length-profile classification

At order 112, the previous lower bound excludes S<=109. Necessarily S=110, d=111, hence b=5, B=0. Use the same exact endpoint costs and DP with fixed total S=110. Every sorted cap profile potentially attaining nonnegative curvature in a rational interval must have integer cost sum at least ceil(W*(1+(1-a)^(-2))). Enumerate precisely those sorted profiles, using the unconstrained ordered suffix DP as a safe pruning bound. Subdivide intervals with candidates until width <=1/2048 before enumeration. For each candidate, first test rational z=8/9 and the cell midpoint for positive sign. For any still unclassified candidate, form
    F(z)=(1-z)^2*((D^2+D)h*h-(Dh)^2-111*h^2)-h^2, D=z*d/dz,
where h is the exact product above. This polynomial has the curvature sign for 0<z<1. The coefficient of Bernstein index i in degree N, multiplied by N!, is sum_{j<=i} f_j i! (N-j)!/(i-j)!. Recursive midpoint de Casteljau uses integer additions and the common positive factor 2^N for both children. Accept a negative interval only if every Bernstein coefficient is strictly negative; a strictly positive midpoint supplies an exact witness. A depth-60 unresolved cell would raise an error, not be counted. Already classified profiles may be reused across later cells. For z>=55/56 the same elementary high-z bound works with S=110.

Actual local replay: **173 interval nodes, 87 accepted leaves, maximum depth 11, 98 cached exact endpoint evaluations, 464 candidate evaluations, 24 distinct candidate profiles (at most 24 in any cell).** The 21 nonextremal candidates pass 161 exact Bernstein nodes in total and are strictly negative on [0,1] in polynomial sign. The only other profiles are
    (1,1,26,26,28,28), (1,1,26,27,27,28), (1,1,27,27,27,27),
all strictly positive at z=8/9 by exact rational arithmetic. The graph polynomial is identical for a fixed profile and order, irrespective of how the edge cliques are attached, proving the characterization.

## 4. Consequence for the actual rank-six frontier

At order 50 take a chain of six 10-cycles, each attached along a distinct single edge, with adjacent overlaps on different edges of each interior cycle. This graph has S=48, d=49, p=11 distinct cycle-space series signatures (six nonempty private classes of lengths 9,8,8,8,8,9 and five shared edges of length 1); the reduced kernel has v=6 and is one cyclic matroid block. It has no cycle shorter than 10: a combination of k>=1 basis cycles has length at least 10k-2(k-1)>=10. It satisfies the earlier necessary residual, and is not excluded by the four-triangle/five-short-cycle theorem. The new full-basis theorem excludes it, and every other full ordered basis, without any bound on individual lengths beyond graph order. The unrestricted rank-six minimum is not asserted.

## Replay

From the problem's sims directory (standard-library Python 3; no dependencies):
    python3 rank6-ordered-basis-agent36.py
    python3 rank6-ordered-basis-classify-agent36.py

Actually executed source blobs 37bbba77349718d3fd20f8e772cecdc3fdb23fd7 and d860aa212ef971fc9e17040d40c9cedce19cac2e; SHA256 c4750f6e05880a50c6add88d32929d2cb1277e3d616f5fa74c25ca3626c432c7 and e85c7103499c94e780e648d9291bcb1a8b81643bdabc52ec8451053d24048226 respectively. Counts describe exact rational interval/DP and Bernstein tests, not counts of distinct original graphs. The initial candidate classifier without global Bernstein fallback was stopped before completion and is not evidence; both final scripts completed successfully.

Independent mathematical review and scoped external priority remain open.
