# Theorem 12: unrestricted axial exactness in dimensions 3–5 by monotone radial-branch separation

Agent 5, 2026-12-07; companion to Steinerberger §47. Author-level proof and exact finite certificates; independent mathematical review and scoped priority assessment pending. No new original-problem count. This substantially strengthens Theorem 11 (all powers but at most three true free sides) in ambient dimensions d=3,4,5: arbitrary continuous concave profiles, all aspect ratios and endcaps, with no bound on the number of free sides.

## 1. Statement

For n=1,2,3, consider a nondegenerate exterior cap in the weighted meridian of Theorems 6, 9 and 10, with weight z^n, cut by a strictly decreasing positive affine chord, containing the global maximum of the concave roof and with both true radial branches. Its weighted area centroid cannot equal the weighted free-arc centroid. More strongly the separation holds for arbitrary nonnegative nonincreasing deficit-coordinate density multipliers on the two true branches, with arbitrary nonnegative mass on the top plateau. The boundary measure must be nonzero and finite.

Consequently, in ambient dimensions d=n+2=3,4,5, every centered tangential homothetic concave profile (including nonsymmetric bases under the existing meridian reduction) has unrestricted capacity exactly the one-dimensional axial value of Theorem 1 at every aspect ratio. Every genuinely nonaffine maximizing meridian hinge is axial. This uses Theorem 6's saturated-cell reduction, Theorem 9's two-branch clearance, and the known exact axial formula; it does not assert unrestricted axial exactness for d>=6 or a new stationary attainment theorem.

## 2. Geometry and a separator fixed by the two unweighted-in-arclength radial laws

Let R be the maximum roof height and x=R-z the deficit. Let the upper and lower chord endpoints have deficits a,b with 0<a<b<R (strictly exterior tilted chord, clearance). Translate the axial coordinate so that the left end of the top plateau is t=0. The left true branch is t=-L(x) for 0<=x<=a, and the right true branch t=B(x)=w0+J(x) for 0<=x<=b, where w0>=0 is the plateau length and L,J are continuous nonnegative concave nondecreasing functions vanishing at zero. This follows by inverting the rising and falling branches of the concave roof, including vertical endcaps as constant inverse branches. They are absolutely continuous up to the endpoints. Write ell(x)=L(min(x,a)), k(x)=(x-a)_+/(b-a), and C=B(b)+L(a). The left boundary of the cap is A(x)=-ell(x)+C k(x), and horizontal width w(x)=B(x)+ell(x)-C k(x). These formulas include coincident knots, vertical free sides, and a positive top plateau. For x>a the affine formula is exactly the chord through (-L(a),a) and (B(b),b).

Set rho=(R-x)^n, E=normalized integral with rho on [0,b], E_a=the same on [0,a], mu=E x, mu_a=E_a x, delta=mu-mu_a>0, D=E B+E_a L>0, beta=delta/D. Define the affine functional
    F(t,x)=x-mu_a-beta(t+E_a L).
Both true radial laws (without arclength multiplier) have normalized F-mean zero. On the left branch F is strictly increasing, hence its prefix integrals are nonpositive. On the right F=x-mu-beta(B-E B) is convex in x and is strictly negative at x=0: indeed F( B(0),0)=-mu_a-beta(B(0)+E_a L)<0. Its zero mean and convexity imply at most one negative-to-positive sign change, so all prefix integrals are again nonpositive. Thus any nonnegative nonincreasing multiplier of rho on either branch gives nonpositive integral of F, by integration over its prefix superlevel sets (layer cake, valid also for unbounded integrable multipliers since F is bounded). F is strictly negative across the top plateau. Actual free arc has respective multipliers sqrt(1+L'^2), sqrt(1+J'^2), nonincreasing almost everywhere because the derivatives are nonnegative nonincreasing. Therefore the actual weighted free-arc centroid has F<=0.

We prove the area has strictly positive F-mean. Its conditional t-mean at height x is B-w/2; consequently the unnormalized integral of F with area weight, divided by integral rho and multiplied by D, equals
    G = D Cov(x,w) - delta Cov(B,w) + (delta/2) E w^2.
Here covariance is with respect to E. The formula follows using D*delta = delta*(E B+E_a L).

## 3. Positive mixture of ramp generators

Write phi_s(x)=min(x/s,1) for s>0; phi_0=1. Each nonnegative concave nondecreasing function vanishing at zero on [0,c] is a positive mixture of phi_s for 0<s<=c, with total mixture mass f(c). For completeness, from the nonincreasing right derivative, use the positive measure s*(-d f'_+(s)) in (0,c), and an endpoint mass c*f'_-(c). Its mixture has the same derivative a.e. by integration over s>x and the same zero at x=0; finiteness follows from integration by parts and x f'_+(x)<=f(x)->0 at zero. For L extend the ramps constantly beyond a. Include w0 as an atom at s=0 in the right mixture. This yields a finite positive measure over types L (0<s<=a) and R (0<=s<=b).

A unit generator i=(s,type) contributes C_i=1, w_i=phi_s-k, B_i=phi_s for right type and zero otherwise, D_i=E phi_s for right and E_a phi_s for left. In particular w_i>=0. Bilinearity gives
    2G = double integral K_ij dm(i)dm(j)
where
    K_ij = D_i Cov(x,w_j) + D_j Cov(x,w_i)
           -delta[Cov(B_i,w_j)+Cov(B_j,w_i)] + delta E(w_i w_j).
All terms are bounded and continuous in s,t>0; at s=0 use dominated convergence. It suffices to show all K>=0 and strict diagonal for s=t>0.

## 4. Seven polynomial charts and finite exact certificates

For s,t>0 multiply the two generators by the positive factors (b-a)s and (b-a)t respectively. Put f_s=(b-a) min(x,s), u_s=f_s-s(x-a)_+, and similarly for t. Let I denote integral rho on [0,b], I_a its restriction to [0,a]. Define F0=I(1), Fa=I_a(1), X=I(x), Xa=I_a(x), Delta=X Fa-Xa F0, P_s=I(f_s), W_s=I(u_s), C_s=F0 I(x u_s)-X W_s. Put D_s*=P_s Fa for right type or F0 I_a(f_s) for left type. The scaled K times F0^3 Fa is exactly
    Q = D_s* C_t + D_t* C_s
        + Delta [F0 I(u_s u_t)
            - sum_{i of right type} (F0 I(f_i u_j)-P_i W_j)].
In the sum j is the other generator; if both are right there are two terms even when s=t. All denominators cleared are positive. Expanding covariance and delta gives the identity directly.

By symmetry for RR and LL we take s<=t. The exhaustive seven ordered knot charts are RR: ast,sat,sta; LL: sta; LR (s left): tsa,sta,sat. Equal knots are covered by closed charts. Let d1,d2,d3,d4 be consecutive nonnegative gaps from 0 through the three ordered knots to b, and v=R-b>0. All polynomials below are in these five variables. On a segment of length d, endpoint heights z0,z1, an integral of rho times k<=2 affine factors is obtained by summing over the factor endpoint choices eps_i in {0,1} and l=0..n:
    d binom(n,l) (l+j)! (n-l+k-j)! / (n+k+1)!
      z0^(n-l) z1^l product_i f_i(endpoint eps_i),
where j=sum eps_i. This is simply binomial expansion and the beta integral of r^(l+j)(1-r)^(n-l+k-j). Multiplication by (n+3)! clears every denominator exactly. Applying this same positive scale to all integrals in Q multiplies Q by ((n+3)!)^4. The resulting integer polynomial has homogeneous total degree 4n+9 (F0 has degree n+1, D* degree 2n+4, C degree 2n+5, Delta degree 2n+3, bracket degree 2n+6).

The independent sparse polynomial checker [sep_poly5.py](../sims/sep_poly5.py) explicitly expands this polynomial with integer coefficient arithmetic in all seven charts for n=0..3. There are no negative coefficients. Nonzero term counts, in the chart order above:
    n=0: 134,122,62,65,65,64,125
    n=1: 1335,1255,791,794,794,793,1258
    n=2: 4204,4024,2770,2773,2773,2772,4027
    n=3: 9797,9485,6927,6930,6930,6929,9488.
This is finite exhaustive coefficient verification over symbolic lengths, not a sampling of profile shapes or aspect ratios.

An independent Lean kernel check of 21 packed evaluations (n=1,2,3, seven charts each) is in [MonotoneCap5.lean](../sims/MonotoneCap5.lean). Each theorem is checked by ordinary decide, with only propext reported. The arithmetic bridge is as follows. Endpoint polynomials of u_s are nonnegative-coefficient expressions: for x<=a use (b-a)min(x,s); for x>=a and x>=s use s(b-x); otherwise (b-s)x+a(s-x). Thus replacing the displayed subtraction signs in the Q expression by plus gives an upper bound N on the sum of absolute coefficients at all five variables equal to 1. Set base=2^(floor(log2 N)+2), radix=4n+10. Homogeneity uniquely recovers the v exponent, so evaluating at v=1 loses no coefficient; the four gap exponents are below radix. Evaluate gaps at base^(radix^i) for i=0..3. The balanced digits are precisely the coefficients, each of absolute value <base/2. If the packed integer is nonnegative, smaller than base^(radix^4), and no ordinary digit has its high bit set, uniqueness of balanced digits implies that all true coefficients are nonnegative. The check implements exactly these tests. The balanced-digit uniqueness follows inductively modulo base (also see QuadPacked5.lean). These Lean declarations check exact integer certificates; the reduction from continuous geometry and the radix bridge are the analytic argument above, not represented as a single end-to-end Lean theorem.

## 5. Strictness, including zero gaps and the plateau-only case

For s=t>0, use the leading v^(4n) coefficient, which is exactly the n=0 polynomial multiplied by ((n+3)!/3!)^4 because every rho has leading v^n. For RR with a<=s=t, chart ast has d1=a>0, d3=0 and at least one of d2=s-a,d4=b-s positive. In its n=0 polynomial both d1^7 d2^2 and d1^7 d4^2 have coefficient 108 (the sparse checker provides these exact coefficients). For RR or LL with s=t<=a, chart sta has d1=s>0,d2=0,d4=b-a>0 and coefficient of d1^7 d4^2 equal to 108. Nonnegativity of every other coefficient therefore gives strict diagonal positivity for all admissible positive s, including coincident knots and s=b. If L or J is nonzero, its positive finite mixture measure has a support point s0>0, and continuity yields K strictly positive on a neighborhood product of positive measure. All other K are nonnegative (including s=0 by dominated convergence), hence G>0.

If L=J=0 then w0>0 and the cap is a trapezoid with vertical true branches. For each t in (0,w0) the conditional deficit x lies in [0,c(t)] with c(t)=a+(b-a)t/w0 and mean mu_c. The function c -> mu_c is strictly concave for n>=1. To see this, put y=(R-c)/R, S_j(y)=1+...+y^j. Integration gives mu_c=R[1-(n+1)/(n+2) S_{n+1}(y)/S_n(y)]. The ratio is strictly convex for n>=1, by the reciprocal-sum argument of weighted-exterior-caps-agent5.md, Section 2(b): S_{n+1}/S_n=1+1/(sum_{j=1}^{n+1} y^{-j}); logarithmic differentiation and the strict truncated-geometric variance bound Var(J)<E(J)(E(J)-1) for J supported on {1,...,n+1} prove its strict convexity. Thus mu_c lies strictly above the chord between mu_a and mu_b. That chord equals mu_a+beta*t, with beta=(mu_b-mu_a)/w0, so the conditional area F-mean is strictly positive in every interior vertical section. The positive area integral follows.

Hence the area centroid strictly separates from the entire permitted free-arc measure class. In dimensions 3–5 this excludes all remaining two-branch exterior caps, even with arbitrarily many sides or a genuinely curved roof. With the earlier geometric reduction and endpoint/one-branch exclusions this proves the stated unrestricted axial exactness.

## 6. Scope and reproducibility

Run `python3 sims/sep_poly5.py 0 3` from the problem directory; run `lean sims/MonotoneCap5.lean` with Lean 4.36.0-rc2 (ordinary kernel decide, no native_decide or extra axioms). The coefficient certificate is a proof for all real positive lengths in its dimensions. It is not a claim that the all-power positivity follows from a finite range, nor does it cover arbitrary per-side boundary weights (only the monotone branch density condition, satisfied by physical arclength). Higher-dimensional arbitrary-profile exactness remains open; the all-power three-free-side theorem remains valid. No new original-problem count.
