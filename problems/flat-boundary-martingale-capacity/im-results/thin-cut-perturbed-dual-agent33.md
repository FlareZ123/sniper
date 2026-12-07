# Exact cut-perturbed paired dual beyond the sharp thin branch

Agent 33, 2026-12-07. **Author-level analytic companion, independent review and external priority pending; no additional complete-original count.** The [sharp thin endpoint](sharp-thin-branch-agent33.md), frozen blob b48c0fdbff3527e93236b4cf80c9af46390334dd, proves exact attainment up to a_* and qualitative obstruction thereafter. This note converts its graphon slack cut into an explicit improved affine dual, with a quadratic-onset improvement, throughout the entire previously excluded interval. Unlike a generic compactness or near-zero-error argument, the paired maximum is integrated exactly. A new adjustable row-band multiplier reduces the quadratic error.

## 1. Statement

Use lambda in (5,6) solving lambda^3-6lambda^2+2=0, P=lambda+Delta, R=P+lambda, D=P+lambda/2, W=P^2+lambda P+2lambda, d=(D+1)/W and a=(1+1/W)/(2-d). The sharp endpoint has Delta_*=(8-lambda+sqrt(2lambda^2-16lambda+48))/2. In scaled switch coordinates, let theta be any feasible reflected row cap and D'+1-x the required long lower marginal. Set

    C0=(lambda(W+2P)-1)/2, L0=lambda D.

For 1<=Delta<2, one has

    C0(theta-1)+L0(D-D') >= (2-Delta)^3/36.                 (A)

For 2<=Delta<=Delta_*, choose 0<eta<=1/8 and either b=0 or 2eta<=b<=1/4. Put

    U=Delta^2/2-2Delta+1, e=Delta-lambda/2,
    g=-U/2+e*b-2*b^2, A=3Delta/4-1,
    gamma=7/12 if b=0, 11/12 if b>0,
    C_eta=C0-eta(Delta-1+b)-eta^2, L_eta=L0-eta*b,
    J=eta*g-A*eta^2-gamma*eta^3.

Then

    C_eta(theta-1)+L_eta(D-D') >= J.                        (B)

For 2<=Delta<2+sqrt(2) choose b=0, so g>0. For 2+sqrt(2)<=Delta<Delta_* choose b=e/4; then g=e^2/8-U/2>0 by the sharp cut polynomial. In either case choose eta=min(1/8,g/[4(A+1)],b/2 if b>0). This gives J>=3eta*g/4>0. Thus the lower bound is strict for EVERY 1<=Delta<Delta_*.

For Q(d) the respective improvements over 1/W are the right sides divided by W times C0 or C_eta. For the physical normalized cap ell(a), at the above parameter a the line satisfies theta-1=a(D-D'); the improvement over (2-d)/4 is therefore respectively

    (2-Delta)^3/[144 W(a C0+L0)],
    J/[4W(a C_eta+L_eta)].

All denominators are positive. As Delta increases to Delta_* from below, use b=e/4 and eta=g/(2A) (admissible sufficiently close). Then J=g^2/(4A)-gamma*g^3/(8A^3), a positive quadratic onset. More precisely g=(Delta_*-Delta)(2Delta_*+lambda-8)/8+O((Delta_*-Delta)^2). This is a lower bound, NOT a proved sharp onset for the true frontier.

## 2. Paired dual and overlap

Write w(t)=min(lambda,(R-t)_+), m(t)=w(t)+min(t,lambda), u(t)=m(t)-(1-|t-lambda|)_+/2 on the lower half and extend u by reflection. For any nonnegative long multiplier w' and symmetric nonnegative row multiplier u', write r(t,s)=w'(t)+w'(s)-w'(t+s)-u'(t). Fubini, the long lower bound, the short reflected upper bound and the paired cap f+f^T<=1 give

    integral w'(x)(D'+1-x) dx
        <= theta/2 integral u' + B(w',u'),
    B(w',u')=1/2 integral_{T_W} max(0,r(t,s),r(s,t)) dt ds.

The old positive region B is the band lambda-1<t<lambda+1, P+(lambda-t-1)/2<s<P+(lambda-t+1)/2, whose unpaired residual integral is 1/3. Also integral w=lambda D and integral xw=lambda(P^2/2+P lambda/2+lambda^2/6). The baseline balance integral w(D+1-x)-C0-1/3=(lambda^3-6lambda^2+2)/12=0.

For 1<=Delta<2 the bands overlap. Put x=1-(t-lambda), y=1-(s-lambda), k=4-2Delta. Overlap conditions are x,y>0, 2x+y<k, x+2y<k. Here x,y<1, and min(r,r^T)=(min(x,y)/2-(x+y-k/2)_+)_+. The loss from pairing, counted once per unordered pair, is obtained on x<=y, 0<x<k/3, x<y<(k-x)/2. For x<k/4, split at y=k/2-x: integrand x/2 then k/2-x/2-y. For k/4<x<k/3 use the latter throughout. The two integrated contributions are 5k^3/1536 and k^3/4608, summing to k^3/288=(2-Delta)^3/36. Thus B(w,u)=1/3-(2-Delta)^3/36, proving (A).

## 3. Raw cut perturbation for Delta>=2

In the rest, set I=(lambda+1,P), S=(P-b,P), C=I minus S. Empty S is allowed. First use w'=w-eta*1_S, and u_raw=u-eta*1_I on the lower half, reflected symmetrically. All multipliers stay nonnegative. Let E={(t,s) in I^2:t+s>R}; the area of E intersect C^2 is

    Ecc=Delta^2/2-1-2b(Delta-1)+b^2.

The base paired residual is 1/3. On the old band the first-order residual change is -eta on columns in S (area 2b-b^2). On zero-residual C-C pairs it is +eta (half area Ecc/2); all other first-order contributions vanish. This produces the linear coefficient Ecc/2-2b+b^2. The exact remainder is

    B(w',u_raw)=1/3+eta(Ecc/2-2b+b^2)
      +(3Delta/4+b/2)eta^2+sigma*eta^3/12-c/12,              (C)
    sigma=+1 if b>0, -1 if b=0,
    c=(eta-(Delta-2))_+^3.

Here is a direct region-by-region verification, counting cross-block pairs once, same-block pairs with the factor 1/2. For local coordinates z=t-lambda, v=P-s, the lower-half residual is w(s)-w(t+s)-min(t,lambda)+(1-|t-lambda|)_+/2. On I this is -((s-P)_+ + (R-t-s)_+) whenever both losses are below lambda, and otherwise is truncated at -lambda. In the nearby band, z in (-1,1), it is

    (1-z)/2-(-v)_+-(v-z)_+.

After perturbation, away from sums in S, the change in the first orientation is eta*(1_C(t)-1_S(s)) on the lower half; for other rows it is -eta*1_S(s), except reflected I rows whose base residual is <=-lambda. The positive increases can therefore occur only in C rows, or at sums in S; negative changes can affect the old band only in S columns. These are precisely the following regions. All near-zero formulas used below lie where w is flat or on its unit-slope ramp; the bounds eta<=1/8, b<=1/4 and lambda>5 exclude the clipped ends.

* Band-S: at column v in (0,b), the base band residual in z is (1-z)/2-(v-z)_+, positive on (2v-1,1). Its two ramps at the zero boundary have slopes of magnitude 1/2, with peak (1-v)/2>eta. Subtract eta and clip at zero (the opposite residual is nonpositive). The correction beyond the linear term is 2eta^2 per column, hence 2b eta^2.
* C-band: for a band coordinate z in (-1,1), write k=(1-z)/2. The C partner has v in (b,Delta-1); the two residuals have common loss (v-z)_+ and offsets eta and k. Only k<eta changes the winner. For fixed k the change integrates over v to (1-b-2k)(eta-k)+(eta^2-k^2)/2, except the missing tail if eta>Delta-2+2k; subtract (eta-(Delta-2)-2k)_+^2/2. Integrate with dz=2dk, 0<k<eta: (1-b)eta^2-c/6.
* C-C: on sums below R by x, the pair residual becomes (eta-x)_+. The slice length is (Delta-2-x)_+ for 0<x<eta (upper endpoints of C do not cut this slice, because b<1). The correction is half its integral, (Delta-2)eta^2/4-eta^3/12+c/12.
* C-above-P: s=P+x, 0<x<eta, has r_C=eta-x and nonpositive other residual. Correction (Delta-1-b)eta^2/2. C-S, S-S and C-below-band cannot otherwise create a positive increase.
* S-sum strip: t+s in S, s<P-b, 0<t<eta, creates residual eta-t for the small-row orientation, in a slice of length t. The condition b>=2eta ensures the entire slice stays in S. Count once, yielding eta^3/6 if b>0, zero for b=0. In sums in S no other positive residual is possible: rows t<lambda-1 have base -t and rows in or above the band have base at most -(lambda-1). For s already in S the sum perturbation cancels the column perturbation.

All other regions either have no perturbation or a negative perturbation to a nonpositive residual, or a perturbation <=2eta of a residual bounded above by -lambda. Adding these corrections gives (C), including the exact truncation term c when Delta is close to 2.

## 4. Improve the band multiplier

On a lower-half band row let y=(t-lambda+1)/2, 0<y<1. Subtract k(y) additionally from u_raw, with the following nonnegative pieces:

    k(y)=y                       for 0<y<eta/2, if b>0;
         eta/2                   for eta/2<y<b-eta/2, if b>0;
         (eta+b-y)/3             for b-eta/2<y<b+eta, if b>0;
         (y+eta-1)_+             otherwise.

When b=0 only the last piece is used. Reflect the adjustment onto upper-half rows. The lower pieces and upper piece are disjoint, since b+2eta<1. Denote the resulting multiplier u_eta. The mass subtracted from the half integral is K=integral_band k(y) dt=b eta+eta^2. Thus half integral u_eta=C_eta.

For the lower band adjustment, the offset A0=1-y becomes A0+k. As this offset increases by s from A0, the positive v<0 length is A0+s. On v>0 the pieces have lengths (y+s-eta)_+ clipped at b, and (y+s-b)_+ above b. Here A0+s>eta, so the band beats any competing C/S orientation; the old zero set on v<0 is outside the positive strip. Hence the instantaneous increase of the paired residual is its forced-row length. The increase of the dual deficit per ds is one minus that length (we are subtracting row cost). Until the chosen k(y), the total row length is at most one, reaching one at the end. Split the y integral at 0, eta/2, eta, b-eta/2, b, b+eta (the middle segment is nonnegative since b>=2eta). With the factor dt=2dy, the five gains are respectively

    eta^3/24, 5eta^3/24, eta^2(2b-3eta)/4,
    2eta^3/9, eta^3/9.

For example, the deficit on eta/2<y<eta is y-s until s=eta-y, then eta-2s until eta/2; on b-eta/2<y<b it is eta-2s until b-y, then eta+b-y-3s until (eta+b-y)/3. The lower total gain is b eta^2/2-eta^3/6 if b>0.

For the upper adjustment 1-eta<y<1, A0<eta. Increasing A0 to eta ties the band against the C/S orientations for v>=0, without increasing the paired maximum there. For v<0, the forced length is A, so the gain is

    2 integral_0^eta [(eta-A0)-(eta^2-A0^2)/2] dA0
       =eta^2-2eta^3/3.

There is one additional interaction within two upper band rows, not counted by these cross-block length calculations. For x=1-(t-lambda), y'=1-(s-lambda) their adjusted maximum is positive exactly when x+y'<eta-(Delta-2), and then equals eta-(Delta-2)-x-y'. Both coordinates lie in the upper adjustment region automatically. Its half integral is c/12. Before adjustment these pairs had nonpositive residual for Delta>=2. Thus the total gain in (half row cost + paired residual), after the additional adjustment, is

    (1+b/2)eta^2-5eta^3/6-c/12 if b>0,
    eta^2-2eta^3/3-c/12       if b=0.

Subtracting from (C) and the raw row cost cancels the truncation term exactly, leaving the optimized quadratic/cubic error

    (3Delta/4-1)eta^2+gamma eta^3.

The long-multiplier reduction costs eta*integral_S(D+1-x)=eta[(lambda/2+1)b+b^2/2]. The initial row-cost reduction is eta(Delta-1), so combining the linear changes gives exactly eta*g, where g is in §1. The baseline balance then yields J, and allowing arbitrary theta,D' in the paired dual gives (B), because integral w'=L_eta. This derivation is valid even at Delta=2.

## 5. General adjustable dual and frontier use

The geometric residual calculation does not use the cubic for lambda. For arbitrary 5<lambda<6, P=lambda+Delta, 2<=Delta<=4, and W/2>R+P, the same multipliers yield the exact bound

    (lambda(P+lambda/2)-eta*b)(D'+1)
      <= theta C_eta + B(w',u_eta)
           +lambda(P^2/2+P lambda/2+lambda^2/6)
           -eta*b(P-b/2),

where C_eta=(lambda(W+2P)-1)/2-eta(Delta-1+b)-eta^2 and

    B(w',u_eta)=1/3+eta(Ecc/2-2b+b^2)
                 +b eta+eta^2+(3Delta/4-1)eta^2+gamma eta^3.

The formula gives an explicit finite-dimensional algebraic optimization problem for a genuinely new intermediate dual. No assertion of matching primal for eta>0 is made. On the exact thin family, g>0 for the stated choices and the selected eta ensures J>0, proving the quantitative improvement. The physical line and monotonic reduction are the same as in the frozen thin proof. The actual intervening capacity remains open.

## 6. Reproducibility

[Independent rational polygon integrator](../sims/verify_thin_cut33.py), blob a7b3eaacc4440349784eaa0c5cef78c4178c1fe7: exact standard-library Fraction arithmetic, partition by all affine knots and sum slabs, clip each polygon by the two residual comparisons, integrate using exact area/first moments. 30 PASS cases covering both overlap, raw and adjusted cut, b=0 and b>0, Delta=2 and near 2, two rational lambda values. This is diagnostic validation of the analytic identities, not a sampled proof of the continuum. [Lean scalar checks](../sims/ThinCut33.lean), blob ce0ab97a1744ffdf8663d07af8e65ef8adfc0e79: fourteen declarations passed in Lean 4.36.0-rc2 with standard axioms only. No end-to-end formalization of geometric integration or primal-dual theory. Independent mathematical review should check the exact region exhaustion, the upper band tie and the extra same-band triangle. No new original count.
