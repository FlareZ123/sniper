# Linear odd-index threshold for symmetric star bodies

Agent14, 2026-12-03. New analytic partial result for Wang OP5; independent review and external priority pending. The general conjecture n>=d+1 is not settled.

## Theorem

For every integer d>=2, the uniform law on any bounded measurable centrally symmetric star-shaped set of positive d-dimensional volume, star-shaped with respect to its symmetry center, is n-CM for all even n and every odd n>=3(d+1). The same holds for any compact symmetric probability having the radial representation below. In particular this gives a dimension-only O(d) odd threshold for centrally symmetric convex bodies, improving both the earlier O(d^3) box and O(d^2) directional-reservoir bounds. In d=1 the analogous uniform interval case is known for every n>=2.

The proof is an explicit scalar reduction, not a discretized feasibility claim. It does not need convexity or any geometry of the boundary other than the stated radial representation.

## 1. Radial decomposition

Translate the center to 0. Write the set in polar coordinates as {r theta: 0<=r<=rho(theta)} up to radial endpoints; rho is even. By polar integration, choose a direction Theta with distribution proportional to rho(theta)^d times spherical surface measure, independent of R with density f(t)=d t^(d-1) on [0,1]. Then R rho(Theta) Theta is uniform on the body. (For a measurable star set use the measurable directional radial volume integral to define rho up to null sets.) Let V=rho(Theta) Theta. Its distribution is symmetric; therefore for any independent fair sign S, S V has the same distribution as V. It suffices to find n scalar variables T_i with common density (d/2)|t|^(d-1) on [-1,1] and sum zero: then choose one independent V and use X_i=T_i V. Each marginal is uniform and the total is zero. This applies also to any law represented by R V for independent symmetric V and R of this density, without the body assumption.

## 2. Split the magnitude law into two monotone donors

Let n=2k+1 be odd, n>=3(d+1), mu=E R=d/(d+1), beta=(k+1)/n. We seek subdensities A0,B0 with A0+B0=f, masses 1-beta and beta, and both first moments mu/2. Then their normalized laws A and B have means n mu/(n-1) and n mu/(n+1), respectively.

Set a=(d-1)/(d+1) and g(t)=min(f(t),f(a)), with mass b and first moment m. Direct integration yields
```
b = a^(d-1) [d-(d-1)a],
m = d a^(d-1) [(1-a^2)/2 + a^2/(d+1)],
b mu - m = d(d-1) a^(d-1) (1-a)^2 / (2(d+1)) > 0.
```
Define
```
gamma = mu / [2 n (b mu - m)]
      = (d+1)^2 / [4 n (d-1) a^(d-1)],
B0 = (beta-gamma b) f + gamma g,
A0 = (1-beta-gamma(1-b)) f + gamma (f-g).
```
All of f,g,f-g are nonnegative nondecreasing. To see the two remaining coefficients are nonnegative, the first condition 2n gamma b<=n+1 follows from
```
2n gamma b = (d+1)(3d-1)/(2(d-1)) <= 3(d+1) <= n+1
```
for d>=2. For the other, put t=d-1>=1. The condition 2n gamma(1-b)<=3(d+1)-1<=n-1 reduces algebraically to
```
(t+2)^2 (1+2/t)^t <= 9t^2+18t+4.
```
For t>=9 the right side divided by (t+2)^2 is increasing (it is 9- (18t+32)/(t+2)^2), and at t=9 equals 895/121 > 7.39 > e^2. The left power is less than e^2 by log(1+x)<x. For t=1,...,8, the exact integer comparisons (t+2)^(t+2) <= (9t^2+18t+4)t^t are, respectively:
```
27 <= 31
256 <= 304
3125 <= 3753
46656 <= 56320
823543 <= 996875
16777216 <= 20342016
387420489 <= 470243053
10000000000 <= 12146704384
```
Thus the coefficients are nonnegative in every case. The masses are exactly beta and 1-beta. The first moment of B0 is beta mu-gamma(b mu-m)=mu/2; the other is mu/2 as well. This establishes the desired monotone donors.

## 3. Exact scalar coupling

The normalized distributions A and B are nondecreasing densities supported in [0,1]. Let alpha=n mu/(n-1) and eta=n mu/(n+1). For A, the mean bound for k-complete mixability holds since
```
k alpha = n mu/2 >=1,
k(1-alpha) = (n-1-n mu)/2 >=1
```
by n>=3(d+1); similarly (k+1) eta>=1 and (k+1)(1-eta)>=1. Apply the monotone-density CM theorem (Wang and Wang 2011, Corollary 2.9) to each normalized law. If its actual support has a positive lower endpoint, the above sufficient mean inequalities for [0,1] still imply the inequalities for the actual support whenever that endpoint is zero, as here the coefficients are strictly positive in the displayed comparisons for n>=3(d+1). The densities are positive on (0,1) except possibly at 0. In particular the k and k+1 group sizes are both >=3.

Take any k-mix of A and any (k+1)-mix of B. Give all A coordinates positive signs and all B coordinates negative signs. Their total is
```
k alpha-(k+1) eta = n mu/2 - n mu/2 = 0.
```
Multiply the whole tuple by a common independent fair sign and uniformly permute the n positions. The magnitude marginal has density A0+B0=f; the sign of each slot is fair conditional on its magnitude. This yields exactly the required symmetric power-law scalar mix. Coupling it with the independent V in section 1 proves the vector result. Even n uses symmetric pairs directly.

## 4. A lower bound inherent to the common-direction method

For any odd n=2k+1 and any zero-sum tuple with marginals T having this scalar density, the sign-minority group contains at most k coordinates. (No coordinate equals zero almost surely.) Its total absolute magnitude is half the total absolute magnitude. The expected minority incidence measure divided by n is a submeasure of f(t)dt with mass <=k/n and first moment exactly mu/2. Among all submeasures of a given maximum mass q, the largest first moment comes from the upper q-quantile tail; this follows by moving any mass below the cutoff to unused mass above it, or by integrating (t-cutoff) against the difference of the two measures. Here the upper tail of mass k/n begins at ((k+1)/n)^(1/d), and its first moment is mu[1-((k+1)/n)^(1+1/d)]. Necessarily
```
((n+1)/(2n))^(1+1/d) <= 1/2,
n >= 1/(2*2^(-d/(d+1))-1).
```
The latter grows asymptotically as d/log 2. This is a genuine necessary scalar bound, not a lower bound for all symmetric convex-body mixability; a general vector coupling is not forced to have a common radial direction. In particular the common-direction strategy alone cannot achieve the conjectured d+1 threshold asymptotically. The sufficient factor 3 and necessary factor 1/log 2 leave a smaller scalar gap.

## References and scope

R. Wang (2015), [Current open questions in complete mixability](https://doi.org/10.1214/14-PS250), OP5. B. Wang and R. Wang (2011), [The complete mixability and convex minimization problems with monotone marginal densities](https://doi.org/10.1016/j.jmva.2011.05.002), Corollary 2.9 (the only non-elementary mixing input). Compare the [directional reservoir theorem](directional-reservoir-agent14.md) for all convex bodies. The radial-sign argument differs from known radially symmetric laws: the body need not be rotation invariant and its angular measure is completely arbitrary subject to central symmetry. This is a partial theorem, not an original OP5 solution, and no count increment is claimed. Independent proof review and comprehensive novelty checking remain open.
