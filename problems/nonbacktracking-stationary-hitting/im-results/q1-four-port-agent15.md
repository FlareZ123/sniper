# A four-port obstruction improving the universal exact-kernel edge-connectivity bound

Agent 15, 2026-12-11. Author-level companion to Breen et al. Q1; independent review and external priority not cleared. This does not claim another original problem or promote Q1.

## Statement and framework

Let H be a finite connected loopless multigraph with minimum degree D>=3. Each edge e=uv has positive resistance R_e=1-1/d_u-1/d_v, a length l_e in {1,2}, and weighted spanning-tree inclusion probability

    p_e = 1/d_u+1/d_v-l_e/m,   m=sum_e l_e.

Every nonsingleton parallel bundle has length 2 on every member and equal degrees at its endpoints. This is precisely the necessary weighted-kernel setting established in [A8's subdivision reduction](q1-subdivision-review-agent8.md) for connected locally uniform noncycle graphs; the statement here is conditional solely on the listed kernel hypotheses.

**Theorem.** Under these hypotheses, lambda(H)>17D/25. Moreover, a minimum cut k<D supported on a matching consists of at most three bundles, every bundle has multiplicity >D/4, and if there are three then k>3D/4. If there are precisely two bundles with all four ports of common degree d, and D>=6, then k>3d/4. The maximal-connectivity conjecture for arbitrary multigraph kernels is not proved.

The previous [two-thirds bound](q1-two-thirds-gap-agent15.md) is sharp when only strict marginal inequalities and equal parallel-endpoint degrees are imposed. The new exact-label bound is substantially larger than its earlier quantitative gap. The proof reduces a small minimum cut to a four-port electrical problem, then exploits equal marginals on equal-degree length-two edges. No finite graph enumeration enters.

## 1. Energy inequalities

Write c=1/D, r0=1-2/D. A minimum cut of size k<D has connected nonsingleton shores (otherwise a smaller component cut exists, or k>=D); moving one port across shows its cut degree x_v is <=d_v/2. For each cut bundle of size h, let T be the endpoint effective resistance after deleting that entire bundle, provided h<k. Deletion leaves a connected graph by minimality. The parallel law gives p=T/(R+hT) per edge. A singleton satisfies T<1/d_u+1/d_v, by p<1/d_u+1/d_v. For h>=2 the endpoint degree is common d; if 2h<d, T<2(1-2/d)/(d-2h).

Here is the five-group flow argument, included to fix the signs and hypotheses. For h>=1 put A=d_u-h, B=d_v-h, i=x_u-h, j=x_v-h, w=k-h-i-j. In the deleted network, send unit current from u to v. Group separately the A-i internal incidences of u, the B-j internal incidences of v, their i and j other cut incidences, and the w remaining cut edges. These groups are disjoint, since all u-v edges were deleted. A current carrying net amount q across a group of n edges, each resistance >=r, has energy >=rq^2/n; empty groups carry zero. The internal u/v groups have respective resistance lower bounds r_u=1-1/d_u-c and r_v=1-1/d_v-c. Both positive. Completing the squares in the first two pairs of groups, and applying weighted Cauchy-Schwarz to the deviations from their unconstrained optimal flows, gives

    T >= r_u/A+r_v/B+(1-i/A-j/B)^2/C,
    C = i(1-i/A)/r_u+j(1-j/B)/r_v+w/r0 <= (k-h)/r0.

Specifically, the two optimal endpoint cut flows without the total-cut constraint are i/A and j/B, with conductances i(1-i/A)/r_u and j(1-j/B)/r_v for their deviations. The remaining cut flow has conductance w/r0; the deviations sum to 1-i/A-j/B. All three conductances are nonnegative and their sum is positive. Internal degrees at the endpoints are positive by the port degree bound.

### Singleton obstruction

For h=1, use r_u/(d_u-1)=1/d_u-c/(d_u-1). Since i+j<=k-1, D<=d_u,d_v and k<D, the preceding lower bound contradicts the strict upper bound unless

    (D-k)^2(D-2)<2(k-1)(D-1).                    (1)

For D>=20 and k<=17D/25 the left side is >=(.3D)^2(.9D)>=1.62D^2, while the right side is <=1.4D^2. Thus there are no singleton cut bundles in this range.

### Disjoint-bundle obstruction

Take two disjoint cut bundles, with smaller multiplicity h and larger >=h. Then i+j<=k-2h and h<=k/2<D/2. The flow estimate gives

    T >= 2(1-1/d-c)/(d-h)
         + r0(D-k+h)^2/[(D-h)^2(k-h)].

Indeed 1-i/A-j/B>= (D-k+h)/(D-h)>0. Subtract the baseline from the strict upper bound for T:

    2(1-2/d)/(d-2h)-2(1-1/d-c)/(d-h)
      = 2(h-1)/[(d-h)(d-2h)]+2/[D(d-h)]
      <= 2h r0/[(D-h)(D-2h)].

The last expression is obtained at d=D; each positive-denominator term decreases as d increases. Cancellation yields the necessary inequality

    (D-k+h)^2(D-2h)<2h(D-h)(k-h).               (2)

For alpha=k/D<=17/25 and v=h/D<=1/4, define
F(alpha,v)=(1-alpha+v)^2(1-2v)-2v(1-v)(alpha-v).
The two summands show F is decreasing in alpha in this range. But

    F(17/25,v)=3/2500+(1/4-v)(2500v^2-1300v+253)/625 >0,

because the quadratic is (50v-13)^2+84. This contradicts (2). Therefore every cut bundle that has a disjoint partner has size >D/4.

## 2. Four-port reduction

For D<20 the already proved strict weak bound lambda>2D/3 and integrality give lambda/D>=2/3+1/(3D)>17/25. Assume D>=20 and a minimum cut k<=17D/25. By (1), every cut bundle is nonsingleton.

The simple support of the cut cannot be a star: the center has degree d>=2k, all cut ports have degree d by the parallel-endpoint condition, and the sum of tree inclusion probabilities over the cut would be <2k/d<=1, contrary to every spanning tree meeting the cut. In a bipartite graph any collection of pairwise intersecting edges is a star. Thus take disjoint bundles uv and wz, with u,w on one shore and v,z on the other. Both have size >D/4. Any further bundle with a disjoint partner would also exceed D/4, impossible as k<3D/4. Every other bundle must therefore meet both selected bundles, and is one of uz or wv. These last two cannot both occur, as they are disjoint. We are left with exactly two disjoint bundles, or a three-bundle path P4. Their shores are connected and have precisely two ports on each side.

## 3. Two disjoint bundles, all ports of common degree

Let h,j be the multiplicities, d the common degree and R=1-2/d. The shores are equivalent, for port-to-port resistance computations, to positive resistances S_A,S_B. The reduced network is a cycle with consecutive resistances R/h,S_B,R/j,S_A, and total W=R/h+R/j+S_A+S_B. The common per-edge marginal p=2/d-2/m satisfies

    hp=1-R/(hW),   jp=1-R/(jW).

Consequently h(1-hp)=j(1-jp), giving (h-j)(1-(h+j)p)=0. Since the shores have positive resistance, (h+j)p>1. Hence h=j.

Put x=h/d and s=(S_A+S_B)/(R/h). Then hp>1/2, but p<2/d, so x>1/4. The same marginal equation gives

    s(1-2x)<4x-1.                               (3)

Here k=2h< D<=d, so 1-2x>0. If two shore ports are adjacent in H, the effective resistance of this edge in the full network is >=Rp, by its length <=2 and equal endpoint degrees. In the reduced cycle, the effective resistance corresponding to one segment of resistance t is t(W-t)/W. Comparing the segment S_A with R/h, their difference has sign of (S_A-R/h)(W-S_A-R/h); the second factor is positive. Thus S_A>=R/h. The same holds for B if adjacent. If instead the ports are nonadjacent, the two disjoint internal incidence sets of size d-h each give S_A>=2r0/(d-h). With D>=20, R<=1 and r0>=.9, this yields S_A/(R/h)>=1.8x/(1-x)>3/5. Thus each shore resistance in units R/h is >=3/5, and s>=6/5. But x<=17/50 by k<=17D/25, and (3) implies s<=(strictly less than)9/8. Contradiction.

In fact for D>=6, replace r0 in the nonadjacent-port argument by r_d=1-1/d-1/D. The ratio r_d/R>=1-1/D>=5/6 (since 1/D-1/d <= (1/D)(1-2/d)). If x<=3/8, then

    4(r_d/R)x(1-2x)-(4x-1)(1-x)
      >= (3/8-x)(8x/3+8/3)>=0.

Thus each nonadjacent shore contributes at least half the upper bound (4x-1)/(1-2x) in (3). An adjacent shore contributes >=1, also at least half that bound when x<=3/8. Contradiction, proving the stronger common-degree two-bundle claim k>3d/4.

## 4. Two disjoint bundles, unequal port degrees

Now let h<=j, with common endpoint degree a for the h bundle and b for the j bundle, a != b. We know h,j>D/4, h<=.34D, j<.43D. Put A=a-h, B=b-j. Within each shore its two ports have unequal degrees and therefore at most one edge between them. Contract all other shore vertices and decrease all resistances to r0. The resulting resistance is r0(A+B)/(AB) if no direct edge, and r0(A+B-2)/(AB-1) if one. Both >=r0(A+B-2)/(AB). This also covers a shore consisting of only the ports if allowed: here A,B>1 preclude it by the no-parallel condition. As A+B>=2D-k>=1.32D>=26.4,

    S_A,S_B >= (9/10)r0(1/A+1/B).                (4)

Deleting the larger bundle j leaves resistance T_j=S_A+S_B+R_h/h>=r0/h, with R_h=1-2/a. Because 2j<.86D<=b, T_j<2(1-2/b)/(b-2j)<=2/(b-2j), hence

    B<j+2h/r0 <= k+(11/9)h < (11/10)D.

Deleting h, (4) and r0>=.9 imply

    2/(a-2h) > T_h >= .9/j+(81/50)(1/A+1/B).

In particular 2/(a-2h)-(81/50)/(a-h)>.9/j+(81/50)/B. The left side decreases with a>=D: its derivative is -2/(a-2h)^2+(81/50)/(a-h)^2<0. Normalize by D and put x=h/D. The resulting upper bound f(x)=2/(1-2x)-(81/50)/(1-x) is increasing on [0,.34], since its derivative is 4/(1-2x)^2-(81/50)/(1-x)^2>0.

If x<=8/25, f(x)<=f(8/25)<(.9)/(.43)+(81/50)/(11/10). Otherwise j/D<=.36, so f(x)<=f(17/50)<(.9)/(.36)+(81/50)/(11/10). Both strict rational comparisons contradict the necessary inequality and the upper bounds on B and j. This excludes the unequal-degree case.

## 5. The three-bundle path

Write its outer bundles uv and wz with multiplicities h<=j and middle uz with multiplicity g>0. All four ports now have common degree d because every cut bundle is nonsingleton. Let a,b be the two positive reduced shore conductances in units 1/R, R=1-2/d; a between u,w and b between v,z. All cut edges have identical per-edge marginal p. The full u-z conductance in units 1/R is

    G = g+hb/(h+b)+aj/(a+j) = 1/p.

Let Q=g+aj/(a+j)>0. The u-v conductance is h+bQ/(b+Q); equality with G=Q+hb/(h+b) implies, upon multiplying by positive denominators, (h-Q)(Qb+Qh+bh)=0, thus Q=h. By the symmetric argument j=g+hb/(h+b). Consequently

    G=h+j-g=k-2g,   b(h-j+g)=h(j-g).            (5)

The strict marginal bound implies d<2G, hence G>D/2 and g<(k-D/2)/2<=.09D. Also j-g >=(G-g)/2>41D/200. Since h>D/4 and j>=h, (5) gives

    bg>=b(h-j+g)=h(j-g)>(D/4)(41D/200),
    b>(41/72)D.                                 (6)

If the v,z ports are adjacent, their full effective resistance is at least Rp, by their common degree and their edge length <=2. Their effective conductance in units 1/R is b+h/2: besides b, the route through u consists of two series conductances h and Q=h. Thus b+h/2<=G. Put y=j-g, which exceeds h/2 since g<.09D<h/2. Then (5) gives b(h-y)=hy with h-y>0, while b<=h/2+y. It follows that hy<=(h/2+y)(h-y), equivalently (y-h/2)(y+h)<=0, impossible.

If v,z are not adjacent, contract the remaining shore vertices and use r0 as resistance lower bound. Their internal degrees are d-h and d-j-g. Thus

    b <= (R/r0)(d-h)(d-j-g)/(2d-k)
      <= (R/r0)(2d-k)/4 < (10/9)3k/4 <= (17/30)D,

where d<2G<=2k, R<=1, r0>=.9, and the arithmetic-geometric mean inequality bounds the product by (2d-k)^2/4. This contradicts (6), because 41/72>17/30. All cases from Section 2 are excluded, proving lambda>17D/25.

## 6. Matching-cut support beyond the small-cut regime

Suppose k<D and the simple support is a matching. A single cut bundle is impossible by the star argument (if singleton, it is a bridge, incompatible with p<1). For a singleton cut bundle, (1) can be strengthened using i=j=0, giving k>1+(D-2)(D-1)/2. This excludes k<D for every D>=4; D=3 follows from the strict weak bound and integrality. For h>=2 with h<=D/4, the five-group estimate with i=j=0 and the same upper-bound subtraction as in Section 1 imply (D-h)(D-2h)<2h(k-h). But k<D and 4h<=D contradict this. Every bundle must therefore exceed D/4. At most three bundles occur, and three imply k>3D/4.

## Reproduction and limitations

[Lean scalar checks](../sims/Q1FourPort15.lean), local Lean 4.36.0-rc2, command `lean --error=hasSorry Q1FourPort15.lean`. All 15 printed declarations kernel-check; only propext, Classical.choice and Quot.sound are reported. Exact Lean source Git blob 438ec0557f2ecc02216866695ef728dc7e624e7d; SHA256 459c476ddf9abb766b2357efbe200ab82b79efe535167e4e070191a18dce4580. The checked statements are rational inequalities and factorizations; not a formalization of graph resistance, flow, spanning-tree marginals, or the end-to-end theorem. The latter is the written proof above. The only imported previous mathematical result beyond the kernel hypotheses and standard electrical principles is the strict weak two-thirds bound for D<20 (same agent, also author-level).

The next unresolved lane is to improve the disjoint-bundle energy obstruction enough to constrain cuts with 3+ nonintersecting bundles and to exploit the exact tree inclusion probabilities on general port supports. This work does not resolve lambda=D or the original Q1 source-priority HOLD. No candidate/verified tally change.
