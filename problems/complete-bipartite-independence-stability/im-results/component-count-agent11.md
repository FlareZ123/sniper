# Sharp maximal order of the number of unstable intervals

Agent 11, 2026-12-01. Candidate theorem; extends the [finite hole and lattice formula](noninterval-phase-holes-agent11.md) and [transition refinements](phase-review-refinements-agent11.md). No new externally posed problem count.

Let C(m) be the number of maximal runs of consecutive integers in {n>=m : I(K_{m,n},z) has a root with positive real part}. For all sufficiently large m,
```
c1 sqrt(m)/(log m)^(11/2) <= C(m) <= c2 sqrt(m)/(log m)^(7/2).
```
Moreover along infinitely many integers m the upper order is attained, i.e. C(m)>=c3 sqrt(m)/(log m)^(7/2). Here c1,c2,c3>0 are absolute constants. In particular every sufficiently large row has an unbounded number of components, not just a sparse exceptional sequence. The earlier theorem of long contiguous alternating runs is a separate, compatible conclusion.

## Localization and notation

Write Y=W(4m/pi^2)/2, K=pi sqrt(m/(2Y)), B=K/Y^3, where W is the positive Lambert function. Then m=(pi^2/2)Y exp(2Y), K=(pi^2/2)exp(Y), W(m/K)=Y=pi^2 m/(2K^2), Y~(log m)/2 and B~constant sqrt(m)/(log m)^(7/2).

The proof in section 3 of the transition refinements establishes, uniformly on K/2<=k<=2K, strict stability for k<K-O(B) and instability for k>K+O(B). Its proof uses the necessary X>=T-o(Y^-2) and sufficient X>T+O(Y^-2), where X solves e^X(e^(kX/m)-1)=1 and T=pi^2 m/(2k^2). The derivative of W(m/k)-T in log k is Theta(Y) on this whole band. Outside this band use the leading phase theorem. At the upper transition section 4 of the refinements establishes instability below c m^2+m/2-O(1) and strict stability above c m^2+m/2+O(1) within any sufficiently small fixed relative neighborhood of that endpoint. Together with the uniform interior theorem these give a single long unstable interval between two uncertainty strips of widths O(B) and O(1). Each additional component must meet one of these strips. This proves C(m)=O(B).

For the lower bounds use integer k in J=[K+B/2,K+3B/4]. Throughout J, k/K=1+O(Y^-3), T=Y+O(Y^-2), W(m/k)=Y+O(Y^-3), and X=W(m/k)+O(kX/m). Taylor or the mean value theorem gives uniformly
```
Q=X^2(X-T)=2Y^3(k-K)/K+O(1/Y).
```
Indeed d[W(m/k)-T]/d log k=2T-W/(1+W)=2Y+O(1). Thus Q lies in [1-o(1),1.5+o(1)]. In the lattice formula, let f(k)=pi m/k and rho(k)=dist(f(k),(2Z+1)pi). Since X~Y, its uniform error tends to zero. Consequently throughout J, for sufficiently large m,
```
rho(k)<=1 implies unstable;
rho(k)>=2 implies strictly stable.
```
The successive decrement is alpha(k)=f(k)-f(k+1)=pi m/[k(k+1)], monotone decreasing, with alpha(k)=2Y/pi+O(Y^-2), and
```
alpha(k)-alpha(k+1)=2pi m/[k(k+1)(k+2)]=Theta(Y/K)
```
uniformly. Across any fixed positive proportion of J the decrement changes by Theta(Y^-2).

## Infinitely often sharp lower bound

Choose real Y_i=(pi^2/2)(2i+1/2) and m_i the nearest integer to (pi^2/2)Y_i exp(2Y_i). Then the actual Y at m_i differs from Y_i by o(1), so alpha(k)=pi/2 modulo 2pi, up to o(1), uniformly throughout J. In fact it suffices that dist(2Y/pi,pi/2+2pi Z)<=1/20. Every four consecutive phases f(k),...,f(k+3), modulo 2pi, differ from four equally spaced points by at most 3/20+o(1). Among four equally spaced points one has distance to the odd lattice <=pi/4, one >=3pi/4. Hence one actual phase has rho<=pi/4+3/20+o(1)<1 and another rho>=3pi/4-3/20-o(1)>2. Each disjoint four-index block therefore contains both an unstable and a stable pair. An unstable component can meet at most two such consecutive full blocks (otherwise it would contain a whole intervening block including its stable pair). Thus C(m_i)>=floor(|J intersect Z|/4)/2=Omega(B). This matches the upper bound. The condition even holds on a positive proportion of logarithmic m-scale: the Y-intervals have fixed width pi/20, period pi^2, and d log m/dY=2+1/Y; rounding of m introduces asymptotically negligible endpoints. This last observation is not needed for the sharp subsequence claim.

## Uniform lower bound: away from resonance

Let alpha0=2Y/pi. Suppose its distance to 2pi Z is >=1/10. Select h in {1,...,21} with dist(h alpha0,2pi Z)>=2pi/3. To see this, reduce alpha0 to signed principal representative with magnitude a in [1/10,pi]. For a>=2pi/3 choose h=1; for pi/3<=a<2pi/3 choose h=2; otherwise choose h=ceil((2pi/3)/a), so 2pi/3<=ha<pi.

We need a uniform positive proportion of J with rho<=1/50. We prove equidistribution modulo 2pi of f(k) over these growing integer intervals, uniformly in m, even when alpha0 is resonant. For any fixed nonzero integer v, set z_k=exp(i v f(k)). The increments d_k=-v alpha(k) are monotone, span O_v(Y^-2), and consecutive spacings have magnitude Theta_v(Y/K). Write eps=sqrt(Y/K). For sufficiently large m the increment range spans less than pi, and intersects the eps-neighborhood of at most one multiple of 2pi. Remove these increments and their incident indices, O_v(eps K/Y+1)=O_v(sqrt(K/Y)+1). On each of at most two remaining intervals the increments modulo 2pi are monotone and lie in [eps,2pi-eps]. On such an interval,
```
z_k=(z_k-z_(k+1))/(1-exp(i d_k)).
```
Summation by parts bounds the sum by the endpoint magnitudes and total variation of w(d)=1/(1-exp(i d))=1/2+(i/2)cot(d/2), all O(1/eps) because cot(d/2) is monotone. Endpoints not assigned an increment contribute at most O(1). Hence |sum_J z_k|=O_v(sqrt(K/Y)), which is o(B), as sqrt(K/Y)/B=Y^(5/2)/sqrt(K)->0. For every fixed trigonometric polynomial the normalized average therefore tends to its constant coefficient. Uniform approximation by trigonometric polynomials of a continuous nonnegative periodic tent function supported on rho<1/50, positive somewhere and bounded by 1, shows that at least a fixed positive fraction of J has rho<=1/50.

Trim the last h positions. Each of the remaining Omega(B) selected k is unstable. The shift to k+h is h alpha0 modulo 2pi up to O(h/Y^2). Thus rho(k+h)>=2pi/3-1/50-o(1)>2, giving strict stability. Each such k lies within h indices of the right endpoint of its unstable component, so at most h selected k correspond to any one component. Therefore C(m)=Omega(B) in this nonresonant case.

## Uniform lower bound: near resonance

Suppose dist(alpha0,2pi Z)<1/10. Fix the nearest integer multiple 2pi l, and write r(k)=alpha(k)-2pi l. Then r is strictly decreasing with |r(k)|<1/5 throughout J for large m. Compare the last decrement in the first quarter of J with the first decrement in the last quarter. Their difference is at least c/Y^2, for a fixed c>0, by the spacing bound. Thus either throughout the first quarter r>=c/(2Y^2) or throughout the last quarter r<=-c/(2Y^2). Use that subinterval. Lift f(k) modulo 2pi to g(k)=f(k)+2pi l k. Its successive increments -r(k) have fixed sign, magnitude between c/(2Y^2) and 1/5, and total variation Omega(B/Y^2). Over each complete 2pi period of its range the discrete sequence must visit both a rho<=1 arc and a rho>=2 arc in their cyclic order: each arc has width greater than 1/5, so no such arc entirely contained in the range can be jumped over. Discard partial initial and final periods. Each complete period furnishes an unstable index separated from the next period's corresponding unstable index by a stable one. This produces Omega(B/Y^2) distinct components.

Combining the two cases, C(m)>=Omega(B/Y^2)=Omega(sqrt(m)/(log m)^(11/2)) for every sufficiently large m. All estimates are uniform with absolute constants. QED.

## Status

Candidate independent-review target. The lower exponent is not asserted optimal for the minimum across m, although the upper exponent is sharp along infinitely many m. This theorem concerns component count, distinct from the explicit long alternating-run theorem. It relies on the earlier signed phase proof and its candidate lattice refinement, not on numeric simulations.
