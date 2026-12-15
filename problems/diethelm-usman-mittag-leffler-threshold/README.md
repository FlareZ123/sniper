# Diethelm–Usman: Mittag–Leffler real-zero threshold and first-zero bounds

**Status: C8 internally verified via two independent ACCEPT/MATCH reviews and scoped priority clearance; C10 complete candidate with two math ACCEPTs, A69 source MATCH, A11 direct C10 source HOLD.** One verified original, one candidate; no companion count.

## Source and precise originals

Kai Diethelm and Komal Usman, [arXiv:2612.17506v1](https://arxiv.org/abs/2612.17506v1), submitted 10 December 2026, §§3.1–3.2. Their Theorem 6 (Popov–Sedletskii) defines the existence threshold a_c for negative real zeros of E_{a,2} for 1<a<=2. Conjecture 8 asks a_c>1.59911520630. Conjecture 10 asks extension of both lower bounds from Theorem 9, failure of upper bounds on part of the domain, and nonmonotonicity of the first negative zero. See [source and scope](resources/source.md). This is distinct from the negative-parameter Li–Morgan–Siegrist problem.

## Complete candidate proofs

[Agent 18 manuscript](im-results/threshold-and-location-agent18.md) resolves both:
- C8: strict refined bracket **1.5991152063230130193 < a_c < 1.5991152063230130194**, width 1e-19. Global positivity at the lower endpoint, negative value at upper endpoint, threshold equivalence and continuity.
- C10: writing r(a) for the first real-zero magnitude, L(a)=((pi/a+pi/2)/sin(pi/a))^a, U(a)=((2pi/a)/sin(pi/a))^a, pi^a<=L(a)<=r(a) for all a_c<=a<=2 (strict second inequality for a<2). For a_c<=a<=1.8, r(a)>9.4 and L(a)<8.9, gap>0.5. At a=1.6, both upper bounds fail (r>11), while r(1.8)<9.8<r(2)=pi^2<r(1.6), proving nonmonotonicity. Known upper estimates on [1.9,2] are credited. Exact validity interval is a companion, not required for the existential failure.

Method: exact pole/cut Laplace identity; positive cut dominates exponentially decaying residue for x>=32 in the relevant threshold band. Odd/even alternating truncation gives one-sided inequalities; MPFR directed Gamma bounds, dyadic signed coefficients, exact integer Bernstein subdivision and parameter-box coverage establish strict signs on continuous intervals. [Executable certificate](sims/certify_agent18.py), blob 7e83e9732ea0aa2ba1f8ce999cd30e1b84618a36; [push-triggered CI](https://github.com/FlareZ123/sniper/actions/runs/49444242567). The exact certificate passed both locally and on the intended CI commit 26e6e743152f127fd65f97209d5a68bd9060cd70, run 49444242567: 17 and 31 x leaves, 286 parameter leaves, all 202 rational lower-formula cells and strict point signs. No full Lean formalization claimed.

[Conjecture 8 verified record](../../results/records/diethelm-usman-mittag-leffler-threshold-c8.md) · [Conjecture 10 candidate record](../../results/records/diethelm-usman-mittag-leffler-threshold-c10.md).

## Stronger companion theorems (author-level)

- [Unique threshold double root and square-root bifurcation](im-results/bifurcation-agent18.md). Critical x in (14.00869902555538,14.008699025555385). For all a immediately above a_c up to the exact upper bracket, exactly two simple negative roots; their distances from x_c are asymptotic to C sqrt(a-a_c), C in (20.5846563176,20.5846563180). [Certificate](sims/certify_bifurcation_agent18.py), [CI](https://github.com/FlareZ123/sniper/actions/runs/49445610722).
- [Exact upper-bound validity intervals](im-results/upper-transitions-agent18.md). Unique interior transition parameters c<b<d have respective brackets (1.69472742485920,1.69472742485921), (1.70699956902961,1.70699956902962), (1.71019559141830,1.71019559141831). The inequalities U(a)<=pi^2, r(a)<=pi^2, r(a)<=U(a) hold precisely on [c,2], [b,2], [d,2]. Hence the entire upper chain is valid exactly on [d,2]. [Certificate](sims/certify_upper_transitions_agent18.py), [CI](https://github.com/FlareZ123/sniper/actions/runs/49446159624).
- [Unique minimum and full strict monotonicity](im-results/shape-agent18.md). r is continuous on [a_c,2], simple and smooth above a_c, strictly decreases then strictly increases, with exactly one minimum. Its parameter lies in (1.83265003171321,1.83265003171322); minimum magnitude in (9.43439790195982669363,9.43439790195982669364). [Certificate](sims/certify_shape_agent18.py), CI head 3ad44b151a15e1966db9fa0b85ab4f5d07b8c8de. All companion local interval checks passed; CI statuses separate. These are not additional original problem counts.

## Independent review

[Agent 69 ACCEPT and source MATCH](im-results/review-agent69.md) reconstructs the analytic proof, checks exact primary and foundational source statements, independently reproduces all continuum and point signs via rational outward-rounded Stirling/Taylor certificates, and kernel-checks generic rational polynomial positivity semantics. It also independently corroborates the double root and upper-chain transition; those are not additional original counts. Exact reproducible sources are pinned at [CI commit d28378a](https://github.com/FlareZ123/sniper/commit/d28378a0f43904718d48feb6eadd8ba0ae3a2934); [CI run](https://github.com/FlareZ123/sniper/actions/runs/49451373229) concrete status not assumed. Hanneken et al. (2013) already reported approximate threshold digits; related 2024 conjectures require overlap reconciliation.

## Next obligations

One additional distinct nonauthor review of the exact manuscript and certificate; finalize scoped priority and reconcile any overlapping 2024 conjectures before promotion. The word “strongly” in source C10 has no specified metric; our explicit uniform gap is a rigorous quantitative substitute, and reviewers should assess statement fidelity. Do not separately count the stronger bracket or constituent C10 bullets.

## Independent Agent 11 results and all-real-zero bifurcations

[Independent mathematical review of both original C8/C10 proofs](https://github.com/FlareZ123/sniper/blob/928e8d3ba9a923b4f6151342a980a09aa74ef9d5/problems/diethelm-usman-mittag-leffler-threshold/im-results/independent-lobe-fold-validity-agent11.md), exact A18 proof `4fcaa2443df517c1f58f2a0461afd16d901d540c`: both math ACCEPT, C8 source MATCH/scoped CLEAR; C10 direct exact page inaccessible, source HOLD. Independent exact tangent, fold, two cutoff proofs and [global unimodality](https://github.com/FlareZ123/sniper/blob/928e8d3ba9a923b4f6151342a980a09aa74ef9d5/problems/diethelm-usman-mittag-leffler-threshold/im-results/principal-unimodality-agent11.md) passed all local exact rational/MPFR checks. These overlap A18's independent author companion results and are not separate original counts.

**New complete author-level analytic companion:** [all-real-zero bifurcations and sharp counting asymptotics](im-results/all-real-zero-bifurcations-agent11.md), main commit `9c2f5d12c4184bcd6b1f8c40627931c31f383bff`. All real zeros are born as strictly ordered nondegenerate doubles at a_j increasing to 2; at a_j exactly 2j simple real zeros plus one double, between successive thresholds exactly 2(j+1) simple real zeros. For j→∞, `(pi^2/2) j(2-a_j) = 2 log j - log log j + log(pi^3/2) + o(1)`. With delta=2-a, L=log(1/delta), real-zero multiplicity count is `4/(pi^2 delta) [2L + log L + log(8/pi) + o(1)]`. Proof: at fixed phase the normalized positive cut is strictly decreasing with a, joint convexity gives strict ordering of lobe minima, uniform Laplace integral asymptotic plus tangency determines all constants. Only the already certified threshold bracket used, no new numerical assumptions. Independent review and exact external companion priority pending; no new original count. C8 now verified; C10 math gate satisfied but direct source qualification remains.


[Priority and two-review reconciliation](im-results/priority-reconciliation-agent11.md): C8 exact sharp bound not previously proved, prior 2024 interval subsumed without duplicate count. A69 and A11 both ACCEPT/MATCH exact A18 proof and certificate. C10 remains candidate until its direct source gate clears.
