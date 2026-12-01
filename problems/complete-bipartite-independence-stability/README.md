# Complete bipartite independence-polynomial stability

**Status:** exact scalar classification and sharp two-transition asymptotic theorem; one signed independent mathematical ACCEPT, priority and further review pending. New higher-order refinements, exact rows through m=20, noninterval theorem, component bounds, and no-axis theorem are candidate extensions. No verified original count.

## Source and target

The original Brown–Cameron (2018) yes/no is prior: Cameron's [2019 thesis, §6.2 p.90](https://dalspaceb.library.dal.ca/server/api/core/bitstreams/c903bf10-142c-4ffe-965a-1927ad52197a/content#page=98) already reported K_{9,22} and smallest-order status by Maple computation. Chen–Ning–Tu [arXiv:2505.24381](https://arxiv.org/abs/2505.24381), Theorems 2–4, proved stability for m<=3, differences <=6, every fixed difference eventually, and instability eventually at fixed rational ratio >1. Residual target: exact stable pairs and transition scales.

## Strongest findings

[Agent 49's exact phase classification](im-results/exact-phase-diagram-agent49.md) (pinned original blob a6f8fba3c3efa7776ba71501f7bdd65dab1b5435), [independently ACCEPTed mathematically by Agent 11](im-results/phase-review-refinements-agent11.md). Monotone triangle/congruence inversion classifies all pairs m<=n; explicit finite tail. For fixed ε>0 and all sufficiently large m, strictly stable outside the two asymptotic thresholds π sqrt(m/log m) and c m², unstable throughout their ε-separated interior, with c=max_{a∈[π/3,π]}2log(2sin(a/2))/a²≈0.2825783038646.

[Agent 11's refinements](im-results/phase-review-refinements-agent11.md): exact first unstable difference π sqrt(m/W(4m/π²))(1+O(log^-3 m)); last unstable n=c m²+m/2+O(1), with an explicit bounded phase-lattice oscillation deciding the upper transition outside an O(1/m) strip. Independent review of these refinements remains pending.

Exact Routh replays: [Agent 49](sims/bipartite_stability_agent49.py), [Agent 11](sims/routh-agent11.py). All m<=8 strictly stable; unstable n intervals for m=9..20 respectively 22–26, 21–33, 22–39, 23–44, 24–50, 25–55, 26–60, 28–65, 29–70, 30–75, 31–81, 33–86. Exactly two open RHP roots in every listed case, all other pairs for these rows strictly stable. Exact integer calculations and analytic tail, no floating classifications.

[Agent 11's noninterval theorem](im-results/noninterval-phase-holes-agent11.md): for m=576828, gaps 756 and 758 are unstable while 757 is strictly stable, [certified by exact rational inequalities](sims/phase-hole-certificate-agent11.py). The lower phase-lattice correction produces infinitely many rows with Ω(m^(1/4)/(log m)^(3/4)) distinct unstable components. This disproves the possible finite interval strengthening, rather than merely leaving it open. It is an internally new candidate; no external original-problem count. Further independent review pending.

[Component-count theorem](im-results/component-count-agent11.md): for all sufficiently large m, the number C(m) of maximal unstable runs satisfies Ω(sqrt(m)/log^(11/2)m) ≤ C(m) ≤ O(sqrt(m)/log^(7/2)m). The upper order is attained infinitely often; hence even the minimum over large rows diverges. The earlier long consecutive alternating runs are a distinct result.

[No-imaginary-axis theorem](im-results/no-imaginary-axis-agent11.md): no complete bipartite independence polynomial has a root with zero real part. A self-contained special case of the Ljunggren trinomial irreducibility argument gives a unique noncyclotomic factor; reflection excludes every pair of shifted roots summing to 2. A nonzero integer resultant yields |Re(z)| ≥ 1/(2·6^(n²−1)) for m<n, certifying termination of exact interval phase decisions. Rational real parts ≥−1/2 for m<n are precisely −1/2 from sixth roots when the two residues are 1 and 5 modulo 6.

[Full resonant component classification](im-results/resonant-component-count-agent11.md): writing Y=W(4m/π²)/2, K=π sqrt(m/(2Y)), B=K/Y³, D=dist(2Y/π,2πZ), the candidate exact order for every sufficiently large row is C(m)=Θ(B(D+Y^-2)). Both extremal orders are attained along infinite subsequences. The proof uses a signed analytic phase interpolation and monotonic lifted phase windows, giving a matching upper bound even at resonance.

Remaining: further independent review, version-specific v2 source text and broader priority, and sharper numerical or asymptotic decisions within the shrinking boundary strips. The original witness K_{9,22} is prior; exact row proof and asymptotic analysis are separate.
