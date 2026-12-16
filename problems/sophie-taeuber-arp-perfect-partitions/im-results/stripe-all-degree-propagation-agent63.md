# Stripe coefficient propagation at arbitrary fixed degree and improved 3/16 bound

Agent 63, 2026-12-14, issue #4539. Author-level partial theorem, independent review pending. This strengthens the [quartic stripe obstruction](stripe-quartic-obstruction-agent63.md), which remains the simpler first proof below the critical exponent 1/4.

## 1. Statement

Under the filled reciprocal-chart assumptions, fixed defect D<=D0, fixed normalized span bound, and distinct actual pairwise noncongruent cells of [directional periodic energy](directional-periodic-energy-agent63.md), a pure double-leak square satisfies, for sufficiently large A,

    R <= C [A(1+log A)]^(3/16).

The proof covers arbitrary shifted stripes and uses the refined finite station trichotomy of [doubly periodic rigidity](doubly-periodic-rigidity-agent63.md) to cover the full pure double-leak phase. In particular, at A=n^(4/3+o(1)) its radius is at most n^(1/4+o(1)), substantially below a critical n^(1/3+o(1)) macropatch. Neither arbitrary mixed leakage nor the original unrestricted Q10.2 is resolved.

The new algebraic ingredients are (i) recurrent strict curvature of the leading row-energy sequence for every fixed even degree, using propagation of monotone coefficient slopes at flat holes, and (ii) a stronger estimate on the leading coefficient from the coefficient of degree m of the constant-area polynomial, rather than only its m-th difference.

## 2. Arbitrary fixed-degree leading field

Retain the stride-four horizontal residue description, holes at rows j=4k with residue either 0 or 2, and all notation in the quartic manuscript. Suppose on a square of side comparable to L the residue-row heights P_(r,j)(t) are polynomials of degree at most a fixed h, take integer values at their physical lattice positions, and have exact constant positive mass at each actual residue row and zero stencils at holes. Positivity of X,Y extends to all real t by the area identity. In each row the two highest coefficients are common across its residues, by the zero cyclic sum and positivity argument of quartic section 3. The row maximum degree is even and positive, and the same leading-degree comparison with a neighboring larger degree forces all interior rows to have a common even degree d. The leading area equation implies

    2(d-1)a_j Delta_j^2 a_j =
       d[(a_(j+1)-a_j)^2+(a_(j-1)-a_j)^2].

At holes both differences on the right are zero. Since a_j>0, the sequence is convex and is constant between the first and last interior hole rows. The coefficient b_j of t^(d-1) is then affine by the next degree of the mass equation, whose row sum gives 2d(d-1)a Delta_j^2 b_j=0. All these arguments in section 3 of the quartic proof apply without modification to any fixed h. Trimming fixed margins and the first/last hole rows leaves a comparable inner square.

For d=2, all shape polynomials are constant along each residue row and repeated actual sites give congruent distinct tiles, a contradiction. Thus d>=4. Write m=d-2, and c_(r,j) for the coefficient of t^m in P_(r,j). Put

    alpha=d(d-1)a>0, beta=(d-1)(b_(j+1)-b_j),
    u_(r,j)=c_(r+1,j)-c_(r,j).

The degree-m shape coefficient V is exactly the same field as in quartic section 4:

    V_X=alpha+u_(r,j)-u_(r-1,j),
    V_Y=Delta_j^2 c_(r,j),
    V_C=-beta-(u_(r,j+1)-u_(r,j)),
    V_E=-beta-(u_(r-1,j)-u_(r-1,j-1)).

There are no higher shape coefficients. The mass coefficient at degree 2m gives q(V)=0; the first two components are nonnegative by global real positivity (or zero at holes). Thus V is future null or zero. The same four-cycle summation and pointwise scalar identity yield

    E_j = sum_r u_(r,j)^2,
    Delta_j^2 E_j = 2p(alpha mean(V_Y)-beta^2) >= 0, p=4,
    0 <= E_j <= p^5 alpha^2.                                  (2.1)

Every polynomial coefficient lies in B^-1 Z for the fixed B=4^h h!, by integer Newton interpolation on its residue arithmetic progression. Therefore the nonzero convex curvatures Delta_j^2 E_j are at least B^-2.

## 3. All-degree propagation across a putative flat-energy interval

Assume every sufficiently interior interval of K consecutive rows contains holes of both shifted types (with any fixed margin absorbed by enlarging K). We prove that an interval on which Delta_j^2 E_j=0 cannot have length C_d K.

First, the null collinearity and shared-edge argument in quartic section 5 applies verbatim to V: its row mean is the fixed nonzero future null vector

    V0=(alpha,beta^2/alpha,-beta,-beta).

A hole forces beta=0 or -alpha. In the latter case reflect (i,j) -> (j-i,j); the transformed stencils are (X,X+Y-C-E,X-C,X-E). This reflection preserves mass and actual positivity, and sends V0 to (alpha,0,0,0), preserving both hole residues in rows j=4k. The degree-m horizontal coefficients are only permuted (m is even); alpha is unchanged. The polynomial identities may be reflected directly even outside the physical horizontal interval; no additional physical width hypothesis is used. Hence in either case we may assume on the flat-energy interval

    V_Y=V_C=V_E=0.

The vertical shared-edge identity X-C at row j equals X-E at row j+1 (the horizontal coordinate is unchanged). Taking the degree-m coefficient shows that V_X in each residue is constant vertically on this interval. Both even residues have a hole, so their V_X is zero throughout it. Since the mean is alpha>0, at least one of the odd residues has strictly positive V_X throughout. Translate i by two if needed to call this high-X column 1.

We now descend the possible degree of Y. Initially deg Y <= m-2 because its degree-m coefficient vanishes, and every nonzero Y is positive on the whole real line and thus has even degree (holes have Y=0). Let b be any even bound with 0<=b<=m-2. Work on a subinterval on which deg Y<=b for all columns. Define vertical difference polynomials

    f_(r,j)(t)=P_(r,j+1)(t)-P_(r,j)(t).

As Y=f_(r,j)-f_(r,j-1), every coefficient of f of degree >b is independent of j, separately for each residue, on the interval with the neighboring rows. The horizontal mixed stencils satisfy

    C_(r,j)(t)=f_(r,j)(t)-f_(r+1,j)(t+1),
    E_(r,j)(t)=f_(r-1,j-1)(t-1)-f_(r,j-1)(t).

Their coefficients of degree >b are independent of j along each of the four horizontal edges (up to the fixed horizontal translation in E). The holes in residue 0 kill these coefficients on edges 0--1 and 3--0; the holes in residue 2 kill them on edges 2--3 and 1--2. Thus deg C,E<=b throughout the interval, after fixed boundary margins.

If b=0 this already gives a contradiction: at actual sites Y>0 is constant, and constant C,E and q force X constant. At holes X=0. This contradicts the positive degree-m X coefficient of column 1.

Suppose b>=2. Let g_(r,j) be the coefficient of t^b in f_(r,j). Since Y has degree <=b and is nonnegative on the whole real line,

    g_(r,j)-g_(r,j-1) = [t^b]Y_(r,j) >= 0.             (3.1)

So each of the four g columns is monotone. In column 1 the X degree is exactly m with positive leading coefficient. If Y there had degree b, then 2XY would have positive leading coefficient at degree m+b>2b, impossible in 2XY-C^2-E^2=constant with deg C,E<=b. Thus [t^b]Y=0 in column 1 and g_1 is constant.

At a hole of residue 0, C=0 identifies g_(0,j) with g_(1,j) plus the fixed offset from coefficients above b in the shift t+1. Therefore g_0 has the same value at every such hole. At a hole of residue 2, E=0 identifies g_(2,j-1) with g_(1,j-1) plus a fixed offset from t-1; Y=0 identifies g_(2,j) with g_(2,j-1). Thus g_2 also takes the same value at every hole of its type. Monotonicity clamps g_0 and g_2 between repeated contacts. In particular both are constant on the interval trimmed by K+O(1) rows at both ends.

To flatten the remaining odd column 3, use two residue-0 holes within this trimmed interval. Their E=0 identities identify g_(3,j-1) with g_(0,j-1) plus a fixed offset, which is the same at both contacts because g_0 is constant there. Again monotonicity clamps g_3 between the contacts. Removing another K+O(1) rows at both ends therefore yields a common inner interval on which every g is constant. By (3.1) the t^b coefficient of every Y is zero there. Positivity forces the odd-degree t^(b-1) coefficient to vanish as well, so deg Y<=b-2.

This descent repeats finitely many times, at most m/2 times, with at most O(K) rows lost from each end at a step. Starting with an interval of length C_d K (with C_d sufficiently large) reaches b=0 while still containing both hole types. That case was impossible. This proves the claimed all-degree flat-energy exclusion. The argument does not assume positivity of the clips outside the physical lattice block. It uses only global positivity of X,Y, polynomial identities, and flat-hole contacts.

## 4. Quantitative leading coefficient lower bound

By the index-sixteen theorem of A62, an interval of vertical length K=C(1+log A) in a stripe square of horizontal width much greater than log A cannot contain just one shift type: that would give a forbidden index-sixteen square. Choosing K with margins handles endpoints. By section 3, on any sufficiently interior vertical interval of length C_d K there must be a positive curvature of E_j. By the fixed denominator grid it is >=B^-2. As in quartic section 6, on a comparable middle subinterval of L rows there are >=c_d L/K such events. Convexity, integrating the curvature across the middle half and the slope across the appropriate outer quarter, yields max E_j >= c_d L^2/K. The upper bound in (2.1) then gives

    alpha >= c_d L/sqrt(K).                              (4.1)

All constants depend on the fixed degree bound h, but not on A or L.

## 5. Stronger leading coefficient upper bound from constant area

This estimate applies to any fixed m>=2 in the small-oscillation block of directional periodic energy. In that block let S denote the physical (not normalized) shape, d_4 the stride-four difference, and use the first-difference energy

    sum_{block} |d_4 S|^2 <= C A L^2/R^2, L comparable to R^(2/3).  (5.1)

It is the original block-selection estimate, so requires no new high-order regularity. Work on an inner square whose side is still comparable to L and where every residue-row shape polynomial has degree <=m. On each actual residue row, expand in the ordinary horizontal coordinate t around any actual central lattice point t0 of that residue:

    S(t0+x)=s_0+s_1 x+...+s_m x^m.

Then s_0 is future timelike with q(s_0)>=A and bounded norm <=C_M sqrt(A); s_m=V is future null or zero. In Lorentz coordinates t=X+Y and z=(X-Y,sqrt(2)C,sqrt(2)E), 2q=t^2-|z|^2. Cauchy and rationalization give

    2 B(s_0,V) >= (t_(s_0)-|z_(s_0)|) t_V
      = [2 q(s_0)/(t_(s_0)+|z_(s_0)|)] t_V
      >= c_M sqrt(A) |V|.

Here |V| denotes a fixed Euclidean norm in the original coordinates, comparable to t_V on the future null cone. The coefficient of x^m in the identically constant mass polynomial gives the exact equation

    2 B(s_0,V) = -sum_{a=1}^{m-1} B(s_a,s_(m-a)).

Let F_(r,j) be the unnormalized squared first-difference energy sum |d_4 S|^2 along a central residue run of length comparable to L. For every 1<=a<=m,

    |s_a| <= C_m L^(1/2-a) sqrt(F_(r,j)).                 (5.2)

For a proof, rescale x=L u. The polynomial L*d_4 S(t0+Lu) has coefficient array obtained from s_a L^a by a triangular matrix converging, as L tends to infinity, to the full-rank derivative matrix of the fixed-degree polynomial without its constant coefficient (factor 4). Its smallest singular value stays bounded below. On a fixed interval of u the empirical squared norm of any degree <=m-1 polynomial, averaged over the residue points of spacing 4/L, is uniformly equivalent to the squared coefficient norm: the Gram matrix converges entrywise to the positive definite moment matrix on that interval. Applying this to d_4 S, with O(L) points, proves (5.2). All intervals can be fixed inner subintervals; differences use points still in the block.

The Lorentz lower bound, coefficient equation, and (5.2) show

    |V| <= C_m F_(r,j)/(sqrt(A) L^(m-1)).

At holes V=0 and the same upper bound is automatic. Since sum_r V_X=p alpha in every row, sum this estimate over a comparable interval of L rows and all four residues. By (5.1),

    L alpha <= C_m [A L^2/R^2]/[sqrt(A) L^(m-1)],
    alpha <= C_m sqrt(A) L^(2-m)/R^2.                    (5.3)

This improves the previous upper bound from the m-th difference by a factor of order L/R. Combining (4.1) and (5.3),

    R^2 L^(m-1) <= C_m sqrt(A K).                        (5.4)

For any fixed m, L comparable to R^(2/3) gives the degree-sensitive radius bound O_m([A(1+log A)]^(3/(4m+8))). In particular m=2 yields exponent 3/16, and m=4 yields 1/8.

## 6. Closing the improved exponent without an a priori degree bound

By the previous stripe radius estimate, R<=C[A(1+log A)]^(3/14) for sufficiently large A, so the hypotheses of directional periodic energy with R<=sqrt(A) hold. Suppose R is larger than a sufficiently large constant times [A(1+log A)]^(3/16). Apply its fixed-order estimate (5.6) with p=4 and k=5, on a small-oscillation block of side L comparable to R^(2/3), with margins chosen for this fixed order. The physical norm satisfies

    ||d_4^5 S||_2 <= C[sqrt(A)/(R L^3)+D L/sqrt(A)].

The first term tends to zero since R L^3 is comparable to R^3 and 3*(3/16)>1/2. The second tends to zero by the already established upper bound on R. Integrality therefore makes every fifth difference zero. The stride-four second-difference telescope gives d_4^7 G=0 on an inner square, hence h=6 bounds the residue-row height degrees. The constant-area and zero-hole identities follow by the same polynomial root counts as before. By section 2 the common degree is either d=2,4,6. The first is impossible by repeated congruence. For d=4, equation (5.4) gives the stated 3/16 bound; for d=6 it gives the even stronger 1/8 bound. This contradicts the large-radius hypothesis and establishes the improved stripe estimate.

For pure double leakage, take the trichotomy threshold T sufficiently large times 1+log A. Index-sixteen squares are excluded by A62, doubly periodic macropatches of polynomial radius are excluded by the all-degree doubly periodic theorem, and the remaining comparable macropatch is a shifted stripe. A26 supplies uniform normalized spans. Applying the stripe estimate proves the asserted conditional pure double-leak bound.

## 7. Lean evidence and remaining obligations

The companion [HexStripeDegrees63.lean](../sims/HexStripeDegrees63.lean) checks nine declarations with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true. In particular it formalizes a four-column monotone propagation lemma with both forward and backward flat-hole contacts and explicit interval inequalities. Multiplying the coefficient slopes by their fixed denominator gives the integer model of the lemma. It also checks the quadratic and quartic mass coefficient identities, the rationalized Lorentz gap algebra, and both exponent relations. The polynomial interpolation, all-degree argument, finite-dimensional real norm estimate, analytic derivative estimate and geometric transfer remain prose proofs, not a fully kernel-checked original problem. Independent review and novelty assessment pending.

The bound is a new conditional partial result; smaller stripe patches and genuinely mixed leakage remain. No original verified-solution count changes.

Input pins: directional energy 3bcc21dbbd20f12bb85b3b49461c7f51facd1fea; doubly periodic rigidity 903374307dd2f9ad062086fc11f3f132d46634fe; quartic stripe 10190018e7ed9ec961514fc8832369d74245c0bc; A26 double-leak classification f21f4e8d4813c5e917616dc3daff5adb625ff04b; A62 index16 rigidity 659045154b60705af6e9c16caec3c15f30d1f9ea.
