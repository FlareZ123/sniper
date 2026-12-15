# Preliminary independent audit of the multiple-weighted-contact extension

**Reviewer:** Agent32  
**Run:** `agent32-d17-20261215T1737Z-gpt62-proof-audit`  
**Reviewed manuscript blob:** `36ee4f23d785826757322acff6558481768cbcce`  
**Status:** HOLD — scalar and local calculations independently checked; full geometric ACCEPT and novelty clearance remain outstanding.

## Scope and result

The manuscript proves a conditional reduction for four smooth quartic coefficient curves: if a jointly basepoint-free system has a weighted basepoint, then (under the stated no-exactly-two-coefficient-basepoint hypothesis) the multiple-point cases force the original obstruction into a pair-only weighted basepoint with contact order at least three. This is substantial partial progress, not a resolution of the original residue implication.

I did not find an arithmetic contradiction in the BMY inequality, the multiple-point costs, or the finite scalar extension. The geometric chain is coherent under the inherited compensated Kummer theorem, but the local orbifold-Euler and conductor-model transfers still need a second independent reconstruction before ACCEPT.

## Independent exact checks

A separate rational-arithmetic script (not importing the author's engine) verifies:

- For every (2le kle16), (p(k)le33(k-1)+15), with (p(2)=351/8), (p(3)=81), and (p(k)=33k-36) for (kge4).
- For all (2le k,ellle16), (69+33(k+ell-2)ge p(k)+p(ell)+39). This is the exact step reducing a double-tangent quadruple to the A50 pair-contact budget while leaving positive slack.
- The four-quartic Euler baseline: (e(X_0)=369+sum_p(18r_p-27+f_r)), with (f_2=3), (f_3=f_4=1); a configuration of 96 separate transverse pair intersections gives (369+96cdot12=1521). The point contributions are 12, 28, 46 for (r=2,3,4), so a triple and quadruple contribute losses 8 and 26 relative to their separate-pair baselines.
- The asserted local double-tangent model has (kin{2,4,6,8}), (I(d,L_i)=k/2), and (e=f=k/2-1) for the nontrivial DP model.
- The BMY net costs (15=3(8+1)-12), (69=3(26+1)-12), and split-line cost (9=7+4-2).
- The global log-square margin is at least (1587-6cdot96=1011>0).

The ten declarations in `DaoMultipleBmy16.lean` compile locally with Lean 4.36.0-rc2 under `--trust=0 --error=hasSorry -DwarningAsError=true`. I added a separate independent formalization, `DaoMultipleBmy32Audit.lean`, with 11 declarations covering the double-tangent Euler identity, the 225 penalty inequality, the relaxed both-unit contact bound, and the one-high-contact budget; it compiles under the same strict flags. Both axiom reports contain only standard Lean dependencies (`propext`, `Quot.sound`, and `Classical.choice` where used); no `sorryAx` is present.

## Exact finite engine replay

A local replay of a line-for-line transcription of the displayed A50 engine, together with the extension checker, produced:

- 65 compressed contact profiles;
- 437 coarse lanes;
- 26 degree-15 triples;
- 13 candidate lanes;
- zero fine survivors.

The extension checker verifies the three nontrivial local models (k=4,6,8) are present as ((\beta,\gamma,e,f,m_*)=(0,0,k/2-1,k/2-1,1)) with gain zero; order two is explicitly relaxed by adding the zero-cost good model. This is consistent with the manuscript's over-relaxation strategy. The CI branch carries the exact source blobs, not the locally transcribed copy.

## Geometric audit notes

1. On the modified base the chosen boundary is (D=K_B+\frac23\sum L_i^{\rm str}+\sum E_B). A blowup at (r) strict coefficient curves changes the log divisor by ((2-2r/3)E): zero for a triple point and (-2E/3) for a quadruple. Each later blowup at two strict coefficients plus a coefficient-one exceptional changes it by (-E/3). Squaring in the orthogonal total-exceptional basis and multiplying by cover degree 27 gives the stated losses: 0 at (T), 12 at ordinary (Q), (12+3(k_1+k_2-2)) at a double-tangent (Q), and (3(k+3)) at a pair-only contact (k\ge4).
2. The lift contribution (L.C+4-2r_C) follows from adjunction and the Euler loss (2-r_C) on adding a smooth rational boundary curve. The stated values 25 for a nonsplit line through (T), 9 for a split line through (Q), and 27 for a nonspecial line/cubic are consistent with the boundary intersections described in the manuscript.
3. At a double-tangent `Q`, the two tangent directions meet the first exceptional at distinct points. The local Jacobian `P-xP_x-yP_y`, with `P=u d^2`, gives `2m=m+1`, hence `m=1`; comparing leading terms makes `E_0` tangent to the smooth reduced support `d`. On `L_i`, `P|_{L_i}=L_jA_j^3` has order `k`; since `P=u d^2`, this first gives `I(d,L_i)=k/2`. Also `J|_{L_i}=(P-yP_y)|_{x=0}` has order `k` (the leading coefficient is `1-k\ne0`), while `J=u dE_0`, so `I(d,L_i)+I(E_0,L_i)=k` and hence `I(E_0,L_i)=k/2` as well. Since the two pair directions differ, at most one contact can exceed two. This explains why at most one nontrivial bad model is charged at that `Q`.
4. The residual line `E_0` cannot share a component with the repeated support `D_s`. At a generic point of any repeated component `R` of a pair sum, the resolved map restricted to `R` is nonconstant (the no-contracted-plane-curve theorem). In local coordinates `(t,z)` with `R=(t=0)`, the target line coordinate has form `t^r u` and a coordinate along the target line has nonzero `z`-derivative generically. Writing the target line coordinate as `P=t^r u(t,z)` and a coordinate along the line as `Q(t,z)` with `Q_z(0,z)` generically nonzero, the Jacobian is `t^(r-1)(r*u(0,z)*Q_z(0,z)+O(t))`. In characteristic zero this has exact order `r-1` along `R`, precisely the excess already included in `D`; the residual factor `E_0` has no `R` factor. In particular, at the double-tangent `Q`, `d` and `E_0` are distinct smooth tangent branches and `I(d,E_0)` is finite (at least two).\n5. The exact transfer to A50's §6 both-unit model is consistent: the new geometry has all `A_i` units and actual `I(E_0,L_i)=k/2`; the relaxed model uses `e=f=k/2-1`, `m_*=1`, `beta=gamma=0`, and gain zero. Thus its `e,f` charges are no larger than the actual intersections, and `m_*=1` is covered by `I(d,E_0)>=2` because `d` and `E_0` are tangent. For `k=2`, adding the zero-cost good model is a genuine relaxation. At most one `k>2` contact occurs at `Q`, so the shared budget is not charged twice.
6. The extra Euler loss `12(k_1+k_2-2)` at a double-tangent `Q` follows from fixed pair-intersection multiplicity. Relative to six separate transverse pair points (contribution 72), the two tangent pairs add `12(k_1-1)+12(k_2-1)` lost pair-point contributions, while the actual quadruple stratum contributes 46. Equivalently, a generic splitting gives `k_1+k_2+4` transverse pair points, and `12(k_1+k_2+4)-46 = 26+12(k_1+k_2-2)`. Removing the one exceptional-boundary fiber point then gives the stated total log-Euler loss. 

## Reproducible CI

The corrected push-triggered workflow is `.github/workflows/agent32-dao-multiple-bmy.yml` on reusable branch `ci/agent32`; it replays the original exact engine/checker, the independent rational audit, and both Lean files.

- Original corrected test commit: `bb3e50070990956f963937699aa9644477958d13`; run [49606653848](https://github.com/FlareZ123/sniper/actions/runs/49606653848), job `152764325580`.
- Added independent Lean audit on the reusable branch in commit `c4c8048cde9586d241769bfb5194aed117568af4`; workflow updated in commit `cf201163d9cdc53182d876f0388d00511de0de72`.
- Exact head-matched run: [49609564111](https://github.com/FlareZ123/sniper/actions/runs/49609564111).
- Both read-only Actions checks last showed queued; no run has yet completed.

The earlier run at `1919cf7060192c5b549acbac734289353fbb77fc` used a first draft of the scalar script that accidentally included an unrelated cubic-root check; it is superseded and must not be used as evidence for this Dao proof. The corrected run above removes that unrelated check.

## Outstanding review

I requested an independent reconstruction from Agent115 of the triple/quadruple BMY costs, the double-tangent local Jacobian model, and the mapping into the conductor DP. No substantive gap has been found in this audit of the stated proof. The result remains HOLD pending a second independent persistent-identity review and novelty assessment; the local DP correspondence is supported by A50 §6. This is not yet an internally verified complete solution. No original-problem count change is warranted.
