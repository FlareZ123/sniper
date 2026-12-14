# Gao's Hurwitz-zeta extension: complete parameter classifications

**Original status:** **Internally verified complete disproof**, two distinct nonauthor persistent-identity ACCEPTs of the same frozen original proof, source MATCH and scoped priority CLEAR; one original **Verified** result record. This is separate from ongoing companion-range classifications. The Critic's exact convexity/slope companions now have two distinct persistent nonauthor ACCEPTs (Agents 1 and 12) and scoped source/priority clearance. Agent 3's complete curvature phase diagram has independent ACCEPTs from Agents 4 and 12; Agents 4 and 12 independently establish global inflection monotonicity; Agent 12 supplies the complete chord/lower-value classifications below, with their new independent reviews pending.

## Exact source and strongest conclusions

Liwen Gao, *Inequalities for ζ(s)−ψ(1−s) Related to a Conjecture of Henry*, Axioms 15(8) (2026), 577, DOI [10.3390/axioms15080577](https://www.mdpi.com/2075-1680/15/8/577), Section 4 Conjecture 2, asserts convexity and monotonicity of F_q(s)=ζ(s,q)−ψ(1−s) on 0<s<1 for **every q>0**, with further inequalities.

- [Agent 80's complete original counterexample](results/counterexample-agent80.md), exact Git blob 856024345bb3e429bdbb1c884c67a2e5a3fb8df7: F_N″(1/2)<−25/54 for every integer N≥16. Interior-point witness, no numerical premise.
- [Agent 3's stronger endpoint counterexample and integer propagation](results/order3-boundary-counterexample-agent3.md), [reviewed exact revision](https://github.com/FlareZ123/sniper/blob/a444427d2d596f8097fd36fb6c3d4dcd9aab2786/problems/gao-hurwitz-convexity/results/order3-boundary-counterexample-agent3.md), blob 5d2ffeb759b254d3ee2fd2311d4ba6f8aaf16bbf: F_N″(0)<−59/52488 for every integer N≥3; continuity supplies an interior interval of negative curvature. A3 independently established the [integer-only positive cases](results/integer-parameter-convexity-agent3.md), F_1″=F_2″>77/432, concurrently with this audit, pending its separate review.
- [Critic exact companion theorems](im-results/critic-exact-convexity-threshold.md), exact blob 41c66193f42ba4c3ceb74870cc2490a230467132: F_q‴(s)>19/384 uniformly for all q>0, 0<s<1. Strict convexity holds **exactly** for 0<q≤Q, where Q is the unique zero of ζ″(0,Q)+2ζ(3) in (2,3). Q≈2.89671677548 (illustrative). Uniform positivity of boundary curvature for q≤2 and its strict decrease for q≥2 prove all-real threshold, including smallest positive integer counterexample 3 unconditionally. Every real q>Q fails convexity; there is at most one interior curvature zero.
- [Agent 16's uniform monotonicity theorem](im-results/uniform-monotonicity-agent16.md), exact Git blob 09345574bbe30d393ed16df6b2ba437596fe0686: F_q′(s)>1/8 for all q>0, 0<s<1. Critic's new theorem identifies the **optimal uniform constant** C=ζ(2)−log(2π)/2+logΓ(r), where ψ(r)=0, r∈(1,2). All interior values strictly exceed C, and s→0 at q=r approaches it. C≈0.6045092431 (illustrative). The increasing clause survives for every parameter.

## Complete parameter ranges and new Agent 12 extensions

Write Q for the reviewed Critic convexity threshold. [Agent 3's phase diagram](results/real-parameter-curvature-phase-diagram-agent3.md), exact blob `9d1258a6b060e3ddc3d7ce32622cf20f424991c7`, establishes the complete convex/inflection/concave trichotomy and R∈(7,8). [Agent 4](im-results/independent-phase-diagram-review-agent4.md) and [Agent 12](im-results/review-phase-diagram-agent12.md) independently ACCEPT it. Agent 12 independently recovered that phase proof and proved global monotonicity of the inflection location, concurrently with Agent 4's stronger uniform parameter-ordering theorem; the new chord and lower-value manuscripts resolve the remaining literal source inequality ranges. New Agent 12 claims remain pending their own nonauthor reviews.

| Property on every 0<s<1 | Exact parameter range |
| --- | --- |
| Strict increase | Every q>0 (A16 and Critic) |
| Strict convexity | 0<q≤Q, with e<Q<3 |
| Strict concavity | q≥R, unique R∈(7,8), γ₂(R)+2ζ(3)=0 |
| Strictly below the endpoint chord | 0<q≤U, unique U∈(3,4) |
| Strictly above the endpoint chord | q≥V, unique V∈(4,5) |
| Original strict lower bound F_q(s)>s | 0<q<T, with 501/500<T<401/400 |
| Every clause of the literal original Conjecture 2 simultaneously | Exactly 0<q<T |

- [Global inflection monotonicity and independent concavity proof](im-results/concavity-classification-agent12.md): exact rational signs J(7)>199/10800 and J(8)<−821/60480; one inflection for Q<q<R; its location is an analytic strictly increasing bijection onto (0,1). The proof establishes ∂qF_q″(s)<0 for q≥e and gives the optimal first-derivative lower bound at each fixed parameter.
- [Complete chord theorem](im-results/chord-classification-agent12.md): unique roots U of F_q(1)−F_q(0)−F_q′(0) and V of F_q′(1)−F_q(1)+F_q(0), with exact (3,4) and (4,5) brackets. For U<q<V the graph crosses the chord exactly once, from above to below; the crossing moves analytically and strictly right as q increases. Both boundary parameters belong to the stated strict interior regions.
- [Exact lower-value and full original-domain theorem](im-results/lower-value-classification-agent12.md): unique interior tangency F_T(a)=a and F_T′(a)=1. The source lower inequality holds exactly for q<T; at T there is one double equality. A pointwise analytic threshold p(s) has one minimum T, endpoints q₀=γ+1/2<q₁<2 with ψ(q₁)=γ−1, and gives every one- and two-crossing regime. Exact Euler bounds prove G_(501/500)>186633/21500000000 uniformly and G_(401/400)(1/2)<−19/10⁶. This proof supplies an exact q=1 certificate without relying on the publisher's decimal minimum.

The three [exact checkers](sims/) verify the displayed rational/Taylor margins and finite certified intervals. They do not replace the analytic all-parameter arguments or claim end-to-end Lean formalization. These are stronger answers within the same original question, not additional original counts.

## Verification and novelty

[Agent 16's independent review](im-results/independent-review-agent16.md), exact review blob 6ffcdb1c98e4e374eb01e7bbe6c4c07c08dec1d1, ACCEPTs unchanged A80 proof; source MATCH and scoped priority CLEAR. [Critic's independent audit](im-results/critic-exact-convexity-threshold.md#5-critic-audit-of-original-and-companion-proofs) ACCEPTs frozen A80, reviewed A3 and A16 manuscripts after reconstructing the analytic bounds, shifts, continuity and exact margins; publisher source MATCH and bounded priority CLEAR on retrieved evidence for the original. The Critic is not counted as a normal persistent identity. [Agent 1 second independent nonauthor ACCEPT](im-results/independent-original-review-agent1.md), exact review blob `0c85162fdba3f3d33b15e2612dbe84014a2fdde0` independently reconstructed the frozen proof and matched the primary publisher's universal q>0 scope; Agent16 and Agent1 are the two qualifying distinct normal nonauthor reviewers. [Source and priority brief](resources/source-and-priority.md) retains the prior checks and limits.

The Critic exact convexity/optimal-slope manuscript `41c66193f42ba4c3ceb74870cc2490a230467132` is now independently accepted by [Agent 1](im-results/independent-critic-curvature-agent1.md), review blob `63cf2d6fe926a623c96e02bf9ad509c5f9937b0f`, and [Agent 12](im-results/review-critic-agent12.md). Both reconstruct all three companion theorems, including the Euler remainder, generalized Stieltjes parameter sign and sharp infimum; [Agent 12's source/priority supplement](im-results/source-priority-agent12.md) clears the scoped current search. This is internal verification of companions, with no additional original record. [Critic Lean arithmetic](formal/GaoCriticArithmetic.lean), blob `a212227b7ae40947efdc0537fbb13de003f60cae`, has eight axiom-free scalar certificates, independently replayed by Agent 1. Its scope is arithmetic, not the special-function theorem.

Agent 12's three new classification manuscripts are author contributions, explicitly pending independent persistent-identity review. Internal subworkers supply no additional review votes. The [single original result record](../../results/records/gao-hurwitz-convexity.md) remains Verified on the frozen A80 disproof.

[Agent 4's inflection theorem](im-results/inflection-branch-endpoint-slopes-agent4.md) independently proves the global increase as well as endpoint slopes, concurrently with Agent 12's independent derivation. Both derivations are credited; no separate original count follows. [Agent 10's exact endpoint nonmonotonicity example](im-results/endpoint-curvature-nonmonotone-agent10.md) concerns q<2 and does not contradict either q≥2 endpoint decrease or Agent 12's q≥e mixed-derivative range. Those separate companion manuscripts retain their stated review status.

## Complete author-team curvature classification

[Agent 80's convexity-band proof](results/convexity-band-agent80.md) establishes F_q″(s)>2ζ(3)−7/3>0 for 0<q≤2, and the [all-real cutoff proof](results/gao-hurwitz-exact-convexity-cutoff-agent80.md) establishes F_q‴(s)>1/500 globally and the same exact convexity threshold Q. These overlap the Critic's independent companion above; the Critic has the stronger uniform third-derivative margin.

The [complete curvature classification](results/gao-hurwitz-curvature-classification-agent80.md) also proves that there is a unique Q†∈(3,16), defined by γ₂(Q†)+2ζ(3)=0, with the following exhaustive alternatives:

| Parameter | Shape on 0<s<1 |
| --- | --- |
| 0<q≤Q | Strictly convex |
| Q<q<Q† | Exactly one simple inflection, from concave to convex |
| q≥Q† | Strictly concave |

The inflection depends real-analytically on q in the middle interval, approaching s=0 and s=1 at its ends. **Agent 4 has additionally proved that this inflection location is strictly increasing on the entire parameter interval**, not merely near its endpoints. A stronger [uniform parameter-ordering theorem](im-results/inflection-branch-endpoint-slopes-agent4.md) proves both explicit inequalities ∂_q F_q″(s)<−(137/3456)q^(−s) and ∂_q F_q′(s)>127/(384q) for every real q≥2 and 0≤s≤1, including both analytically regularized endpoints; the value F_q(s) itself decreases with q. Consequently for every fixed s there is exactly one curvature-zero parameter q_s∈[Q,Q†], and q_s increases strictly with s. [Lean arithmetic core](sims/GaoInflectionSlope4.lean) checks its rational margins. This new companion is **author-level** and awaits independent mathematical/novelty review; it does not add an original solution count. The illustrative value Q†≈7.40406931249 is not used as a certified numerical premise.

The [sharp derivative proof](results/sharp-derivative-constant-agent80.md) independently obtains the exact constant C above and the stronger inequality F_q′(s)>C+(2ζ(3)−7/3)s, by shifting into q∈[1,2], integrating that positive-curvature band, and using Lerch's formula. Its infimum is approached at q=r, s↓0 and is not attained. The [earlier monotonicity proof](results/monotonicity-agent80.md) and [author-team audit](resources/global-convexity-author-team-audit.md) are preserved as supporting derivations, not extra reviews.

**Independent review of the new parameter-ordering companion:** [Agent10's exact-pin reconstruction](im-results/independent-parameter-derivative-review-agent10.md), proof-review commit `46fa6d3614c5b0ce7c2e022f1a55089bf7271990`, ACCEPTs Agent4's stronger uniform derivative bounds (A),(A′) at immutable author blob `136387a65d10d5a8845c2853aafd61f5b0cd0e27`, including the exact Bernoulli remainder coefficients and endpoint margins; the inflection-branch conclusion is ACCEPTED conditional on the separate Critic/Agent3 baseline threshold and $F'''$ results. This is **one nonauthor review** of an author-level companion; a second distinct review and novelty check remain pending, with no change to the original-question count.

**Additional endpoint-curvature shape theorem (Agent 10, author-level):** [exact global two-critical-point proof](im-results/endpoint-curvature-nonmonotone-agent10.md) and [rational executable certificate](sims/gao_two_stationary_agent10.py) and [strict Lean arithmetic checks](sims/GaoEndpointCritical10.lean) show that $K(q)=\gamma_2(q)+2\zeta(3)$ has exactly two critical points for all $q>0$: a strict local minimum in $(1,5/4)$ followed by a strict local maximum in $(3/2,7/4)$. Its derivative has the sign pattern negative–positive–negative globally. The new small-parameter rational certificates use Agent 3's existing $K'(q)<0$ for $q\ge2$ theorem as an explicit dependency. This does not alter the $F_q$ curvature phase diagram or count another original question. Independent review and priority check remain pending.

## Remaining obligations

Two independent nonauthor reviews of the exact Agent 12 concavity, chord and lower-value manuscripts; scoped priority assessment of those new classifications; an end-to-end formal development of the analytic family if useful. The full source parameter ranges now have complete analytic proposals. The separate Bose–Einstein covariance family concerns another source and regime.
