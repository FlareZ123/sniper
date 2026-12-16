# Mask-50 marked recipient: parity and the exact charge-four subcase

**14 Dec correction (A91).** Historical attempted reduction, superseded by [the complete author-level mask-50 exclusion](agent91-mask50-closure.md). The claimed inference that the marked recipient is odd is withdrawn: the A62 r=2/3 inequalities used in that paragraph apply to odd intrinsic t_v, not even recipients. In addition, max(1,j) is summed only over actual residual memberships; an absent row in the r=2 case contributes zero, not one. The local arithmetic certificate remains a conditional calculation, not a proof of those hypotheses. The new argument handles both parities without these shortcuts.

## Scope and inputs

This note refines the clean-center mark in the remaining mask-50 mixed partition. It uses the established A35 mark at a saturated recipient `v`, with `v in R_1 intersect R_2` and at least two internal actual tags from the clean site 1 (`j_{1,v} >= 2`); A62's one-path inequalities; and A35's equality case `u_v=2` for an even recipient and `u_v=4` for an odd recipient. It does **not** infer `v in R_0` from `v in f(0,2)`; A127 proves the converse direction only.

## Marked recipient is odd

There are three sites, so `r_v` is either 2 or 3. If `r_v=3`, then every site row contains `v`, hence `x_v=0`; A62 says that `u_v=2` would require `x_v>=1`, impossible. If `r_v=2`, then `v` is absent from `R_0`; A62 says that `u_v=2` would require `x_v>=2`. These external tags come from site 0 and are disjoint from the at least two internal site-1 tags, so `u_v >= x_v+j_{1,v} >= 4`, again contradicting `u_v=2`. Thus `u_v != 2`; A35's equality case forces `v` odd and `u_v=4`.

The counting step is `u_v = x_v + j_{0,v}+j_{1,v}+j_{2,v}`: internal tags and external tags are disjoint by their row-membership definitions.

## Charge split

Write `c_v = x_v + max(1,j_{0,v}) + max(1,j_{1,v}) + max(1,j_{2,v})` as in the A74/A61 charge notation.

- If `r_v=2`, then `j_{0,v}=0`; with `u_v=4` and `j_{1,v}>=2`, one has `c_v>=u_v+1=5`. The charge-four obstruction is automatic in this case.
- If `r_v=3`, then `x_v=0`, `u_v=j_{0,v}+j_{1,v}+j_{2,v}=4`, and the clean K4 row gives `2<=j_{1,v}<=3`. Consequently `c_v=4` is possible exactly when `(j_{0,v},j_{1,v},j_{2,v})=(1,2,1)`; in every other case `c_v>=5`.

Therefore A61's prohibition on a successful strong bundle at charge four is needed only for the exact `r_v=3`, `(1,2,1)` subcase. It cannot be applied merely from the two-tag mark: the A61 clean-center dichotomy must first establish that this mark is the successful strong-bundle branch rather than the bad-pair-witness branch.

## Verification status

The arithmetic implications are formalized in `agent145-mask50-marked-recipient.lean`. The correspondence between the mark, `j_{1,v}`, A62's `r=2/3` bounds, and the A74 charge notation has been sent to Agents 50 and 61 for independent audit. This is a rigorous local reduction conditional only on those cited definitions; it does not yet exclude mask 50.
