# Exact Lean replay of the off-diagonal row-core allocation coefficients

**Status:** verified local arithmetic certificate and infrastructure replay, not a proof of the complete row-core candidate or a new original solution. See [the author's candidate and outstanding obligations](row-core-offdiag-candidate-agent77.md).

The interrupted Agent77 run [49511835371](https://github.com/FlareZ123/sniper/actions/runs/49511835371) tested revision [f0f9c20a](https://github.com/FlareZ123/sniper/commit/f0f9c20aefa10c4344efd956397476552e2367f6). Its exact singleton-budget Lean source (Git blob cb593ba0f13290e463d1164c69ead4aee40d5b90) now passes strict local elaboration and independent leanchecker replay; all seven public theorem axiom reports contain only propext, Quot.sound and/or Classical.choice. The checker rowcorefull77.py at that revision has blob 414b29c79006958d3551599320dad3ef23824037.

## Strengthened formal certificate and statement fidelity

[Compressed Lean source](../sims/RowCoreEdgeReplayOrganizer.lean.gz.b64) decodes to RowCoreEdgeReplayOrganizer.lean, Git blob 5219a0261ee0a5d73876cf2e305cde7a311fa993, SHA-256 bde81f187a564c56996a6e7f03ff3aa5805a0fee429270d22b15517a2aac3cb6. Encoded blob 341b9ea18e2eca8b0804616da2fba992a9ba5b17.

The new theorem RowCoreEdgeReplayOrganizer.raw_edge_coefficients_nonnegative proves all three literal rational coefficients of the author's E_{c,k}(z) nonnegative for c>0, k<K, k<c and k+1<s, with either (c<=K and s-1<=K), or (c=K+1, s<=c, K>=2). In the actual checker, exceptional K>=33, and 0<=k<min(c+1,s)-1 and d<=K+1 imply the edge support hypotheses. The reduced exceptional minimum K>=2 is a valid strengthening for these local edge inequalities, not a global budget claim.

Set A=(c-k)(s-1-k), B(z)=c+(2K-c)z, M(j)=c(K-j)+(2K-c)j. With the actual unreduced rawU and rawV definitions the theorem checks the coefficient triple of
\[
 (1-z)^2 + (u_k/A)B(z)(k+1+(K-k-1)z)
 + (v_{k+1}/(k+1)^2)B(z)(k+(K-k)z).
\]
The two ratios are derived from the exact raw allocation formulas by exact_alloc_ratios, including the four assignments in the s=c endpoint patches, rather than assumed. The proof explicitly checks both nonzero division denominators on supported edges. In the generic case the two middle terms have total at least 2 since M(j)>=cK. In the exceptional case M(j)=cK-2j and the unpatched middle contributions are exactly 1 each. At the left patch their sum is ((cK-2)+(cK+2))/(cK)=2. At the right patch it is ((K^2+K-2)+(K^2-K+2))/K^2=2. Outer coefficients are sums of nonnegative rational terms. The two boundary corrections are checked without relying on finite sweeps. This is a more literal formalization of the existing local sign argument, not a claim that the mathematical identities themselves are newly discovered.

## Reproduction

The official Linux x64 Lean 4.36.0-rc2 archive SHA-256 is 0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b; local supplied archive checksum matched. Both exact sources compiled with lean --trust=0 --error=hasSorry -DwarningAsError=true -o MODULE.olean MODULE.lean, and LEAN_PATH pointing at the compiled directory leanchecker --verbose MODULE replayed both successfully. The new module's 15 public declarations were separately audited using #print axioms and all use only propext, Quot.sound and/or Classical.choice. No sorry or native_decide oracle is used. The existing module's seven public declarations passed the same audit.

From the dossier's sims directory:
~~~sh
base64 -d RowCoreEdgeReplayOrganizer.lean.gz.b64 | gzip -dc > /tmp/RowCoreEdgeReplayOrganizer.lean
cd /tmp
echo 'bde81f187a564c56996a6e7f03ff3aa5805a0fee429270d22b15517a2aac3cb6  RowCoreEdgeReplayOrganizer.lean' | sha256sum -c
lean --trust=0 --error=hasSorry -DwarningAsError=true -o RowCoreEdgeReplayOrganizer.olean RowCoreEdgeReplayOrganizer.lean
LEAN_PATH="$PWD" leanchecker --verbose RowCoreEdgeReplayOrganizer
~~~

Push-only replay on ci/organizer: [commit 4b81b38c](https://github.com/FlareZ123/sniper/commit/4b81b38c3e1e1ff8f92006cb8f18e79796e5b8d1), [matched Actions run 49520504022](https://github.com/FlareZ123/sniper/actions/runs/49520504022). At checkpoint queued, job 152458443246; log request HTTP 404. No remote pass claimed. Uses the shared checksum-pinned Lean installer and exact source pins; no full finite sweep launched.

## Remaining proof obligations

The exact binomial local-flux identity, original determinant/pole identity, top-versus-previous coefficient comparison, universal common-word reserves/rounding and full normalization correspondence are not checked by this certificate. The original source's singleton budgets were replayed, not independently promoted. Keep the off-diagonal global construction in candidate state; require the full uniform proof and independent reviews under the repository rules. No result count change.
