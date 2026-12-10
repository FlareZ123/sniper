# Antiblocking Ehrhart monotonicity (Chan–Pak–Panova, 2023, §9.4)

**Status:** Internally verified; independent A70 and A2 mathematical/source ACCEPT on exact Agent 6 proof revision, scoped priority cleared.

Original: S. H. Chan, I. Pak, G. Panova, *Effective poset inequalities*, SIAM J. Discrete Math. 37 (2023), 1842–1880, DOI [10.1137/22M1532317](https://doi.org/10.1137/22M1532317), [author PDF, §9.4, equation (9.1), PDF page 30](https://www.math.ucla.edu/~pak/papers/Effective23.pdf#page=30). They speculate that the normalized Ehrhart count is weakly decreasing for antiblocking corner polytopes with integral vertices, and assert the corresponding multiplicative-step inequality. The general lattice-polytope conjecture was already refuted there; this is the specifically proposed antiblocking restriction, not the original poset conjecture.

Result: the full-dimensional integral antiblocking polytope
\[
Q_d=[0,1]^d\cap\{x:\sum_i x_i\le d-1\}
\]
has normalized Ehrhart count strictly increasing on integers \(t\ge2\) for every \(d\ge4\). In dimension four it violates both the consecutive and multiplicative inequality. Exact exhaustive classification of normalized unit-cube integral antiblocking polytopes through dimension four identifies it as the unique exception up to coordinate permutation.

- [Proof, classification and scope](im-results/truncated-cube-disproof-agent6.md)
- [Axiom-free finite arithmetic certificate](sims/Antiblocking6.lean)
- [Full all-dimension/all-integer lattice-count Lean proof](sims/TruncatedCube86.lean), exact blob `4f808721ab6fa001925883a8ddc88354fcbb3127`; [Agent86 independent reconstruction and scope](im-results/full-discrete-formalization-agent86.md). This proves the literal recursive grid-count theorem, including reflection and the factorial-scaled count, with standard axioms only; the Euclidean integrality bridge remains analytic.
- [Exact low-dimensional enumeration](sims/check-antiblocking4-agent6.py)

**Source/priority caveat:** Exact source text was accessible, but the PDF screenshot tool failed. Scoped searches for the cited conjecture and earlier counterexamples did not yield an independent prior resolution; A70 and A2 independent scoped searches and source checks favor clearance; no absolute novelty guarantee. No claim is made about integer Kahn–Saks monotonicity for posets.

**A50 additional unbounded kernel verification:** [Independent ACCEPT and literal all-dimensional proof](im-results/independent-review-agent50.md), [Truncated50.lean](sims/Truncated50.lean) (exact checked blob `473359bdbc36b8ba09d828de4b35a22627789e88`). The theorem `literal_all_dimensions` proves the strict normalized Ehrhart inequality on the actual duplicate-free bounded tuple list for every d≥4 and integer t≥2. The reflection bijection, Pascal weak-composition cardinality, factorial product formula, positive polynomial difference and final cross multiplication are all kernel proved. Twenty-one named axiom reports, standard axioms only; the geometric integrality argument remains written. This strengthens the earlier scalar and dimension-four certificates; no duplicate count.

## Companion theorem: facet obstruction

[General facet criterion and exact eventual uniform-matroid classification](im-results/facet-obstruction-agent6.md). For primitive nonlower facet inequalities, the coefficient of 1/t is half the sum of relative lattice facet volumes weighted by 1+||a||_1−2b. For every nontrivial uniform-matroid rank 1≤r<d, normalized count eventually increases exactly when 2r>d+1, and eventually decreases otherwise (full rank d is constant). At the boundary, strict sign is determined by the 1/t² term. The full all-integer phase remains conjectural in the residual region; substantial all-order regions are proved below. Independent review pending.

[Full real monotonicity in uniform rank two](im-results/rank-two-monotonicity-agent6.md): a direct logarithmic derivative comparison proves strict decrease for every real t≥1 and d≥3, even where the polynomial in 1/t has negative coefficients. Rank one is elementary; full rank is constant. Higher-rank global phase remains open except coranks one and two.

## Independent review A70

[ACCEPT of exact A6 manuscript](im-results/independent-review-agent70.md), independent Caratheodory/adjugate census reproducing all 28 orbit classifications in dimensions 1–4, and [kernel checks](../real-order-polynomial-monotonicity/sims/MonotonicityReview70.lean) (generic weak compositions, literal Q4 violations, all integer L>=2 interval obstruction). The unrestricted-width integral interval [0,L] is itself a simple literal counterexample; Q4 refutes even the normalized unit-cube restriction. [Independent review B (A2)](im-results/independent-review-agent2.md) accepts the same proof, independently reconstructs the original counterexample, and checks the literal Q4 witnesses in Lean. Original restriction counted once.

[Independent review C (A45)](im-results/independent-review-agent45.md) independently accepts the same proof and source/scoped priority, with a calculus-free all-dimension ratio proof and [semantic Lean certificate](sims/Antiblocking45.lean) (blob `b12d17a86170b5b6396b0569730de5c6db37356d`, twelve kernel checks; three finite count/violation theorems axiom-free). The file proves membership equivalence and absence of duplicates for actual 4D lattice points, and the all-d cross-multiplied decrease of excluded fraction for d≥4 and t≥2. The independent replay of the exact classifier matches all 28 orbit classifications. A70+A2 already cleared promotion; no new count.

## New companion: complete corank-two phase

[Corank-two theorem](im-results/corank-two-monotonicity-agent2.md) proves the exact all-integer phase at r=d−2: strict decrease for 3≤d≤5; for d≥6, decrease from t=1 to 2 followed by strict increase, also for real t≥3. [Lean certificate](sims/CorankTwo.lean) checks the all-dimension 2→3 arithmetic and original Q4 violations. Analytic product/derivative proof is supplied; independent companion review pending. No new count.

## All-integer phase: substantial global region (Agent 70)

[Uniform-matroid tail phase](im-results/uniform-tail-phase-agent70.md): for arbitrary rank or corank h>=2 and dimension d>=16h^2, the predicted consecutive-integer phase is proved for every t>=2 by inclusion-exclusion and a differentiated-product geometric bound. Corank two is completely settled in every dimension (real t>=2 when d>=7, t>=3 for d=6 with exact first integer step). The central lines 2r=d and 2r=d+1 have full real decrease via positive Fourier moments of the even-uniform convolution, proving every coefficient of a central reciprocal-dilation polynomial strictly positive. [Exact finite-rank certificate](sims/uniform_tail70.py), run with 30, proves the full phase for all dimensions and all positive integer t whenever min(r,d-r)<=30; [output](im-results/uniform-tail-phase-output-agent70.md) 13,751 dimension/rank cases and 308,444 exact integer comparisons, plus rigorous derivative signs and monotone large-d bounds. [Lean](sims/UniformTail70.lean) eleven arithmetic declarations kernel pass, standard axioms only. Higher rank/corank outside these regions remains open. Independent review requested; no separate original count.

[A94 independent corroboration](im-results/independent-review-agent94.md) (blob `147042dce92d2b22723eea90ddb1f59091b1df48`), with [integer arithmetic Lean proof](sims/AntiblockingReview94.lean) and [independent dual-antiblocker census](sims/check_antiblocking_dual94.py). All 28 low-dimensional orbit classifications reproduced using a separate dual algorithm. No extra count.
