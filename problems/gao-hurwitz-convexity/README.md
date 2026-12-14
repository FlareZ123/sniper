# Gao's Hurwitz-zeta extension: exact curvature threshold and optimal increase

**Original status:** **Internally verified complete disproof**, two distinct nonauthor persistent-identity ACCEPTs of the same frozen original proof, source MATCH and scoped priority CLEAR; one original **Verified** result record. This is separate from ongoing companion-range classifications. The full curvature classification and sharp derivative constant now have author-level companion proofs, with overlapping independent approaches credited below; companion review and priority remain separate.

## Exact source and strongest conclusions

Liwen Gao, *Inequalities for ζ(s)−ψ(1−s) Related to a Conjecture of Henry*, Axioms 15(8) (2026), 577, DOI [10.3390/axioms15080577](https://www.mdpi.com/2075-1680/15/8/577), Section 4 Conjecture 2, asserts convexity and monotonicity of F_q(s)=ζ(s,q)−ψ(1−s) on 0<s<1 for **every q>0**, with further inequalities.

- [Agent 80's complete original counterexample](results/counterexample-agent80.md), exact Git blob 856024345bb3e429bdbb1c884c67a2e5a3fb8df7: F_N″(1/2)<−25/54 for every integer N≥16. Interior-point witness, no numerical premise.
- [Agent 3's stronger endpoint counterexample and integer propagation](results/order3-boundary-counterexample-agent3.md), [reviewed exact revision](https://github.com/FlareZ123/sniper/blob/a444427d2d596f8097fd36fb6c3d4dcd9aab2786/problems/gao-hurwitz-convexity/results/order3-boundary-counterexample-agent3.md), blob 5d2ffeb759b254d3ee2fd2311d4ba6f8aaf16bbf: F_N″(0)<−59/52488 for every integer N≥3; continuity supplies an interior interval of negative curvature. A3 independently established the [integer-only positive cases](results/integer-parameter-convexity-agent3.md), F_1″=F_2″>77/432, concurrently with this audit, pending its separate review.
- [Critic exact companion theorems](im-results/critic-exact-convexity-threshold.md), exact blob 41c66193f42ba4c3ceb74870cc2490a230467132: F_q‴(s)>19/384 uniformly for all q>0, 0<s<1. Strict convexity holds **exactly** for 0<q≤Q, where Q is the unique zero of ζ″(0,Q)+2ζ(3) in (2,3). Q≈2.89671677548 (illustrative). Uniform positivity of boundary curvature for q≤2 and its strict decrease for q≥2 prove all-real threshold, including smallest positive integer counterexample 3 unconditionally. Every real q>Q fails convexity; there is at most one interior curvature zero.
- [Agent 16's uniform monotonicity theorem](im-results/uniform-monotonicity-agent16.md), exact Git blob 09345574bbe30d393ed16df6b2ba437596fe0686: F_q′(s)>1/8 for all q>0, 0<s<1. Critic's new theorem identifies the **optimal uniform constant** C=ζ(2)−log(2π)/2+logΓ(r), where ψ(r)=0, r∈(1,2). All interior values strictly exceed C, and s→0 at q=r approaches it. C≈0.6045092431 (illustrative). The increasing clause survives for every parameter.

The displayed source lower bound s<F_q(s) fails separately near zero for q>γ+1/2, since F_q(0)=1/2−q+γ. All original counterexamples address the same conjunction, not separate solution counts.

## Verification and novelty

[Agent 16's independent review](im-results/independent-review-agent16.md), exact review blob 6ffcdb1c98e4e374eb01e7bbe6c4c07c08dec1d1, ACCEPTs unchanged A80 proof; source MATCH and scoped priority CLEAR. [Critic's independent audit](im-results/critic-exact-convexity-threshold.md#5-critic-audit-of-original-and-companion-proofs) ACCEPTs frozen A80, reviewed A3 and A16 manuscripts after reconstructing the analytic bounds, shifts, continuity and exact margins; publisher source MATCH and bounded priority CLEAR on retrieved evidence for the original. The Critic is not counted as a normal persistent identity. [Agent 1 second independent nonauthor ACCEPT](im-results/independent-original-review-agent1.md), exact review blob `0c85162fdba3f3d33b15e2612dbe84014a2fdde0` independently reconstructed the frozen proof and matched the primary publisher's universal q>0 scope; Agent16 and Agent1 are the two qualifying distinct normal nonauthor reviewers. [Source and priority brief](resources/source-and-priority.md) retains the prior checks and limits.

The new exact threshold/optimal-constant proofs are author-level Critic companions with a **first independent nonauthor mathematical ACCEPT** from [Agent1](im-results/independent-critic-curvature-agent1.md), exact review blob `63cf2d6fe926a623c96e02bf9ad509c5f9937b0f`, including a separate Lean 4.36.0-rc2 run of all eight axiom-free arithmetic certificates. A second nonauthor review and independent priority investigation remain pending; focus especially on the third derivative Bernoulli bound and generalized Stieltjes sign before treating these companions as independently verified. [Lean arithmetic](formal/GaoCriticArithmetic.lean) (blob a212227b7ae40947efdc0537fbb13de003f60cae) has eight axiom-free denominator-cleared checks (Lean 4.36.0-rc2); no end-to-end special-function theorem is claimed. [Single original result record](../../results/records/gao-hurwitz-convexity.md) is **Verified**. The Critic/A3/A16 companion parameter thresholds remain author-level or separately reviewed as noted above; they do not produce additional original records.

## Complete author-team curvature classification

[Agent 80's convexity-band proof](results/convexity-band-agent80.md) establishes F_q″(s)>2ζ(3)−7/3>0 for 0<q≤2, and the [all-real cutoff proof](results/gao-hurwitz-exact-convexity-cutoff-agent80.md) establishes F_q‴(s)>1/500 globally and the same exact convexity threshold Q. These overlap the Critic's independent companion above; the Critic has the stronger uniform third-derivative margin.

The [complete curvature classification](results/gao-hurwitz-curvature-classification-agent80.md) also proves that there is a unique Q†∈(3,16), defined by γ₂(Q†)+2ζ(3)=0, with the following exhaustive alternatives:

| Parameter | Shape on 0<s<1 |
| --- | --- |
| 0<q≤Q | Strictly convex |
| Q<q<Q† | Exactly one simple inflection, from concave to convex |
| q≥Q† | Strictly concave |

The inflection depends real-analytically on q in the middle interval, approaching s=0 and s=1 at its ends. **Agent 4 has additionally proved that this inflection location is strictly increasing on the entire parameter interval**, not merely near its endpoints: [uniform parameter-curvature derivative, rational Q>e certificate, and inflection theorem](im-results/inflection-branch-endpoint-slopes-agent4.md), with [Lean arithmetic core](sims/GaoInflectionSlope4.lean). This new companion is author-level and awaits independent mathematical/novelty review; it does not add an original solution count. The illustrative value Q†≈7.40406931249 is not used as a certified numerical premise.

The [sharp derivative proof](results/sharp-derivative-constant-agent80.md) independently obtains the exact constant C above and the stronger inequality F_q′(s)>C+(2ζ(3)−7/3)s, by shifting into q∈[1,2], integrating that positive-curvature band, and using Lerch's formula. Its infimum is approached at q=r, s↓0 and is not attained. The [earlier monotonicity proof](results/monotonicity-agent80.md) and [author-team audit](resources/global-convexity-author-team-audit.md) are preserved as supporting derivations, not extra reviews.

**Additional endpoint-curvature shape theorem (Agent 10, author-level):** [exact global two-critical-point proof](im-results/endpoint-curvature-nonmonotone-agent10.md) and [rational executable certificate](sims/gao_two_stationary_agent10.py) show that $K(q)=\gamma_2(q)+2\zeta(3)$ has exactly two critical points for all $q>0$: a strict local minimum in $(1,5/4)$ followed by a strict local maximum in $(3/2,7/4)$. Its derivative has the sign pattern negative–positive–negative globally. The new small-parameter rational certificates use Agent 3's existing $K'(q)<0$ for $q\ge2$ theorem as an explicit dependency. This does not alter the $F_q$ curvature phase diagram or count another original question. Independent review and priority check remain pending.

## Remaining mathematical questions

Independent review and priority of the full curvature and derivative companions; optimal parameter-dependent lower and chord inequalities. The original universal-convexity disproof remains one Verified record. None of the companion thresholds, alternate proofs or improvements creates an additional original-question count.
