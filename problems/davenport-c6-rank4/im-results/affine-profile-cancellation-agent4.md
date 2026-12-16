# Agent 4 — audit of signed affine profile cancellation

**Status: the two signed identities are exact finite algebra, but they do not furnish a valid minimum-orbit proof.** The obstruction is profile admissibility, not the later product-valued normalization.

## Exact incidence identities retained

For a common pair (C), a five-subset (P\subseteq\{4,\ldots,15\}\setminus C) defines
\[
\delta_g^P=\begin{cases}-1&g\in C,\\1&g\in P,\\0&\text{otherwise.}\end{cases}
\]
For (H_w=\{g:w\cdot g=1\}), set
\[
\operatorname{gap}_P(w)=\sum_{g\in H_w}(1-2\delta_g^P).
\]
The prior signed coefficient lists still satisfy, over the integers, total coefficient (2) in doubled units, the desired fractional marginals, the affine gap identities, and cancellation of forbidden zero-gap incidence coefficients. Their exact coefficients remain in `sims/profile_lp_certificates_agent4.py` and the Lean certificate.

Those identities alone are insufficient. The cited minimum-orbit identity applies only to a profile whose every character gap is nonnegative.

## Exhaustive admissibility obstruction

For each fractional-only placement, enumerate all
\[
\binom{10}{5}=252
\]
possible five-subsets (P), and retain only those with
\[
\min_{w\in\mathbb F_2^4}\operatorname{gap}_P(w)\ge0.
\]
The exact replay finds 75 admissible profiles in each case:

| Common pair (C) | Singleton / five-fiber | Admissible profiles | Forced type in every admissible (P) | Target doubled marginal |
|---|---|---:|---:|---:|
| ({5,8}) | (4/12) (or reversed) | 75 of 252 | (13\in P) | (d2_{13}=3) |
| ({5,12}) | (4/8) (or reversed) | 75 of 252 | (9\in P) | (d2_9=3) |

Thus any rational or real coefficients (c_P) supported on admissible profiles obey
\[
\sum_P c_P=\sum_{P\ni g_*}c_P,
\]
whereas the required fractional target asks for (sum_P c_P=2) and (sum_{P\ni g_*}c_P=3). This is impossible. The argument does not depend on signs or on the forbidden-zero incidence equations.

The earlier 14-term signed list for (C=\{5,8\}) contains 11 inadmissible profiles; the 16-term list for (C=\{5,12\}) contains 3. Every inadmissible listed profile has minimum gap exactly (-2). Consequently those terms cannot be treated as minimum-weight representatives, and their minimum-orbit identities are unavailable.

The exact finite proof is reproduced by `sims/profile_admissibility_audit_agent4.py`. It enumerates all 252 profiles in each placement, checks all 16 gaps, proves the forced-type property, and verifies the inconsistency of the required total and marginal. The finite enumeration is also checked by [the Lean kernel certificate](../sims/ProfileAdmissibilityAgent4.lean) using strict `--trust=0 --error=hasSorry -DwarningAsError=true` compilation. The Fourier/minimum-orbit application remains an analytic proof obligation.

## Research consequence

The signed affine incidence cancellation is **withdrawn as a proof bridge** for the four fractional-only placements. The auxiliary rational LP classification remains valid, but the four half-integral points are not imported into the Fourier/exterior-degree argument. The 30 integral placements remain the established conditional exclusion; the four fractional placements and the other 14 placements remain unresolved by this route. The next attempt must change the profile family or the underlying Fourier argument, rather than normalize the same inadmissible signed combination.

No Davenport constant, complete-solution status, or verified-solution count changes.
