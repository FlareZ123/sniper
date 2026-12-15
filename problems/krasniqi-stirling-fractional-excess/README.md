# Krasniqi's sharp asymptotic Stirling fractional excess

**Status:** Complete candidate for the explicit fixed-derivative-order asymptotic limit; independent review and external priority clearance pending. Other source questions have companion progress, not additional complete records.

## Source and target

Valmir Krasniqi, [Noninteger completely monotonic degrees of Stirling remainders and their derivatives](https://arxiv.org/abs/2610.33699), v1 submitted October 24, 2026, [§6 full text](https://arxiv.org/html/2610.33699v1). The second remaining problem asks whether (2n−1)δ_(n,m) converges for each fixed m, and if so to identify the limit. Here δ_(n,m)=d_CM((-1)^m R_n^(m))−(2n+m−2), n≥2,m≥0; R_n is the signed logarithmic Stirling remainder in (1.2). Theorem 1.3 gives lower liminf 3/π and upper limsup 2π²/J where J=∫_0^(2π)(1−cos v)/v dv. A public [Left to Solve listing](https://lefttosolve.com/p/arxiv-2610.33699) reports a December 6 Lean-accepted existence-only statement, with source fidelity still awaiting review; its displayed statement does not identify the limit. Do not claim priority for existence alone. Independent priority review for the explicit constant is required.

## Complete candidate

[Analytic proof](im-results/krasniqi-sharp-fractional-excess.md), exact blob `a60ecb74cd1cc5403c0b87691d5652cd194980f2`: pδ_(n,m)→2π²/J for p=2n−1+m whenever n→∞ and p4^(−n)→0. This proves the fixed-m limit, sharp asymptotic uniform upper constant, and uniform proportional-m regime. Uniform lower positivity of the individual scaled kernel follows from all its compact return zeros and the global logarithmic-slope bound; the first return gives matching negativity for the full weighted sum. [Result record](../../results/records/krasniqi-stirling-fractional-excess.md). No numerical assumption.

## Companion research

- [Exponential crossover theorem](im-results/krasniqi-exponential-crossover.md): for finite r=lim p^(1/(2n)), exact constants from the lcm of divergent-weight denominators and a finite discrete minimization at integer thresholds. In particular p/4^n→τ yields min{(2π²+2τ)/J_(2π),8π²/J_(4π)}.
- [Fixed n, m→∞](im-results/krasniqi-fixed-n.md), [first sharp log exponent](im-results/krasniqi-fixed-n-sharp-log-exponent.md), [second sharp log exponent](im-results/krasniqi-fixed-n-second-log-exponent.md): with s=2n, X=log p, positive constants give c_s X^(−s)(log X)^(−s)(log log X)^(−s−3) ≤ δ ≤ C_s X^(−s)(log X)^(−s)(log log X)^s. Thus δ→0 and the first two logarithmic exponents are exactly s. The leading equivalent and third exponent are open. Arithmetic proof uses recursive small-residue amplification and variable-tolerance simultaneous approximation. 
- Exact low-order real degrees remain open.

## Verification obligations

Two distinct nonauthor reviews of the exact fixed-m proof and independent source/priority decision before promotion. Source HTML gives exact statement and formula; PDF screenshot transport failed. Scoped author search located original, mirrors and the existence-only formalization lead, not an explicit prior coefficient; this is not final novelty clearance. Companion theorems require their own reviews, and no separate original count is asserted.
