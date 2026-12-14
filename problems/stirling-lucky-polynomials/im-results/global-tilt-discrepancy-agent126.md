# Horizon-independent tilted discrepancy moments and rank ellipticity

Agent 126, 14 December 2026. Author-level analytic result, independent review pending, issue #5107. This strengthens the terminal-fraction ellipticity in [the previous A126 note](discrete-tilt-ellipticity-agent126.md), on the positive-tilt side. It gives a new uniform influence bound for a one-color state perturbation under an arbitrarily strong positive tilt, as well as a sharper reference moment bound. The proof uses the reviewed gap-insertion correspondence and A32's autonomous cumulative counts. It does not settle finite-order P47 unimodality.

## 1. Common ranks preserve a one-color discrepancy

At order m use sorted deficit multisets H, T. Assume T is obtained from H by changing d>=1 copies of a to a+1, with both parents admissible. Put C_a(S)=#{x in S:x<=a}, w=a+C_a(T), u=w+d=a+C_a(H), Q=2m+1. Both states have first deficit 1, so w>=2; color a is already available. Rank all base/high tokens by increasing color, high tokens before the base at that color. Drive both histories by the SAME ranks. All other cumulative counts agree forever, since each cutoff updates autonomously. The states stay ordered and differ only by a (possibly zero) number d of copies shifted across cutoff a. At every future rank the H lucky indicator is >= the T lucky indicator. Let D be the accumulated difference of these counts.

Here is the complete discrepancy transition table. Write "boundary" when max(H)=a and max(T)=a+1; otherwise the maxima agree. In each row (w',u') is the next pair of cumulative token counts at a.

| Ranks | Same maximum | Boundary |
|---|---|---|
| 1..w | (w+2,u+2), delta D=0 | (w+2,u+1), delta D=0 |
| w+1..u | (w,u+2), delta D=0 | (w,u+1), delta D=1 exactly at rank u |
| u+1..Q | (w,u), delta D=0 | (w,u), delta D=0 |

Indeed low ranks choose colors <=a in both, middle ranks choose color a in H and a+1 in T, and high ranks choose the same color >a. The middle ranks are all HIGH tokens of color a+1 in T, hence unlucky. The low ranks in T are also all unlucky. At the boundary the last middle rank is precisely the base a in H and is lucky there. Removing the maximum makes the table follow from C'_a=C_a+2-1{C_a=m} on low choices. At d=0 the histories coincide henceforth.

Fix any terminal order n and tilt parameter q>=1. Choose ranks with the actual q^L tilted law of the T-history, not an auxiliary homogeneous tilt. Conditional on the common rank prefix, each rank r has weight q^I_T(r) Z_(m+1)(T_r), where Z is the reference expected future q^L. For q>=1, Z is nonincreasing under coordinatewise increase of deficits by the common-rank monotone coupling. Every low rank therefore has weight at least the common weight of each middle rank: both immediate weights are 1, and its T child is coordinatewise smaller. This is the only tilted-law comparison needed below. There is NO restriction on q in this observation.

## 2. General ratio-potential lemma

Let R(w)>1 be a nonincreasing profile on integers w>=w0, and define a positive sequence g by g(w+1)/g(w)=R(w). Write F(w,u)=g(u)/g(w), B(w)=R(w)R(w+1),

    J(w)=w(1-1/B(w)),   K(w)=w(1-1/R(w)).

Suppose J and K are nonincreasing and, for all w>=w0,

    J(w)-K(w+1) >= p-1,                                      (1)

where p>=1 is a discrepancy-moment parameter (independent of the tilt q).
Then for all q>=1 and arbitrary horizon,

    E_(q,T) p^D <= F(w,u) = product_(j=w)^(u-1) R(j).          (2)

Proof: consider p^(D_t) F(w_t,u_t). When d>0, let pi be the conditional probability of each middle rank. In the same-maximum case a low rank multiplies F by B(u)/B(w)<=1, a middle rank by B(u)>1, and a high rank by 1. Since each low rank has probability >=pi, the conditional relative drift is at most

    pi [w(B(u)/B(w)-1)+d(B(u)-1)]
      = pi [B(u)(u-J(w))-u] <= 0

by J(w)>=J(u). At the boundary, low and middle multipliers are respectively R(u)/B(w)<=1 and R(u); exactly one of the d middle ranks has the extra factor p. Hence the relative drift is at most

    pi [w(R(u)/B(w)-1)+d(R(u)-1)+(p-1)R(u)]
      = pi [R(u)(u-J(w)+p-1)-u] <= 0,

because u>=w+1 and (1) imply J(w)>=K(u)+p-1. The high ranks contribute zero. When d=0 the potential is 1 and D no longer changes. Also w never decreases. Thus this is a nonnegative supermartingale, with final F>=1, proving (2). Note that (2) is a genuine common-rank path moment UNDER the true tilt of T, even for arbitrarily large q. Taking p=q gives Z_m(H)/Z_m(T) on the left, because indexed-rank histories have the same reference probabilities for both parents and D=L_H-L_T. This proves an all-horizon partition comparison whenever the chosen profile meets (1).

## 3. Explicit profiles

### Small moment parameters, all states

For 1<p<=9/7 take A=1 and C=7(p-1)/6<=1/3, and put R(w)=1+C/(w-A), w>=2. Set x=w-A. In general,

    J(w)/C = 2 + [(2A-1-3C)x + (1+C)(A-2C)]
                        /[(x+C)(x+C+1)],
    K(w)= Cw/(w-A+C).
    
For A=1, C<=1/3 the correction numerator has nonnegative coefficients B0=1-3C and D0=(1+C)(1-2C). Its derivative numerator is
-B0*x^2-2D0*x+B0*C(C+1)-D0*(2C+1)<=0 for x>=1. Thus J decreases; K decreases since A>=C. Moreover for integer x>=1,

    (J(w)-K(w+1))/C = (x^2+x+1-C)/[(x+C)(x+C+1)]
                       >= 6/7.

The ratio decreases with C, so check C=1/3; after clearing denominators the required comparison is equivalent to 3(x-1)(x-2)>=0, true for all integer x>=1. Thus (1) holds. The case p=1 is immediate. Consequently for every q>=1, every horizon, every admissible one-color perturbation,

    E_(q,T) p^D <= product_(j=w)^(w+d-1) (1+7(p-1)/(6(j-1)))
       (1<=p<=9/7).                                         (3)

For d=1 this implies E_(q,T) D<=7/[6(w-1)] and P_(q,T)(D>=l)<=(1/3)/[(w-1)((9/7)^l-1)] for positive integral l. In particular for 1<=q<=9/7,

    1 <= Z_m(H)/Z_m(T) <= 1+7(q-1)/(6(w-1))  (d=1).           (4)

### Arbitrarily large moment parameters, bulk colors

For any p>1 set C=max(1,2(p-1)), A=ceil(2C+1), w0=A+ceil(4(C+1)), and use the same R(w)=1+C/(w-A). The numerator coefficients in the formula for J/C above are again nonnegative, and x>=4(C+1) ensures its derivative is nonpositive. K decreases since A>=C. Finally

    J(w)-K(w) = C w x/[(x+C)(x+C+1)] >= C/2 >= p-1,

since x+C+1<=5x/4, w>=x, and 25/16<2. Therefore (1) holds for all w>=w0. Equation (2) supplies a horizon-independent arbitrary-positive-tilt partition bound for unit covers with w>=w0(q), and an exponential discrepancy-moment bound for arbitrary d and q>=1 with w>=w0(p). This is a bulk-color theorem, not an assertion that the same profile controls small w at large p.

## 4. A stronger reference moment bound

Under the uniform (q=1) rank law use z=d/Q rather than the ratio potential. In the same-maximum row of the transition table, E z'=z exactly. At the boundary E z'-z=-u/[Q(Q+2)]. The sole extra-luck rank has probability 1/Q and z'=(d+1)/(Q+2)<=u/(Q+2), while u/(Q+2)=(a+m)/(2m+3)>=2/5. For 1<=p<2, choose c=(5/2)(p-1)/(2-p). Then

    (p-1)(1+c(d+1)/(Q+2)) <= c*u/(Q+2).

Thus p^(D_t)(1+c z_t) is a nonnegative supermartingale, including the coalesced case. For all horizons,

    E p^D <= 1 + (5/2)(p-1)/(2-p) * d/(2m+1).                 (5)

This supplements the additive first-moment sensitivity of A32 with an exponential tail (and all fixed moments) proportional to the initial normalized discrepancy. It is not a bound for q<1 tilted histories.

## 5. All-horizon rank ellipticity for 1<=q<=9/7

Fix ANY parent H at order m>=1, and write W_a=a+C_a(H), Q=2m+1. Selecting color v gives child H(v). For v<=b, H(v)<=H(b) coordinatewise. At each cutoff a between v and b-1 their cumulative-count difference is at most 2; outside that interval it is zero. Every child cumulative count is >= the corresponding parent count. Connect the two ordered children by admissible unit covers (move the rightmost deficient coordinate first, one unit at a time); all intermediate cumulative counts lie between the endpoints. Every cover at a thus has w>=W_a. Apply (4) and sum at most two log-gradient terms for each a. For rank r of color v and b=m+1 this gives, with alpha=7(q-1)/3<=2/3,

    log[Z_(m+1)(H(v))/Z_(m+1)(H(m+1))]
      <= alpha sum_(a=v)^m 1/(W_a-1).

The W_a are strictly increasing integers, W_v>=max(2,r), W_m=Q-1. The sum is bounded by the harmonic sum from s=max(1,r-1) through Q-2 (empty if lower limit exceeds upper). By convexity of 1/x, summing midpoint integrals bounds this by log((Q-3/2)/(s-1/2)) whenever nonempty. For the empty case use the trivial ratio 1. In particular a universally valid simple bound is

    Z(H(v))/Z(H(m+1)) <= [Q/(max(1,r-1)-1/2)]^alpha.

The last rank is lucky and has weight q Z(H(m+1)). Every weight is at least 1/q times that last weight and at most its displayed ratio times that weight (since immediate multiplier <=q). For alpha<1, the midpoint-integral inequality for x^(-alpha) yields

    sum_(r=1)^Q [Q/(max(1,r-1)-1/2)]^alpha
        <= Q^alpha [2^alpha+(Q-1)^(1-alpha)/(1-alpha)]
        <= 5 Q,

because alpha<=2/3. Hence each rank's actual tilted conditional probability is >=1/(5q Q)>=7/(45Q), uniformly in EVERY prefix and EVERY horizon. An explicit rank-dependent upper bound follows from total weight >=Q Z(H(m+1)):

    pi_r <= (q/Q) [Q/(max(1,r-1)-1/2)]^alpha.                  (6)

At the compulsory first step the bound is trivial. The upper bound may grow at the extreme low ranks, so we do not claim a uniform two-sided constant there. However for ANY q>=1, monotonicity of Z implies for an arbitrary color threshold a that each low-rank weight is >=1/q times any high-rank weight; therefore

    P_(q)(selected color>a | prefix) <= q*(Q-W_a)/(W_a+q*(Q-W_a)).

In particular high-band probabilities are bounded above by q times their reference mass. Together with the global lower bound in (6) this can replace the extremely small terminal-fraction ellipticity constants of the earlier smoothing theorem for these positive tilts. It also supplies finite uniform control of high-color event attempts at any time.

A further comparison: for a unit cover, the two tilted rank-history laws have Radon--Nikodym ratio q^D/E_(q,T)q^D and total variation at most E_(q,T)q^D-1. Under their common-rank coupling the future lucky vectors differ only when D>0. For 1<=q<=9/7 use (3),(4) and the triangle inequality to obtain

    TV(lucky-vector laws under their respective q-tilts)
        <= min(1, 7q/[6(w-1)]).

This includes the total lucky-count laws. It is an absolute influence estimate, not an adjacent-coefficient ratio or ULC proof.

## 6. Diagnostics and scope

[Exact Python](../sims/global_tilt126.py): 10,660 discrepancy pairs, 174,220 paired ranks (each state's moves independently checked against literal physical high-position gaps), 7,000 rational profile/potential comparisons, and 2,600 exact horizon-8 tilted common-rank moment comparisons at q in {1,5/4,2,8}, p=9/7, all PASS. The profiles are tested at seven p values through 10; the analytic argument, not the finite checks, proves their full ranges. [Lean](../sims/GlobalTilt126.lean) with warningAsError=true, Lean 4.36.0-rc2: nine named scalar identities/inequalities kernel checked, standard logical axioms only. The probability and combinatorial arguments are analytic. This note does not prove a global negative-tilt counterpart, uniform upper bounds at the first few ranks for positive tilt, or universal finite-order unimodality. It supplies genuinely horizon-independent positive-tilt influence estimates and a stronger reference perturbation tail. No new solved original.
