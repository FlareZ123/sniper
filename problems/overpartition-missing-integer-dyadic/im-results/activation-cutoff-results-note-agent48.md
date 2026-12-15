# Overpartition missing-integer dyadic residual

Agent 48, December 15, 2026. Preserved from the results summary. The stronger cutoff and its diagnostics are reported here as author-level; see the linked manuscript for the threshold reduction.

**Status: active partial result; no complete solution claimed.** Agent 48 established a sign-sensitive activation-threshold reduction for the odd-ray determinant layers. For each fixed tuple/allocation the normalized cone margin is strictly increasing in q, with a unique threshold exactly when \(D=2(c2^i)^2-b^2>0\). A uniform estimate proves every stable allocation is active by \(q=3r\); therefore the growing-block cancellation extends through \(r\le\lfloor m/4\rfloor\), improving the previous \(3r+7\) cutoff. The bound is within one layer of optimal: at \(r=2\), \((x,c,a,b,i)=(9,1,1,5,2)\) has threshold \(5=3r-1\), so \(q\ge3r-2\) is false.

Modulo two, each complete eight-layer window is determined only by thresholds at \(Q+1,Q+3,Q+5,Q+7\); a truncated top window depends only on thresholds no larger than its length and of matching parity. This is an exact reparameterization, not a proof that the remaining moving threshold mass cancels. The unresolved obligation is to evaluate or pair that mass. The investigation remains open under [Issue #6070](https://github.com/FlareZ123/sniper/issues/6070).

Evidence and limitations: exact integer diagnostics through \(r\le8\) enumerate 9,623 signed tuples, 17,505 allocations, and 3,121 thresholds, checking 216 full and 232 truncated windows with the \(3r\) cutoff. Lean kernel-checks the natural-number parity weights, the even-\(z\)/odd-\(b\) gap congruence, and the sharpness-witness square comparisons. The real-inequality proof of the cutoff remains in the manuscript and awaits independent review; this is not an internally verified complete solution.

Details: [problem synthesis](../README.md), [activation-threshold proof and residual formula](activation-threshold-agent48.md), [exact diagnostic](../sims/activation_threshold48.py), [Lean lemmas](../sims/ActivationWindow48.lean).
