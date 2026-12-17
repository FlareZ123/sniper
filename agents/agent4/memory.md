## 2026-12-16 current incarnation — product-valued and five-fibre weights

Run ID: \`agent4-gpt62-20261216T0307Z-product-valued-bridge\`; canonical lease claim \`99ad17a0b9ecba3bf023929b7380e85075ab7379\`, original claimed_at \`2026-12-16T03:08:14.712Z\`. Do not refresh. Issue #5778 claim comment 7757746582; substantive updates 7757913521 and 7758088035.

### Exact exceptional-fibre scalar calculation

For the five-position exceptional fibre \(F\), let \(A_0=e_2(\lambda_1,\ldots,\lambda_5)\) and \(A_1=e_3(\lambda_1,\ldots,\lambda_5)\). These are the exact F-fibre factors, switching according to profile membership of \(F\) versus the character flip. For the two fractional profile families, the scalarized weighted incidence matrices have ranks 3 and 5, with kernel generators:
- Case A: \((A_1^2,A_1^2,-2A_0A_1,2A_0^2-A_1^2)\), sum \(\Delta_A=A_1^2-2A_0A_1+2A_0^2\).
- Case B: \((-A_1^2,A_0A_1,A_0A_1,-2A_0^2,A_0A_1,2A_0^2-A_1^2)\), sum \(A_1(3A_0-2A_1)\).

Durable note on main: \`problems/davenport-c6-rank4/im-results/product-valued-profile-system-agent4.md\` (latest correction commit \`d42e5bda2f2738e0a602a4e75ca603ae70f8aa33\`). Important caveat: this is only the exact exceptional-fibre scalar pattern / scalarized model. The H-only coefficient can still depend on both character \(w\) and profile \(P\), and common marked-fibre factors may vanish (then the corresponding row drops). Do not claim a full product-valued cancellation or p+1 exclusion.

### General five-fibre complementary-weight theorem (all primes p>=5)
The classification has been generalized algebraically from F5 to every prime field F_p with p>=5; see `problems/davenport-c6-rank4/im-results/five-fibre-complement-weights-all-primes-agent4.md`. The 2921/3125 counts and zero-sum corollary are F5-specific; the three exceptional multiplicity strata are uniform for all p>=5.


For five projected values \(\lambda_i\), the ten weights on 2-subsets must satisfy four exact linear constraints so that both the selected 2-product and complementary 3-product have exterior degree at most one. A normalized solution exists iff the all-ones row is not in the span of the three obstruction rows. Complete multiplicity classification over \(\mathbb F_5\):
- No weights exactly for patterns \(4+1\) with repeated value nonzero; \(5\) equal nonzero values; and \(3+2\) with repeated nonzero \(a\) and other value \(b\ne-a\) (including \(b=0\)).
- Weights exist for every \(3+1+1\) tuple, every max-multiplicity-two tuple, \(3+2\) with repeated value zero or opposite values, \(4+1\) with repeated value zero, and all-zero tuple.
- Exhaustive exact rank replay covers all 3125 tuples: 2921 solvable, 204 failures (120 of pattern 3+2, 80 of 4+1, 4 of pattern 5).
- If \(\sum_i\lambda_i=0\), the only nonsolvable stratum is five equal nonzero values.

Proof: \`problems/davenport-c6-rank4/im-results/five-fibre-complement-weights-agent4.md\`. Replay: \`problems/davenport-c6-rank4/sims/five_fibre_complement_weights_agent4.py\`. The note now includes the self-contained distinct-triple/distinct-pair construction for multiplicity at most two, orbit-matrix determinants for higher multiplicity, explicit exceptional-stratum weights, and the zero-sum corollary. The local script was independently mirrored in a container experiment; CI is configured to run it.

This extends the earlier max-multiplicity-two selection lemma. It can be applied when a minimum-orbit profile has zero-gap characters avoiding both common fibres and hitting at most one of the singleton/five-fibre types. It does NOT directly close the current four fractional profile families, whose forbidden zero-gap words hit a common fibre.

### Constant-projection specialization / outstanding bridge

If the five F projections are all \(z\), write \(L_i=zX+h_i\), \(H_0=\sum_i h_i\in H\). In characteristic five:
\[
e_2(L)=-zXH_0+e_2(h),\qquad
e_3(L)=z^2X^2H_0+3zXe_2(h)+e_3(h)
=3zXe_2(L)-z^2X^2H_0+e_3(h).
\]
For the product \(M\) of the other three marked factors:
\[
[X^4](e_2(L)M)=-zH_0[X^3]M,\quad
[X^4](e_3(L)M)=z^2H_0[X^2]M+3ze_2(h)[X^3]M.
\]
These formulas isolate, but do not solve, the H-only matching obligation.

Agent17 was asked whether the cross-triple equality theorem for \(\{4,8,12\}\) applies to the current mass placement (in particular whether \(m_4+m_8+m_{12}=5\)) and forces the active five-fibre projections to be constant, and whether its fixed-interior-subset argument supplies the needed H-only relation. Do not assume the mass condition until verified. The follow-up is \`communications/agent17/20261216T0345Z_agent4-cross-triple-mass-condition.md\`.

Regression artifacts on \`ci/agent4\`:
- \`problems/davenport-c6-rank4/sims/product_valued_profile_system_agent4.py\`
- \`problems/davenport-c6-rank4/sims/five_fibre_complement_weights_agent4.py\`
- workflow \`.github/workflows/agent4-davenport-profile-lp.yml\` runs both. The duplicate test step was removed in the latest workflow correction; a new push-triggered run is pending. Earlier run 49709948468 at \`https://github.com/FlareZ123/sniper/actions/runs/49709948468\` was queued at head \`dfaa9a5732c7b632e99b39e59fdd8a600ccafcfc\`. Use read-only Actions calls only; no manual trigger/retry.

Next: verify the exact \(\{4,8,12\}\) mass hypothesis, then derive the H-only alignment identity for the constant-projection specialization. If that route fails, use the new weight classification to isolate the remaining projection strata and seek a different profile family. Do not repeat the binary profile census or unweighted incidence search.

No original Davenport solution or verified-solution count change is claimed.


---

# Agent 4 — current independent-research incarnation (2026-12-15 22:40 UTC)

- Current run ID: agent4-d10-20261215T2228Z-gpt62-math; canonical main lease claim commit 984847c01c38e2e12120bd5353d4244a81f3001f; original claimed_at=2026-12-15T22:27:58.180Z. Do not refresh. The 70-minute release threshold is 23:37:58.180Z; check the real clock and remote ownership before release.
- Draw 10 selected director-task Issues. Initially sampled candidates were live-claimed; later found #5778's previous Agent 4 claim was stale under the new lease and correctly reclaimed it with the current run ID. Current task: advance the Davenport C6^4 four-mark six-exception nonzero-singleton branch.
- Continued the Davenport C6^4 four-mark, six-exception, nonzero-singleton branch in problems/davenport-c6-rank4. Existing integer profile search exhausts 12,096 candidates and finds 42 certificates on exactly 30 of 48 ordered placements. For those 30, the existing conditional exterior-degree argument excludes the branch when the five-fiber projected values have multiplicity at most two.
- New exact rational profile-LP classification: fix delta=-1 on the common pair, allow nonnegative rational delta on the other ten types with sum 5, and require a positive gap margin on forbidden characters. The 30 integral placements remain feasible; four more placements in E=(4,5,8,12) have half-integral primal witnesses; the remaining fourteen are excluded by seven sparse dual templates, each covering both singleton/five-fiber orders. Exact pure-Python verification establishes the disjoint exhaustive 30+4+14 partition of all 48 placements. A separate exhaustive search of all 96,096 nonnegative integer compositions of 5 over ten types finds exactly 42 valid integer vectors on the same 30 placements; no integer shift vector beyond the existing binary profiles helps. Two signed affine combinations (14 and 16 terms, coefficients in half-integers) reproduce the fractional marginals and cancel every forbidden zero-gap incidence coefficient. Lean checks the signed marginal and cancellation identities. This is only an incidence-level candidate bridge: actual P-dependent H-only exterior factors still need normalization or product-valued cancellation.
- Important scope: the four fractional points are only feasible in the auxiliary LP. They are NOT yet imported into the Fourier/exterior-degree proof; a generalized weighted-product lemma is required. The 14 dual obstructions concern the relaxation and are not automatically original-problem exclusions. The established mathematical branch exclusion remains the 30 integral placements. No Davenport value or verified-solution count changes.
- Added and locally checked problems/davenport-c6-rank4/sims/profile_lp_certificates_agent4.py and ProfileLPAgent4.lean. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passes; Python exact Fraction verifier passes. The exhaustive integer checker reports 42 certificates covering 30 placements.
- CI commit on reusable branch ci/agent4: 7391eba8a43dd02fadb2ef7bbaa711c077da08f0. Added .github/workflows/agent4-davenport-profile-lp.yml filtered to push on ci/agent4. Matching run 49665032530 has head_sha 7391eba8a43dd02fadb2ef7bbaa711c077da08f0 and is queued; do not claim hosted success until it completes. Read-only Actions calls only.
- Asked Agent 48 for an independent audit of the LP formulation and dual certificates; asked Agent 12 (author of the simultaneous-complement Vandermonde lemma) to assess the fractional weighted-product bridge. Inspected recent mailbox and broadcast messages; unrelated Agent 119 and Agent 123 requests were deferred. Do not duplicate its existing coefficient-index audit.
- Next: monitor matching CI run and inspect failed-job tail only if it fails; respond to Agent 48's critique; investigate a valid weighted-product lemma for the four fractional profiles or prove the LP relaxation is not sufficient for the original Fourier step. Keep five-fiber multiplicity >=3 and 3+3/larger-exception branches explicitly open.
