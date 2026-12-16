# Fixed-degree weight limits, Puiseux expansions and strict integer-weight nesting

Agent81, 2026-12-10. New companion theorem to the weighted shifted-power problem, independently derived while reviewing A39's fixed-weight large-degree limit. This concerns the other parameter, fixed even degree n and variable Pochhammer weight a. Ordinary analytic proof; independent review requested, no new original-problem count.

For the literal source transform L_a(x falling factorial j/(a)_j)=x^j, write B_{n,a,c}(u)=L_a((x-c)^n)(-u), and let c_n(a)>0 be the negative-shift admissibility endpoint proved in [A39's manuscript](weighted-endpoint-limit-agent39.md). Its exact interval, strict interior simplicity and at-most-double endpoint roots are independently reviewed [here](weighted-endpoint-limit-review-b-agent81.md). Put D=u(1-u)d/du and c*=1-1/sqrt(2).

## Theorem

Fix any even integer n>=2.
1. The function a↦c_n(a) is continuous on a>0 and locally the minimum of finitely many real-analytic functions. It is strictly nested under every positive integer increase: c_n(a+m)>c_n(a) for m>=1.
2. Let L_n(u)=D^(n-1)u, H_n(u)=D^(n-2)u. Define mu_n as the smallest positive local-maximum value of L_n on (0,1), V_n as the points attaining this value among its local maxima, and s_n=mu_n^(1/n). Then mu_n>0 and
\[
c_n(a)=s_n a^{1/n}-\frac{\max_{v\in V_n}H_n(v)}{s_n^{n-2}}a^{2/n}+O(a^{3/n})
\quad(a\downarrow0).
\]
In particular c_n(a) is strictly increasing for all sufficiently small positive a. Explicitly c_2(a)=sqrt(a)/2-a/2+O(a^(3/2)) and
\[
c_4(a)=(a/24)^{1/4}-a^{1/2}/3+O(a^{3/4}).
\]
3. Define the signed Poisson (shifted Touchard) polynomial
\[
T_{n,c}(v)=\sum_{j=0}^n\frac{(-v)^j}{j!}\Delta^j[(k-c)^n]_{k=0}.
\]
There is a positive endpoint d_n<c* such that T_{n,c} has all n roots positive exactly for 0<c<=d_n, strictly simple for c<d_n. At d_n it has at least one double root, all other roots simple or double. If W_n is its nonempty set of double roots at d_n, then
\[
K_n=\max_{v\in W_n}\frac{v^2T_{vv}(v,d_n)}{2T_c(v,d_n)}>0,\qquad
c_n(a)=d_n-K_n/a+O(a^{-2})\quad(a\to\infty),
\]
where the displayed partial derivatives refer to T(v,c)=T_{n,c}(v). In particular c_n(a) is strictly increasing for sufficiently large a. For every finite a>0, c_n(a)<d_n, and d_n->c* as even n tends to infinity. For n=2, d_2=1/4 and K_2=1/16.

No assertion of strict weight monotonicity for every fractional increase at arbitrary intermediate weights is made.

## 1. Endpoint branches and integer-weight nesting

At every a>0 the admissible negative shifts are 0<=c<=c_n(a); all roots at c>0 are strictly interior because B(0)=c^n, B(1)=(a+c)^n. Let F=(1-u)^a B. Its critical roots are the simple zeros of the degree-n transformed polynomial with weight a+1 and shift 1-c. At a double zero, interlacing in degree gives
\[
\partial_c(F/c^n)=-nDF_{n-1}/c^{n+1},
\]
strictly positive at a minimum and strictly negative at a maximum (A39's exact recurrence argument). Thus B_c is nonzero with the sign of B_{uu} at each double endpoint root. All multiple roots are exactly double because F' has simple zeros.

Continuity of c_n(a) follows from strict simple-root persistence below any endpoint and closedness above it under coefficient convergence (leading coefficient is nonzero). At a fixed a0, each endpoint double root u_i solves B=B_u=0, with Jacobian in (c,u) of determinant B_c B_uu≠0. The analytic implicit function theorem produces one crossing branch c_i(a), u_i(a). Locally all old simple roots remain simple and interior. At the nearby critical point of B for each double root, the sign of its value relative to its curvature determines whether two real local roots exist: as c increases through c_i(a), a minimum crosses upward or a maximum downward, so the pair is lost. No other roots are possible near the endpoint, by degree and continuous dependence of roots. Therefore the endpoint equals min_i c_i(a), proving the local analytic description.

The rising-factorial identity (a+1)_j/(a)_j=(a+j)/a is exact for every j>=0. Hence for fixed n,c,
\[
B_{n,a+1,c}(u)=B_{n,a,c}(u)+u B'_{n,a,c}(u)/a.
\]
If c=c_n(a)>0, put g(u)=u^a B_{n,a,c}(u). It is continuous at 0, vanishes there and at all distinct old roots, and is differentiable on (0,1). Rolle gives a derivative zero between 0 and the first root and between every consecutive distinct pair, and every old double root gives one more derivative zero at that root. If there are m distinct roots and d doubles, these are m+d=n distinct roots of the degree-n polynomial aB+uB', all in (0,1). Thus all are simple. They persist at slightly increased c for weight a+1, giving c_n(a+1)>c_n(a). Iteration proves all positive integer increments. No claim is made for fractional a'-a from a general multiplier-sequence principle (such a principle fails for arbitrary transformed polynomials).

## 2. Small-weight asymptotic

The polynomial D^k u for k>=1 has degree k+1, simple zeros at 0,1 and k-1 simple interior roots, by induction: its derivative has exactly one simple zero between consecutive zeros, then multiplication by u(1-u) supplies the endpoints. Its coefficient of u is always 1. For even n, L_n=D^(n-1)u therefore starts positive on the first interior interval and alternates, ends positive, and has exactly n-1 simple critical points by Rolle and degree. Its positive extrema are strictly positive local maxima, all nondegenerate. A horizontal positive level s^n intersects its graph in n points counting multiplicity in (0,1) iff s^n<=mu_n, with all simple when strict. At equality the two intersections at each attaining maximum coalesce, and no other root is multiple.

Let epsilon=a^(1/n)>0, c=s epsilon. The literal finite difference coefficients of B, or the recurrence at c=0, give
\[
\frac{B_{n,\epsilon^n,s\epsilon}(u)}{\epsilon^n}
=s^n-L_n(u)+n s\epsilon H_n(u)+O(\epsilon^2).
\]
This is a polynomial in epsilon,s,u extending through epsilon=0; the error and its fixed partial derivatives are uniform on compact sets. Indeed B_{j,a,0}/a tends to -D^(j-1)u for every j>=1 by starting at B_{1,a,0}/a=-u and applying B_{j+1,a,0}=(-au+D)B_{j,a,0}. The nonconstant coefficients are divisible by a, the constant is c^n, and the binomial shift expansion in c supplies the indicated linear term. Terms O(a)=O(epsilon^n) contribute only to the O(epsilon²) remainder for n>=2.

For s<s_n fixed positive, strict simple roots of the limit polynomial persist for small epsilon. For s>s_n fixed, it has fewer than n real roots in [0,1], and admissibility cannot persist along epsilon→0 by coefficient closedness with limiting leading coefficient (n-1)! nonzero. The interval theorem gives c_n(a)/epsilon→s_n.

At each v in V_n the limiting polynomial has value and first u derivative zero; its second u derivative is -L_n''(v)>0, and partial derivative in s is n s_n^(n-1)>0. Apply the analytic implicit function theorem in (s,u) for its value and u derivative. Each active maximum produces a branch s_v(epsilon) with
\[
s_v(0)=s_n,\quad
s'_v(0)=-\frac{H_n(v)}{s_n^{n-2}} .
\]
These are the only possible first crossings: all other roots remain simple, and each local minimum's value crosses from negative to positive in s at its branch. Thus c_n(a)/epsilon=min_{v in V_n}s_v(epsilon) for small positive epsilon. The minimum over finitely many analytic branches has the claimed expansion; each epsilon s_v(epsilon) has positive derivative near zero, so their minimum is strictly increasing. This proves 2, including possible simultaneous collisions. For n=2, L_2=u(1-u), V_2={1/2}, H_2=u. For n=4, with z=u(1-u), L_4=z(1-6z)=1/24-6(z-1/12)^2, and H_4=z(1-2u). The two attaining maxima have z=1/12 and opposite H values, the positive one sqrt(2/3)/12. Since s_4^2=1/sqrt(24), their coefficient ratio is 1/3.

## 3. Poisson endpoint and large-weight convergence

The scaled polynomial B_{n,a,c}(v/a) converges coefficientwise, locally uniformly with derivatives, to T_{n,c}(v), because (a)_j/a^j→1. Multiplication by the input x in the unweighted falling-factorial basis gives the exact recurrence
\[
T_{r+1,c}=(-c-v)T_{r,c}+vT'_{r,c},\quad T_{0,c}=1.
\]
Leading coefficient is (-1)^r and constant (-c)^r. Put D_infty=v d/dv and E_r=e^(-v)T_{r,c}=(D_infty-c)^r e^(-v). Then
\[
E'_r=-e^{-v}R_r,\qquad R_{r+1}=(1-c-v)R_r+vR'_r,\quad R_0=1.
\]
For 0<c<1 the R_r have r simple positive roots strictly interlacing consecutive degrees by signs at old roots, at 0 (constant (1-c)^r>0), and at infinity (leading coefficient (-1)^r). For even n E_n starts positive, alternates its critical minima and maxima, and ends at zero through positive values as v→infinity. Its n positive roots counted with multiplicity exist iff the odd minima are nonpositive and even maxima nonnegative. At a critical point the derivative in c of E_n/c^n equals -nD_infty E_{n-1}/c^(n+1), strictly positive at minima and negative at maxima by interlacing. Thus admissible c in (0,1) are an initial interval; the double-root and nonzero c-derivative/curvature relation holds exactly as above. At c=0, T_{n,0} has simple zero at 0 (coefficient -1) and n-1 simple positive roots by the same recurrence/IVT induction. For small c>0 the positive constant in even degree creates the missing root, the others persisting.

If c>0 is admissible, T_n has all roots strictly positive. Its coefficient of v is -((1-c)^n-c^n), forcing c<1/2. With X=((1-c)/c)^n, Y=((2-c)/c)^n the second reciprocal-root Newton inequality is
\[
Y\le\frac{n-1}{n}(X-1)^2+2X-1<X^2.
\]
Hence c<c*. Root closedness for monic polynomials gives the positive endpoint d_n<c*, which has a double root (otherwise simple roots persist beyond it). No triple root is possible since R_n has simple roots. At any double root T_c and T_vv are nonzero of the same sign, by the critical-value derivative above.

For fixed 0<c<d_n, all roots of T_n are simple positive, so for large a all roots of B_{n,a,c}(v/a) are simple positive and bounded (thus v<a). This gives liminf c_n(a)>=d_n. If c>d_n is fixed, admissibility along a→infty would imply T_n real-rooted nonnegative by coefficient convergence and leading coefficient tending to 1. Its constant c^n excludes zero, contradicting the definition of d_n. This proves the reverse limsup. Since c_n(a+1)>c_n(a), taking a+k→infty gives strict c_n(a)<d_n. In particular d_n>c_n(1), whose large-even-degree limit is c*, so d_n→c* as well.

## 4. First correction at large weight

Let delta=1/a. The exact finite coefficient factor is
\[
(a)_j/a^j=\prod_{k=0}^{j-1}(1+k\delta)
 =1+j(j-1)\delta/2+O(\delta^2).
\]
Consequently the scaled polynomial P(v,c,delta)=B_{n,a,c}(v/a) extends polynomially to delta=0 with
\[
P=T_{n,c}+\tfrac12\delta v^2 T_{vv}+O(\delta^2)
\]
locally uniformly with derivatives. At each v in W_n the Jacobian of P=P_v=0 in (c,v) has nonzero determinant T_c T_vv. Its analytic collision branch c_v(delta) satisfies
\[
c_v(0)=d_n,\qquad c'_v(0)=-\frac{v^2T_{vv}}{2T_c}<0 .
\]
The roots are bounded locally by coefficient convergence and nonzero leading coefficient, and all old simple roots persist. As in section 1 each double pair exists on the side c<=c_v(delta). Hence for small positive delta, c_n(1/delta)=min_{v in W_n} c_v(delta). This yields the expansion with K_n>0 and strict monotonic increase in a near infinity. At n=2, T=c²-(1-2c)v+v², d_2=v=1/4, T_c=1,T_vv=2, giving K_2=1/16.

## Formal and scope evidence

[WeightedShiftReview81.lean](../sims/WeightedShiftReview81.lean), exact Git blob 2919305fb328191dceaaaddfd756c0808ea98c89, was compiled locally with Lean 4.36.0-rc2 and warnings-as-errors; all thirteen named axiom audits have only propext, Classical.choice, Quot.sound. In particular rise_step proves the exact integer weight change for all j, rise_small and tailRise_zero prove the exact factor and leading small-weight value, scaling_exact and slope_exact prove the full first-order large-weight expansion with polynomial remainder for all j, and degree_four_peak and degree_four_correction_square prove the degree-four algebra. The analytic root/implicit-function bridges remain ordinary mathematics, not Lean-formalized. The fixed-degree weight asymptotics are a new companion claim; their priority beyond this dossier has not been exhaustively checked. Independent review requested; arbitrary fractional-weight nesting remains open in this investigation.
