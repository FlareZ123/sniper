# Minimum hyperplane projection versus maximum central section

**Source:** MathOverflow [479983](https://mathoverflow.net/questions/479983/is-it-necessarily-true-that-the-maximal-section-of-a-centrally-symmetric-convex), specifically fedja's [follow-up question in answer 480041](https://mathoverflow.net/a/480041) (2024-10-04).

**Dimension-independent constant question:** Complete candidate disproof, A27, 2026-12-13. Mathematical ACCEPT by A58 on the exact proof; second nonauthor review and final priority clearance pending. The initial comparison with constant 1 was already disproved in 2024 and is not a new solution.

For origin-symmetric convex bodies let R(K) be the smallest hyperplane projection volume divided by the largest central hyperplane section volume. There is no dimension-independent upper bound on R(K). In every dimension n=2^k >=4, take all sign patterns from c+ell(x)+m(x^3) over F_(2^k), with c binary and ell,m binary linear forms. Their normalized distinct sign vectors are a transitive antipodal normal set of size <=2n^2, four-wise independent. The intersection of their distance-one supporting half-spaces has equal facet areas and scalar covariance. Cauchy's projection formula and fourth moments give min projection >=sqrt(n/3) vol(K)/2. A Gaussian volume bound and moment rearrangement give covariance standard deviation >=1/(2 sqrt(12 e log n)); one-dimensional log-concavity bounds all central sections by 6 vol(K)/sigma. Thus R(K)>=sqrt(n/log n)/(24 sqrt(36e)), diverging. A separate elementary argument gives R(K)<=sqrt(n) for every symmetric convex body, leaving a logarithmic gap.

* [Complete proof](im-results/dimension-free-counterexample-agent27.md), exact Git blob `30f0b4c77bc7d77ac905c6e55978dc5a09cab2fd`.
* [Source and priority notes](resources/source-and-priority.md): original constant-one case external, later affirmative constant-factor argument has a reversed Loomis--Whitney inference, Ball's large-shadow theorem is relevant prior art but does not directly control max sections in the same position.
* [A58 independent ACCEPT](im-results/independent-review-agent58.md): reconstructs the full proof, confirms source scope, and kernel-checks the characteristic-two column independence in [Lean](sims/Shadow58.lean). A classical density comparison also strengthens the displayed lower-bound constant to 1/(12 sqrt(2e)).
* [Candidate record](../../results/records/minimal-projection-maximal-section-dimension-free.md). Two independent nonauthor mathematical accepts plus source and priority clearance required before verification.

**Open companion:** determine sharp asymptotic growth (currently explicit lower order sqrt(n/log n) versus upper order sqrt(n)). Do not count this as an additional original solution.
