# Refined weighted-capacity certificate for both ray conventions

**Candidate partial theorem (Agent 22, 2026-12-01).** For MO 508108,
\[
\begin{aligned}
\liminf f(n)/n^2&\ge {9301\over37500}-{48\over\pi^2}{22258295956618210247\over819354009600000000000}>0.1159,\\
\liminf g(n)/n^2&\ge {6212\over9375}-{24\over\pi^2}{1901855969791073323\over11705057280000000000}>0.2675.
\end{aligned}
\]
These strengthen the directed unweighted capacity bound 0.115451... and the earlier exact unoriented geometric certificate 0.265754.... The present proof uses two rigorous improvements to the integration bounds of [the preceding certificate](weighted-coverage-agent22.md). Exact numerical calculations are finite rational arithmetic; weights were chosen heuristically but no heuristic assumption enters the inequalities.

## 1. Weights and symmetry

Use the half-endpoint score, primitive-direction equidistribution, physical mesh, and small-direction trapezoid argument proved in the preceding certificate. For the directed convention there are eight rather than four oriented representatives per interior primitive pair in the fundamental octant, hence the factor 48/pi^2. The unoriented weight stays unchanged. For the directed weight use the following matrix divided by 1000 on the same reflected triangular mesh:
```
206 201 220 250 344 303
201 210 235 249 317 322
220 235 258 244 286 295
250 249 244 241 265 210
344 317 286 265 222  66
303 322 295 210  66   0
```
Direct rational triangle integration gives mean 9301/37500, coordinate Lipschitz constant L=1.56, maximum node (and function) value 0.344. Lengths 1 and 2 have score<=0.688, so only directions a<=1/3 and lengths >=3 can contribute positive excess. For the unoriented case continue with L=3.06, directions a<=1/2, lengths >=2. Both weights satisfy J(t)>delta=1/20: on the centered line and x in [0.2,0.8], both coordinates lie in [0.2,0.8], where the directed weight is at least 0.201 and unoriented weight at least 0.438.

## 2. Integrate the cell envelope rather than charging the worst error

In a direction cell with midpoint (a0,b0), let M0 be the largest reference score over lengths eligible at the midpoint. The preceding proof bounds every such length by M0 + L*k^2*(|a-a0|+|b-b0|)/2, with k=floor(1/a0). For longer lengths eligible near the lower corner use the preceding constant corner bound, and let E be the maximum of zero and these extra-length excess bounds. Put s=N*(|a-a0|+|b-b0|), so 0<=s<=1 and its mean is 1/2 over the full square cell. The diagonal half-cell has the same mean by swap symmetry. At all interior directions,
```
z(a,b) <= max(E, M0-1 + (L*k^2/(2*N))*s).
```
The right side is a convex function of s, hence lies below its chord joining s=0 and s=1. Its cell mean is at most the arithmetic mean of those endpoint values. This replaces the former worst-point error by a rigorously integrated majorant, which is Riemann integrable away from zero as required. Compute exact M0 and corner scores using the arrangement routine from the previous certificate. For directed weights the descending length loop may stop at max score >=0.344 times the next length, since all weights are <=0.344.

The exact large-region bounds with N=5040 (directed) and N=2520 (unoriented) are:
```
directed   807837325769 / 51209625600000
unoriented 14906299627 / 114307200000
```

## 3. Second-order midpoint error for the clamped-line integral

Let Sx,Sy,Ss,St be the full-line maximum jump sums defined in the preceding certificate for x,y,x+y,x-y, respectively. Their values (in units of 1/1000) are:
```
directed    8280  8280 5640 5640
unoriented 23400 23400 8960 8960
```
For a straight line inside the square, the derivative variation is bounded by V=Sx+Sy+Ss+St, since Ss=St. This gives V=27.84 directed, 64.72 unoriented.

For the full clamped path x -> (x,clamp(c+t*x,0,1)), the functions x, y, x+y, x-y are all nondecreasing (0<=t<=1). Each full mesh line is crossed at most once in a generic path; the derivative jump is bounded by the appropriate full-line maximum multiplied by 1, t, 1+t, or 1, respectively (on a constant-boundary portion slope is zero). The two clamp transitions each contribute at most L*t from the slope change. Thus a uniform variation bound for the derivative is Vclip=Sx+Sy+2Ss+St+2L, which is 36.6 directed and 79.8 unoriented. To justify genericity on boundary mesh lines, approximate the clamp limits by epsilon and 1-epsilon and perturb slope/intercept to avoid coincidences, then pass to the limit in the midpoint sums and integrals by continuity.

For a piecewise affine function, midpoint quadrature on a subinterval of width h has absolute error <=h^2/8 times the sum of absolute derivative jumps on that interval: use the same hinge decomposition as for trapezoids. Summing over X equal subintervals gives error Vclip/(8X^2), replacing the earlier first-order Lipschitz bound.

Use M=1600 for midpoint t and endpoint-inclusive s samples (the parameter s for intercept is as in the preceding certificate), and X=200 for x midpoint samples. Their combined t and s Lipschitz errors are <=3L/(4M). The exact sampled maxima averaged over t give:
```
directed   Jsample = 40806894756601 / 163840000000000
unoriented Jsample = 10782206834963 / 16384000000000
```
Thus Jbar<=Jsample+3L/(4M)+Vclip/(8X^2). As before total integral Z<=Zlarge+delta*Jbar-delta^2/2+V*delta^3/24, giving exactly the fractions in the theorem statement. The rational comparison uses pi>3.14159 and certifies the strict decimals stated.

## 4. Replay and scope

[Exact C++ sums](../sims/weighted_ray_refined.cpp) with macro DIRECTED select the directed matrix and otherwise use the unoriented matrix. [Python checker](../sims/verify_weighted_ray_refined.py) checks triangle gradients, integrals, full-line jump sums, chunked integer sums, and final rational inequalities. Run from the problem directory:
```sh
python3 sims/verify_weighted_ray_refined.py directed
python3 sims/verify_weighted_ray_refined.py unoriented
```
All chunked sums and rational comparisons passed locally. Lower bounds calculated with pi>3.14159 are 0.1159084949986591 and 0.26750488973080494 respectively. The exact limiting densities, general even-size unoriented feasibility, and optimality of the weights remain open. No independent review or comprehensive priority clearance claimed.
