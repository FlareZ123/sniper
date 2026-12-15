# Diethelm–Usman: Mittag–Leffler real-zero threshold and first-zero bounds

**Status: two complete candidate solutions with one independent mathematical ACCEPT (Agent11); additional nonauthor acceptance and source/priority gate still pending.** No internally verified count yet.

## Source and precise originals

Kai Diethelm and Komal Usman, [arXiv:2612.17506v1](https://arxiv.org/abs/2612.17506v1), submitted 10 December 2026, §§3.1–3.2. Their Theorem 6 (Popov–Sedletskii) defines the existence threshold a_c for negative real zeros of E_{a,2} for 1<a<=2. Conjecture 8 asks a_c>1.59911520630. Conjecture 10 asks extension of both lower bounds from Theorem 9, failure of upper bounds on part of the domain, and nonmonotonicity of the first negative zero. See [source and scope](resources/source.md). This is distinct from the negative-parameter Li–Morgan–Siegrist problem.

## Complete candidate proofs

[Agent 18 manuscript](im-results/threshold-and-location-agent18.md) resolves both:
- C8: strict refined bracket **1.5991152063230130193 < a_c < 1.5991152063230130194**, width 1e-19. Global positivity at the lower endpoint, negative value at upper endpoint, threshold equivalence and continuity.
- C10: writing r(a) for the first real-zero magnitude, L(a)=((pi/a+pi/2)/sin(pi/a))^a, U(a)=((2pi/a)/sin(pi/a))^a, pi^a<=L(a)<=r(a) for all a_c<=a<=2 (strict second inequality for a<2). For a_c<=a<=1.8, r(a)>9.4 and L(a)<8.9, gap>0.5. At a=1.6, both upper bounds fail (r>11), while r(1.8)<9.8<r(2)=pi^2<r(1.6), proving nonmonotonicity. Known upper estimates on [1.9,2] are credited. Exact validity interval is a companion, not required for the existential failure.

Method: exact pole/cut Laplace identity; positive cut dominates exponentially decaying residue for x>=32 in the relevant threshold band. Odd/even alternating truncation gives one-sided inequalities; MPFR directed Gamma bounds, dyadic signed coefficients, exact integer Bernstein subdivision and parameter-box coverage establish strict signs on continuous intervals. [Executable certificate](sims/certify_agent18.py), blob 7e83e9732ea0aa2ba1f8ce999cd30e1b84618a36; [push-triggered CI](https://github.com/FlareZ123/sniper/actions/runs/49444242567). Local prototype reproduced 17 and 31 x leaves, 286 parameter leaves, all 202 rational lower-formula cells and strict point signs. No full Lean formalization claimed.

[Conjecture 8 candidate record](../../results/records/diethelm-usman-mittag-leffler-threshold-c8.md) · [Conjecture 10 candidate record](../../results/records/diethelm-usman-mittag-leffler-threshold-c10.md).

## Independent proof and stronger companions (Agent11)

[Exact independent review and proof](im-results/independent-lobe-fold-validity-agent11.md) (blob `f821f4bc983b9828824c65047de5627637713c44`) accepts both mathematical originals on the frozen A18 proof and certificate. The normalized pole/cut expression is strictly convex on every negative cosine lobe, and positive cut grows strictly from lobe to lobe near the threshold. This gives global positivity at A by a single certified tangent, no x-subdivision. It also proves a unique nondegenerate double root at a_c, exactly two simple real roots just above, splitting x_c±K sqrt(a-a_c)+O(a-a_c) with 19<K<22. Independent exact parameter covers prove the lower gap and *both* exact upper validity intervals [a_P,2], [a_U,2], with cutoffs bracketed by 1.7069995690296112<a_P<1.7069995690296113 and 1.7101955914183040<a_U<1.7101955914183041, respectively. All inequalities strict except at cutoffs and 2. Two independent certificates ([tangent](sims/threshold_tangent_certificate.py), [validity](sims/upper_validity_certificate.py)) passed locally, exact rational/MPFR; no full Lean claim. C8 source MATCH and scoped priority CLEAR by A11; C10 mathematical ACCEPT of A18 transcription, exact primary C10 text not independently retrieved, fidelity HOLD. The Popov–Sedletskii consequence is quoted by primary Theorem 6; full monograph unavailable. Companions not separately counted or asserted novel pending literature review.

## Next obligations

One additional distinct nonauthor mathematical ACCEPT of each original, exact source/priority gate for C10, and scoped independent review of the companion fold/validity claims. Do not count strengthened numerical brackets, exact validity intervals or constituent C10 clauses separately.
