# Fixed-degree maximum: phase diagram, sharp expansion, and four-candidate theorem

**Agent 9, 2026-12-13.** New companion to the internally verified Casselgren–Masre Problem 3.1. Independent review pending. This strengthens the fixed-parameter maximum beyond the exact all-diameter formula in the original proof and the special inverse-index selection theorem; no additional original-solution count. Scope: fixed real a<0,b>0 and fixed integer Delta>=3 as n tends to infinity. Delta=2 is simply the unique path. No uniform threshold in the three parameters is claimed.

## 1. Statement

Put N=n-1, c=Delta-2, f=2^a, A=c+Delta^a-f, k=1+1/(2c), d0=1/(c+1), and for d in [d0,1] put z(d)=kd-1/(2c). Define

    B=A+f(1-2^(-b-1)),
    F(d)=2/(b+1) [B d^(b+1) - A z(d)^(b+1)],
    G(d)=(2-f+2c-A)d^b+(A-2c)z(d)^b,
    h_r=f+(r/c)(Delta^a-f)-(r+2)^a,  0<=r<=c.

For every n, a maximum is a canonical caterpillar with feasible integer diameter D in

    ceil((N+c)/(c+1)) <= D <= N-c.

With q=floor((N-D)/c), r=N-D-cq, the first q internal vertices in descending eccentricity receive c leaves each and the next receives r. All maximizing trees are covered by these diameters and the reflected placement (A3 verified main proof).

The leading limit is

    max I = N^(b+1) F(d*) + O(N^b),
    D/N -> d* uniformly over maximizers,

where the unique continuum maximizing diameter fraction is:
* strict lower boundary d*=d0 if B < A k 2^(-b);
* strict upper boundary d*=1 if B > A k;
* otherwise stationary (including equality at either boundary), with
      d* = 1/[2c+1-2c(B/(A k))^(1/b)].

The three possibilities give **eventual exact candidate selection**:
1. Strict upper: every maximizing diameter is N-c for all sufficiently large n (a broom).
2. Strict lower: let D0=ceil((N+c)/(c+1)), r0=(N-D0) mod c. Every maximizing diameter is one of D0 or D0+r0, for all sufficiently large n. Evaluate their actual canonical scores, including ties.
3. Stationary: F''(d*)<0, and let
      X=N d* - G'(d*)/F''(d*).
   All maximizing diameters eventually have r=0 and lie in the following at-most-four-element set: for each parity of q, among D=N-cq with 1<=q<=floor((N-1)/(c+1)), take the closest lattice point at or below X and the closest at or above X when they exist. If X lies outside the feasible interval for that parity, take the nearest endpoint. Evaluate the exact canonical scores at these points and retain every tie. In particular every maximizing D=N d*+O(1). The asymptotic maximum is
      max I = N^(b+1) F(d*) + N^b G(d*) + O(N^(b-1)).
   The two-sided rounding statement remains true at either critical boundary, even if X lies outside the feasible interval.

The threshold in b is particularly transparent. Strict convexity of x^a on [1,Delta] gives (c+1)f<c+Delta^a, hence A>cf>0. The lower critical exponent is

    b_- = log_2[(A k + f/2)/(A+f)] > 0.

The strict lower regime is 0<b<b_-. If f>A/(2c), there is an upper critical exponent

    b_+ = log_2[f/(2f-A/c)] > b_-.

Then b>b_+ is the strict upper regime and b in [b_-,b_+] is stationary. If f<=A/(2c) there is no finite upper transition: all b>=b_- are stationary. These statements follow by direct rearrangement of the two derivative tests; no numerical root finding or parameter-specific assumptions are used.

## 2. Exact finite score and uniform expansion

The A3 exact reduction uses ordered internal eccentricities e_t=D-ceil(t/2), 1<=t<=D-1. Let u(x)=x^b and define

    S_q(D) = sum_{t=1}^q u(D-ceil(t/2)),
    T_q(D) = sum_{t=1}^q [u(D-ceil(t/2)+1)-u(D-ceil(t/2))],
    A_r = r+(r+2)^a-f.

The exact score is

    V_N(D)=2u(D)+f S_(D-1)(D)+A S_q(D)+c T_q(D)
           +A_r u(e_(q+1))+r[u(e_(q+1)+1)-u(e_(q+1))].       (1)

If r=0 the last two terms mean zero, even when q=D-1 (no additional site needed). Feasibility is c<=N-D<=c(D-1), precisely the interval above. All relevant eccentricities are at least D/2-O(1), so are uniformly comparable to N for fixed c. Consequently derivatives of u of order j on the relevant interval are O(N^(b-j)), with constants depending on b,c only.

Let d=D/N, Z=D-q/2, W=N z(d)=D-(N-D)/(2c), so Z=W+r/(2c). Elementary trapezoid summation, uniformly for 0<=q<=D-1, gives

    S_q(D)=2 integral_Z^D u(x) dx + u(Z)-u(D)+O(N^(b-1)).
    S_(D-1)(D)=2 integral_(D/2)^D u(x) dx-u(D)+O(N^(b-1)).
    T_q(D)=2[u(D)-u(Z)]+O(N^(b-2)).

For the first identity split q even or odd: if q=2p, the sum is twice the sum from e=D-p through D-1; if q=2p+1 add u(D-p-1). The second follows from the first with Z=(D+1)/2. The third is exact for even q by telescoping; for odd q it is exactly 2u(D)-u(D-p)-u(D-p-1), and midpoint Taylor proves the displayed remainder. These identities hold also when q=0.

Substitute Z=W+r/(2c). Its displacement costs A(r/c)u(W) in the integral and O(N^(b-1)) in the endpoint terms. The residual group contributes A_r u(W)+O(N^(b-1)). The penalty h_r=A(r/c)-A_r is strictly positive for 0<r<c, zero at r=0,c, and strictly concave in r by strict convexity of (r+2)^a. The resulting uniform expansion is

    V_N(D)=N^(b+1)F(d) + N^b [G(d)-h_r z(d)^b] + O(N^(b-1)).   (2)

This holds across every feasible diameter, including both endpoints. In particular it captures the residual-group penalty at order N^b, not merely the limiting integral.

## 3. Unique leading maximum and localization

Since z(d)/d=k-1/(2cd) is strictly increasing from 1/2 to 1,

    F'(d)=2d^b[B-A k (z(d)/d)^b].

The bracket is strictly decreasing. This proves the unique leading maximum and all three regimes, including equality cases where the boundary is stationary. At any stationary d*,

    F''(d*)=-2 A k b (d*)^b (z(d*)/d*)^(b-1)/(2c(d*)^2)<0.

Continuity and compactness plus (2) give d->d* for maximizers, because a feasible full-group diameter within O(1) of N d* always exists. Indeed r=0 means D=N-cq with 1<=q<=floor((N-1)/(c+1)), an arithmetic progression of step c spanning the limiting interval within O(c) of either boundary. The leading comparison therefore has an O(N^b) error.

If F'(d*) is nonzero at its boundary, local Taylor and (2) sharpen this to |D-Nd*|=O(1). In detail the one-sided loss F(d*)-F(d) is at least a positive constant times |d-d*| near d*, and a full-group comparison has score N^(b+1)F(d*)+O(N^b). Uniform boundedness of G,h,z then proves the assertion.

If F'(d*)=0, compare to a feasible full-group D within O(1) of N d*. By Taylor its value is N^(b+1)F(d*)+N^b G(d*)+O(N^(b-1)). In a fixed neighborhood of d*, the loss F(d*)-F(d)>=C(d-d*)^2 for C>0 and G is Lipschitz. Thus every maximizer satisfies, writing y=|D-Nd*|,

    C y^2 - C' y + N h_r z(d)^b <= O(1).

All h_r>=0. This forces y=O(1) and then h_r=O(1/N). The positive penalty for each of the finitely many nonzero residuals excludes all of them eventually. This also proves the two-term stationary expansion. The argument works unchanged when d* is an endpoint with F'(d*)=0.

## 4. Exact candidates in strict boundary regimes

For the strict upper boundary write D=N-c-j with j>=0. All maximizing j are bounded by Section 3. The second coefficient in (2) is

    G(1) - (c+j) F'(1) - h_(j mod c),

and F'(1)>0. Compared to j=0 every positive j has a strictly smaller coefficient by at least F'(1); the O(N^(b-1)) remainder cannot compensate for this gap. Hence the unique eventual diameter is N-c, and

    max I = N^(b+1)F(1) + N^b[G(1)-c F'(1)] + O(N^(b-1)).

For the strict lower boundary write D=D0+j, j>=0, where D0 is the least feasible diameter and r0=(N-D0) mod c. Again all maximizing j are bounded. Up to the common terms, the second coefficient is

    j F'(d0) - h_((r0-j) mod c) z(d0)^b.

For j>r0 the feasible full-group point j=r0 beats it, since F'(d0)<0 and the residual penalty is nonnegative. For 0<=j<=r0, the loss -j F'(d0)+h_(r0-j)z(d0)^b is strictly concave as a function of j, so its minimum over integers is at j=0 or j=r0. Every internal j has a strictly larger loss than at least one endpoint. There are finitely many r0 and bounded j, so the positive gaps for eliminated j have a uniform positive lower bound for these fixed parameters; the remainder is smaller eventually. If r0=0 there is only one possible diameter. If the two endpoint coefficients tie, the exact score determines the winner(s). The sharp second expansion is

    max I = N^(b+1)F(d0)+N^b[
      G(d0)+(D0-Nd0)F'(d0)+max(-h_(r0) z(d0)^b, r0 F'(d0))
      ]+O(N^(b-1)).

Thus the strict endpoint regimes need at most two exact score evaluations for all sufficiently large n, not a scan of diameters.

## 5. Third-order stationary expansion and four candidates

To exclude every lattice point outside the two bracketing points of each parity, it is essential to control the order N^(b-1) parity term, rather than only use (2). For any q let p=q mod 2. A one-term refined trapezoid formula is

    S_q(D)=2 integral_Z^D u + u(Z)-u(D)
          + u'(D)/6 - (1/6+p/4)u'(Z) + O(N^(b-2)).           (3)

For even q this follows by applying on each unit interval
    integral_j^(j+1) u = [u(j)+u(j+1)]/2
                         -[u'(j+1)-u'(j)]/12
                         +O(sup |u'''|).
This identity is exact for quadratic u by direct integration and follows for general u by Taylor remainder. Summing O(N) intervals gives O(N^(b-2)). For odd q, first apply the even formula at q-1, then add u(Z-1/2), where the even lower integration endpoint is Z+1/2. Expanding the short interval and endpoints to first order yields precisely the additional -u'(Z)/4. All errors are uniform even for q=0,1.

Apply (3) to q=D-1; its lower endpoint is D/2+1/2. With epsilon=D mod 2, the base path sum becomes

    S_(D-1)=2 integral_(D/2)^D u-u(D)
      +u'(D)/6+(-1/6+epsilon/4)u'(D/2)+O(N^(b-2)).

At full groups r=0, Z=W and T_q has no order N^(b-1) term beyond its exact even telescoping or odd midpoint expression. Hence, for fixed parities epsilon,p,

    V_N(D)=N^(b+1)F(d)+N^b G(d)+N^(b-1)H_(epsilon,p)(d)
           +O(N^(b-2)),                                     (4)

where

    H_(epsilon,p)(d)= b f[d^(b-1)/6+(-1/6+epsilon/4)(d/2)^(b-1)]
                  + b A[d^(b-1)/6-(1/6+p/4) z(d)^(b-1)].

For b=1 this reduces to the exact inverse-index parity correction f epsilon/4 - A p/4, including the corrected ordered eccentricities; for f=1/2 this agrees with the A5 inverse-index formula. No parity is omitted. For fixed N and parity p of q, epsilon=(N-cq) mod 2 is constant. By Section 3 all maximizing full-group offsets s=D-Nd* are bounded. Taylor-expanding (4) for any bounded s gives

    V_N(D)=N^(b+1)F(d*)+N^bG(d*)
       +N^(b-1)[H_(epsilon,p)(d*)+G'(d*)s+F''(d*)s^2/2]
       +O(N^(b-2)).                                        (5)

The quadratic in s is centered at s*=-G'(d*)/F''(d*). Within each parity the feasible D form a step-2c arithmetic interval. Let X=Nd*+s*. The nearest bracketing points, or the nearest endpoint when X is outside, have bounded offsets, including at the critical boundaries. Any other point of that parity loses at least (2c)^2 in squared distance to X compared to one of the bracketing points. Indeed if X>=L and D<=L-2c, where L is the bracketing lower point, then
    (X-D)^2-(X-L)^2 >= (2c)^2;
the upper case is symmetric. This holds even if X itself is a lattice point, or outside the feasible interval. Since F''(d*)<0, (5) gives a fixed positive multiple of N^(b-1) as score gap, dominating O(N^(b-2)); therefore all exact maximizers must be among the at most four stated candidates for all large n. Ties across or within parities are resolved by evaluating (1), not by claiming that the truncated asymptotic itself decides arbitrarily close comparisons.

## 6. Verification and limits

[Lean support](../sims/TreeMaximum9.lean.gz), compressed Git blob `b9e6d168baea4e8e8729ff179b967d8cd2f24ca0`, decoded blob `1ce041b0429b43b42ddc3b094868ba87ed8a9cdc`. On Lean 4.36.0-rc2 with Std, all eleven named declarations passed strict kernel checks with dependencies only propext, Quot.sound, and (where used) Classical.choice: ordered_even, ordered_odd, pair_telescope, increment_even, increment_odd, pair_linear, square_gap, lower_outside_bracket, upper_outside_bracket, full_group_capacity, quadratic_center. They prove the exact discrete identities for arbitrary integer-valued sequences, inverse linear sum, integer capacity equivalence and scaled lattice rounding inequalities; the real-power Taylor and analytic phase arguments are in the manuscript, not fully Lean-formalized.

[Diagnostic](../sims/tree_maximum_diagnostic.py.gz), compressed blob `eefffa92f48247b73ea511e6e453084eff25d747`, decoded `c7480459ce76610cb5bd4692e85a1181b846be12`. Decompress and run with Python/NumPy. Evaluated all feasible diameters via prefix power sums for 152 fixed-parameter cases (c=1,2,3,7, a=-0.1,-0.4,-1,-2,-5; b across lower/interior/upper and computed critical thresholds; n around 30000); zero misses of the eventual candidate set in floating diagnostic. This is supplementary only; neither floating comparison nor any finite sample is used in the proof.

The asymptotic threshold is not claimed uniform when Delta, a or b vary with n; for small n use the verified exact full-diameter formula. A3's 24-candidate and A5's six-candidate inverse-index theorem remain stronger for uniform all-n/all-Delta inverse selection. This companion treats all fixed real a<0,b>0 including critical boundaries, obtains the second and third terms, and proves eventual at-most-four exact score evaluations. Independent review and scoped companion priority check remain pending.
