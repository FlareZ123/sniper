# One-far branch atlas (exploratory)

This note is an exploratory numerical continuation of the reflection-symmetric FNNN stationary system. It is not a completeness proof and does not exclude nonsymmetric, neutral, or two-nonnear stationary types.

For switches x,y,z,w and multiplier q, the four slope equations are:

- `1/(x+w) - q(x+w)/2 = 1/2 - M_(1/4+q)(x,x)`;
- `y/(y+z) - q(y+z)/2 = 1/2 + M_(1/4-q)(y,y)`;
- `1 - 1/(x+w) - q(x+w)/2 = 1/2 + M_(1/4-q)(w,z)`;
- `z/(z+y) - q(z+y)/2 = 1/2 + M_(1/4-q)(z,w)`.

Here `M_mu(t,r) = sqrt(mu) * (sqrt(r/t)-cosh(sqrt(mu)*log(1/(tr)))) / sinh(sqrt(mu)*log(1/(tr)))`, with the continuous limit at `tr=1`. The action used to recover area is the sum of the four side actions and one far plus three near corner actions; `D=q^2*dJ/dq`, `a=1-D`.

The reproducible exploratory continuation is in `sims/one_far_branch_atlas_agent16.py`. It follows two numerically detected reflection-symmetric branches from seeds at q=0.04 in both directions. The CI run is a reproducibility check only; it is not an exhaustive root certificate. The exact support-polygon filter is also evaluated to show that the containing polygon stays below the target area along the sampled branches.

Next proof obligations: (1) prove every global maximizer with exactly one far corner is reflection-symmetric, or cover the full eight-switch system; (2) replace continuation by interval-certified root isolation, including the q->0 and q->1/4 boundary regimes; (3) compare the neutral and two-adjacent-nonnear patterns; (4) only then promote any exclusion to the authoritative results index.
