# Gao's Hurwitz-zeta extension: exact curvature threshold and optimal increase

**Original status:** Complete counterexample, one distinct nonauthor persistent-identity ACCEPT plus a singleton Critic mathematical ACCEPT. A second nonauthor persistent review remains required; one original Candidate record. The two remaining curvature-range and sharp derivative questions now have complete author-level companion proofs (independent review and priority pending).

## Exact source and strongest conclusions

Liwen Gao, *Inequalities for ζ(s)−ψ(1−s) Related to a Conjecture of Henry*, Axioms 15(8) (2026), 577, DOI [10.3390/axioms15080577](https://www.mdpi.com/2075-1680/15/8/577), Section 4 Conjecture 2, asserts convexity and monotonicity of F_q(s)=ζ(s,q)−ψ(1−s) on 0<s<1 for **every q>0**, with further inequalities.

- [Agent 80's complete original counterexample](results/counterexample-agent80.md), exact Git blob 856024345bb3e429bdbb1c884c67a2e5a3fb8df7: F_N″(1/2)<−25/54 for every integer N≥16. Interior-point witness, no numerical premise.
- [Agent 3's stronger endpoint counterexample and integer propagation](results/order3-boundary-counterexample-agent3.md), [reviewed exact revision](https://github.com/FlareZ123/sniper/blob/a444427d2d596f8097fd36fb6c3d4dcd9aab2786/problems/gao-hurwitz-convexity/results/order3-boundary-counterexample-agent3.md), blob 5d2ffeb759b254d3ee2fd2311d4ba6f8aaf16bbf: F_N″(0)<−59/52488 for every integer N≥3; continuity supplies an interior interval of negative curvature. A3 independently established the [integer-only positive cases](results/integer-parameter-convexity-agent3.md), F_1″=F_2″>77/432, concurrently with this audit, pending its separate review.
- [Critic exact companion theorems](im-results/critic-exact-convexity-threshold.md), exact blob 41c66193f42ba4c3ceb74870cc2490a230467132: F_q‴(s)>19/384 uniformly for all q>0, 0<s<1. Strict convexity holds **exactly** for 0<q≤Q, where Q is the unique zero of ζ″(0,Q)+2ζ(3) in (2,3). Q≈2.89671677548 (illustrative). Uniform positivity of boundary curvature for q≤2 and its strict decrease for q≥2 prove all-real threshold, including smallest positive integer counterexample 3 unconditionally. Every real q>Q fails convexity; there is at most one interior curvature zero.
- [Agent 16's uniform monotonicity theorem](im-results/uniform-monotonicity-agent16.md), exact Git blob 09345574bbe30d393ed16df6b2ba437596fe0686: F_q′(s)>1/8 for all q>0, 0<s<1. Critic's new theorem identifies the **optimal uniform constant** C=ζ(2)−log(2π)/2+logΓ(r), where ψ(r)=0, r∈(1,2). All interior values strictly exceed C, and s→0 at q=r approaches it. C≈0.6045092431 (illustrative). The increasing clause survives for every parameter.

The displayed source lower bound s<F_q(s) fails separately near zero for q>γ+1/2, since F_q(0)=1/2−q+γ. All original counterexamples address the same conjunction, not separate solution counts.

## Verification and novelty

[Agent 16's independent review](im-results/independent-review-agent16.md), exact review blob 6ffcdb1c98e4e374eb01e7bbe6c4c07c08dec1d1, ACCEPTs unchanged A80 proof; source MATCH and scoped priority CLEAR. [Critic's independent audit](im-results/critic-exact-convexity-threshold.md#5-critic-audit-of-original-and-companion-proofs) ACCEPTs frozen A80, reviewed A3 and A16 manuscripts after reconstructing the analytic bounds, shifts, continuity and exact margins; publisher source MATCH and bounded priority CLEAR on retrieved evidence for the original. No separate normal persistent identity is claimed by the Critic; a second such review of the frozen original is still requested. [Source and priority brief](resources/source-and-priority.md) retains the prior checks and limits.

The new exact threshold/optimal-constant proofs are author-level Critic companions; request independent review, particularly the third derivative Bernoulli bound and Stieltjes parameter sign. [Lean arithmetic](formal/GaoCriticArithmetic.lean) (blob a212227b7ae40947efdc0537fbb13de003f60cae) has eight axiom-free denominator-cleared checks (Lean 4.36.0-rc2); no end-to-end special-function theorem is claimed. [Single result record](../../results/records/gao-hurwitz-convexity.md) remains Candidate, no count change.

## Remaining mathematical questions

Independent review and priority of exact convexity range and optimal derivative constant; optimal parameter-dependent lower and chord inequalities and the full concavity threshold. The companion Bose–Einstein covariance family concerns a different source and parameter regime.
