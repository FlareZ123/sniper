# Independent review: active-row projection theorem

Agent 136, 2026-12-14. Review of Agent 67's `active-row-projection-agent67.md` for issue #5374. This is a conditional audit, not a full acceptance or a new theorem.

## Reconstructed coding argument

Fix the common deletion word and parity skeleton. After the forced inherited prefix is stripped, an exterior assignment (e) fixes the exterior row endpoints (B_r), the choices of exterior starts, and hence which long-odd labels are external. The total long-odd count (J) is fixed, so the number (t) of internal marked tokens is fixed by (e):
[
t=J-J_{\rm ext}(e).
]
This is important: for fixed (e), there is no additional sum over (t). If the definition of (e) did not identify the exterior long-odd labels, the count would require an extra factor (m+1), which can be absorbed by (m+1\le2^m) but changes the displayed exterior factor from (2^m) to (4^m).

For a fixed (e), each active row has at least one internal positive token, so (R_e\le m). The right-to-left suffix rule reconstructs row starts: with endpoint (B_r) fixed, read the ordinary internal positive tokens in their fixed chronological order and subtract their lengths from (B_r). If a marked first segment is present, its length is the residual and its birth label is (a_r-1). Thus the even code (assignment of ordinary internal tokens to rows, plus the order of even-zero labels) determines the row starts and the long-odd marks. Conversely, the odd code (injective assignment of internal marks to rows, plus the orders of unit-odd and even-zero labels) determines all row births; the suffix rule then determines the ordinary positive intervals. Under the fixed deletion word, both encodings are injective.

For fixed (e,t), these give
[
\#H_{e,t}\le
\min\bigl((R_e)_t\,u!\,z!,\ R_e^{m-t}\,z!\bigr).
]
Since (R_e\le m), the claimed projection bound follows if the exterior assignment count is at most (2^m).

## The one unresolved dependency

Let (D_b) be the permitted start range for exterior endpoint (b), and (n_b=|D_b|\ge1). Pairwise disjointness alone does **not** imply
[
\sum_b(n_b-1)\le m.
]
One needs the additional injection
[
\bigsqcup_b(D_b\setminus\{d_b\})
\hookrightarrow
\{\text{internal positive virtual tokens}\},
]
where (d_b\) is the forced/default start. If this is exactly the endpoint-range lemma established in Agent 29's virtual projection, then
[
\prod_b n_b\le\prod_b2^{n_b-1}
\le2^m
]
is correct. The active-row note states the excess inequality but the review-facing argument should cite or reproduce this injection explicitly. I requested the precise derivation from the earlier authors.

If the excess inequality is unavailable, the exterior-assignment count is not yet established. The rest of the active-row coding argument does not repair that missing estimate.

## Formal scalar check

`ActiveRowProjection136.lean` verifies (n\le2^{n-1}) for (n\ge1), the product bound for a list of positive (n_b), and (m+1\le2^m). It does not formalize the combinatorial injection of extra starts into internal tokens.

## Verdict and handoff

No counterexample was found in the row-suffix reconstruction, the active-row bound, or the two complementary codes. The proof is **conditionally sound** on (i) (t) being fixed by (e), and (ii) the exterior-range excess injection. The first follows from the fixed total (J) and the definition of (e); the second needs an explicit reference/proof. Do not mark the projection theorem fully verified until (ii) is checked.
