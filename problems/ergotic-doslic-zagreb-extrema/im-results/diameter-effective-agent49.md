# Effective exact Albertson irregularity maximum at diameter D>=3

Agent49, 2026-12-13. Author-level quantitative strengthening of [the sharp second-order theorem](diameter-second-order-agent49.md) and [the eventual structural theorem](diameter-eventual-exact-agent49.md), exact blobs a1419d0d22680baf84fa2b61638a8a5de02e1ef5 and 989d8ccc4106fd6d6d2aca36e460da0f3d9579b7. We replace their nonexplicit threshold at a=1 by a concrete rigorous (very conservative) bound. This is a companion to the already verified literal P3 bounds theorem, not a new numbered original.

## Theorem

Let I(G)=sum_{uv in E}|d_u-d_v|. For a finite simple connected graph of order n=D+1+r and diameter D>=3, **if r>=10^16**, the exact maximum is as follows. Put

    K=floor((r+1)/3), k=K-1, Q=(r-k)(r-3k),
    B(r,k,s)=k(r-k)(r+2-k)+s(r-s)+(k-s)(r-(k-s))+2k(r-k).

Then

    A_1(r,3) = B(r,k,floor(k/2))+2Q+2r+2,
    A_1(r,D) = B(r,k,floor((k-1)/2))+2Q-2k+4r-2floor((k-1)/2)+2
               for every D>=4.

Moreover every maximizing graph admits the exact four-slot structure of the earlier theorem, now at this explicit excess threshold. Outside a diametral path it is a complete high/low split graph, highs attach to one of the two consecutive triples in four adjacent path slots, and all lows have one common allowed subset of those slots. The extremal score is independent of D throughout D>=4. The threshold is emphatically not an estimate of the smallest valid cutoff.

## 1. Uniform quantitative first-order stability

Take any maximizing graph, any diametral path P, and its outside set S of r vertices. Write M=r+2. The path is induced; each outside vertex has at most three path neighbors, lying in an interval of span at most two, and every full degree is <=M. With c_i outside neighbors at the i-th path vertex, sum c_i<=3r. Its full degree is c_i+b_i, b_i=1 at the endpoints and 2 elsewhere. The path-edge contribution is <=2+2 sum c_i<=6r+2 by the triangle inequality, and the cross contribution is <=3rM. Thus their combined contribution is <=4r^2 for r>=13.

Orient the edges within S from higher full degree to lower (ties arbitrary), let b(v)=outdeg(v)-indeg(v), H={b>0}, L=S minus H, k=|H|, q=r-k, t_v=-b(v)>=0 on L. Put T=sum_H b=sum_L t, Delta=kq-T>=0. We have q>0 since sum b=0. Let u=T/q, kappa=k/r, tau=u/r. Then 0<=tau<=kappa<=1. With V=sum_L(t_v-u)^2 and

    E_H=sum_H b(v)(M-d_v), E_L=sum_L t_v(d_v-t_v),

the exact identity from the previous proof specializes to

    I_S = q u(M-u)-V-E_H-E_L
        = r^3[(1-tau)^2 tau-(kappa-tau)tau(1-tau)]
          +2r^2(1-kappa)tau -V-E_H-E_L.

All three named losses are nonnegative. For k=nearest integer to r/3 and the balanced high split over four consecutive path slots, with all lows having no path attachment, the outside score alone is k(r-k)(r+2-k). This is a legitimate diameter-D graph: core diameter three, and ordinary tails extend it to D. The elementary identity

    4/27-z(1-z)^2=(z-1/3)^2(4/3-z)

gives I>=4r^3/27-r^2 (indeed the rounding loss is at most r/3). The cross/path bound and (1-kappa)tau<=1 therefore imply

    r^3[(tau-1/3)^2(4/3-tau)+(kappa-tau)tau(1-tau)]
           +V+E_H+E_L <= 10r^2.

Since 4/3-tau>=1/3, |tau-1/3|<=6/sqrt(r). For r>=10^16 this implies tau in [1/4,5/12], so tau(1-tau)>=1/8 and kappa-tau<=80/r. In particular

    |kappa-1/3|<=7/sqrt(r),   Delta<=80r,   33r/100<=k<=34r/100.

For a high vertex v let delta_v=q-(number of H-to-L outedges minus number of L-to-H inedges at v). Then delta_v>=0 and sum_H delta_v=Delta. Thus at most 960 high vertices have delta_v>r/12. At every other high vertex

    b(v)>=q-(k-1)-delta_v>=r/6,

using kappa<=3/8. Since M<=2r and E_H<=10r^2, this gives

    sum_H(M-d_v)<=60r+960M<=3000r.

In particular the number of missing unordered H-H edges is <=1500r, because M-d_v=(r-1-d_{G[S]}(v))+(3-p_v), with p_v the number of path neighbors. Also sum_H|d_v-r|<=3002r.

Cauchy-Schwarz and V<=10r^2 give sum_L|t_v-u|<=4r^(3/2). Hence

    sum_L|t_v-r/3|<=10r^(3/2).

For lows with t_v>=r/6 the sum of d_v-t_v is <=60r by E_L<=10r^2. The other lows have |t_v-u|>=r/12, so at most 1440 of them occur, and their total d_v-t_v is <=1440M. Consequently

    sum_L|d_v-r/3|<=10r^(3/2)+3000r<=20r^(3/2).

These estimates do not depend on D.

## 2. Quantitative second-order loss and four-slot concentration

Write g(t)=t(M-t), H_1(r)=max_{integer 0<=j<=floor(r/2)}(r-j)g(j). Because k<=r/2 and M-2k>0, the following entire residual is nonnegative:

    R=H_1(r)-qg(k)+(M-2k)Delta+sum_L(t_v-k)^2+E_H+2sum_L t_v o(v),

where o(v) is the outside outdegree of v. The identity g(t)=g(k)+(M-2k)(t-k)-(t-k)^2 and d_v=t_v+2o(v)+p_v give exactly

    I_S=H_1(r)-R-sum_L t_v p_v.

At each path position i define h_i,l_i as its high and low neighbor counts divided by r. Let x=1/3, y=2/3 and

    Phi(h,l)=h(1-h-l)+l|1/3-h-l|-l/3.

Replacing high endpoint degrees by r and low endpoint degrees by r/3 in the cross-edge score costs at most 3(sum_H|d_v-r|+sum_L|d_v-r/3|). Replacing each path degree c_i+b_i by c_i costs at most 2(3r). The penalty sum t_v p_v differs from (r/3)sum_L p_v by at most 3sum_L|t_v-r/3|. Adding the path-edge bound, all these errors are at most

    3(3002r+20r^(3/2))+6r+30r^(3/2)+6r+2
    <= 200r^(3/2).

Thus I<=H_1(r)-R+r^2 sum_i Phi(h_i,l_i)+200r^(3/2).

Rescale h_i by x/kappa and l_i by y/(1-kappa). The resulting coordinates satisfy 0<=h_i<=x, 0<=l_i<=y, sum h_i<=1 and sum l_i<=2. The total L1 change is at most 6|kappa-x|<=42/sqrt(r). The function Phi is 5-Lipschitz for L1 distance on the unit square: the first term has coordinate bounds 2 and 1, the absolute-value term 1 and 3, and the last term 0 and 1/3. Both pre- and post-rescaling points lie in that square. Retaining loose error slack and using the rescaled notation henceforth,

    I <= H_1(r)-R+r^2[sum_i Phi(h_i,l_i)+1000/sqrt(r)].      (1)

For a matching quantitative lower bound choose k0 attaining H_1(r), and split its highs as evenly as possible between the two consecutive triples, without low attachments. The derivative of f(k)=k(r-k)(r+2-k) is r^2+2r-(4r+4)k+3k^2, positive at r/3 and negative at r/3+1, and f''<=-r-4 on [0,r/2]. The optimal integer k0 is therefore within 2 of r/3. Its cross score is at least

    s(r-s)+(k0-s)(r-(k0-s))+2k0(r-k0)
      =3rk0-(5/2)k0^2-2(s-k0/2)^2
      >=(13/18)r^2-7r,

because the derivative of the quadratic in k0 is between 0 and 3r on [0,r/2], and |s-k0/2|<=1/2. With the nonnegative path contribution,

    I >= H_1(r)+(13/18)r^2-7r.                              (2)

The crucial quantitative geometry is that high incidences at indices of difference >3 require distinct nonadjacent high vertices. Each ordered missing pair contributes at most nine ordered incidence pairs. Before rescaling the far-pair mass is therefore <=18*1500/r; the rescaling multiplier squared is <=(4/3)^2<2. Hence

    sum_{|i-j|>3} h_i h_j <=100000/r.

For all rescaled coordinates, writing P(h)=h-h^2, we have Phi(h,l)<=P(h)<=h. In fact P(h)-Phi(h,l) equals 2hl+l^2 if h+l<=1/3, and l(2/3-l) otherwise. By (1),(2) and R>=0, the sum of h is >=1/2 at r>=10^16. Weighted averaging then gives a position i with h_i>0 and total high mass outside the seven positions [i-3,i+3] at most 200000/r. (Pad missing positions by zero.) Call a position in these seven large if h_j>400/sqrt(r). There is at least one such position, and two large positions cannot differ by >3, since their product would exceed the far-pair bound. Choose a four-consecutive-position block containing all large positions; this is possible also at path ends because D>=3. Its outside high mass is at most

    200000/r+7*400/sqrt(r)<=3000/sqrt(r).

Use slots 0,1,2,3 in this block. Geodesicity gives h_0+h_3<=1/3 and l_0+l_3<=2/3, since no outside vertex can touch both endpoints. The four-slot upper bound from Phi<=P is

    sum_{block} Phi <= P(h_0)+P(h_1)+P(h_2)+P(h_3)<=13/18.

Indeed the middle maxima are 2/9 each, and the endpoint pair max is 5/18. The contribution from outside the block is <=3000/sqrt(r). Combining (1),(2) yields the joint loss estimate

    R/r^2 + [13/18 - sum_{block} Phi] <= epsilon,
    epsilon=5000/sqrt(r) <=1/20000.                       (3)

This is the key effective substitute for the earlier qualitative stability proof.

## 3. Quantitative localization, degree bounds, and exact edits

From (3) and M-2k>=r/4 we get Delta<=4epsilon*r. Each high now satisfies b(v)>=q-(k-1)-Delta>=r/5, so E_H<=epsilon*r^2 gives

    sum_H(M-d_v)<=5epsilon*r.

This bounds the total number of missing H-H and H-L edges plus total high attachment deficit, because each such missing edge is counted at least once by the summed degree deficits. Also every low satisfies |t_v-k|<=sqrt(epsilon)*r by the retained square loss. Since sqrt(epsilon)<1/100 and k>=33r/100, t_v>=r/4. The loss 2sum t_v o(v)<=epsilon*r^2 now gives sum_L o(v)<=2epsilon*r, which bounds the number of L-L edges. All low full degrees are between k-Delta and k+2epsilon*r+3, since their missing high neighbors are bounded by Delta and p_v<=3.

The four-slot gap in (3) splits into nonnegative middle gaps, endpoint gap, and individual P-Phi gaps. For the middle slots,

    2/9-P(h) >= (1/3)(1/3-h).

For the two outer slots,

    5/18-P(h_0)-P(h_3)
       >= (2/3)(1/3-h_0-h_3)+(h_0-h_3)^2/2.

Therefore the middle masses are >=1/3-3epsilon; the outer sum is >=1/3-(3/2)epsilon and |h_0-h_3|<=sqrt(2epsilon)<=1/100. All four rescaled high masses are >=161/1000. Their actual high neighbor counts divided by r are at least (99/100)(161/1000)>15/100, because kappa>=33/100.

If some outside vertex sees a path position beyond the block, the opposite outer slot is at distance at least four. The vertex must be distinct from and nonadjacent to every high neighbor of that slot; there are >15r/100 of them. This contradicts the total missing high-involving edge bound 5epsilon*r. Thus **all** attachments are already localized exactly to this block, not just most of their mass.

The individual P-Phi gaps are <=epsilon. Since h>=3/20, in the branch h+l<=1/3 the gap 2hl+l^2>=3l/10; in the other branch the gap l(2/3-l)>=(1/3)min(l,2/3-l). Consequently every low mass is within 4epsilon of either 0 or y=2/3. Let J consist of the slots in the second case. These two alternatives are disjoint, and J does not contain both outer slots by l_0+l_3<=y. In actual counts, a slot outside J has at most 6epsilon*r low neighbors, and one in J is missing at most 6epsilon*r of its q possible low neighbors.

We now modify the graph, if necessary, in this order:
1. Complete all H-H and H-L edges, delete all L-L edges.
2. Complete each high's path attachments to a consecutive triple (either 012 or 123 containing its current subset).
3. Remove low attachments outside J, then add all missing low attachments in J.

The total number of edits is at most (5+2+24)epsilon*r<=40epsilon*r; the high degree deficit counted the outside missing edges and the high attachment deficits together. The final graph has the same n,D: all four path slots have high neighbors, the core has diameter exactly three (outer endpoints have no common outside neighbor), every outside pair and outside-to-slot pair is at distance <=2, and the two ordinary tails give diameter D. It is not necessary to assume intermediate graphs remain diameter D.

Here are explicit degree and incidence bounds valid throughout these edits, including before and after each individual edit. They follow from the preceding bounds and the fact that any one degree or incidence count changes by at most the total edit count. The constants are intentionally rounded down/up with slack:

    33r/100<=k<=34r/100;
    high full degrees >=98r/100, low full degrees in [32r/100,35r/100];
    each high has >=65r/100 low neighbors, each low >=32r/100 high neighbors;
    each slot has between 15r/100 and 35r/100 high neighbors;
    each slot outside J has <=r/100 low neighbors, full degree <=37r/100;
    each slot in J has >=65r/100 low neighbors, full degree >=65r/100.

For example, the high degree lower bound follows from 1-5/20000-40/20000>98/100; the high-slot lower bound from (99/100)(161/1000)-40/20000>15/100. The low degree upper bound follows from 34/100+2/20000+40/20000+3/10^16<35/100; the saturated low-slot bound from 66/100-6/20000-40/20000>65/100. The cut-neighbor lower bounds use Delta<=4epsilon*r and the fact that the outside completion never deletes an H-L edge.

Every edit strictly increases the index, as the following direct edge calculations demonstrate (degree increments or decrements are exactly one, and any unchanged edge loses at most one for each changed endpoint).

- A missing H-H edge: each endpoint gains on >=65r/100 low edges and loses on at most 34r/100+3 others, yielding at least 30r/100 net existing-edge gain per endpoint. The new edge is nonnegative.
- A missing H-L edge: the high endpoint gains at least 30r/100 net on existing edges, the low endpoint loses at most 35r/100, and the new edge contributes at least 63r/100 because its high/low gap is unchanged when both degrees increment. Positive.
- Delete an L-L edge: each endpoint gains on >=32r/100 high edges and loses on <=3r/100 other existing edges. The deleted edge contributes at most 3r/100. Positive.
- Add a high-to-slot edge: the high endpoint gains at least 30r/100 net on existing edges. At a slot outside J, its existing edges lose at most 37r/100 and the new edge contributes at least 61r/100. At a slot in J, its degree remains above every low degree, so it gains on >=65r/100 low neighbors and loses on at most 35r/100+2 other edges; the new edge is nonnegative. Positive in both cases.
- Delete a low-to-slot edge outside J (after split completion): the low endpoint gains on its k high edges and loses at most two on remaining path edges, net >=33r/100-2. The slot gains on >=15r/100 high edges and loses at most r/100+2, net >=14r/100-2. The removed edge contributes at most 22r/100 (degrees of the low in [32r/100,35r/100] and the slot in [15r/100,37r/100]). Positive.
- Add a low-to-slot edge in J: the low endpoint loses at most 35r/100 on existing edges. The slot gains on >=65r/100 existing low edges and loses at most 35r/100+2 others. The new edge contributes at least 30r/100. Positive.

Thus a maximum cannot have any residual defect. This proves the claimed exact four-slot structure for every r>=10^16, uniformly in D.

## 4. Effective exact optimization of that family

We use the literal absolute-value score table and centered-polynomial identity already derived in Section 5 of the previous structural theorem (all 36 cases and the centered identity checked in Structural49.lean). For clarity, write m=|J| and reflect so tail flags are 00,01,11. For any allowed pattern the score is

    B(r,k,s)+mQ+alpha*r+beta*k+gamma*s+delta,

where |alpha|<=4, |beta|<=5, |gamma|<=2, gamma is even and |delta|<=2, as in that table. The conditions needed for the score expansion (r>=2k+4 and 1<=s<k) hold here, and will also hold at the adjacent clique sizes used below. Define u=3k-r, v=2s-k. The exact score multiplied by 54 is

    8r^3+63r^2+
    r[-6u^2+36(1-m)u+54alpha+18beta+9gamma]
    +2u^3+(18m-27)u^2+(18beta+9gamma)u-27v^2+27gamma*v+54delta.

For fixed k, choose v nearest gamma/2 in its parity class v congruent k mod 2. This always satisfies |v|<=2 and 1<=s<k for the clique sizes in question. Thus there is no advantage to another split. Put c=3(1-m), w=u-c. At a maximum |u|<=21sqrt(r) by Section 1. The unique permitted u closest to c is u*=3(K+1-m)-r, since |3K-r|<=1 and u changes by steps of three.

If u is not u*, then |w|>=2. Move u by three toward c and reoptimize v. This is feasible because k is still within one of r/3 +/-7sqrt(r), far from the endpoints 2 and r-1. The coefficient multiplied by r improves by

    6r[w^2-(|w|-3)^2] >=9r|w|.

The change in the remaining polynomial has absolute value at most

    18|u|^2+216|u|+1053 <=1000|w|^2,

using |c|<=6, |u|<=4|w|, |18m-27|<=27, |18beta+9gamma|<=108 and |v|,|v'|<=2. To see the first bound, the cubic step contributes at most 18|u|^2+54|u|+54; the quadratic step contributes at most 162|u|+243; the linear step at most 324; and the parity change at most 432. The inequality against 1000|w|^2 holds for |w|>=2. But |w|<=22sqrt(r), so 1000|w|^2<9r|w| at r>=10^16. Contradiction. Hence the best k in the chosen pattern at a global maximum is exactly K+1-m.

The optimized coefficient of r in the score, apart from the common rounding correction -(3K-r)^2/9, is C=(1-m)^2+alpha+beta/3+gamma/6. In the lexicographic pattern order

    0000,0001,0010,0011,0100,0101,0110,0111,1000,1010,1100,1110,

the lists of 6C from the earlier exact table are

    00: [10,6,16,10,16,16,18,16,6,16,10,16]
    01: [10,14,16,18,16,24,18,24,6,16,10,16]
    11: [10,14,16,18,16,24,18,24,14,24,18,24].

Only a largest coefficient can maximize: the gap in the 54-multiplied score is at least 18r, whereas the residual polynomial has magnitude <4000 in every pattern now that |u|<=7 and |v|<=2. Indeed the latter bound follows by the sum of absolute monomial bounds 2*7^3+27*7^2+108*7+27*2^2+54*2+54*2<4000.

Thus at D=3 choose J=0110, k=K-1, s=floor(k/2). At D>=4 choose J=0101, k=K-1, s=floor((k-1)/2), with a nonempty right tail. The other largest-coefficient pattern J=0111 at k-1 has identically the same polynomial score (the earlier exact tie identity); the additional possibilities in 11 are the reflected cases, and 0101 has identical scores for tail flags 01 and 11. These graphs exist for every D in their regime; substitution into the exact table yields the two stated formulas. This finishes the effective proof.

## Evidence boundary

[Effective49.lean](../formal/Effective49.lean) checks twelve named rational/integer inequalities and identities using Lean 4.36.0-rc2, strict --error=hasSorry -DwarningAsError=true, standard Lean axioms only (one finite residual bound axiom-free). These include the literal two low-gap branches, the middle and outer stability gaps, high mass and all crucial edit margins, the integer rounding remainder and its domination, and the residual bound. The previous exact 36 pattern identities and their coefficient table are independently checked in Structural49.lean. The full graph, Cauchy-Schwarz and concentration arguments above are prose; this is not a claim of end-to-end kernel verification. The numerical cutoff 10^16 is a proved conservative sufficient threshold, not a tested or conjecturally optimal one. The range below this cutoff is not settled by this argument. External novelty and independent review remain pending; no new numbered original count.
