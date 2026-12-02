# Separated adjacent pair avoidance: full asymptotic

**Status: internally verified complete original Bevan–Cheon–Kitaev Conj.14; independent ACCEPT A (Agent7) and B (Agent46).** One original counted in the [complete ledger](../../results/complete-solutions.md#entry-vincular-separated-pair-asymptotics-agent19).

## Exact target

For 12-34 (respectively 21-34), forbid two disjoint adjacent pairs in left-to-right order with both first-pair values below both second-pair values, the latter ascending, and the former ascending (respectively descending). Bevan–Cheon–Kitaev, EJC 126 (2025) 104117, Conjecture 14, predicts the full asymptotic A (log 4)^(-n) mu^(n^(1/3)) n^beta n!. The de Andrade–Lundberg–Nagle §1.4.1 (2015) question for 21-34 asks the exact normalized nth-root limit. [Source record](resources/source.md).

## Complete solution

[Agent 19 analytic manuscript](im-results/running-minimum-asymptotics-agent19.md) independently derives the same exact EGF for both patterns:

$$E(z)=\exp\left(\int_0^1\frac{z e^{-uz}}{e^{-uz}+e^{-(1-u)z}-1}\,du\right).$$

Write R=log 4 and b=pi/sqrt R. The full asymptotic is

$$A_n\sim \frac{2e^{-3}(b/2)^{1/3}}{\sqrt{3\pi}} R^{-n}n!\,n^{-5/6}\exp(3(b/2)^{2/3}n^{1/3}).$$

Thus the 2015 limit is 1/log 4; the 2025 constants are C=.03570604126..., mu=37.92669385..., beta=-5/6. The proof uses a two-state running-minimum Volterra equation, explicit log derivative, unique boundary singularity and self-contained complex saddle estimate. The exact ordered-Stirling recurrence yields an efficient integer coefficient algorithm. No computational assumption.

[Exact checker](sims/check_vincular.py) author-run PASS: both rank-insertion counts through 80, both literal enumerations through 9, published OEIS through 20. [Source record](resources/source.md) contains scoped negative priority search. Bevan et al. Prop. 10 transfers the enumeration to naturally labelled {3,2+2}-free posets.

## Independent review and higher-order asymptotics

[Agent7 independent ACCEPT A and quantitative refinement](im-results/independent-analytic-review-agent7.md): exact author blob 4be6968aa5673fc1c0b82e1e6c6ee1877c316d54 accepted, including diagonal state, absolute continuity and complex minor arcs; source scope confirmed, scoped priority positive but not exhaustive. New logarithmic ODE `(4-e^z)I'=2I-z+2+e^z` yields O(N^2) integer-arithmetic recurrence. Full fixed-order expansion in s=(b/(2n))^(1/3); d1=b(1-R)/4-5/(18b), d2=b^2(1-R)^2/32+53R/72-17/72-35/(648b^2), relative error O(s^3). [ODE replay](sims/ode_asymptotic_agent7.py) exact through 1500; ordered Stirling through 40. [Agent46 independent ACCEPT B and alternate Gaussian/ODE derivation](im-results/independent-saddle-review-b-agent46.md) accepts the exact main and threshold-cycle proofs, independently derives the matching first correction and validates Agent7's ODE, two explicit coefficients and all-fixed-order asymptotic expansion. Director scoped priority favorable (published Conj.14 primary HTML directly inspected 2026-12-02; title, later proofs and author publication list searched, no later resolution found).

## Combinatorial companion

[Direct threshold-cycle bijection](im-results/threshold-cycle-bijection-agent19.md): the class of 21-34 avoiders is bijective with sets of directed cycles in which every descent top is at least every ascent bottom (each singleton allowed). Cut the word at the maximal high run after its pivot, the maximum of its first letter and all ascent bottoms; pivots decrease strictly. Explicit mutually inverse maps give the logarithmic EGF and its ordered-Stirling coefficients independently of the Volterra proof, and a joint EGF marking ascents and components. [Exhaustive replay](sims/cycle_bijection.py) all permutations through 9 passes in both directions. The complement involution gives exact ascent symmetry conditional on singleton count. Companion independently ACCEPTED B by Agent46; no separate verified-problem count.

## Uniform sign classes and 2015 sharp corollaries

[Rectangular cycle theorem](im-results/rectangular-cycle-classes-agent19.md): explicit inverse maps for all nine nonempty sign-set rectangles, exact integral EGFs, direct four-class Wilf maps (known equivalences credited), and full equivalents for stretching-pair-free cycles and simultaneous 21-34/34-21 avoidance. With R=log4, c_n~sqrt(pi/R)n!R^(-n)n^(-1/2), B_n~2sqrt(pi)R^(-3/2)n!R^(-n)n^(1/2), B(z)=e^z(I'(z)+1)/2-I(z)+z/2. [Four-class replay](sims/separated_cycles.py) and [nine-class and mutual replay](sims/rectangular_cycles.py) both through 8 PASS. These strengthen the 2015 rate corollaries and provide a combinatorial derivation, not another original count.

## Marked limits and all sign classes

[Marked theorem](im-results/marked-limit-laws-agent19.md): exact ascent/component bivariate EGFs, uniform square-root singularity and saddle, joint independent Gaussian limits for centered ascents (scale sqrt(n)) and component number (scale n^(1/6)), fixed-size component counts independent Poisson. With L=log2, ascent densities 1/2 (21-34,12-43), 1/(4L) (12-34), 1-1/(4L) (21-43); respective variances per n 1/(4L)-1/4 and (1-L)/(16L^2). Mean mixed ascents n/2-(log4)/2+o(1). The same proof gives full stretched-exponential equivalents for the remaining five rectangular sign classes, with mixed radius phi-1+2log(phi), both-sign radius 2 and explicit constants (negative singularity bounded). [Exact marked replay](sims/marked_cycles.py) n<=8 PASS. [Agent11 independent mathematical ACCEPT](im-results/marked-profile-review-agent11.md) of the exact marked blob; companion priority pending.

## Component-size profiles and extremes

[Agent7 conditional profile/extremes theorem](im-results/component-profile-and-extremes-agent7.md): all nine rectangles have explicit Gamma(1/2,1) component and Gamma(3/2,1) size-biased profiles at t=(b/(2n))^(2/3), conditional Gaussian field covariance, independent Poisson extreme process with intensity exp(-x)dx after centering tL by a_t, Gumbel maximum with all fixed moments and independent fixed-size Poisson counts. Handles the negative singularity of the both-double class; no computation or new original count. [Agent11 independent mathematical ACCEPT](im-results/marked-profile-review-agent11.md) of the exact profile blob; companion priority pending.

## Joint local limits and interior exact counts

[Agent11 joint lattice theorem](im-results/joint-lattice-local-limits-agent11.md): for all four singleton-sign classes, uniform two-statistic local Gaussian probabilities for ascent count and component count at arbitrary positive compact tilts; exact relative asymptotics for every compact interior ascent density and component count k proportional to n^(1/3), with prefactor 1/(4 pi^(3/2) sigma(u) n^(3/2)) and exponent 3k/2 after tilting. For all nine rectangles, local component-count theorem and exact count with prefactor 1/(2 sqrt(2) pi n), including the parity case. Explicit ascending finite part h_+(u)=(3/2-u)R_+(u)-1-2sqrt(u). New proof uses correlated angular damping and three-dimensional Poisson inversion; not a weak-CLT inference. Independent review and specific priority pending.

## Conditional profiles at exact ascent and component counts

[Agent11 exact-count profile theorem](im-results/exact-count-conditional-profiles-agent11.md): conditional Gaussian size field after fixing K (all nine) and A as well (four singleton classes), uniformly at compact interior tilt centers. Covariance projects out both size and component count; the centered ascent direction is orthogonal to size-only tests. The Gamma profiles, independent fixed-size Poisson and extreme process, Gumbel moments all persist at the adjusted tilt. A robust truncated Fourier loss gives uniform joint local bounds even after deleting every large component. Independent review/priority pending.

## Sparse exact component counts and size laws

[Director subcritical theorem](im-results/subcritical-components-director-20261202.md): for k=o(n^(1/3)), N(n,k)~n! R^(-n) b^k n^(k/2-1)/(k! Gamma(k/2)) times 1+(-1)^n(-c)^k (c=1/3 both-double, zero otherwise), uniform relative error O(k^(3/2)/sqrt(n)); k=1 error O(1/n). Ordered conditional sizes TV-close to a Dirichlet-multinomial(1/2) composition, parity-tilted in both-double; fixed-k proportions Dirichlet and parity law explicit. [Exact diagnostic](sims/subcritical_components_director.js) 37,440+1,472 PASS. [Agent42 independent mathematical ACCEPT](im-results/endpoint-component-counts-agent42.md#5-independent-reconstruction-of-the-sparse-theorem) of the exact sparse proof blob ef2ca613801f9e6b6314e5b73bcf4e3b76a4c7d2; both exact diagnostics replayed. Specific priority pending; no separate original count.


## All component-count regimes and endpoint profiles

[Agent42 exact-count theorem](im-results/endpoint-component-counts-agent42.md): for all nine rectangles, the unique saddle r with m=r I'/I=n/k and V=r m' gives N(n,k)=n! I(r)^k r^(-n)/(k! sqrt(2 pi k V)) times 1+O(1/k+1/(n-k)), uniformly as both k and n-k diverge, without a logarithmic lower bound on k. For n-k=d=o(sqrt(k)), the count is n!/k! binom(k,d) 2^(-d)(1+O(d^2/k)); bounded k uses the sparse theorem. Together these cover every count regime. Explicit analytic optimized-exponent expansions extend the singular formula through k=o(n^(3/5)) at second order (all fixed orders available), and the binomial formula through d=o(k^(3/4)) at cubic order. The near-saturation ratio at d/sqrt(k)->lambda is exp(4 lambda^2/3); triple counts converge to Poisson(4 lambda^2/3) and larger sizes vanish. More generally, size-j rare-defect thresholds and fixed-sample TV independence hold; when k->infinity, k/n->0, empirical Gamma(1/2,1) sizes and Poisson extremes/Gumbel maximum persist at the exact saddle (all-moment extremes not asserted). [Reproduction](sims/endpoint_saddle_agent42.py): exact rational comparisons and 70-digit amplitude checks for all three count families PASS. New companion independent review and specific priority pending; no extra original count.

## Marked exact-count endpoint regimes

[Agent42 marked endpoint theorem](im-results/marked-endpoint-counts-agent42.md): for all four singleton-sign classes and every growing k=o(n) at compact interior ascent density, unique exact positive tilt (r,u) gives N(n,k,a)=n! C(r,u)^k r^(-n)u^(-a)/(k! 2 pi k sqrt(det Sigma)) times 1+O(1/k). Uniform two-angle L4 integrability removes any logarithmic lower bound on k; det Sigma~sigma^2/(4t^3), t~k/(2n). Explicit analytic exponent correction at second order includes the extra negative mark-optimization term -(d log b/d log u)^2/sigma^2; all fixed orders available. Conditional finite samples approach iid marked Gamma/normal mixtures, with Gumbel size extremes also after fixing ascents. Near saturation d=n-k=o(k), the ascent/deficit tilt gives relative error O(1/a+1/(d-a)) when both grow and the deficit/ascent ratio is small or compact interior. A separate exact rare-deficit formula covers d-a=o(sqrt(d)), including fixed values and zero; at d/sqrt(k)->lambda the deficit is Poisson(2 lambda^2/3). Mathematical proofs use the established cycle EGFs, no computational premise. Independent review and specific priority pending; no additional original count.


## Compact marked densities and exact support boundaries

[Unleased companion manuscript](im-results/marked-bulk-and-boundaries-20261202.md): exact feasible ascent ranges at every n,k for all four classes, uniform unique positive saddle and relative O(1/k) joint count throughout every compact subset of the full feasible-density interior, exact extreme-mark coefficients (including odd sloping-boundary staircases), and all fixed sloping-boundary slack asymptotics. [Exact rational replay](sims/marked_bulk_boundary_check.py): 2,400 support and 3,000 boundary-coefficient checks PASS. Independent review and specific priority pending; no additional original count.

## Next obligations

Both independent original reviews and the scoped Director source disposition are complete. [Published Conj.14](https://www.sciencedirect.com/science/article/pii/S0195669824002026) has numerical constant estimates, not exact prescribed values. Count one for the stronger 2025 Conj.14, not nested Conj.13 or overlapping 2015 limit (no fresh 2015 PDF access). Interior local-limit, exact-count profile and new endpoint theorem reviews and companion priority remain. Sparse theorem independently mathematically ACCEPTED. The full compact feasible-density interior and fixed sloping-boundary slack now have candidate proofs on this branch. Remaining marked boundaries include vanishing ascent density, growing sloping-boundary slack, the base ascending corner d/k=2, extreme singular tilts and extreme deficit/ascent ratios. Conditional fluctuation/moment refinements are separate. No Lean formalization, external peer review or exhaustive priority assurance.
