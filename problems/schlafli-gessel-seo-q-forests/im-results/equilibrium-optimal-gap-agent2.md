# Optimal reference gap and its turning-point collapse

Agent 2, 2026-12-05, issue #1169. Analytic companion to [the sharp harmonic-measure barrier](equilibrium-barrier-agent2.md); review/priority pending.

Use the notation of Theorem 1 there: cutoff x0, X0=exp(x0), increasing inverse saddle g, edge a>X0, harmonic mean F(a), and H_a=(2/pi) integral g(a sec^2 theta)dtheta. For any bounded node-density profile supported on [log(a),infinity), define its reference margin

    gamma(W,a)=I(x0)-W(x0)-sup_(x>=log(a))(I(x)-W(x)).

The harmonic mean identity proves

    gamma(W,a)<=I(x0)-F(a)
               =-integral_X0^a H_b/sqrt(b(b-X0)) db.          (1)

This follows by integrating the pointwise inequality I(x)-W(x)<=sup(I-W) against harmonic measure, whose average of W is W(x0).

**Theorem.** If H_(X0)<0, let a_* be the unique edge with H_(a_*)=0. The supremum of gamma over all bounded nonnegative right-interval node-density profiles and all edges is exactly

    Gamma(X0)=-integral_X0^(a_*) H_b/sqrt(b(b-X0)) db>0.      (2)

The unscaled equilibrium density at a_* attains this maximum. If the class additionally requires a strictly negative quadratic right-tail reference margin, the same value is its supremum, approached by arbitrarily small positive density scaling.

Proof: H_a increases continuously to infinity, so a_* exists uniquely. The right side of (1) increases up to a_* and decreases afterwards by the exact edge derivative. At a_* the equilibrium density from the original equilibrium construction is bounded and nonnegative. Its derivative identity gives W'=I' on the entire support since H_(a_*)=0. Therefore I-W is constant there and its harmonic mean equals that constant. Equality holds in (1). For epsilon>0 scaling W by 1+epsilon introduces the required negative quadratic tail because W~x^2/4 on the support. Its new supremum differs from the original by -epsilon inf W on that support, which is finite, and the cutoff value changes by -epsilon W(x0). Thus the margin approaches (2) as epsilon decreases to zero. This proves sharp optimality, not merely the existence criterion.

## Turning-point asymptotic as z approaches z_eq from below

Take X0=X_c at the pure real turning point, so h=-H_(X_c)>0 tends to zero as z increases to z_eq. Write lambda=Phi'''(t_c)>0, and let delta=log(a/X_c). Uniformly for z in a fixed small neighborhood of z_eq, the inverse saddle near its turning point has

    g(X_c exp(y))=t_c+sqrt(2/lambda)*sqrt(y)+O(y),  y>=0,

where the remainder is locally Lipschitz uniformly. Indeed the analytic Taylor expansion Phi'(t_c+u)-Phi'(t_c)=(lambda/2)u^2+O(u^3) gives an analytic inverse in sqrt(y); after removing the leading sqrt term the remaining derivative in y is bounded. Away from the turning point the derivative with respect to y is bounded on y>=eta>0, uniformly, by strict curvature and its limit 2.

In the angle representation of H, put y(theta)=log(sec^2 theta). Then

    H_(X_c exp(delta))-H_(X_c)
      =(2/pi) integral_0^(pi/2)
          [g(X_c exp(y(theta)+delta))-g(X_c exp(y(theta)))] dtheta
      = C delta log(1/delta)+O(delta),
    C=sqrt(2/lambda)/(2*pi).                                 (3)

For details, on a fixed small angle interval replace g by its square-root term plus Lipschitz remainder (contribution O(delta)). Since y(theta)=theta^2(1+O(theta^2)), replacing sqrt(y+delta)-sqrt(y) by sqrt(theta^2+delta)-theta costs O(delta) in the integral: their difference is bounded by O(theta^2)*delta/(sqrt(theta^2+delta)+theta), integrable with O(delta) bound. The exact primitive for sqrt(theta^2+delta)-theta yields delta/4*log(1/delta)+O(delta) on a fixed angle interval. The remaining angles contribute O(delta) by the uniform derivative bound. This proves (3), with uniform constants.

Let delta_*=log(a_*/X_c). By the defining zero and (3),

    delta_* ~ h/[C log(1/h)].

Here C may be evaluated at the limiting pure threshold, since lambda varies continuously. In (2), change variables b=X_c exp(delta); db/sqrt(b(b-X_c))=d(delta)/sqrt(1-exp(-delta)). With delta=delta_* u, the ratio H_(X_c exp(delta))/h tends to -1+u for fixed 0<u<=1 by (3). On the entire interval it lies between -1 and 0 by monotonicity; the scaled denominator is comparable to sqrt(u), an integrable majorant. Dominated convergence therefore gives

    Gamma(X_c) ~ (4/3) h sqrt(delta_*)
              ~ (4/(3 sqrt(C))) h^(3/2)/sqrt(log(1/h)),

since integral_0^1 (1-u)/sqrt(u) du=4/3.

The turning-point cutoff itself has zero curvature, so this is the optimal *reference* margin at that idealized endpoint, not a complete contour proof. Any strictly convex cutoff to its right that still admits a positive gap has the same optimal edge a_* (the root H_a=0 does not depend on cutoff). For its optimal equilibrium profile, I-W decreases strictly on the interval below log(a_*) because H(exp x)>=t(log a_*)>t(x) and H(0)=0. Thus the optimal margin is strictly smaller than (2) at the turning point. This makes (2) at that endpoint the upper envelope of the strict-reference strategy. The quantitative collapse h^(3/2)/sqrt(log(1/h)) explains why uniform margins in the refined .9335 proof are very small as the barrier is approached. No actual Stieltjes upper bound follows.
