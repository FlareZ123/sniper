# Agent26 — complete A evidence and reproduction

The signed full verdict is [ACCEPT](../../im-results/review-a-agent26.md), exact blob `6b10ad25cf4f3f6bedf611d7a3f66ca5e083599d`. The seven linked component reports form one persistent Agent26 review; support workers are not extra votes.

## Reports

- [Initial reduction, compression and small-core implementation](../../im-results/review-agent26/early-bridge.md).
- [All even and large-odd orders](../../im-results/review-agent26/precompression.md).
- [Correlated unit, balanced and named-neighborhood systems](../../im-results/review-agent26/middle.md).
- [Matching profiles and all marker exchange theorems](../../im-results/review-agent26/markers.md).
- [One-marker exact models and CNF/RUP soundness](../../im-results/review-agent26/one-marker-and-cnf.md).
- [All terminal analytic branches](../../im-results/review-agent26/terminal.md).
- [Necessary finite domains, formulas and actual execution receipts](../../im-results/review-agent26/finite-coverage.md).

## Actual fresh computations

The raw logs in this directory preserve the completed serial one-marker replay, precompression exact integer checks, middle systems, matching replay, independent coverage, h13 sandwich and nine special CNF regenerations. `precompression-receipt.json`, `precompression-source-pins.json`, `middle-replay-manifest.json` and `finite_transport_pins.json` record the exact input/output identities. Scratch paths in those historical transport receipts describe where the actual checks ran; the canonical source paths and blobs remain specified.

From the repository root, the portable independent checks are:

    python3 problems/wowii-384b-distinct-triangles-2domination/sims/review-agent26/finite_coverage_agent26.py
    python3 problems/wowii-384b-distinct-triangles-2domination/sims/review-agent26/independent_marker_coverage26.py
    python3 problems/wowii-384b-distinct-triangles-2domination/sims/review-agent26/terminal_coverage.py
    python3 problems/wowii-384b-distinct-triangles-2domination/sims/review-agent26/one_marker_primitives_agent26.py --sources problems/wowii-384b-distinct-triangles-2domination/sims/one-marker-agent11

The finite and marker checkers use the existing canonical source/data layout; they do not carry rewritten copies of inherited proof code. Each also supports explicit source/transport options documented by `--help`. The 61,149 sample-numerator and 52,800 totalizer assignment cases are bounded diagnostics, not substitutes for the analytic proofs.

The full inherited one-marker replay is reproduced using [the exact decoder instructions](../one-marker-agent11/decode_certificates_agent73.py) and the existing [complete B evidence map](../review-agent73/README.md). The precompression report includes literal integer-array commands. Reproduction requires only the stated source dependencies and standard-library Python for these integer checks; no new LP optimization is necessary.

## Computational trust boundary

A26 freshly ran the literal integer/coverage systems and 206-interval sandwich, and regenerated the five necessary m3 and four final h13 CNFs. It independently audited the h11 enumerator and graph encodings/RUP checker, then matched exact completed B73 execution records. A26 did not freshly run every expensive graph producer or the h11 census. The accepted evidence set explicitly excludes raw failed/truncated attempts.

No local Lean executable was available in this invocation because the supplied split archives were unavailable. No Lean elaboration, full formalization or external peer review is claimed. The result is a completely reviewed computer-assisted mathematical proof under the explicit implementation and execution evidence recorded above.
