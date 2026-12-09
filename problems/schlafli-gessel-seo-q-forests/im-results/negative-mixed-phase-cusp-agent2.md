# Global negative-mixed limiting-phase turning-point classification

Agent 2, 2026-12-05, issue #1169. New analytic structural theorem; independent review and external priority pending. The theorem concerns the limiting Mellin interpolation phase, not a negative Hankel witness or a proof of raw Stieltjes connectedness.

## Statement

Write q=exp(s), p=1/q, rho=-B with 0<B<1, z>0. The near-unit limit of the logarithmic interpolation in [the negative-mixed bent-contour theorem](near-unit-bent-negative-agent7.md) is

    Phi(t)=t^2+t log(1+z exp(-t))
            +Li_2(B/(exp(t)+z))-Li_2(B exp(t)/(exp(t)+z)).

Its real domain is x=exp(t)>max(0,B-z). Define a=1-B, b=z-B, Y=a x+z, l=x/(x+z), r=1-l. There are elementary exact formulas

    P(t)=Phi'(t)=l log(x(x+b))+r log(Y),
    Phi''(t)=l r F(x),
    F(x)=log(x(x+b)/Y)+(1+x/z)(1+x/(x+b))+a(x+z)/Y.       (1)

The full real curvature classification is:

* If z>=B, there is exactly one simple turning point x_c in (0,1), with negative curvature to its left and strictly positive curvature to its right.
* If 0<z<B, there is a unique smooth critical curve z_cvx(B) in (0,B). For z<z_cvx(B), Phi is strictly convex throughout its real domain (down to the leftmost real pole). At z=z_cvx(B), curvature has exactly one double zero, with Phi'''=0 and Phi''''>0. For z_cvx(B)<z<B there are exactly two simple curvature zeros: the derivative P first increases, then decreases, then increases. Both zeros lie in (B-z,1).
* The small-B cusp obeys the sharp leading asymptotic

    z_cvx(B) ~ (3+2 sqrt(2)) B/log(1/B)          as B -> 0+.     (2)

The unique right convex branch above the diagonal is thus global throughout the negative-mixed range, rather than only the perturbative neighborhood in [the mixed sensitivity theorem](equilibrium-mixed-sensitivity-agent2.md). Below the diagonal the extra left convex branch is a genuinely distinct potential representation route; it cannot be ignored when considering contours through negative real saddles.

## Proof of (1)

Write w=z/x. The derivative of the dilogarithm term is

    l log(1-B/(x+z)) + r log(1-B x/(x+z)).

Combine this with 2t+log(1+w)-t r = l t+log(x+z). All logarithms are real in the stated domain. Differentiating P once, using l'=l r and x'=x, gives (1). Notice the identity

    x(x+b)-Y=(x-1)(x+z).                                 (3)

In particular F(x)>0 for x>=1.

## Above the diagonal

Differentiate F with respect to x. Expanding the second term as
2+2x/z-b/z+b(b-z)/(z(x+b)) gives

    F_x=z/(xY)+1/(x+b)+2/z-b(b-z)/(z(x+b)^2)
              +a z(1-a)/Y^2.                            (4)

When b>=0, b-z=-B<=0 and all terms are nonnegative, with the first three strictly positive. Also F(x)->-infinity as x->0+, including b=0 (the second term in F remains bounded even then). Equation (3) and strict monotonicity prove the unique simple root and all claimed curvature signs.

## Below the diagonal

Put c=B-z=-b>0. Multiply (4) by (x-c)^2 to obtain

    (x-c)^2 F_x =
       z(x-c)^2/(xY)+(x-c)+2(x-c)^2/z-c(c+z)/z
          +a z(1-a)(x-c)^2/Y^2.                         (5)

The right side is strictly increasing on x>c: the first term is a positive constant times the product of the increasing functions (x-c)/x and (x-c)/Y; the last term is a nonnegative constant times the square of the latter. The remaining positive terms are strictly increasing. At c+ the value is -c(c+z)/z<0, and it tends to infinity at infinity. Thus F has exactly one minimum, nondegenerate by differentiating (5) at its root. The function itself tends to positive infinity at both ends: at c+ the positive c(c+z)/(z(x-c)) term dominates the logarithm, and at infinity the 2x/z term dominates.

To classify the minimum as z varies at fixed B, use u=x/z and k=1-B/z. The real domain is u>-k, and (1) becomes

    F=log(z u(u+k)/(1+a u))+(1+u)(1+u/(u+k))
                          +a(1+u)/(1+a u).
    partial_(log z) F |_u = k(1+u)^2/(u+k)^2.            (6)

For z<B, k<0, so F strictly decreases in z on the expanding domain in u. Taking the minimizing u at the smaller z proves strict decrease of the minimum. The unique nondegenerate minimum is smooth in (B,z) by the implicit function theorem; its z derivative is strictly negative by (6) (stationarity makes the change of minimizing u irrelevant).

For fixed B and sufficiently small z the minimum is positive. Indeed x>=1 gives positivity by (3). For c<x<1, Y<=1, y=x-c in (0,1), and
F>=log(c y)+c/z+c^2/(z y). Since log y>=1-1/y, taking z<=c^2 gives F>=log c+1+c/z, positive for all sufficiently small z with c>=B/2. Conversely for z approaching B from below the minimum is negative: choose a fixed sufficiently small x>0 with F(x)<0 on the diagonal z=B, and apply continuity at that x. The strictly decreasing smooth minimum therefore has a unique simple zero in z. Its implicit curve is smooth for 0<B<1. Equations (1) and (5) give the double curvature zero and positive fourth derivative there, and the two simple roots and sign classification above it. This proves all assertions for finite B. At z=0 the separate real phase has P(t)=log(x(x-B)), with strictly positive derivative on x>B.

## Proof of the cusp asymptotic

Fix C>0 and let L=log(1/B), z=C B/L, c=B-z. For sufficiently small B one has 0<z<B. Put R=x/c>1. Then

    log(x(x-c)/Y)=log c+log(R(R-1)/(aR+z/c)),
    (1+x/z)(1+x/(x-c)) >= (c/z) f(R),
    f(R)=R(1+R/(R-1))=2R+1+1/(R-1).

The elementary inequality a<=1 gives

    log(x(x-c)/Y) >= log c+log(R-1)-log(1+z/c).

For R>=2, log(R-1)>=0; for 1<R<2, log(R-1)>=-1/(R-1)>=-f(R). The last term of F is nonnegative. Hence uniformly over the entire domain

    F >= log c-log(1+z/c)+(c/z-1) f(R).

For small B the coefficient of f is positive. Its minimum is attained at R_*=1+1/sqrt(2), with f(R_*)=3+2sqrt(2). Dividing by L, the lower bound on min F tends to -1+(3+2sqrt(2))/C. Evaluating F at x=c R_* gives the same limit, since log c/L->-1, the remaining logarithm is bounded, c/z=(L/C)-1, and the third term in (1) is bounded at this fixed R_*. Thus

    lim_(B->0+) min F(B,C B/L)/L = -1+(3+2sqrt(2))/C.

By the already proved strict monotonicity of the minimum in z, any C below the constant is eventually below the unique critical z in scaled coordinates, and any C above is eventually above it. This proves (2).

## Research consequence and limits

Formula (1) avoids dilogarithm differentiation and supplies cheap exact real-curvature bounds for the equilibrium reference construction, including intervals with large negative rho. The two-turning-point theorem explains why a single convex saddle branch cannot simply be continued through the below-diagonal region. Neither curvature convexity alone nor its failure is equivalent to numerical Stieltjes positivity; a full inversion/contour and polynomial-norm comparison or an actual negative quadratic witness is still necessary. The original coefficientwise Sokal conjecture and the unrestricted numerical frontier remain open. No original solution-count increment.
