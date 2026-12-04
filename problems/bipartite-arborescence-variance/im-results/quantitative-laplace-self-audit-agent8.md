# Author self-audit: quantitative local Laplace convergence

**Verdict: sound as written; no mathematical amendment needed.** This is an author self-audit within the parent's existing Agent 8 invocation, not an outside reviewer, a separate persistent identity, or a status promotion. No remote writes were made.

Audited manuscript: `agent8_audit/quantitative_laplace_agent8.md`, exact Git blob **`6b4a5026be9ee1b20e45ddc3cf2516a6009236b8`**, 6223 bytes. The global subexponential input was separately reconstructed in `growing_density_global_tail_self_audit.md`.

## Exchangeable exponential identity

Let d=W'−W, E[d|B]=−lambda W+epsilon, lambda=2/r. Exchangeability gives

    E[d(exp(zW')−exp(zW))]=−2E[d exp(zW)]
                          =2lambda M'(z)−2E[epsilon exp(zW)].

Thus the manuscript's identity has the correct sign and factor. Taylor's integral remainder, convexity of the real exponential along the W-to-W' segment, and exchangeability of the two endpoint expectations yield exactly

    |Rem(z)|<=(|z|²/(4lambda)) E[|d|³ exp(Re(z)W)].

With ||d||6=O(r^(−1/2)), Cauchy–Schwarz and the global exponential moment give E[|d|³exp(Re(z)W)]=O(r^(−3/2)) on a fixed complex disk. Division by lambda therefore gives O(|z|²r^(−1/2)). This estimate needs only a fixed sixth increment moment, not a growing-order increment theorem.

Stationarity and EW=0 imply E epsilon=0. Consequently the drift error is paired with exp(zW)−1, which supplies the essential extra factor |z|. Choose eta with 2eta<c strictly; the slack in the exponential moment absorbs W²exp(2eta|W|), so ||exp(zW)−1||2<=C|z|. The variance-error term has its explicit prefactor z. Hence

    |M'(z)−zM(z)|<=C|z|r^(−1/2)

on a dimension-independent disk. There is no missing constant error at z=0.

## Complex integration and cumulants

The integrating factor exp(−z²/2) is bounded on the disk. Integrating along the straight segment from zero to z contributes another |z|, proving

    |M(z)−exp(z²/2)|<=C|z|²r^(−1/2).

All random variables have finite support at each fixed dimension, so M is entire. The uniform exponential moment supplies the uniform estimates, and Cauchy's estimate on the common disk yields simultaneous bounds C k! eta^(2−k)r^(−1/2) for every k>=2.

Shrinking eta once more makes |M(z)exp(−z²/2)−1|<=1/2 uniformly for every r>=4. This explicitly gives a common zero-free neighborhood and an analytic logarithm normalized at zero. The same quadratic bound for log M(z)−z²/2, followed by Cauchy, proves the claimed cumulant estimates. The zero-free claim is not inferred merely from real mgf positivity.

## Growing relative even moments

For k=2m,

    k!/(k−1)!!=2^m m!<=k^(k/2).

Thus the logarithm of the relative error is at most

    −(1/2)log r +(k/2)log k +k log(1/eta)+O(1).

Uniformly for even 2<=k<=(1−epsilon)log r/loglog r, this is at most −(epsilon/2)log r+o_epsilon(log r), and hence at most −(epsilon/4)log r for sufficiently large r depending only on epsilon. The constants are uniform in s>=r. Odd moments are not divided by their zero Gaussian counterparts, and no unjustified Gaussian relative-tail conclusion is made.

The theorem, factorial moment control, cumulant control, and growing even-moment range are therefore all supported by the declared inputs. Outside independent review and external priority remain open.
