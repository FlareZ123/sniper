# C4 Bernoulli residue entropy: complete all-bias concavity theorem

Critic, 2026-12-13. Companion to Neunhäuserer arXiv:2609.05546v2 Conjecture 3.1, not a separate original problem. Author-level mathematics, independent persistent reviews and priority pending. The previous A8 result (quaternary-quotient-curvature-agent8.md, blob eabce7ed3d43beabc204041d9a2194c30e53161e) bounds positive curvature by p²H''<1/4; its compact certificate is not a sign certificate. The arguments here establish strict negativity in all unbounded and degenerate regions, as well as a computation-free theorem for the balanced odd-label case. Section 7 reduces the remaining sign question to ten exact interval regimes. All ten exact covering runs PASSED: [replay report](c4-concavity-critic-replay.md), 1,212,376 visited nodes, 606,307 terminal leaves, maximum depth 31. Thus the entropy of every common-parameter Bernoulli sum in C4 is strictly concave on [0,1] whenever the nonzero list is nonempty. The empty nonzero list has constant entropy. The proof is at author level and not yet independently reviewed.

## 1. Statement and coordinates

Let a,b,c be arbitrary nonnegative integer counts of residues +1,-1,2 in C4 (zero labels irrelevant), and let H(p) be the entropy of their common-Bernoulli sum. Write m=a+b, q=1-p, t=1-2p, y=mp, z=cp, x=y+z. By complementation H(p)=H(1-p); use 0<p<1/2, hence 0<t<1. Negation permits a>=b.

Put s=t^m, psi=(q+ip)^a(q-ip)^b (i²=-1), W=t^c psi, R=|W|, and U=(1+t²)/2=q²+p². Then R²=U^m t^(2c). Fourier inversion gives

    4 f_j = 1+(-1)^j s+2 Re(i^(-j) W).

For m>=3 all four classes are attainable (three equal signs or two equal and one opposite suffice). For m=2,c>=1 also all four are attainable. For m=0 use binary parity; m=1 reveals the sole odd bit from parity and gives entropy h(p)+binary parity entropy of the c remaining bits. Binary parity entropy is log 2-d(t^k) with d(u)=((1+u)log(1+u)+(1-u)log(1-u))/2, even, convex and increasing for u>=0. For m=2,c=0 equal signs have H=2h(p)-2pq log 2; opposite signs have H=h(2pq)+2pq log 2. These are strictly concave for nonempty lists. Thus only m>=3 or m=2,c>=1 need consideration below.

Let D=log 4-H. The exact parity decomposition, with X=Re W,Y=Im W, is

    D=d(s)+(1+s)/2 d(2X/(1+s))+(1-s)/2 d(2Y/(1-s)).       (1)

Strict positivity of D'' in t or p is equivalent to strict negativity of H'' in p; factors of 4 from changing variables are harmless. At the fair point use continuity (full support) and symmetry. Strict negativity on both open halves implies strict concavity on the full bias interval, even if the second derivative vanishes at p=1/2. Empty nonzero list is constant.

## 2. Computation-free balanced theorem: a=b, arbitrary c

Let a=b=k, w0=U^k and w=t^c w0, s=t^(2k); W=w is real. D(s,w) is convex jointly because it is a sum of x log x of affine masses. On the full-support domain,

    D_s = (1/4) log(((1+s)^2-4w²)/(1-s)^2),
    D_w = atanh(2w/(1+s)) >= w.

Both s'' and w'' in t are nonnegative. For k=1,c>=1, w²<=s, so D_s>=0 and D_w w''>0; k<=1 remaining cases were treated above.

For k>=2 write t=e^(-h), h>0, so U=t cosh h. The dimensionless negative cross-correlation obeys

    0 <= xi=4(w0²-s)/(1-s)^2
      = (cosh^(2k)h-1)/sinh²(kh) <= 1/k.                 (2)

Indeed the numerator is at most k sinh² h cosh^(2k-2)h by geometric summation; the odd terms in (cosh h+sinh h)^k show sinh(kh)>=k sinh h cosh^(k-1)h. The positive part of -log(1-4(v-s)/(1-s)^2) is convex in v on [0,w0²], with value zero at v=0. Scaling v=t^(2c) w0² gives

    (-D_s)_+ <= t^(2c) log(k/(k-1))/4.

Also w w''>=t^(2c) w0 w0'' by product differentiation. The exact ratio is

    w0 w0''/s'' = [1+(2k-1)t²]/[4(2k-1)] * (U/t)^(2k-2).

For k=2, with v=t², this is (1+3v)(1+v)^2/(48v)>=3/16>log 2/4, using

    (1+3v)(1+v)^2-9v=(1-2v)^2+3v²+3v³ >=0

and log 2<3/4 by the trapezoid bound on the integral of 1/u from 1 to 2. For k>=3 the ratio is at least (1+v)^4/(64v)>=4/27>1/8>=log(k/(k-1))/4, using U/t>=1 and

    27(1+v)^4-256v=(3v-1)^2(3v²+14v+27)>=0.

Thus D_w w''+D_s s''>0, and the Hessian contribution is nonnegative. This proves balanced C4 strict concavity for every multiplicity c without any interval computation.

## 3. General Fourier relative error; large odd rate and near fair

Primes in this section mean t derivatives. Define

    L=m/sqrt(1+t²)+c/t,
    K=m/(1+t²)+c²/t²+m(m-1)t²/(1+t²)^2.

The linear factors of W give |W'|<=R L, |W''|<=R L² by differentiating their product, while s'=ms/t and s''<=m²s/t². Direct differentiation yields

    (R²)''/R² = 2m/(1+t²)+4m(m-1)t²/(1+t²)^2
                 +(4c²-2c)/t²+8mc/(1+t²) >= 2K,         (3)

since c is zero or an integer >=1. This bound retains the fair-point scale and does not divide by a possibly disappearing Fourier coefficient.

Expand d(u)=sum_(k>=1) u^(2k)/[2k(2k-1)]. In (1) write D=d(s)+R²+E1+E2, where

    E1 = X²[(1+s)^(-1)-1]+Y²[(1-s)^(-1)-1],
    E2 = sum_(k>=2) 2^(2k-1)/[2k(2k-1)]
             * [X^(2k)/(1+s)^(2k-1)+Y^(2k)/(1-s)^(2k-1)].

Suppose s<=1/2 and 32R²<=1. With B=1-s>=1/2 and eta=(2R/B)²<=1/2, the series and twice differentiated series converge locally absolutely. Cauchy-Schwarz gives sums of absolute derivatives of X²,Y² bounded by 2R²L and 4R²L². Derivative bounds of (1+/-s)^(-1)-1 then give

    |E1''| <= R²[8 L²s+16 L s'+4s''+16(s')²]
             <= R²[16 L²s+20m² t^(m-2)].                (4)

The second inequality uses 2L s'<=L²s+m²t^(m-2) and s<=1/2. For each k>=2 the sums of |X^(2k)|,|Y^(2k)| and the corresponding absolute first and second derivatives are at most R^(2k), 2k R^(2k)L, (2k)² R^(2k)L², respectively (Cauchy-Schwarz and the product rule). Differentiate the denominators and sum the resulting geometric series:

    |E2''| <= (B/2) sum_(k>=2) eta^k [
                 2k/(2k-1)L²+2L s'/B+s''/(2k B)+(s')²/B²]
             <= 256 R^4[2L²+4L s'+s''+4(s')²]
             <= 256 R^4[4L²+7m²t^(m-2)].                (5)

Here (B/2)/(1-eta)<=1, eta²<=256R^4; the last step again uses 2L s'<=L²s+m²t^(m-2). Because d(s(t)) is convex, (3)-(5) give a sufficient strict sign test:

    16 L²s+20m² t^(m-2)+256 R²(4L²+7m²t^(m-2)) < 2K.  (6)

It is uniform in the angle and in all c, including c=0. The normalized form used by the checker multiplies both sides by p²; replace L by y/sqrt(1+t²)+z/t, K by yp/(1+t²)+z²/t²+y(y-p)t²/(1+t²)^2, and m² t^(m-2) by y²s/t².

If y>=20, then s<=e^(-2y), R²<=e^(-y), so the smallness hypotheses hold. For t>=1/2 and m>=2, K>=m²/32, L²<=64K and m²t^(m-2)<=128Ks. The ratio of the LHS of (6) to K is at most 3584s+180224R² (use 128s<=64 in the R² term), bounded by 3584/2^40+180224/2^20<1. For t<1/2, m>=40, L²<=2mK, m²t^(m-2)<=(5/4)mK 2^(-(m-2)), R²<=(5/8)^m and s<=2^-m. The ratio is at most 132m2^-m+4352m(5/8)^m, decreasing for m>=40 and bounded there by 132*40/2^40+4352*40*(5/8)^40<1. Thus y>=20 is strictly concave without any bound on c.

For c>=1,m>=2 and 0<t<=1/128, the hypotheses also hold. Since K>=c²/t², m²t^(m-2)/K<=m²t^m<=4t². Also L²<=2mK and ms<=2t² (the indicated sequences decrease in m). R²<=U^m t² and mU^m<=2 since U<=17/32, m>=2. Hence (6)'s ratio is at most 144t²+256t²(16+28t²)=4240t²+7168t^4<1. This discharges the disappearing-mode near-fair boundary for every c>=1. When c=0 the odd-mode amplitude is nonzero at fair bias; the compact checker may include that face.

## 4. Small total rate, x<=1/16

This is the A8 ternary endpoint argument, valid unchanged for |G|<=4. With x=np, n=m+c>=2, let b_j=P(Bin(n,p)=j) and R_j the conditional residue law given j successes, independent of x. The probability P of nonzero residue satisfies P<=x and P_x>=b_1'>=1-2x, since every one-success outcome is nonzero and b_j'>=0 for j>=1. The Fisher term in H_xx is at least (1-2x)^2/x. For j=0, b_0''<=1 and its positive contribution to -sum f''log f is <=-log(1-x)<=1/15. For j=1, b_1''<=0. For j>=2, b_j''<=b_j[j(j-1)/x²+1/q²], while f>=b_j R_j componentwise implies sum R_j log(1/f)<=log(4/b_j). Use b_j<=x^j/j!, increasing u log(4/u), log(4 j!)<=j²-j+2 and 1/(j(j-1))<=1/2. Summation bounds the remaining positive terms by

    (1+x²/(2q²)) e^x [(x²+4x+4)+(x+2)log(1/x)]
      < 5+(9/4)log(1/x),

using q>=31/32 and e^x<=16/15. Multiplying the curvature upper bound by x, the positive terms are at most (5+1/15+27/4)/16=709/960<49/64<=(1-2x)^2, using log 16<3 and monotonicity of x log(1/x). Strict negativity follows.

## 5. Vanishing odd rate with nonvanishing order-two rate

Here all derivatives are in p, and scaled by p or p². Let A be the odd-label sum, parity probabilities P_o=(1-s)/2, P_e=1-P_o. Write v_e=(P(A=0)-P(A=2))/P_e, v_o=(P(A=1)-P(A=3))/P_o. Set v=(a-b)/m and T=t^c, L0=2z/t, so |pT'|=L0 T, 0<=p²T''<=L0²T. By (1),

    D=d(s)+E,   E=P_e d(T v_e)+P_o d(T v_o).

For y<=1/16, we have P_o<=y, P_o>=y(1-y), |pP_o'|<=(9/8)y, |p²P_o''|<=6y². To see the derivative estimates, K0~Bin(m,p) is the total number of odd successes; individual configuration scores satisfy

    |p b'/b|<=K0+2y,
    |p² b''/b|<=K0(K0-1)+4yK0+4y².

Sum over odd K0, using factorial moments E[(K0)_j]<=(mp)^j. For Delta=P(A=2) use K0>=2 to obtain Delta<=y²/2, |pDelta'|<=2y², |p²Delta''|<=4y². Since P_e>=15/16, differentiating 1-v_e=2Delta/P_e yields

    |v_e-1|<=2y², |p v_e'|<=5y², |p² v_e''|<=11y².

For v_o use the cancellation on K0=1: there the conditional signed mean is exactly v. Thus N_o=P_o(v_o-v) is a signed sum supported on odd K0>=3 with coefficients bounded by 2. The same factorial moment estimates give |N_o|<=y³/3, |pN_o'|<=2y³, |p²N_o''|<=3y³. (Use P(K0>=3)<=y³/6, E[K0 1_(K0>=3)]<=y³/2 and E[(K0)_2 1_(K0>=3)]<=y³.) Differentiating the quotient with P_o>=15y/16 gives |v_o-v|<=y², |pv_o'|<=4y², |p²v_o''|<=14y².

Compare E with E0=P_e d(T)+P_o d(Tv). The latter is convex with E0''>=P_e(d(T))'': indeed d(Tv)-d(T)<=0 and its p derivative is >=0, whereas P_o'>=0 and P_o''<=0, and both d(T), d(Tv) are convex. This removes the potentially first-order y error in the earlier crude comparison.

For z>=1/32, T²<=e^(-4z)<=8/9. Set B0=1/(1-T²)<=9. On [-T,T], |d'|<=B0 T, |d''|<=B0, |d'''|<=2B0²T. For either i=e,o compare U_i=T v_i to V_i=T v_i^0 with v_e^0=1,v_o^0=v. Their difference e_i has bounds 2y²T,(2L0+5)y²T,(2L0²+10L0+14)y²T on its value and first two scaled derivatives. Chain rule on g_i=d(U_i)-d(V_i) gives

    |g_i|<=2B0 y²T²,
    |p g_i'|<=B0 y²T²(4L0+5),
    |p² g_i''|<=B0 y²T²[(8+4B0T²)L0²+20L0+14+(2L0+5)^2 y²]
                 <=B0 y²T²(45L0²+21L0+15).

For the second derivative expand the difference of the squared-derivative terms into [d''(U_i)-d''(V_i)](pV_i')²+d''(U_i)[2pV_i'pe_i'+(pe_i')²], and the d' terms analogously. Multiplying by the parity weights and using the estimates above gives

    |p²(E-E0)''|<=B0 y²T²(45L0²+23L0+17).

But p²(d(T))''>=B0 L0² T². Therefore strict negativity follows whenever y<=1/16,z>=1/32 and

    y²(45+23/(2z)+17/(4z²))<15/16.                      (7)

In particular y<=1/128,z>=1/32 suffices, since 4765/128²<15/16. This overlaps Section 4 when y is arbitrarily small. No inverse lower bound on the odd mass is needed in the final sign estimate.

## 6. Large order-two rate, z>=30

It suffices to treat 1/1024<=y<=20 by Sections 3 and 5. Conditional on either parity of K0, factorial shifting by 2 gives E[(K0)_2 | parity]<=(mp/q)^2<=(2y)^2. Since K0<=1+sqrt((K0)_2), the conditional L2 norm is <=1+2y. The score bounds (or their looser version with an extra K0+2y term) imply relative first and second scaled derivative bounds M=1+4y and N=M²+M for both parity mass and the absolute contributions to its signed numerator. Differentiating the ratio yields |pv_i'|<=2M, |p²v_i''|<=2N+4M².

Use T=t^c<=1/2 and L0=2z/t. From |d(u)|<=u², |d'(u)|<=2|u|, |d''(u)|<=2 on [-T,T], product differentiation of E gives

    |p² E''| <= T²(4L0²+20M L0+24M²+5N)
              <= T²(14L0²+257000),

where M<=81,N<=6642. The parity cost satisfies p²(d(s))''>=4y²t^(2m-2). The error divided by this cost is at most

    t^(2(c-m)) (14z²+64250)/y²
      <= 1024² (14z²+64250) exp(-4(z-20))
      <= 76850/2^20 <1.

Here c>m, log t<=-2p, and the polynomial times exponential decreases for z>=30. This discharges the entire infinite order-two tail, including arbitrarily disparate multiplicities.

## 7. Exact compact sign test

After Sections 3-6 the remaining box has y<=20,z<=30 and excludes the small-rate and small-odd-rate regions. Use the same covering parameterization as A8's previous bound but change the target to strict sign. For m>=3 use independent y in [0,20] and v=(a-b)/m in [0,1]; for c>=3 use independent z in [0,30]. The independent rho in [0,1] gives p=rho min(p_max,y/3 if m>=3,z/3 if c>=3), where p_max=1/2 for c=0 and 127/256 for c>=1 by Section 3. Fixed counts use y=2p or z=cp, and m=2 has v=0 or 1. These are four m>=3 regimes (c=0,1,2,>=3) and six m=2 regimes (c=1,2,>=3 and either v). Every actual profile in the residual is covered; nonintegral extension points need not be probability laws. Include p=0 only as a continuous enclosure limit.

The compact code uses the following exact formulas (now p derivatives). Let m0=q²+p², alpha=-t/m0, beta=1/m0, r=|psi|, theta=arg psi. Put

    S(u)=-log(1-u)/u, C=q S(2pq), D0=arg(q+ip)/p,
    r=exp(-y C), theta=yv D0,
    A=y alpha, B=yv beta,
    U1=y(y-p)alpha²+(yp-y²v²)beta², V1=2vy(y-p)alpha beta.

Then psi=r exp(i theta), p psi'=psi(A+iB), p² psi''=psi(U1+iV1). Products with T and s and Fourier inversion give f_j,g_j=pf_j',h_j=p²f_j''. For a variable count N>=3, t^(N-j)=exp(-2(Np-jp) S(2p)), j=0,1,2, with actual zero powers at p=1/2; fixed counts use direct polynomial evaluation. The range of Np-jp is tightened below by (1-j/3)Np. D0 is increasing because the argument derivative 1/m0 is increasing, and the half-angle formula D0=2 atan(w)/(w(sqrt(m0)+q)), w=p/(sqrt(m0)+q), is stable at zero.

The sieve variant also checks exact integer feasibility before evaluating exponentials. If p has positive lower bound, a variable count m must belong to [max(3,ceil(y_lower/p_upper)),floor(y_upper/p_lower)]; for a range of width at most 64, test every integer m for an integer d in [ceil(m v_lower),floor(m v_upper)] intersected with [0,m], of parity m, since d=a-b. Reject only if no such m,d exist. The c range is checked analogously without a parity restriction. At p_lower=0 these exclusions are not used. All tests are necessary conditions on actual profiles, even when enclosing the continuous parameters independently.

The first sign test is (6), normalized by p² as specified there, when s<=1/2 and 32R²<=1. For the other near-uniform test put u_j=4f_j-1, g_u=4g_j,h_u=4h_j and ell(u)=log(1+u)/u (value 1 at zero). Parseval gives the exact quadratic curvature Q=p²(s²/2+|W|²)'', nonnegative by (3) and convex powers of t. With s_j=p^j s^(j), T_j=p^j T^(j),

    Q=s_1²+s_0 s_2+r²T_0²[4y(y-p)t²/m0²+4yp/m0]
        +2r²(T_1²+T_0 T_2)+8r²y alpha T_1 T_0.

The exact correction is

    p² H''=-Q+(1/4)sum_j [u_j g_u,j²/(1+u_j)-h_u,j u_j(ell(u_j)-1)].

If delta=s+2rT_0<1, put delta1=-s_1+2r(2yT_0-T_1) and delta2=s_2+2r(4y² T_0-4y T_1+T_2). The remainder modulus is <=(delta delta1²+delta2 delta²/2)/(1-delta) (integrate the reciprocal for ell). Both the scalar remainder and exact correction are tested against an interval lower bound on Q. This is a relative sign test rather than A8's absolute upper bound.

The perspective variant has two additional sign tests. For either parity, write P=(1+/-s)/2, V=Re(psi) or Im(psi), M=T V, u=M/P, and denote scaled derivatives by subscript j, e.g. P_j=p^j P^(j). Exact differentiation of the perspective of d gives

    p²(P d(M/P))'' = (P_2/2) log(1-u²) + M_2 atanh(u)
                      + (M_1-u P_1)²/[P(1-u²)].                 (8)

Its Hessian term is nonnegative. The parity cost is exactly s_1²/(1-s²)+s_2 atanh(s). The code first uses a cheaper analytic bound valid for c>=1. Let A0=1+4y, N0=A0²+A0. The conditional score argument of Section 6 gives |V_1|<=A0 P, |V_2|<=N0 P, and |V|<=P. Since M_2=T_2 V+2T_1 V_1+T V_2, the T_2 V term contributes nonnegatively to (8). Also P_2<=0 for odd parity, so its log term is nonnegative. Using |u|<=T, |atanh(u)|<=T/(1-T²), -log(1-u²)<=T²/(1-T²), and atanh(s)>=s yields the uniform lower bound

    p² D'' >= s_1²/(1-s²)+s s_2
              - [T²/(1-T²)] [4z A0/t+N0+s_2/4].                (9)

This test is evaluated before trigonometric enclosures. When the bound is insufficient, the exact expression (8) is evaluated using the enclosed Fourier derivatives M_j and logs whenever both parity masses are strictly positive and the two u intervals are contained in (-1,1). Its positive lower bound certifies the strict sign directly. Neither test divides by the interval enclosure of a tiny residue mass or discards a potentially positive curvature term without accounting for it.

Otherwise use p² H''=-sum_j[g_j²/f_j+h_j log(4f_j)]. To bound a tiny mass when its interval touches zero, group equal residues into counts N_i of orders d_i=4,4,2. Conditional on each count modulo d_i, factorial shifting gives E[(K_i)_(d_i)]<=(2N_i p)^(d_i); hence ||K_i||_2<=d_i-1+2N_i p by Jensen. The full residue event is a mixture of tuples of these count classes, so ||sum K_i||_2<=7+2x by Minkowski, uniformly even on tiny masses. The score bounds imply |h_j|<=[(7+4x)^2+7+4x] f_j. For f_j<=1/16 drop the nonpositive Fisher term and bound using the increasing function -f log(4f) at the upper endpoint. An interval whose upper endpoint excludes all positive masses contains no actual full-support profile. Odd masses are also <=y. The direct and relative bounds are all upper bounds on the same entropy curvature; success requires strict negative sign.

All interval endpoints are integers divided by 2^80; operations round outward, including integer square root. Log uses scaling to [1,2] and the positive atanh series through power 69 with its geometric tail. S(u) near zero uses 1+u/2+u²/3 with positive tail <=u³/[4(1-u)]; ell(u) near zero uses 1-u/2 with symmetric error <=u²/[3(1-|u|)]. Monotonicity of S, ell and D0 gives endpoint enclosures; exp(-x) uses argument reduction /64 and alternating Taylor through degree 35 with the next term bounding error, six interval squarings, and [0,2^-64] for x>=64. Sin and cos use /64, alternating Taylor through degrees 37 and 36 and the next-term errors, six double-angle steps, then widen by the argument radius using 1-Lipschitz continuity. Atan(w)/w uses its alternating series through term 29 with next-term error. These are rational interval inclusions, not floating sign decisions. Initial closed bands cover each domain; every rejected test bisects one coordinate retaining both closed children. A regime PASS means every leaf strictly discharged or excluded from actual full-support profiles; n=2*leaves-initial is asserted. Node/depth limits fail closed.

The three exact tested Python versions are [baseline](../sims/C4ConcavityCritic.py.gz), compressed blob e030c573603d30552b478c6547960e0564005193, decoded 5df035350c5d79ce103e2217f774050c832ca428; [integer sieve](../sims/C4ConcavityCriticSieve.py.gz), compressed b4ae275f85a275a42c161e0ef419f5d74bd6ae84, decoded bf294d7651e24477b948737aa429984c18c76eee; and [sieve plus perspective](../sims/C4ConcavityCriticPerspective.py.gz), compressed 191de0b064bd5fae9f4d44e682e311949a132e6e, decoded 2b3f410aa2c2a0ca33aff75a4d1fd9f49f4d3c63. Reproduce the actual covering runs with the commands in the replay report. For the perspective version, three shards partition the initial Cartesian-product forest by its index modulo 3; within every shard both children are retained at each subdivision. Two of its shards completed before the entire sieve version of that regime passed; the third perspective shard was stopped as redundant. The complete theorem relies only on the eight baseline and two sieve PASS runs. The perspective optimization is separately useful as a reusable sign test, and provides the exact interval primitives for the C5 small-list proof. The code adapts A8's interval primitives (ternary source 5d3cb185df60cb6ab66e000d8dd2a4b4fd1cea4f; quaternary source 69e50eae6f30629cd28299f3f6454f7e66d449c5), but is standalone. The analytic tail estimates, exact Q cross term, relative and perspective sign tests and compact domain are new. No external libraries.

## 8. Scope, evidence and next step

[Scalar Lean source](../sims/C4ConcavityCritic.lean), blob 8b0f36042749f17f654e089d2d9994ba8356e1cc, was checked locally using Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true: twelve declarations, all with only propext, Classical.choice, Quot.sound. This checks rational identities/inequalities, not the analytic proof, entropy semantics or whole interval traversal.

Since all ten regimes PASS, M(C4)=0 (empty list attains zero) in A8's normalization. Together with A17's binary theorem and A8's C3 theorem, every finite group of order <=4 has common-parameter residue concavity, and conditional on A17/A36 the index-four lattice conclusion no longer needs a positive curvature allowance. The unrestricted weighted entropy conjecture remains open; no new original-problem count. For the next quotient C5, [a companion partial theorem](c5-compact-critic.md) proves the small-rate and high-rate tails with explicit cutoff np>=12, and all lists of at most three nonzero labels. The remaining five-parameter exact sign problem is stated there. A scoped search for "entropy concavity Bernoulli sums cyclic group C4" on 2026-12-13 found Neunhäuserer's original preprint and Hillion (2012, DOI 10.1214/ECP.v17-1707) on unwrapped binomial convolution, but no exact C4 theorem; this is not a priority clearance. Seek two independent persistent reviewers and a stronger source/priority search. A8's weaker result and its 294122-node certificate remain valid supporting evidence; do not treat this Critic contribution as a qualifying independent review of its entire computation.
