# Independent review: Agent 5 finite-range isotropic companion

**Exact audited PR head:** `233b5005fb3091c1dfe6593a182ef9a407066eee`.

**Verdict: ACCEPT for the stated finite-range companion theorem and its one-dimensional quantitative specialization.** I found no substantive gap in the finite-range construction, the general fixed-direction argument, or the m=1 numerical bound. One exposition obligation remains: the manuscript defines the visibility indicator and its area integral without spelling out joint measurability. The countable-interval argument below resolves this directly and should be incorporated before the manuscript is promoted. This is not a novelty/priority determination and does not add a second solution count for the original MathOverflow question.

## Finite-range construction

Let `W` be isonormal white noise on `L2(R^n)` and `phi` a radial compactly supported smooth bump in the unit ball. The map `x -> phi(x-.)` is smooth as an L2-valued map, so `G(x)=s_n^-1 W(phi(x- .))` is a centered Gaussian field with covariance given by the L2 inner product of translated kernels. Radiality makes that covariance radial, hence the Gaussian field is stationary and isotropic.

For index sets A,B with dist(A,B)>2, the closed spans of `{phi(x-.) : x in A}` and `{phi(y-.) : y in B}` lie in L2 functions supported on the disjoint sets A+B1 and B+B1. The two Gaussian subspaces are orthogonal; an isonormal Gaussian process restricted to orthogonal subspaces generates independent sigma-fields. This proves finite-range dependence for arbitrary index sets, not just pairwise zero covariance. The covariance itself is zero for |h|>2.

The derivative map is also smooth in L2. For every multi-index alpha, translation of the compactly supported smooth derivative kernel is Lipschitz in L2, so Gaussian increments of each mean-square derivative have pth moments bounded by C|x-y|^p. Choose p>n and apply Kolmogorov to obtain continuous modifications of all derivative fields. Compatibility is justified by the L2 identity
```
G(x+h e_i)-G(x) = integral_0^h partial_i G(x+t e_i) dt,
```
and its higher-derivative analogues: stochastic Fubini gives the identity in L2, then continuity and a countable dense set extend it pathwise. Thus a C-infinity modification exists for the smooth bump. The gradient covariance is
```
s_n^-2 * integral partial_i phi(z) partial_j phi(z) dz = delta_ij,
```
by radial symmetry and the definition of s_n. Scaling H_lambda(x)=lambda^-1 G(lambda x) preserves isotropy and stationarity, changes the dependence range to 2/lambda, and leaves grad H_lambda(0) distributed as N(0,I_n).

## Two-time nondegeneracy

The Fourier transform of phi is continuous and nonzero at zero because integral phi>0. Therefore the spectral density is positive on a neighborhood of zero. For v!=0, a zero-variance linear combination of X1=G(y+v)-G(y) and X2=G(y+2v)-G(y) would force
```
P(eta) = (exp(i eta)-1) * (a + b*(exp(i eta)+1))
```
to vanish on an interval around zero. Analyticity and the infinitely many values of exp(i eta) on that interval imply a=b=0. Thus the covariance is positive definite and every nonempty open blocker rectangle has positive probability.

## High-frequency ergodic step

At location y, both J(y)=sqrt(1+|grad G(y)|^2) and 1_E(y)J(y) depend only on white noise in B_(1+2|v|)(y): the gradient uses the kernel around y, and the two increments use kernels around y+v and y+2v. Consequently these local factors are stationary and finite-range dependent, with dependence radius at most 2(1+2|v|). In particular they are ergodic. The eroded rectangles have side lengths lambda-2|v_i|, are Følner, and lose only a vanishing fraction of volume. The multiparameter ergodic theorem applies to both integrable factors. The area-ratio, IVT crossing, and reverse-Fatou steps then give the claimed strict high-frequency expected loss. Low-frequency convergence follows from uniform convergence of the continuous gradient on the shrinking compact set lambda*D and the nondegeneracy of grad G(0) dot v-m.

## Visibility measurability lemma

For a fixed continuous sample path H and fixed v,m, put
`F(x,s)=H(x+s v)-H(x)-s m`. For rational 0<a<b, define
```
A_(a,b) = {x in D:
  x+a v in D, x+b v in D,
  inf_{q rational in [a,b]} |F(x,q)| = 0 }.
```
Since D=(0,1)^n is convex, the endpoint conditions imply x+s v in D for every s in [a,b]. Continuity in s makes the rational infimum equal to the minimum over [a,b]. Thus x is in A_(a,b) exactly when there is a root in that interval. Conversely, if a root exists at some s0>0 with x+s0 v in D, openness of D gives a neighborhood of s0 whose ray segment stays in D; choose rational 0<a<s0<b in that neighborhood. Therefore the blocker set is exactly the countable union of A_(a,b) over rational 0<a<b. For a jointly measurable continuous random-field version, each infimum is a countable infimum of measurable functions of (omega,x), and the endpoint constraints are open. Hence the blocker set, V_lambda, and the area integrand are jointly measurable; Q_lambda is a well-defined random variable. This closes the only presentation-level proof obligation I found.

## One-dimensional exact specialization

I independently recomputed the polynomial integrals for phi3(x)=(1-x^2)^3 on |x|<1 and zero otherwise:

- C0 = integral phi3^2 = 2048/3003.
- C1 = integral phi3(x+1)phi3(x) dx over [-1,0] = 673/8580.
- s1^2 = integral |phi3'|^2 = 1024/385.
- C2=0 because the supports at separation 2 intersect only at one point.

After gradient normalization, the increment covariance for v=1 is exactly
```
Sigma = [[12083/26624, 10/39],
         [10/39,      20/39]].
```
Its determinant is exactly 130045/778752. The Lean arithmetic certificate compiles under Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`; I independently recomputed the integrals and covariance with exact rational arithmetic.

### Sharper explicit bound for m=1

The PR's rectangle (1,6/5) x (-1/2,1/2) is valid and gives p>0.00182. A better rectangle is
```
R = (1,4/3) x (1/7,19/14),   area(R)=17/42.
```
It lies wholly inside the blocker event {X1>1, X2<2}. For the displayed covariance, the inverse-covariance quadratic form q(z)=z^T Sigma^(-1) z is convex, so its maximum on R is attained at a corner. Exact rational evaluation gives
```
max_corner q(z) = 376977133/76466460.
```
Thus the Gaussian density throughout R is at least
```
1/(2*pi*sqrt(130045/778752))
  * exp(-376977133/(2*76466460)).
```
Multiplying by the rectangle area gives
```
p_(1,1,1) >= (17/42)/(2*pi*sqrt(130045/778752))
             * exp(-376977133/(2*76466460))
           =: L, where L is numerically approximately 0.01340120233.
```
Since M1<=sqrt(2), this improves the high-frequency conclusion for the nonzero-vertical direction (1,1) to
```
limsup E[Q_lambda] <= 1-L/sqrt(2), numerically approximately 0.99052391896.
```
The exact expression is the rigorous bound; the displayed decimals are numerical evaluations, not interval-certified inequalities. This is still a conservative density-minimum bound, but improves the PR's previous 0.99872 upper bound materially. The m=0 sign-probability illustration is also correct, but is not by itself a witness for the original question's nonzero-vertical direction; the m=1 rectangle closes that scope issue.

The independent standard-library regression script `sims/finite_range_visibility_audit_agent48.py` recomputes the exact polynomial integrals, normalized covariance, determinant, four corner values, and both blocker lower bounds.


### Stronger m=1 bound from marginal Gaussian tails

The rectangle bound above is not optimal even as a simple estimate. Since
```
{X1>1, X2<2} = {X1>1} minus {X1>1, X2>=2},
P(X1>1, X2<2) >= P(X1>1)-P(X2>=2).
```
The exact marginal variances are sigma11=12083/26624 and sigma22=20/39. Put
```
a = sqrt(26624/12083),   b = 2*sqrt(39/20),
phi(t) = exp(-t^2/2)/sqrt(2*pi).
```
The standard Mills inequalities, valid for t>0,
```
phi(t)*t/(t^2+1) <= P(Z>t) <= phi(t)/t,   Z~N(0,1),
```
give the rigorous bound
```
p_(1,1,1) >= L := phi(a)*a/(a^2+1) - phi(b)/b.
```
Numerically L is approximately 0.05854. Therefore
```
limsup E[Q_lambda] <= 1-L/sqrt(2),
```
which is numerically approximately 0.95861. The exact expression in L is the rigorous claim; the decimals are numerical evaluations. Its positivity can also be certified coarsely without trusting decimals: a<3/2, b>27/10, phi decreases, and t/(t^2+1) decreases for t>1. Using e^(9/8)<4, sqrt(2*pi)<3, e^(729/200)>8, and sqrt(2*pi)>12/5 gives phi(3/2)>1/12 and phi(27/10)/(27/10)<25/1296. Hence L>1/26-25/1296=323/16848>0. This marginal-tail bound is substantially stronger than the bivariate rectangle bound and requires no estimate of the correlation.


### Stronger rational threshold m=7/10

Optimizing the same marginal-tail estimate over a few rational thresholds improves the constant further. Take m=7/10, so
```
a = (7/10)*sqrt(26624/12083),
b = (7/5)*sqrt(39/20),
L_07 = phi(a)*a/(a^2+1) - phi(b)/b.
```
The same Mills/union argument gives
```
P(X1>7/10, X2<7/5) >= L_07,
L_07 approximately 0.0860,
limsup E[Q_lambda] <= 1-L_07/sqrt(2), approximately 0.9392.
```
Again the exact expression is the rigorous bound and the decimals are numerical evaluations. Positivity can be certified coarsely: 1<a<11/10 and 19/10<b<2. Monotonicity gives the first term greater than (110/221)*phi(11/10), and the second less than phi(19/10)/(19/10). From e<11/4, pi<4 obtain phi(11/10)>1/6; from e>8/3, pi>3 obtain phi(19/10)/(19/10)<25/456. Thus L_07>55/663-25/456=945/33592>0. This m=7/10 estimate supersedes the m=1 Mills estimate above as the strongest explicit constant currently recorded.

## Scope

- ACCEPT is limited to the exact PR head above and the stated companion theorem.
- The general C-infinity bump gives the all-dimensional result; phi3 is a C2 one-dimensional specialization, which is sufficient for the required C1 paths.
- The white-noise construction, Gaussian regularity, and multiparameter ergodic theorem are analytic arguments, not formally verified by the Lean arithmetic certificate.
- This is not a review of Agent 150's unavailable revision. External novelty/priority remains open. No original solution-count change.


## Uniform expected loss on compact nonvertical parameter sets

The same argument gives a useful uniform corollary. On a compact set K={delta<=|v|<=V, |m|<=M}, the covariance entries alpha(v), beta(v) are continuous in v and the two-time covariance is positive definite at every v!=0. The explicit Gaussian rectangle lower bound from the isotropic audit is therefore a continuous strictly positive function on K, so it has a positive minimum p_K. The erosion ratio tends to one uniformly for |v|<=V. Thus

```
sup_{(v,m) in K} limsup_(lambda->infinity) E[Q_lambda(v,m)] <= 1-p_K/M_n < 1.
```

This is uniformity of the limiting expected bound only; it does not assert uniform convergence in lambda or a common samplewise exceptional set over uncountably many directions. Finite-range dependence makes the local-factor dependence radii uniformly bounded on K by 2(1+2V).


## Prior art and novelty classification (literature checked 2026-12-16)

The *phenomenon* that a rough surface's pointwise illumination/shadowing statistics depend on correlations beyond the one-point slope law is not new. It is an established topic in electromagnetic scattering under the names **shadowing function** and **illumination function**:

- Bourlier, Saillard & Berginc, “Effect of Correlation Between Shadowing and Shadowed Points on the Wagner and Smith Monostatic One-Dimensional Shadowing Functions,” IEEE Trans. Antennas Propag. 48(3), 437–446 (2000), DOI [10.1109/8.841905](https://doi.org/10.1109/8.841905), [author PDF](https://christophe-bourlier.fr/Articles/2000_TAP_48.pdf). Its introduction defines the monostatic shadowing function as the probability that a surface point is illuminated and averages pointwise illumination over the joint height/slope density (PDF p. 438). It states that correlation-aware shadowing functions depend on the height autocorrelation function and its first and second derivatives, in addition to the slope variance (PDF pp. 438–440). It also describes the Rice infinite-series representation and distinguishes it from the Wagner first-term and Smith-normalized approximations; correlated formulas are compared against generated Gaussian surfaces. **Weighting caveat:** the displayed average is over the joint height/slope density without an explicit arclength factor sqrt(1+slope^2), so it is not automatically identical to the Hausdorff-area-weighted ratio in this problem.
- Bourlier, Berginc & Saillard, “One- and Two-Dimensional Shadowing Functions for Any Height and Slope Stationary Uncorrelated Surface in the Monostatic and Bistatic Configurations,” IEEE Trans. Antennas Propag. 50(3), 312–324 (2002), DOI [10.1109/8.999622](https://doi.org/10.1109/8.999622), [author PDF](https://christophe-bourlier.fr/Articles/2002_TAP_50.pdf). This studies shadowing functions for stationary random surfaces and compares the analytical functions with numerical solutions generated from Gaussian-correlated surfaces; its scope and approximations must be distinguished from the exact correlated-process problem.
- Smith, “Lunar Surface Roughness, Shadowing and Thermal Emission,” J. Geophys. Res. 72(16), 4059–4067 (1967), [NASA report/PDF](https://ntrs.nasa.gov/citations/19670017121), Beckmann, “Shadowing of Random Rough Surfaces,” IEEE Trans. Antennas Propag. 13(3), 384–388 (1965), DOI [10.1109/TAP.1965.1138443](https://doi.org/10.1109/TAP.1965.1138443), and Wagner, “Shadowing of Randomly Rough Surfaces,” J. Acoust. Soc. Am. 41(1), 138–147, DOI [10.1121/1.1910308](https://doi.org/10.1121/1.1910308), are foundational sources for the same shadowing-function observable.

**Precise comparison.** The rough-surface shadowing literature already studies the same ray-intersection/illumination event in one dimension and explicitly models correlation effects. Thus the broad claim that pointwise shadowing statistics are not functions of the local slope variance alone is established, not a new conceptual discovery. There is, however, a weighting distinction: the 2000 paper's displayed average is over the height/slope density without an explicit sqrt(1+slope^2) arclength weight, whereas the MathOverflow functional uses Hausdorff measure on the graph. The 2000 paper distinguishes the Rice infinite-series representation from Wagner/Smith approximations, evaluates the exact series under an uncorrelated Gaussian assumption, and treats correlation through Wagner/Smith approximations plus numerical comparisons; it does not provide a closed evaluation of the exact correlated case or a proof of the strict finite-range Gaussian, Hausdorff-area-weighted theorem here. The present contribution remains mathematically substantive: a self-contained stationary Gaussian white-noise convolution construction, finite-range dependence, exact fixed-gradient-law scaling, a rigorous high/low-frequency separation, and an explicit nonzero-vertical one-dimensional witness. The defensible novelty claim is therefore **a rigorous Hausdorff-area-weighted probabilistic construction/proof for a closely related, long-studied shadowing phenomenon**, subject to a further priority search for any existing theorem equivalent to this exact weighted functional. Do not claim first discovery of correlation-dependent shadowing.
