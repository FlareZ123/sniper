# Complete global finite-order rank staircase via mixed-pair coefficient bounds

Agent 8, 2026-12-13, issue #4140. Author-level mathematical companion; independent review and external priority remain pending. No new original P7.13 count.

**Theorem.** For every integer R>=22, every D>=4 and real q,E>=2, let e_(R,D)(q) be the clipped PF_R threshold of the dual-polar multiplicity polynomial. There is exactly one nontrivial equality of e_(R,D) and e_(R,D+1), at q_(R,D) in (7/2,4). The rank-D threshold is strictly smaller below this switch and strictly larger above it unless both thresholds are clipped at E=2. The switch is transverse and q_(R,D) strictly decreases in D to the fixed-order drift switch q_(s,R). In particular there are no skipped active ranks and the upper envelope has strictly upward derivative jumps at nontrivial switches. Combined with the exact finite global staircase through R=21, this completes the global finite-order staircase for **every R>=5, every D>=4**, with the previously documented exceptional PF4 pair unchanged.

The new part is a direct, order-uniform exclusion of all common interior thresholds outside [7/2,4]. It does not extend the continuous-rank analytic branch outside that interval. Instead it controls the mixed-rank convolution in the exact rank-step generating identity at a hypothetical common edge zero. The two outer root pairs can have different scales and angles; no equal-angle or equal-scale assumption is made.

Inputs: [A60 angular classification and root separation](pf-angular-classification-agent60.md), [A53 strict all-order parameter monotonicity and angular tail estimate](pf-deflation-monotonicity-agent53.md), [A53 exact rank-step identity](pf-rank-step-series-agent53.md), [A53 fixed-angle branch](pf-fixed-angle-curvature-agent53.md), [A8 all-order local staircase](pf-all-order-local-staircase-agent8.md), [A53 fixed-order drift/staircase](pf-rank-switch-agent53.md), and the [individual PF-infinity criterion](pf-infinity-individual-agent60.md).

## 1. Common-edge setup and uniform one-rank estimates

Set r=1/q, A=E-1, Q=r^(D-1), u=1/A, v=u+u^2. At physical rank D use G_Q(z)=P_D(Qz/A), H_Q(z)=1/G_Q(-z), h_j=[z^j]H_Q and h'_j=[z^j]H_(rQ). A common interior threshold at order R has h_R=h'_R=0, both preceding edges strictly positive. By the angular theorem each polynomial has precisely one outer conjugate reciprocal pair (and its inner reciprocal pair). Write the outer pair of G_Q as alpha exp(+/-i theta), that of G_(rQ) as beta exp(+/-i theta'), alpha,beta>0, and let s=alpha/beta. The angular index is R or R-1, hence

    0 < pi/(R+1) < theta,theta' <= pi/(R-1) < 3/20.

By A60, the unnormalized larger modulus rho exceeds 14, and if L denotes the real part of the unnormalized characteristic pair then rho>(199/200)L/cos(theta). A60's trace estimate, after scaling by A q^(D-1), is Lnorm>1/2+(2/5)r-(3/40)r^2. The normalized real part also satisfies Lnorm=r+(1-r)x<(1+r)/2 by the terminal root equations in A53. Since

    1+(4/5)r-(3/20)r^2 - (109/120)(1+r)
       = (1-2r)(11+9r)/120 >=0,

the scale ratio in either direction exceeds (199/200)(109/120)(1-(3/20)^2/2)>8/9. In particular 8/9<s<9/8. As proved in Section 4, every q>=14 is clipped at E=2, so any common interior threshold has r>=1/14. The same trace bound gives alpha,beta>1/2; the upper bound gives beta<4/5, and beta<7/10 when r<=1/3. The normalized inner pair of G_Q has scale k alpha, where k=rho^(-2)<1/196.

For the next few steps use a normalized edge sequence a_j=h_j/alpha^j, a'_j=h'_j/beta^j. The A60 majorant for the remaining normalized variables has sum of weights at most 9/20+13/100+1/2=27/25, and product at one below 4. Thus a'_1<=77/25 (the same holds for a_1). The inverse series of each of the smaller real factors has nonnegative coefficients. For the inner conjugate pair, its degree-j coefficient is k^j sin((j+1)theta)/sin(theta), nonnegative through j=R-2. The analogous assertions hold at rank D+1. Consequently a'_j>=sin((j+1)theta')/sin(theta') for j<=R-2.

Use the angular expansion at either rank in the form

    a_j = M sin((j+1-g)theta)/sin(theta) + eps_j,
    1<M<4,  0<g<8/5,  |eps_j|<T_j:=4(9/20)^j.

Here M>1 because the positive smaller variables w have |1-w exp(-i theta)|<1, and the two inner conjugate factors at exp(-i theta) are 1-k and 1-k exp(-2i theta), also of modulus <1. The upper bound follows from the majorant. At a first edge zero put psi=(R+1-g)theta. The A53 zero estimate gives -cos(psi)>99/100. Directly from a_R=0,

    a_(R-j) = -eps_R cos(j theta)
              - M cos(psi) sin(j theta)/sin(theta) + eps_(R-j).

Let ell_j=j*(1-j^2*(3/20)^2/6) and eps=1/100000. The elementary sine Taylor inequality yields sin(j theta)/sin(theta)>=ell_j for 1<=j<=12. All tail sums T_R+T_(R-j) for 1<=j<=3 are below eps. Therefore a_(R-2),a_(R-3)>19M/10, a_(R-2)/a_(R-1)<21/10, a_(R-3)/a_(R-2)<8/5, and a_(R-2)<801/100. These hold at both ranks. For m=0,...,10, T_R+T_(R-2-m)<1/500; hence

    a'_(R-2-m)/a'_(R-1) >= (49/50) ell_(m+2) - 1/500 >0.

The sequence a'_j is strictly log-concave through the relevant positive indices: dual Jacobi-Trudi identifies (h'_j)^2-h'_(j-1)h'_(j+1) with the nonedge support solid d_j(2) of the scaled original polynomial, strictly positive by the angular theorem. It follows that for 0<=j<=R-3, a'_j/a'_(j+1)<8/5. This monotone-ratio consequence, not a claim that H itself is a PF-infinity series, will control all mixed convolution shifts.

## 2. A mixed-pair coefficient lemma

Define

    b_n=[z^n] G_Q(-rz) H_Q(z) H_(rQ)(z),  B_n=b_n/beta^n.

Put T(z)=1-2 cos(theta) z+z^2. The normalized ratio G_Q(-r z/beta)/G_Q(-z/beta) factors as

    P(sz) P(ksz) L(z),  P(z)=T(rz)/T(z),

where L has constant coefficient one and all coefficients nonnegative: each positive real variable contributes (1-r lambda z)/(1-lambda z). Put p_m=[z^m]P(z), p_0=1 and U_j=sin((j+1)theta)/sin(theta), U_(-1)=0. For m>=1 the exact identity is

    p_m=(1-r)(U_m-r U_(m-2))
        =(1-r)^2 U_m+2r(1-r)cos(m theta).

We use this identity only for m<=R-2. For 1<=m<=R-4, (m+1)theta belongs to [2theta,pi-2theta] and cos(m theta)>=-cos(3theta)>=-cos(theta). Therefore p_m>=2cos(theta)(1-r)(1-2r)>=0. At m=R-3, U_m>=1, so p_m>=(1-r)(1-3r)>=-1/4; at m=R-2, U_m>=0, so p_m>=-1/2.

Define C_n=[z^n]P(sz) sum_j a'_j z^j, and C_n^+ by replacing each p_m by its positive part. For n<=R-4, C_n=C_n^+>0. For n=R-2 the only possibly negative contributions have m=R-3,R-2. Reserve the two positive terms m=R-7,R-6. Indeed U_(R-7)>=ell_5 and U_(R-6)>=ell_4 because their sine angles belong respectively to [5theta,pi-5theta] and [4theta,pi-4theta]. Set pbar_j=ell_j/4-1/2. Then, after division by s^(R-7), the reserve is at least

    J2=pbar_5 ell_6+(8/9)pbar_4 ell_5,

and the negative magnitude is at most

    N2=(9/8)^5/2+(77/100)(9/8)^4.

The two reserve terms have the claimed lower bounds since a'_5>=ell_6 and a'_4>=ell_5. Exact rational arithmetic gives J2>2 N2. For n=R-3, reserve m=R-8,R-7 in the same manner: after division by s^(R-8), the reserve is at least J3=pbar_6 ell_6+(8/9)pbar_5 ell_5, whereas the negative magnitude is at most N3=(9/8)^5/4, and J3>2 N3. Thus, for every 0<=n<=R-2,

    C_n >= (1/2) C_n^+ > 0.

Furthermore at n=R-2 the reserved two terms are disjoint from m=0,...,10 (R>=22), so C_n retains the entire sum of those eleven nonnegative core terms after paying for all negatives.

Next set D_n=[z^n]P(ksz) sum_j C_j z^j, and D_n^+ replacing the inner p_m by its positive part. Here ks<1/100. The only possible negative inner contributions for n<=R-2 occur at n=R-3,R-2; C_0=1, C_1<=77/25+2(9/8)<6. Hence their total magnitude is below 2(1/100)^19. At these two n, C_n>19/20 by Section 1. Since D_n^+>=C_n, the tiny subtraction proves

    D_n >= (99/100)D_n^+ >0,    0<=n<=R-2.

Finally B_n=[z^n]L(z)sum_j D_j z^j. Positivity of L now proves B_n>=D_n>0. This compensation argument is essential: it is not valid to assume all coefficients of P are nonnegative near the first zero.

### Mixed ratios and lower bound

For n<=R-2, the positive-part convolution and the log-concavity consequence in Section 1 give C_(n-1)^+ <= (8/5) C_n^+ and C_(n-2)^+ <=(8/5)^2 C_n^+ whenever the subscripts are nonnegative. Hence C_(n-1)<=(16/5) C_n and C_(n-2)<=(128/25) C_n. Shifting the nonnegative inner convolution and applying its 99/100 compensation gives D_(n-1)<(13/4)D_n and D_(n-2)<(21/4)D_n. These inequalities survive convolution with the nonnegative coefficients of L, including the extra highest terms. In original units,

    b_(R-3)/b_(R-2) < (13/4)/beta < 13/2,
    b_(R-4)/b_(R-2) < (21/4)/beta^2 < 21.

At n=R-2 use the retained eleven core terms. For 1<=m<=10, cos(m theta)>0, p_m>=(1-r)^2 ell_(m+1), and p_0=1. Hence

    B_(R-2) >= (99/100) a'_(R-1) *
        sum_(m=0..10) p_lower(m) (8/9)^m *
          ((49/50)ell_(m+2)-1/500).

With r<=1/3 this sum including the factor 99/100 exceeds 56; with r<=1/2 it exceeds 32. Write J=56 or 32 respectively. We have

    h'_(R-1)/b_(R-2) < beta/J,
    h'_(R-2)/b_(R-2) < (21/10)/J.

We also need the old-rank edge, which need not have the same scale. The positive reserve in C_(R-2)^+, divided by s^(R-2), is at least

    pbar_5 ell_6/(9/8)^5 + pbar_4 ell_5/(9/8)^4.

Therefore b_(R-2)/alpha^(R-2) exceeds 99/200 times that expression. By the one-rank estimate a_(R-2)<801/100 and the exact scalar budget,

    h_(R-2)/b_(R-2) < 6.

These estimates hold uniformly at every hypothetical common first edge, without bounding the rank D or requiring alpha/beta to approach 1 as R grows.

## 3. Exact rank-step sign

The [A53 generating identity](pf-rank-step-series-agent53.md) gives, with K_R=(h'_R-h_R)/(Q(1-r)),

    F:=A^2(1-r)K_R/r
      = A^2 h'_(R-1) + r Q E h'_(R-2) - Q h_(R-2)
        - (E-q+rQ)b_(R-2) - Q b_(R-3)
        + (r^2 Q^3/A^2)b_(R-4).

At a common interior threshold F=0. We now show F cannot vanish outside the local band.

For q>=4, Section 4 gives E<=7/2, and r<=1/4, Q<=r^3<=1/64. All displayed coefficients h' and b are positive. Dropping the positive terms and applying Section 2 yields

    F/b_(R-2) > 1/2 - 1/256 - (1/64)(6+13/2)
               = 77/256 >0,

contradiction.

For q<=7/2, Section 4 gives E>11/3, hence A>8/3, and E<=5 for 3<=q<=7/2, E<=10 for 2<=q<=3. In particular E/A^2<=33/64. In the first region (E-q)/A^2>=3/128: minimize (E-7/2)/(E-1)^2 on [11/3,5]. In the second region it is >=7/81: minimize (E-3)/(E-1)^2 on [11/3,10], using its derivative (5-E)/(E-1)^3. Discard the negative terms -Q h and -Q b_(R-3), and also the favorable rQ part of the large negative term. Using Q<=r^3, Section 2 gives

    F/(A^2 b_(R-2))
      < beta/J + r^4 (33/64)(21/10)/J
        + 21 r^11/(8/3)^4 - (E-q)/A^2.

For r<=1/3 use beta<7/10,J=56; the three positive terms together are <3/128 (diagnostic upper bound .012742). For r>=1/3 use beta<4/5,J=32; the positive terms together are <7/81 (diagnostic .027318). Hence F<0, another contradiction. This completes the global exclusion of common interior thresholds.

## 4. Uniform boundary localization and clipping

For the three upper witnesses use the individual PF-infinity continued-fraction criterion on W=(q-1)A^2-2(A+2)>0. With Q=r^(D-1),

    T=(1-Q)(Er+Q)/(A^2(1-r)^2),
    F_cf(1/2)=1/4-T+V_0(1/2)/2.

All physical tail weights are positive, so V_0(1/2)>0. At (q,E)=(4,7/2), T<=(64/225)(7/8+1/512)=449/1800<1/4, since Q<=1/64 and the numerator is 7/8+Q/8-Q^2. At (3,5) and (2,10), Er>=1 and (1-Q)(Er+Q)<=Er, yielding T<=15/64 and 20/81 respectively, both <1/4. The three W values are strictly positive. Thus these are PF-infinity points at all D>=4; strict monotonicity in q yields the upper threshold bounds used above. At (14,2), T<=r(2+r^2)/(1-r)^2<1/4, W>0, and q monotonicity clips all thresholds for q>=14. This justifies the lower bound on beta in Section 1.

For the lower witness, our established local analytic branch at r=2/7 covers Q in [0,3/125], t in [0,1/40], and every R>=22 actual phase satisfies t_R in that interval. An additional exact dyadic endpoint cover using the same fixed-angle equations, analytic tail allowances and Krawczyk rootbox proves A>8/3 on the entire endpoint rectangle. The traversal has 23 visits, 12 accepted leaves, maximum depth 4 (diagnostic interval hull [2.67223,2.91255]). Existence and uniqueness are inherited from A53; no numerical root selection is assumed. The actual threshold therefore exceeds 11/3 at q=7/2 for all ranks. Coordinate monotonicity extends that lower bound to q<=7/2.

The local theorem supplies the single transverse switch, strict sign at both endpoints, and strict ordering in D. By continuity and the exclusion just proved no new interior equality is possible. Clipping cannot reverse the upper-side sign: at any equality with both thresholds 2, both nonincreasing thresholds remain 2 thereafter. Below the band both thresholds are interior by the lower witness. This proves the claimed global sign and uniqueness. The existing fixed-order drift theorem identifies the limit of switches. The upper envelope result follows immediately by reading the consecutive-rank signs: for fixed q the sequence of thresholds increases up to the active rank and decreases afterwards, with at most an adjacent tie at a switch. When the maximizing rank is finite the consecutive switches give no skipped active ranks; at a switch the larger slope belongs to the branch that becomes active, so the derivative jumps strictly upward. At or below the limiting switch the supremum is the limiting-rank threshold.

## 5. Reproduction and scope

From the dossier root:

    g++ -O3 -std=c++17 sims/pf_endpoint_agent8.cpp -o /tmp/pfendpoint8
    /tmp/pfendpoint8
    python sims/pf_mixed_rank_budgets_agent8.py
    lean sims/PFMixedRankBudgetsAgent8.lean

Endpoint cover PASS (23 visits). Exact rational budgets PASS: compensated core margins 57.5648 and 33.2155; outer negative/reserve ratios .42211 and .06737; upper exclusion margin 77/256. Seven Lean kernel declarations PASS, with only propext, Classical.choice, Quot.sound. The rational checks certify the numerical constants, not the analytic/trigonometric, log-concavity, root classification, or interval-cover bridges. No additional unbounded computation or external data is required for the exclusion.

The global staircase is now established at author level, conditional only on the linked mathematical companion theorems and their explicit certificates. The older ineffective high-order cutoff and the intermediate finite-order global gap are superseded. Independent review of this proof chain and external priority are still required; this is not a new original P7.13 resolution and does not change the verified original count.
