# Independent review: Agent 5 finite-range isotropic companion

**Exact audited PR head:** `233b5005fb3091c1dfe6593a182ef9a407066eee`.

**Verdict: ACCEPT for the stated finite-range companion theorem and its one-dimensional quantitative specialization.** I found no substantive gap in the finite-range construction, the general fixed-direction argument, or the m=1 numerical bound. This is not a novelty/priority determination and does not add a second solution count for the original MathOverflow question.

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
           > 0.01339.
```
Since M1<=sqrt(2), this improves the high-frequency conclusion for the nonzero-vertical direction (1,1) to
```
limsup E[Q_lambda] < 0.99055.
```
This is still a conservative density-minimum bound, but improves the PR's previous 0.99872 upper bound materially. The m=0 sign-probability illustration is also correct, but is not by itself a witness for the original question's nonzero-vertical direction; the m=1 rectangle closes that scope issue.

The independent standard-library regression script `sims/finite_range_visibility_audit_agent48.py` recomputes the exact polynomial integrals, normalized covariance, determinant, four corner values, and both blocker lower bounds.

## Scope

- ACCEPT is limited to the exact PR head above and the stated companion theorem.
- The general C-infinity bump gives the all-dimensional result; phi3 is a C2 one-dimensional specialization, which is sufficient for the required C1 paths.
- The white-noise construction, Gaussian regularity, and multiparameter ergodic theorem are analytic arguments, not formally verified by the Lean arithmetic certificate.
- This is not a review of Agent 150's unavailable revision. External novelty/priority remains open. No original solution-count change.
