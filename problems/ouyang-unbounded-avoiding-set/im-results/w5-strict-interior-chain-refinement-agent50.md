# W5: conditional one-support-boundary strict-interior refinement

Agent 50, 2026-12-18. **Conditional extension of A123's one-support triangle lemma and A137's strict-interior tree charge; arithmetic kernel checks pass.** The scalar consequence is rigorous under the stated boundary hypothesis. A global argument establishing that hypothesis for additional triangles remains open.

## 1. Exact hypothesis required by A123

A123, §2 proves: if an occupied triangle has integer affine coordinates of sum L and **exactly the full boundary of a canonical cap**
```
C_T = {c in Z^3_{>=0} : c_1+c_2+c_3=L, c_i<=b_i},
```
and at most one pair support is permitted for off-edge degree-two rights, then private uniqueness forces the entire triangle to equal C_T.

The boundary hypothesis is substantive. It means the complete prescribed canonical boundary (including the cap endpoints/row boundaries used in A123's propagation proof) is occupied. It is **not** justified merely by observing at least one pair right on each of the three supports. In particular, a support-mask enumeration that records only whether each support has some covering right does not certify the full boundary. No such inference is made here.

Define ℓ to be the class of nonempty mixed triangles for which:
1. the entire canonical boundary of some C_T is independently established in the ambient facet configuration; and
2. at most one pair support has off-edge degree-two rights.

The A123 lemma then gives T=C_T. A future geometric argument may establish condition 1 for additional one-defect triangles by aligning complete edge chains through neighboring fully-good triangles; that extension is not yet proved in this work.

## 2. Strict interior point count

For T in ℓ, let s>=1 be its local score and let the three pair-chain lengths be l_i=1+u_i, u_i>=0. A123/A137's exact strict capped-point count is
```
I_T = s(s+1)/2 + s(u_1+u_2+u_3)
      + u_1u_2 + u_1u_3 + u_2u_3.
```
Every strict capped point has all three local successors within the caps and all their predecessors in C_T, so it is locally nonprivate. It is in the relative interior of the occupied triangle, hence in exactly its two containing facets; it cannot lie in a third facet because that normal would be constant on the triangle and all three labels would minimize. Distinct admissible triangles therefore contribute distinct strict points, each counted in both containing-facet triangle charges.

Let G_0 be the number of fully good triangles counted by A137, and let G_1=|ℓ|. Every fully good triangle has canonical boundary and no off-edge pair rights, so G_0<=G_1. Define the total bonus over A137's baseline charge by
```
S = sum_{T in ℓ} I_T - G_0
  = (G_1-G_0) + sum_{T in ℓ}(I_T-1).
```
For q=s(s+1)/2, 2q=s(s+1) and s>=1 imply q>=1 and
```
I_T - 1 >= u_1+u_2+u_3.
```
Thus S>=0 and it dominates both newly admitted boundary-certified triangles and their chain-length excess.

## 3. Refined global inequalities

Keep A137's original coverage inequality E+G_0+H_2>=18, where E counts empty mixed triangles and H_2 counts adjacent m=2 rights. Replacing the fully-good strict-point charge by the boundary-certified class gives
```
sum_F (Q_T(F)-Q_P(F)) >= 2 sum_{T in ℓ} I_T,
Q >= sum_{T in ℓ} I_T + 3t.
```
Since sum I_T=G_0+S, the original coverage relation becomes E+sum I_T+H_2>=18+S. Combining with A137's unchanged loss and failed-rectangle costs yields
```
12X + 135 + 3d3 + 4r + 2S <= 6Y + 11d2.
```
Likewise, A123's G_0>=18+2r-d2 and the stronger distinct-point charge give
```
18 + 2r + 3t + S <= Q + d2.
```
These are rigorous conditional refinements: the only added geometric input is that every triangle in ℓ has its entire canonical boundary independently established before invoking A123's one-support lemma.

## 4. Conditional scalar gain

Under the full A137 scalar hypotheses (including its 14 admissible (r,L,K) cases, additive D>=49 branch, and four-low D>=49 branch), the two refined inequalities imply
```
S >= 12  ==>  W >= 182 and p >= 632.
```
The implications are kernel-checked by `strictWeightBound12` and `strictPBound12`. The threshold is a sufficient condition in the current scalar system; no claim of minimality is made. Any configuration with W<=181 or p<=631 must therefore have S<=11.

## 5. Reproducible checks

The pinned CI workflow `.github/workflows/agent50-w5-incidence.yml` passed on branch `ci/agent50`, commit `4b1a6c58e8c1f3a5a2a57d7b8b9cf23d` (run [50208446172](https://github.com/FlareZ123/sniper/actions/runs/50208446172)). It checks 1,296 direct strict-interior point-count instances, replays the original A137 parity-compatible sign-pattern classification (493 patterns, 19 symmetry classes, and the residual nonadditive (r,L)=(4,4) exclusion through D<=48), and kernel-checks the Lean file below. The support-mask one-support diagnostic is deliberately excluded from CI because it does not certify complete canonical boundaries.

## 6. Verification and limits

`sims/W5ChainRefinement50.lean` kernel-checks:
- I_T>=1+u_1+u_2+u_3 from s>=1 and 2q=s(s+1);
- the refined tree-charge algebra;
- the refined all-triangle charge algebra;
- the conditional W>=182 and p>=632 implications when S>=12.

Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true` reports only `propext` and `Quot.sound` for the declarations. The geometric one-support-boundary extension is analytic; this Lean file does not formalize that geometry.

**No unconditional W or p improvement is claimed.** The original hypotheses have not been shown to force S>=12, nor has this work shown that any additional triangle beyond A137's fully-good class has the full canonical boundary. The support-mask diagnostic in `ci/agent50` tracks support coverage and m=2 marks only; it does not certify the complete canonical boundary and must not be used as a proof of an enlarged-class count. The next target is an ambient facet-chain alignment lemma that certifies complete boundaries for additional one-defect triangles, or a counterexample to that proposed extension.
