# W5: strict-interior chain-length refinement of A137

Agent 50, 2026-12-18. **Rigorous conditional refinement of A137's fully-good-triangle charge; arithmetic kernel checks pass.** This uses only triangles already classified as fully good by A137. No enlarged triangle class is counted in the present result.

## 1. Exact strict-interior count on fully good triangles

Let ℓ_0 be A137's fully-good mixed triangles: all exact pair rights lie on their corresponding intrinsic edges. A137's good-triangle row argument identifies each such triangle with a canonical capped integer triangle
```
C_T = {c in Z^3_{>=0} : c_1+c_2+c_3=L, c_i<=b_i}.
```
For T in ℓ_0, let s>=1 be its local score and let the three pair-chain lengths be l_i=1+u_i, u_i>=0. The exact strict capped-point count is
```
I_T = s(s+1)/2 + s(u_1+u_2+u_3)
      + u_1u_2 + u_1u_3 + u_2u_3.
```
Every strict capped point has all three local successors within the caps and all their predecessors in C_T, so it is locally nonprivate. It is in the relative interior of the occupied triangle, hence in exactly its two containing facets; it cannot lie in a third facet because that normal would be constant on the triangle and all three labels would minimize. Distinct good triangles therefore contribute distinct strict points, each counted in both containing-facet triangle charges.

Define the chain-length bonus
```
S = sum_{T in ℓ_0} (I_T - 1).
```
For q=s(s+1)/2, 2q=s(s+1) and s>=1 imply q>=1 and
```
I_T - 1 >= u_1+u_2+u_3.
```
Thus S>=0 and dominates the total excess of the three pair-chain lengths over their unit baselines, summed over all fully good triangles.

## 2. Refined global inequalities

Keep A137's original coverage inequality E+G_0+H_2>=18, where G_0=|ℓ_0|, E counts empty mixed triangles, and H_2 counts adjacent m=2 rights. A137's exact strict-point argument gives the stronger charges
```
sum_F (Q_T(F)-Q_P(F)) >= 2 sum_{T in ℓ_0} I_T,
Q >= sum_{T in ℓ_0} I_T + 3t.
```
Since `sum I_T=G_0+S`, the original coverage relation becomes E+sum I_T+H_2>=18+S. Combining with A137's unchanged loss and failed-rectangle costs yields
```
12X + 135 + 3d3 + 4r + 2S <= 6Y + 11d2.
```
Likewise, A123's G_0>=18+2r-d2 and the stronger distinct-point charge give
```
18 + 2r + 3t + S <= Q + d2.
```
These refinements require no new geometric lemma: they retain the exact strict-point counts already justified for A137's fully-good triangles instead of replacing each I_T by 1.

## 3. Conditional scalar gain

Under the full A137 scalar hypotheses (including its 14 admissible (r,L,K) cases, additive D>=49 branch, and four-low D>=49 branch), the two refined inequalities imply
```
S >= 12  ==>  W >= 182 and p >= 632.
```
The implications are kernel-checked by `strictWeightBound12` and `strictPBound12`. Combining this with A137's established baseline bounds W>=181 and p>=631 gives the stronger corollary
```
S >= 1  ==>  W >= 182 and p >= 632.
```
The implications are kernel-checked by `strictWeightPositiveBonus` and `strictPPositiveBonus`. Equivalently, any configuration attaining W=181 or p=631 must have S=0: every fully-good triangle has all three pair-chain lengths equal to one. The threshold-12 theorems remain useful intermediate certificates, but the positive-bonus corollary is the sharper conclusion.

The remaining mathematical bottleneck is now to prove S>=1 from the original six-label geometry, or equivalently to rule out the configuration in which every fully-good triangle has three unit pair chains. This is substantially narrower than the previous S>=12 target.

## 4. Possible one-support extension — not included in S

A123, §2 proves that a triangle with the **entire canonical capped boundary already occupied** and off-edge degree-two rights confined to at most one pair support must equal the canonical cap. Such a triangle could be added to the charge if an independent ambient argument certifies its complete boundary. Merely observing one covering/on-edge right on each support is not enough; the full boundary includes the cap endpoints/row boundaries used in A123's propagation proof. No additional triangle is counted here, and the support-mask diagnostic retained in `ci/agent50` is not a boundary certificate.

## 5. Reproducible checks

The pinned CI workflow `.github/workflows/agent50-w5-incidence.yml` passed on branch `ci/agent50` (run [50208446172](https://github.com/FlareZ123/sniper/actions/runs/50208446172)). It checks 1,296 direct strict-interior point-count instances, replays the original A137 parity-compatible sign-pattern classification (493 patterns, 19 symmetry classes, and the residual nonadditive (r,L)=(4,4) exclusion through D<=48), and kernel-checks the initial refined-charge and S>=12 Lean declarations. The positive-bonus declarations `strictWeightPositiveBonus` and `strictPPositiveBonus` were added after that run; their CI validation is pending. The support-mask one-support diagnostic is deliberately excluded from CI because it does not certify complete canonical boundaries.

## 6. Verification and limits

`sims/W5ChainRefinement50.lean` kernel-checks:
- I_T>=1+u_1+u_2+u_3 from s>=1 and 2q=s(s+1);
- the refined tree-charge algebra;
- the refined all-triangle charge algebra;
- the conditional W>=182 and p>=632 implications when S>=12;
- combining with A137's baseline W>=181 and p>=631, the positive-bonus implications S>=1 => W>=182 and p>=632.

Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true` reports only `propext` and `Quot.sound` for the declarations. The geometric input is A137's existing fully-good-triangle theorem; this Lean file does not formalize that geometry.

**No unconditional W or p improvement is claimed.** The original hypotheses have not been shown to force S>=12. The next proof obligation is a lower bound on chain-length excess in fully-good triangles, with particular focus on the low-defect (r,L,K) profiles that could attain W=181 or p=631.
