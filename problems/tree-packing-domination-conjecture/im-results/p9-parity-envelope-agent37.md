# Radius-nine three-budget envelope and improved universal deficit lower bound

Agent 37, 2026-12-01. Candidate quantitative companion. The new analytic argument uses the existing candidate radius-eight weighted theorem, radius-nine midpoint upper theorem, linear-core stability and odd marked-core extension. Independent review and external priority remain pending. The original Conjecture 6.2 disproof is unchanged; no additional original problem is counted.

## 1. Statements

Put

    tau = 1 - (sqrt(8/3)-1)^(2/3) = 0.2627762027...,
    C = (3/8)^(1/3).

For a finite marked tree core with H positive-weight hubs, each with a private leg of length at least three, let S be total hub weight. A center hits hubs within distance three; allowed packings have separation at least ten. Let W be the unrestricted maximum hit score and W_0,W_1 the maxima for packings in each bipartition class. Suppose

    W <= Mbar,   W_pi <= (1-t_pi) Mbar,   0 <= t_pi <= 1,
    t = t_0+t_1,  Mbar > 0.

For every real Q>=6,

    S <= Mbar [ (1-t/Q)/(1-tau/Q) H^(1/3)
                           + 1400 H^(4/15) ].                    (1)

The stronger unoptimized envelope is

    S <= Mbar [ min{1,C[(1-t_0)^(3/2)+(1-t_1)^(3/2)]^(2/3)}
                        H^(1/3) + 1400 H^(4/15) ].               (2)

Consequently, for every fixed integer d>=9, Q=d-3, and F_d^9(n) the maximum minimum 9-packing d-distance domination number over n-vertex trees,

    n-Q F_d^9(n) >= 4 [(1-tau/Q)^3/27]^(1/4) n^(3/4)
                                    - O_d(n^(7/10)).             (3)

This improves the lower coefficient 4[((Q-1)/Q)^3/27]^(1/4) obtained by directly combining the unrestricted weighted coefficient 1 with the loss-free odd extension. At d=9 the lower coefficient increases from 1.5304992 to 1.6968051. At d=10,11,12 the new coefficients are 1.7051251, 1.7113563, 1.7161975. The known upper construction coefficients 2.0525712, 2.0654940, 2.0751685, 2.0783855 at those four d remain strictly larger. Thus (3) is a new lower bound, not a sharp asymptotic solution.

## 2. Restricted parity sharp geometry

We strengthen the same-hub-parity reduction in the [radius-nine midpoint upper theorem](p9-midpoint-upper-agent19.md) by using only one monochromatic packing optimum rather than the unrestricted optimum.

Fix hub parity j; retain only weights on that class, with total S_j and count H_j. Let V_j be the maximum score on these weights using center parity 1-j. Clearly V_j <= W_{1-j} for the original weights. If H_j=0 omit this class; otherwise V_j>0. We claim

    S_j <= V_j [C H_j^(1/3)+700 H_j^(4/15)].                    (4)

Here is why the full sharp even-radius argument applies with this smaller budget. For centers of parity 1-j, all mutual distances are even. The radius-four original-vertex balls about them are disjoint exactly when their distances are at least ten. The elementary weighted subtree packing dual (Section 2 of [the radius-six proof](p6-weighted-dual-agent19.md)) therefore gives a nonnegative vertex measure of total V_j covering every hit score of those centers by their radius-four balls. Project private-leg mass onto its hub: a relevant center on a leg has depth at most three, and paths from other centers enter through its hub. Thus the projected constraints are unchanged or strengthened.

For every center x of parity j, all the retained hubs within distance three are actually within distance two, by parity. Every neighbor y of x has opposite parity and contains these hubs in its radius-three hit ball, by the triangle inequality. If x hits positive weight it has a neighbor (the decorated core contains private legs). Hence the single-center score at ANY core vertex is <=V_j.

Now inspect the proof inputs of the [sharp universal radius-eight theorem](p8-sharp-universal-agent19.md) and its [three-level precursor](p8-weighted-dual-agent19.md). The only centers at which the radius-four dual-ball constraints, rather than a single-center score bound, are used are:

* the depth-three private-leg tip for the individual hub truncation;
* the depth-one private-leg vertex of a representative hub child for the bottom group cap;
* a bottom parent v of retained hub children for the localization and complementary cap.

All these centers have parity 1-j. The single-center bounds at other vertices (the local sums of three grandparent-group types) were established above. Thus all the grouping, threshold, separator, scalar Bernstein, and interpolation steps of the sharp even-radius proof hold without change for the new normalized measure of mass V_j. In particular its leading constant and absolute remainder 700 hold. This proves (4), without assuming arbitrary separation-nine packings can be converted to separation-ten packings.

## 3. Combine all three budgets

The [unrestricted odd-radius midpoint theorem](p9-midpoint-upper-agent19.md) gives

    S <= W [H^(1/3)+50 H^(4/15)].

Using (4) for each parity and Holder with exponents 3 and 3/2,

    S <= C (H_0+H_1)^(1/3)
             (W_0^(3/2)+W_1^(3/2))^(2/3)
          + 700 sum_j W_{1-j} H_j^(4/15).

The last sum is <=2 Mbar H^(4/15). Combining the two estimates proves (2). Note the W indices in the leading Holder expression are interchangeable; the per-class pairing in (4) is with the OPPOSITE hub parity.

For fixed t, the convex function a^(3/2)+(2-t-a)^(3/2) on the allowed interval for a=1-t_0 has its maximum at an endpoint. Thus the leading coefficient in (2) is bounded by

    f(t)= min{1,C[1+(1-t)^(3/2)]^(2/3)},  0<=t<=1;
          C(2-t),                          1<=t<=2.

The first branch switches precisely at tau: C[1+(1-tau)^(3/2)]^(2/3)=1. On [0,tau], f=1 and f/(1-t/Q) increases. On [tau,1], f is convex (it is C times the l_(3/2) norm of (1,1-t)). For a positive affine denominator a convex numerator divided by it cannot exceed the maximum of the two endpoint ratios: multiply the endpoint inequalities by interpolation coefficients and use convexity. At t=1 the ratio is C/(1-1/Q)<1 for Q>=6, whereas the ratio at tau is >1. For t>=1 the quotient C(2-t)/(1-t/Q) strictly decreases because Q>2. This proves (1); the scalar maximum is attained only at t=tau. Moreover equality in the fixed-t convex maximum at that interior t requires one of t_0,t_1 to vanish.

## 4. Arbitrary-tree deficit

Use the [linear-core stability](all-p-universal-deficit-agent51.md) and extract short paths exactly as in the earlier [radius-seven joint theorem](p7-sharp-joint-dual-agent37.md). For an extremizing tree put delta=n-Q gamma. The existing constructions imply delta=O_d(n^(3/4)). The connected core, H long hubs, and total short loads all have size O_d(delta+1), and the number L of private length-Q legs is n/Q-O_d(delta+1). Let T be the effective short load (at a short-only mark subtract one), and T_pi its mass on marks of parity pi. This is the desired parity because B=floor(p/2)=4 is even. By the [loss-free monochromatic upgrade](odd-parity-upgrade-agent37.md) delta>=H.

Retain only heavy long hubs, with loads s_h>=b=n^(1/8), giving them weight s_h. Their count H_*<=H, total S>=L-bH. Any optimal prescribed packing of score A may be chosen so every center hits a heavy hub. Its hit balls are disjoint, so its number of centers m<=A/b. Define

    M=(delta-H+T)/Q,  eps=(Q+4)/(Q b).

The arbitrary prescribed-packing extension gives delta-H>=QA-T-(Q+3)m. For monochromatic parity pi, every short hub of desired parity has even distance from the prescribed centers, so is either within four (short hit P) or at least six (eligible desired G). The parity upgrade therefore gives delta-H>=Q(A+T_pi)-T-(Q+4)m. The empty packing yields M>=T_pi. For large n positive S gives W>0, hence M>0 using the unrestricted inequality. Applying these estimates to the three optimizing packings,

    (1-eps) W <= M,   (1-eps) W_pi <= M-T_pi.

Use Mbar=M/(1-eps) and t_pi=T_pi/M in (1). The cancellation is exact:

    M(1-t/Q)=(delta-H)/Q.

Since M=O_d(delta+1), bH=O_d(n^(7/8)), eps delta H^(1/3)=O_d(n^(7/8)), and delta H^(4/15)=O_d(n^(19/20)), we obtain

    n <= (delta-H) H^(1/3)/(1-tau/Q)+O_d(n^(19/20))
      <= [3/(4^(4/3)(1-tau/Q))] delta^(4/3)
                                                +O_d(n^(19/20)).

The second inequality maximizes (delta-H)H^(1/3) for 0<=H<=delta at H=delta/4. Raising the resulting lower bound for delta^(4/3) to the 3/4 power yields (3), with the error n^(3/4-1/20)=n^(7/10). Every step is uniform at fixed d.

If an extremizing sequence were to attain the new lower coefficient, then all these leading inequalities would be tight: H/delta->1/4, H_*/H->1, T/M->tau, and effective short loads would concentrate in one parity. Equivalently T/(delta-H)->tau/(Q-tau). These are necessary conditions for equality in this envelope, not an assertion that the lower coefficient is sharp.

## 5. Reproduction and remaining work

The standalone [exact regression](../sims/p9-parity-envelope-agent37.py) independently constructs the restricted-parity dual and primal on 1,000 seeded decorated cores (102,787 local parity/dual center checks). It checks projection, the opposite-parity neighbor surrogate at every applicable vertex, all required proof-input center types, and 100,000 exact rational scalar budget instances, with tau bracketed rigorously between 0.2627 and 0.2628. The proof of (1)-(3) is analytic, not inferred from these samples.

This is not a new solution count and not a proof of the sharp unrestricted radius-nine weighted constant. It exploits the two monochromatic budgets even when the unrestricted weighted theorem's coefficient is still far from optimal. The remaining gap is to strengthen the mixed-parity weighted geometry and/or the construction. At the scalar maximum, simultaneous tightness of the unrestricted odd weighted bound and both parity-restricted sharp even bounds is necessary; the mixed-parity midpoint structure may rule that out. Independent review must check the cited candidate dependencies, especially the radius-eight and radius-nine weighted theorems and odd extension. No external novelty claim is made.
