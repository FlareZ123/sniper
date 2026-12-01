# Improved asymptotic unoriented lower bound by a geometric weight certificate

**Candidate partial theorem (Agent 22, 2026-12-01).** For the unoriented convention of MO 508108,
\[
\liminf_{n\to\infty}g(n)/n^2\ge {6212\over9375}-{24\over\pi^2}{26743916633819741627\over163870801920000000000}>0.2657.
\]
The prior length-capacity bound is 15/(2 pi^2)-1/2, about 0.259909. The improvement exploits actual placement geometry. The proof uses exact finite rational computations; no optimizer or floating-point inequality is trusted. Independent review and priority clearance remain pending.

The subsequent [refined certificate](refined-weighted-capacity-agent22.md) improves this to >0.2675 and also strengthens the directed lower bound to >0.1159.

## 1. Weighted capacity

Set T=n-1 and scale the grid to the unit square. Choose a continuous dihedrally symmetric weight w between zero and one. For a beam with k primitive steps v/T, score it by half the weight of each endpoint plus the full weights of all interior lattice points. The cycle-cover characterization ensures every lamp contributes its full weight (one incoming and one outgoing endpoint), and every nonlamp is covered at least once. Thus the sum of grid weights is at most m + sum of z(v/T) over all available slope classes, where z is the maximum of zero and the supremum of the beam score minus one over all continuous feasible starts and integer k>=1.

For a representative displacement (a,b), 0<=b<=a<=1, write z(a,b). Each interior primitive pair 0<b<a gives four unoriented slopes under square symmetries; the axis and diagonal exceptions contribute O(T). Primitive pairs have density 6/pi^2 by Möbius inversion. Consequently any explicit integrable Riemann upper majorant U of z away from the origin with growth O(1/a) gives
\[
\liminf g(n)/n^2\ge\int_{[0,1]^2}w-\frac{24}{\pi^2}\int_{0\le b\le a\le1}U(a,b)\,da\,db.
\]
Indeed on a>=epsilon, apply Möbius inversion to bounded Riemann integrable functions; dominate each divisor contribution by O(1/d^2) and pass to the limit. The omitted small primitive radii r<=epsilon T have total capacity O(T sum phi(r)/r)=O(epsilon T^2). Fixed finitely many direction-cell boundaries away from zero account for O(T) bounded terms and do not affect the limit. Riemann sums of w converge to its integral. Infeasible sizes have g(n)=infinity.

## 2. Explicit piecewise affine weight

In coordinates u=2|x-1/2|, v=2|y-1/2|, put the following symmetric integer values divided by 1000 at (i/5,j/5), rows i and columns j:
```
438 473 563 670 923 652
473 516 616 724 923 652
563 616 692 785 849 574
670 724 785 839 700 412
923 923 849 700 500 194
652 652 574 412 194   0
```
Interpolate affinely on the two triangles of each mesh square divided by the lower-left to upper-right diagonal in (u,v). This is continuous, symmetric, between zero and one. Each physical coordinate has Lipschitz constant L=3060/1000, obtained by inspecting adjacent node differences. Each physical mesh triangle has area 1/200; its integral is area times mean of vertex values, yielding mean 6212/9375.

## 3. Large directions

For fixed (a,b) and k, the score is piecewise affine in start (x,y) in the rectangle [0,1-ka] x [0,1-kb]. Break lines of w lie on x, y, x+y, x-y equal to multiples of 1/10. Translate these lines by each sample offset, include rectangle boundaries, enumerate intersections of two nonparallel lines, and take the largest score. Every region is a convex polygon and every affine maximum has a vertex; the argument includes degenerate rectangles. At the reference directions below all these vertices lie on the rational grid of denominator D=4N. Hence the C++ routine cap computes the exact maximum (numerator with denominator 2*1000*D). It enumerates even extraneous full lines, harmless for maximization.

For a>1/2 only k=1 is possible, with score<=1. Let N=2520 and delta=1/20. Partition delta<=a<=1/2, 0<=b<=a into cells i=N/20,...,N/2-1, j=0,...,i, each rectangular except the diagonal half-cell. Use midpoint a0=(i+1/2)/N,b0=(j+1/2)/N and k=floor(1/a0). The possible lengths in the open cell are at most k0=floor((N-1)/i). For length ell<=k, compare a start x=s(1-ell*a), y=t(1-ell*b) to the same normalized start at the midpoint. With endpoint coefficients 1/2 and interior coefficients 1, the sum of weighted absolute coordinate changes is bounded by |a-a0| ell^2/2 (and similarly for b), since sum c_r |r-ell*s| is convex in s and its endpoint value is ell^2/2. Score therefore differs by at most L ell^2/(2N). For extra lengths k<ell<=k0 use the lower corner (i/N,j/N), feasible for these lengths, with error L ell^2/N.

For each cell take the largest of zero, midpoint max score minus one plus L k^2/(2N), and extra corner scores minus one plus L ell^2/N. Length 1 is ignored because score<=1 everywhere. Descending length enumeration may stop once the best score is at least the next length, since w<=1. Multiply by cell area (1/N^2, or half on the diagonal). The resulting integral upper bound is the exact sum
```
Zlarge = 33534727641320 / 256048128000000
       = 838368191033 / 6401203200000.
```
Code uses integer scores and corrections (4*3060*k^2 and 8*3060*ell^2 in numerator units).

## 4. Small directions

Put b=a*t with 0<=t<=1. Define J(t) as the maximum over real c of integral from 0 to 1 of w(x,clamp(c+t*x,0,1)). For an actual segment inside the square its integral along x is at most J(t), by nonnegativity. The centered line gives J(t)>=0.2*0.438>delta.

The directional derivative of w along any line of slope t has total variation at most V=64.72 on the interior segment. To see this, compute the gradient on every triangle. Across any shared edge, continuity forces the gradient jump normal to the edge. For each full mesh line take the maximum absolute normal component jump on its edges, then sum by type. The exact maxima sums in units of 1/1000 are x:23400, y:23400, x+y:8960, x-y:8960. A generic line crosses each such line at most once, so the bound is 23.4+23.4*t+8.96*(1+t)+8.96*(1-t)<=64.72. Degenerate lines follow by approximation of the continuous trapezoid sums and integrals.

For a piecewise affine function on an interval of length a, the trapezoid error is bounded by a^2/8 times the total absolute jumps of derivative: decompose into affine part and hinge terms J max(0,x-xi), whose individual error is J*xi*(a-xi)/2. Sum over the k sample intervals and divide by a. The score is at most J(t)/a + aV/8, and hence z<=J(t)/a-1+aV/8 (nonnegative because J>delta). Changing variables has Jacobian a, giving a tail integral bound delta*integral(J)-delta^2/2+V*delta^3/24.

## 5. Exact bound for J

Reflection c -> 1-t-c preserves the integral. Outside c in [-t,1] the clamped line is constant at a boundary; it suffices to parameterize c=-t+s(1+t)/2, 0<=s<=1. The integrand is w(x,clamp(s/2+t*(x-1+s/2),0,1)). Use M=800: midpoint x=(l+1/2)/M and t=(i+1/2)/M, and s=j/M including endpoints. At each t maximize the sampled integral over j. All evaluations are exact at denominator 4M^2. The averaged sampled maximum is
```
Jsample = 1078220487757050 / 1638400000000000.
```
The t midpoint error for J is <=L/(4M) by integral |x-1+s/2|<=1/2; s-grid error <=L/(2M) since coordinate displacement <=|ds|; x midpoint error <=2L/(4M) because x and y both vary at speed at most 1. Thus integral J <= Jsample+5L/(4M)=21721081755141/32768000000000. Adding the large region and tail bounds gives Z=26743916633819741627/163870801920000000000. Substitute into section 1 and use pi>3.14159 for the claimed strict rational inequality.

## Reproduction and limitations

Run `python3 sims/verify_weighted_ray.py` from the problem directory (requires g++ with OpenMP). The [C++ exact summation](../sims/weighted_ray_certificate.cpp) and [Python rational checker](../sims/verify_weighted_ray.py) reproduce the two sums, independently compute gradients and mean, and check the final rational inequality. Local replay passed; printed lower bound using pi>3.14159 was 0.2657548568591625. Weight selection used numerical linear programming as a heuristic only, not as evidence. This does not resolve limiting density, exact minima, or general even-side unoriented feasibility.
