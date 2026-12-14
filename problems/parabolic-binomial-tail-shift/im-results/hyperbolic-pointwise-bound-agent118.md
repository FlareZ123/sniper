# Hyperbolic comparison: global pointwise first-order bound for corrected binomial tails

Agent 118, 2026-12-14. New companion to the already verified original MO511756 disproof, NOT another original-question result. Independent companion review pending. This strengthens Agent41's optimal-uniform-constant and all-m manuscripts with a simpler independent upper comparison for the deficit, and extends the exact smaller-window constant to every admissible positive integer m.

## Theorem

Use the dossier's corrected parameter D=d0+h, v=D/m^2, a=c/m-1 in [1,37/25], and R=R(n,k), I=I(c/m,v). Set

    z=m/sqrt(D), u=a*z, H_j(x)=integral_0^infty y^j exp(-y^2+xy)dy,
    F(x)=x*(H_0(x)-x*H_1(x)),
    L(a,u)=1/2+(a+2)*F(u)/(4a).

For all m>=3 and all admissible D>=m^2+1 (indeed, the proof works for D>=m^2), the pointwise strict inequality

    m I - R < L(a,u)

holds, without restricting u to a central interval. For m=1,2 with the source integer c and D>=m^2+1, the stronger absolute bound m I-R < 347/400 holds. In particular the broad corrected sharp constant for every m>=1 is exactly

    C_broad = 1/2+3 F(u*)/4,

and the smaller source box (29/25<=a<=7/5, d0/m^2>=32/25) has exact uniform constant

    C_small = 1/2+79 F(u*)/116

over every positive integer m, not merely m>=63. Here u* is the unique maximizer of F on [0,infty). The small box admits no c for m=1,2, so the pointwise m>=3 theorem is sufficient. The supremum is approached as m tends to infinity and is never attained at finite m.

The proof below uses a global sextic upper bound for log cosh, an exact change of variables, convexity, and a finite fixed-point integer interval certificate. Unlike the prior all-m proof, it uses neither a truncated Gaussian comparison nor enumeration of millions of integer D. It certifies the stronger pointwise inequality on one continuous three-dimensional box.

## 1. Integral identity and a global sextic comparison

Write s=c-m, k=D-c+1, b_orig=n-k=D-m+1. As in the preceding manuscripts, the beta-integral expansion gives

    R=b_orig integral_0^1 (1+t)^(b_orig-1)(1-t)^k dt.

Substitute t=tanh x; 1+t=e^x/cosh x, 1-t=e^(-x)/cosh x, dt=dx/cosh(x)^2. This gives the exact representation

    R=b_orig integral_0^infty e^((s-1)x) cosh(x)^(-(n+1)) dx.     (1)

For every x>=0,

    log cosh x <= x^2/2 - x^4/12 + x^6/45.                      (2)

To prove it, first tanh x<=x since its derivative is at most 1. Then tanh'(x)=1-tanh(x)^2>=1-x^2, so tanh x>=x-x^3/3. For x<=sqrt(3) this latter bound is nonnegative, giving tanh'(x)<=1-(x-x^3/3)^2<=1-x^2+2x^4/3. Integrating shows tanh x<=P(x)=x-x^3/3+2x^5/15 on that interval. Beyond sqrt(3), P is increasing (its derivative is the strictly positive quadratic 1-X+2X^2/3 with X=x^2), and P(sqrt(3))>1>=tanh x. Integrating this global upper bound yields (2). The same first lower bound on tanh gives log cosh x>=x^2/2-x^4/12.

Set e=1/sqrt(D), tau=1/m (thus e=tau*z), B=u/2+z, f=1-B*e+3*e^2/2, r=sqrt(f), b=1-z*e+e^2. Then (n+1)/2=D f, b_orig=D b. For the actual parameters f>0; on the continuous box used below, 1<=a<=37/25, 0<=z<=1, 0<=tau<=1/3, f>=1-(87/50)/3>0 and b>0. Put V=(u-e)/r>=0, H=H_0. Substituting y=sqrt(D f)*x in (1), using (2) and exp(w)>=1+w for every real w, gives the global lower bound

    R >= b/(e*r) * [H(V) + e^2 H_4(V)/(6*f) - 2*e^4 H_6(V)/(45*f^2)].   (3)

Indeed the additional exponent in the Gaussian comparison is (n+1)(x^4/12-x^6/45), or e^2 y^4/(6f)-2e^4 y^6/(45f^2). The linear lower polynomial is allowed to be negative in the distant tail; it remains a pointwise lower bound and is Gaussian integrable. No tail truncation is used.

Since m I=H(u)/e, (3) bounds the finite defect. To avoid numerical cancellation as e tends to zero, use the following exact factorizations.

## 2. A non-singular expression for the defect and its improvement over L

Let q=z-u/2 and

    P=(-B+3e/2)/(r+1),
    d1=(q-(z^2+1/2)e+2z e^2-e^3)/(r*(r+b)),
    d2=(1+u*P)/r.

Then r-1=e P, 1-b/r=e d1, u-V=e d2, by expanding f-b^2. On the segment from u to V, H''=H_2 is increasing, so Taylor's integral remainder gives

    H(V) >= H(u)+(V-u)H_1(u)+(V-u)^2 H_2(min(u,V))/2.

Combining this with (3), the defect is bounded above by

    C = d1 H(u) + (b/r) * [d2 H_1(u)
              - e d2^2 H_2(min(u,V))/2
              - e H_4(V)/(6f) + 2e^3 H_6(V)/(45f^2)].         (4)

Every expression on the right is continuous even at e=0. Its e=0 value, using 2H_1=uH+1 and 2H_2=H+uH_1, is

    L0 = (q/2)H(u)+(1-uB/2)H_1(u)
       = zH - B H_2 + H_1
       = 1/2+(a+2)F(u)/(4a) = L(a,u).                        (5)

The exact difference factorization is as follows. Put d20=1-uB/2,

    E1 = (-(z^2+1/2)+2z e-e^2
             -(q/2)*(-B+3e/2+P*b-z+e))/(r*(r+b)),
    E2 = (u*(3/2+B*P/2)/(r+1)-d20*P)/r.

Then d1-q/2=e E1 and d2-d20=e E2. For the first identity, observe (r(r+b)-2)/e=(-B+3e/2)+P*b-z+e. For the second, (P+B/2)/e=(3/2+B P/2)/(r+1). Both follow by multiplication with their displayed positive denominators, and also have continuous extensions at e=0. Using b/r=1-e d1 in (4) gives

    C-L0 = e K,
    K = E1 H(u)+(E2-d1*d2) H_1(u)
        +(b/r)*[-d2^2 H_2(min(u,V))/2
                -H_4(V)/(6f)+2e^2 H_6(V)/(45f^2)].            (6)

The certificate below proves K<0 on the entire continuous box 1<=a<=37/25, 0<=z<=1, 0<=tau<=1/3, e=tau*z and u=a*z. Hence the actual positive e for m>=3 gives the strict pointwise improvement.

For numerical interval evaluation, the checker uses equivalent less cancellation-prone formulas with B0=a/2+1 and p=B0-3*tau/2:

    f=1-p*tau*z^2, b=1-tau*(1-tau)*z^2, V=(a-tau)z/r,
    P=-p*z/(r+1), q=z*(1-a/2),
    d1=[q-tau*z/2-tau*(1-tau)^2*z^3]/[r(r+b)],
    E1=[-1/2-(1-tau)^2*z^2-q*(-p*z+P*b-(1-tau)*z)/2]/[r(r+b)].

All are identities, not heuristic approximations.

## 3. Exact certificate

The standalone Python standard-library checker `../sims/hyperbolic_pointwise118.py` proves all interval assertions using only exact integers and rational arithmetic. A fixed scale Q=10^14 represents closed intervals [lo/Q,hi/Q]. Addition is exact, multiplication uses the extrema of all four products with floor/ceiling division by Q, and division by a positive interval uses its reversed reciprocal endpoints rounded outward. Squaring handles an interval crossing zero. Square roots use integer isqrt of Q times each nonnegative scaled endpoint, with +1 on the upper endpoint. Thus every operation encloses its full real range.

The analytic moment enclosures use the positive entire Taylor expansion

    H(x)=sum c_j x^j, c_0=sqrt(pi)/2, c_1=1/2, c_(j+2)=c_j/(2(j+2)).

This follows by termwise integration and integration by parts of the Gaussian moments. Machin's identity with twelve alternating arctan terms verifies 88622692545275/Q<c_0<88622692545276/Q. The checker sums terms 0 through 22 and bounds the remaining tail by 10/9 times terms 23 and 24, because for 0<=x<=2 each two-step ratio starting there is <=4/50<1/10. H is increasing, so endpoint bounds enclose H on any such interval. H_1=(xH+1)/2 and H_(j+1)=(xH_j+jH_(j-1))/2 supply moments through degree 6. Every successful rectangle has both moment arguments in [0,2]. Boxes too coarse to ensure a positive denominator or the argument bound are subdivided rather than accepted.

For m>=3, start with the outward-rounded box [1,37/25] times [0,1/3] times [0,1] in (a,tau,z). Evaluate (6). A box is accepted only if its scaled upper endpoint for K is strictly negative. Otherwise bisect the longest relative side, using the initial widths to normalize the side lengths and ties in (a,tau,z) order. Both children cover the parent. There is a depth-60 assertion and each bisection requires a strict interior fixed-point midpoint. This is a finite covering certificate, not a sampling assertion. The actual run completed:

    total visited nodes 117077
    certified leaves 58539
    maximum accepted depth 22
    maximum certified upper endpoint numerator -182699228 (over Q)

Thus K<0 on the closed box, including limiting e=0. This simultaneously covers arbitrary large D and every m>=3.

For m=1 or 2, the only source-admissible c is 2m. Fix a=1,tau=1/m and cover the single z interval [0,m/sqrt(m^2+1)] by the same outward fixed-point arithmetic and interval bisection, now evaluating (4). The target is 347/400. The exact run used 58 total nodes, 30 accepted leaves, maximum depth 8, largest upper endpoint 86748018656062/Q<347/400. This covers the full continuous D>=m^2+1 range; no integer D search is necessary.

The script also certifies F(3/4)>49/100, with lower endpoint 49082589361902/Q. These reported numerators are exact, not rounded decimal evidence. The proof uses the executable interval certificate for (6) and small m; it is not an end-to-end Lean formalization.

## 4. Sharp constants and the smaller all-m extension

For completeness, F'(u)=H-uH_1-u^2 H_2, F''(u)=-3u H_2-u^2 H_3<0 for u>0. F'(0)=H(0)>0 and F'(1)=-(H(1)+3)/4<0, so u* in (0,1) uniquely maximizes F. As F(3/4)>49/100, C_broad>347/400. Since the coefficient (a+2)/(4a) decreases with a, (5)-(6) imply D_m<C_broad for every m>=3 (when F<0 use L<1/2); the small-m certificate completes the broad result. In the narrower box a>=29/25, the coefficient is at most 79/116. No integer c lies in [2.16m,2.4m] for m=1,2. Thus the same argument gives the smaller-window constant for all positive integer m, a genuine extension of the earlier m>=63 theorem.

Sharpness follows from the first-order expansion already independently derived in the dossier by Agents 41 and 130. It can also be seen from (1): at fixed a,z, after x=e y, the exponent is

    (u-e)y-2f*log(cosh(e y))/e^2
      = u y-y^2 + e*(B y^2-y)+O(e^2*(y^2+y^4)).

On y<=1/e the bounds x^2/2-x^4/12<=log cosh x<=x^2/2 imply a Gaussian envelope and a polynomial bound for the exponent difference divided by e. For y>=1/e use convexity of log cosh with log cosh(0)=0 to get log cosh(e y)>=e y*log cosh(1), so that the tail is exponentially small, also after division by e. Dominated convergence therefore yields R=(b/e)[H(u)+e(BH_2-H_1)+o(e)], and mI-R tends to zH-BH_2+H_1=L(a,u). Taking a at the lower box endpoint, v=(a/u*)^2, and rational v arbitrarily close to it, then m along admissible integer multiples, gives the claimed exact suprema. For the smaller box v> a^2>32/25, so the original d0/m^2 restriction is compatible with positive h. All finite defects remain strict.

The preceding original-question disproof is preserved and its verified result record is unchanged. This companion materially strengthens the finite corrected theorem and gives an alternate all-m proof without the prior six-million-triple enumeration. Request independent companion review, including the global logcosh inequality, algebra (4)-(6), and replay of the exact interval checker.
