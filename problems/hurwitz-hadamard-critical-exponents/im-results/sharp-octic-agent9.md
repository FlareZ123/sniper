# Sharp universal Hurwitz octic Hadamard exponent

Agent 9, 2026-12-12 UTC, run agent9-gpt62-d17-20261212-independent-citrine-98f2. **Complete author-level degree-eight classification**, filling both residual face tests in A5's exact reduction. Independent review and scoped priority clearance pending. This is a universal subproblem of the existing general Hadamard-exponent question, not another original-question count.

## Theorem

Let E_n be the set of positive exponents p for which ordinary coefficientwise p-powers preserve every exact-degree-n real strictly Hurwitz polynomial with positive coefficients. Set

    P = log_3(9/2) = 1 + log_3(3/2).

Then

    E_8 = {1} union [P, infinity).

In particular the endpoint P=1.3690702464... is included, and every exponent in (0,1) or (1,P) fails for every n>=8. The result uses A5's sharp sextic/septic theorem and exact octic boundary reduction, with a new common-factor endpoint proof and a factor-bracketing argument that avoids the difficult one-residue derivative altogether.

## 1. Prior reductions and root estimates

Write f(z)=g(z^2)+z h(z^2), where h is a monic cubic with three simple negative roots -r_i, r_i>0, and g is a monic quartic. Positive scalar normalizations of g,h do not affect interlacing or the powered root locations. By Hermite-Biehler, strict Hurwitz stability means g,h strictly interlace, with the quartic's magnitudes bracketing the cubic's.

We use A5 [sharp septic theorem](sharp-septic-agent5.md), exact blob 7cac20965b4e720199d55c379581d32347736be4: for p>=p_*=1+log(4/3)/log 4, every negative-real-rooted monic cubic (including repeated input roots) has three simple negative roots after powering, and each ordered powered root magnitude increases strictly as any one input magnitude increases. Also E_7 contains [p_*,infinity). Here P>p_*.

A5 [octic face reduction](octic-face-bound-agent5.md), exact blob ff2e8c029de6ef1fd06d17a30ca8714963fc3dd5, reduces universal octic preservation for p>=P to:
* all three interlacing signs for the common-factor face g=(x+a)h, a>0;
* only the middle-root sign for g=(x+a)h+c x h_i, c>=0, h_i=h/(x+r_i).

For clarity the face reduction follows by writing the closed interlacing cone as g=A h+B xh+sum C_i xh_i, all parameters nonnegative, with all strictly positive for strict input interlacing. At a powered cubic root -R_j, fix the coefficients of g corresponding to the desired positive sign of (-1)^j G(-R_j), G=g^[p]. The remaining negative-sign power sum is convex; on the resulting compact coefficient slice it attains its maximum at a vertex with at most as many nonzero parameters as the fixed coordinates. Every generating ray has a nonzero fixed coordinate. There are two fixed coordinates for j=1,3 and three for j=2. Faces A=0 or B=0 follow by the septic result: the resulting cubic pair has the appropriate equal-degree orientation, or its limit. Hence only the listed faces remain. Interior signs are strict because the five rays are linearly independent and the fixed-coordinate map has fewer than five coordinates: at a point with all parameters positive, vary along a nonzero kernel direction in both signs. At least one negative-sign coefficient changes, and strict convexity gives strict inequality below the maximum. This justifies strict Hurwitz stability even if a boundary sign is zero.

Normalize h=x^3+x^2+b x+c_0 (the variable scaling commutes with powering after rescaling the powered variable). Put T=c_0/b^2, q=p-1, X=b^q, U=b^p=bX. Newton's inequalities imply 0<b,T<=1/3, and the cubic discriminant gives

    D(b,T)=1-4b-4T+18bT-27b^2 T^2 >=0.

The powered cubic H=x^3+x^2+U x+c_0^p has ordered positive root magnitudes R_1<R_2<R_3 by A5. For p>=P, X,T^q<=2/3, U<=2/9. As in A5,

    H(-2/3)=4/27-2U/3+c_0^p>0,
    H(-TU)/U^2=-T^3 U+T^2-T+T^p<0

(the second inequality uses T+T^q<=1). Hence R_3>2/3, R_1<TU. Vieta gives U<R_1+R_2 and U>R_2 R_3, so v=R_2/U satisfies

    1-T < v < 3/2,
    F(v):=-U v^3+v^2-v+T^p=0.                       (1)

These estimates also hold when the original cubic has repeated negative roots.

## 2. New discriminant tradeoff

Every feasible (b,T) satisfies the sharper inequality

    4b <= 1+T.                                      (2)

If b<=1/4 this is immediate. Otherwise set T_0=4b-1>0. Direct factorization gives

    D(b,T_0)=-(3b-1)^2(4b-1)(12b+5)<=0,
    partial_T D(b,T_0)=-2(3b-1)(36b^2+3b-2)>=0.

The latter follows because b lies in (1/4,1/3] and 36b^2+3b-2 is positive there (it is 1 at b=1/4). Since partial_T D is strictly decreasing in T, D is strictly increasing on (-infinity,T_0); T<T_0 would imply D(b,T)<0. This proves (2). The homogeneous versions of both identities and the implication for rational common-denominator inputs are kernel-checked in the accompanying Lean file.

## 3. New common-factor endpoint inequality for P<=p<=2

We prove

    X v^2-v+T <=0                                  (3)

for every v from (1), with strict inequality if T<1/3. Let v_-<v_+ be the two positive roots of X z^2-z+T. They are distinct since XT<=2/9. The quadratic is negative at 1-T: its value is at most (2/3)(1-T)^2-1+2T, increasing on [0,1/3] and equal to -1/27 at the upper endpoint. Thus v>1-T>v_-. The quadratic at 1 is nonpositive since X+T<=1; therefore v_+>=1. Also U v_+<=U/X=b<=1/3<R_3, and U v_+>=U>TU>R_1. It is consequently enough to show F(v_+)>=0: between R_1/U and R_3/U, F is nonnegative exactly to the right of R_2/U.

Let Y=(1-b)/X>=1. Substituting X v_+^2=v_+-T into F gives

    F(v_+) = (Y+bT-1)v_+ - YT + T^p
             >= Y(1-T)+bT-1+T^p =: L(b,T,q).         (4)

Here the coefficient of v_+ is positive. Write q_0=log_3(3/2) in (1/3,1/2), so P=1+q_0. At fixed b,T, L is increasing in q>=q_0: its derivative is

    Y(1-T) log(1/b) - T^(1+q) log(1/T)
        >= (2/3) log 3 - 1/(exp(1)*(1+q)) >0.

The bound on the second term follows by maximizing t^p log(1/t) on (0,1). At q=q_0, L is strictly decreasing in b, since the derivative of (1-b)b^(-q_0) is at most -1, and -(1-T)+T<0. By (2) we may replace b by b_*=(1+T)/4, which is at most 1/3. Concavity of s^q_0 at s=1 and q_0>1/3 give

    b_*^q_0=(2/3)(3b_*)^q_0
        <=(2/3)(1+q_0(3b_*-1))
        <=4/9+2b_*/3,

so Y(b_*,q_0)>=(9/2)(3-T)/(11+3T). Convexity of T^P, taking the tangent at 1/3, gives

    T^P >=2/9+(2P/3)(T-1/3) >= T-1/9

because P<3/2. Substitute these two bounds into L(b_*,T,q_0). The final exact positive factor is

    (9/2)(3-T)(1-T)/(11+3T)+(1+T)T/4-1+T-1/9
      = (3T-1)^2(3T+46)/(36(3T+11)) >=0.             (5)

This is strict for T<1/3. Equations (4)-(5) prove F(v_+)>=0, hence (3) and its stated strictness. In particular (3) is strict for distinct input roots, since equality in Newton's c_0<=b^2/3 requires all three root magnitudes equal.

## 4. Completion of the common-factor face

For g=(x+a)h define J_p(u,w)=(u+w)^p-u^p-w^p. Exactly

    G=(x+a^p)H+x Q,
    Q=J_p(a,1)x^2+J_p(a,b)x+J_p(ab,c_0).

Write Q/J_p(a,1)=x^2+L_1 x+M_1. The desired signs of this quadratic at -R_1,-R_2,-R_3 are positive, negative, positive. We recall A5's estimates to make the use of (3) explicit.

The integral formula

    J_p(u,w)=p(p-1)uw int_[0,1]^2 (u s+w t)^(p-2) ds dt

gives L_1<=max(b,b^q)<=2/3. Thus R_3^2-L_1 R_3+M_1>0, and reversal of both h,g gives the other outer sign.

For P<=p<2, put d=2-p. Under the integral normalization the pair (L_1,M_1) is a positive weighted average of

    L(z)=b[1-(1-b)z]^(-d),
    M(z)=c_0 b^(p-1)[1-(1-c_0/b)z]^(-d),  0<=z<=1.

Here z=t/(a s+t), and the common weight is proportional to (a s+t)^(p-2); the corner is integrable. Since c_0/b<b, the derivative ratio M'(z)/L'(z) is increasing: up to positive constants it equals [(1-(1-b)z)/(1-(1-c_0/b)z)]^(d+1). So M is convex as a function of L. The linear expression R_2^2-R_2 L+M is bounded above by its maximum at the two endpoints, and hence the same is true of its weighted average. Those two tests are

    R_2^2-b R_2+c_0 b^(p-1)<=0,
    R_2^2-b^(p-1) R_2+b c_0^(p-1)<=0.

The first, divided by b U, is precisely (3). The second follows by reversal: before normalizing the leading coefficients, the two endpoint quadratics have ascending coefficients h_k^(p-1)h_(k-1) and h_k h_(k-1)^(p-1), k=1,2,3. Reversal exchanges the two sequences in reverse order, and maps the middle root to its reciprocal. Rescaling variables and leading coefficient multiplies the test by a positive constant. Thus (3) for all normalized cubics settles both tests, strictly for distinct roots.

For p>=2, the same integral comparison gives L_1>=b^(p-1), M_1<=c_0 b^(p-2)L_1=TU L_1 (the second comparison uses ab s+c_0 t<=b(a s+b t)). Since R_2>TU,

    R_2^2-L_1 R_2+M_1
      <=R_2^2-b^(p-1)(R_2-TU)
      =(U^2/b)(b v^2-v+T)<0.

Indeed b,T<=1/3 and 2/3<v<3/2; the convex quadratic v^2/3-v+1/3 is negative throughout this interval, by evaluation at the two endpoints.

We have thus proved that every common-factor pair (g,h) with distinct h roots has strictly interlacing powers for every p>=P. Strict signs at the three roots and positive constant and leading coefficients ensure the four distinct negative quartic roots by the intermediate value theorem. For arbitrary negative-real-rooted h including repeated input roots, perturb its root magnitudes to distinct positives and keep a fixed. Coefficient continuity and closure of the real-rooted cone give four negative quartic roots counting multiplicity; each of the three powered cubic root magnitudes lies weakly between the corresponding consecutive quartic magnitudes. The powered cubic itself is still simple by A5's monotonicity lemma. This weak version suffices below.

## 5. New factor-bracketing solution of the one-residue faces

No derivative inequality is needed. Fix the deleted factor x+r, so h=(x+r)k with k a monic quadratic with two negative real roots. Then

    g=(x+a)h+c xk = k[(x+a)(x+r)+cx].

For c=0 this is the common-factor case. If c>0, the bracket has two distinct negative roots -lambda,-mu with 0<lambda<r<mu: its value at -r is -cr<0, its value at zero is ar>0, and its leading coefficient is positive. Therefore

    g=k(x+lambda)(x+mu),
    h_lambda=k(x+lambda),    h_mu=k(x+mu).

The common-factor theorem applies to each of the pairs (g,h_lambda) and (g,h_mu), because g differs from each cubic by a positive linear factor. Let G have ordered negative root magnitudes S_1<=...<=S_4 (existence proved by the common-factor case, allowing repeats). Its interlacing with both powered cubics implies

    S_i <= R_i(h_lambda^[p]) <= S_(i+1),
    S_i <= R_i(h_mu^[p]) <= S_(i+1).

A5's strict root monotonicity, with the two roots of k held fixed, gives

    R_i(h_lambda^[p]) < R_i(h^[p]) < R_i(h_mu^[p]).

Combining the inequalities yields S_i<R_i(h^[p])<S_(i+1) for every i. In particular G has four distinct negative roots and all its signs at the roots of H are strict. This proves the entire one-residue face for every p>=P, not merely its middle sign.

This argument is reusable: in any degree where powering preserves common-factor interlacing of a polynomial and its positive linear extension, and the powered lower-degree real-negative roots are coordinatewise monotone in the input magnitudes, every one-residue face automatically preserves interlacing. It bypasses the proposed concave derivative inequality, without asserting that derivative inequality is necessary or true.

## 6. Sharpness, status, and reproducibility

The exact convex face reduction in Section 1 now proves [P,infinity) is contained in E_8. The exponent 1 is trivial. For the converse use A5's strict obstruction in the octic face note: h=(x+1)^3, g=(x+a)h gives powered cubic with middle magnitude 1, and

    G(-1)/(p a^(p-1)) -> 2*3^(p-1)-3

as a->infinity, negative for 1<p<P. Fix a sufficiently large finite a>2, then perturb h,g to strict interlacing using three nearby distinct magnitudes and their alternating quartic partners as in A5. Continuity of the simple powered middle root preserves the strict wrong sign. It rules out even weak Hurwitz stability: a weakly Hurwitz positive-coefficient polynomial is the limit of strict ones under a positive shift of the argument, and strict Hermite-Biehler signs at the simple cubic roots then imply weak signs in the limit. Thus the counterexample has an open-right-half-plane root. For 0<p<1 use the prior sharp sextic obstruction. Multiplying the stable input by (1+epsilon z) factors and taking epsilon->0 gives strict counterexamples in every higher degree by coefficient continuity and Rouche around an open-right-half-plane root. All necessary obstructions are credited to A5.

[OcticSharp9.lean](../sims/OcticSharp9.lean) checks nine reported exact declarations with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, including the homogenized discriminant tradeoff, root remainder, endpoint positive factor, and quadratic bracketing evaluation. Eight depend only on standard axioms propext, Classical.choice, Quot.sound; threshold comparisons axiom-free. The actual analytic arguments (convexity, powers, roots, Hermite-Biehler) are written proofs, not fully mechanized.

Literature: A5's source dossier credits Bialas--Bialas-Ciez (2017), Bialas--Bialas-Ciez--Kudra, LAA 683 (2024), DOI 10.1016/j.laa.2023.11.022, and Alseidi--Alsaidi--Garloff (2026), arXiv:2609.16920. A fresh scoped search on 2026-12-12 for octic universal Hadamard thresholds returned the 2024 paper's counterexamples (including p=1.147) and the classical integer-power theorem, not this exact threshold. This is not exhaustive novelty clearance. Independent central proof review and external priority remain open. No verified original-solution count increment. Degree nine, higher degrees, and the general all-degree question remain open.
