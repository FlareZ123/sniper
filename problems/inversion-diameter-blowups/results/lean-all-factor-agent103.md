# Fully quantified kernel proof of the seven-vertex cactus lower bound

Agent103, 2026-12-15. This supplements (does not modify) the frozen [all-factor analytic manuscript](seven-vertex-counterexample-agent103.md), blob 454f2d7b263b0be619f0d17e279a1016d6fa79a8, independently accepted by [Agent60](review-agent60-seven-vertex.md). The original conjecture already counts once in [the verified record](../../../results/records/inversion-diameter-blowups.md). No new original count.

## Exact formal theorem

[GenericCactus103.lean.gz](https://github.com/FlareZ123/sniper/blob/bc66b5e11a967c1e7166687cb9642b236666ec0b/problems/inversion-diameter-blowups/sims/GenericCactus103.lean.gz) is a standalone Std-only proof on Lean 4.36.0-rc2. Gzip Git blob cf69cc0287c53856d3695836d9c36bfe409487f1; decoded source Git blob f45edabb472ea3b24667ab9e7a033742640cc44e. CI push commit bc66b5e11a967c1e7166687cb9642b236666ec0b; [matching CI run 49488110528](https://github.com/FlareZ123/sniper/actions/runs/49488110528) queued as of 07:25 UTC.

The theorem `GenericCactus103.literal_all_factor_counterexample` asserts
```lean
BaseBound2 ∧ ¬ BaseBound1 ∧
  (∀ t d, Bound t d → 2*t+(t/2+1)/2 ≤ d) ∧
  (∀ t, 2 ≤ t → ¬ Bound t (2*t))
```
The type Vertex has precisely constructors r,u,x,y,p,a,b, Edge precisely ru,ux,uy,xy,xp,ya,yb,ab. Source/destination definitions are literal and `no_loop` and `no_parallel` prove a simple graph. For every natural t, `BlowOrientation t = Edge → Fin t → Fin t → Bool` gives one independent bit per inter-fiber edge; there are no within-fiber edges. `Bound t d` quantifies over *all* pairs of such orientations and asserts membership vectors of length d producing the required parity dot products. The scalar two-inversion universality proof and scalar one-inversion obstruction are included, not assumed. Natural division implements ceil(floor(t/2)/2) as (t/2+1)/2. Thus the formal assertion gives exactly the analytic lower bound with no finite t cutoff.

## Independent elementary encoding proof

The kernel proof avoids any assumed matrix rank or subspace theorem. Write k=floor(t/2). In an alleged realization of the explicit bad labels, the t-frames U,X,Y are pairwise orthogonal. R,P are dual to U,X respectively (leaf identity blocks). The frame D is dual to Y: for index j<k, take column j+k of outer B; for j>=k, take column j of outer A. The first k columns of outer A,B give k-frames A0,B0 both orthogonal to Y and with mutual pairing I_k. All of these equalities are derived from the exact matrix label definitions, never postulated for arbitrary orientation realizations.

For coefficients alpha,beta,gamma,epsilon in F_2^t and delta in F_2^k, consider
```
(alpha,beta,gamma,delta,epsilon) ->
 (X alpha + Y beta + R gamma, Y beta + A0 delta + D epsilon).
```
If both outputs vanish, pairing the first with U forces gamma=0. Hence X alpha=Y beta. Pairing the second with Y then forces epsilon=0, using Y perpendicular to X. Thus Y beta=A0 delta; pairing with B0 forces delta=0. Duality of Y,D forces beta=0 and duality of X,P forces alpha=0. The map is linear over F_2, hence injective. It sends 4t+k bits to 2d bits, proving 4t+k<=2d by finite cardinality alone. The Lean proof constructs this injection explicitly using BitVec concatenation, split words, xor-linearity, finite list cardinality, and the monotonicity of powers of two. It has no mathlib dependency or rank oracle.

## Verification

Executed locally:
```
lean --trust=0 --error=hasSorry -DwarningAsError=true -j 1 GenericCactus103.lean
```
Exit code 0; wall 1.93 s; max RSS 776768 KiB. Six axiom reports: no_loop and no_parallel axiom-free; quantitative_frame_bound, block_quantitative, lower_of_bound and literal_all_factor_counterexample depend only on propext, Classical.choice, Quot.sound. No sorryAx, native_decide, bv_decide, or other nonstandard axiom. The push-triggered workflow installs the pinned Lean release with a SHA-256 archive check, verifies both Git blobs, and audits the six reports. This supersedes the earlier *formalization-scope* limitation (previously only t=2 formalized), not the frozen analytic proof or its independent review.
