# Sharper slope bounds and supporting formalization

This improves the sufficient bounds in [strong-real-slopes-agent45.md](strong-real-slopes-agent45.md), while preserving its exact blob and the original Liu–Xiao proof.

**Theorem.** For real \(\beta\ge1,\gamma>0,d\ge0\), the same definitions and row range as in that manuscript give adjacent interval coefficientwise log-concavity when \(2\gamma\ge\beta-1\), and strong interval coefficientwise log-concavity when \(\gamma\ge\beta-1\).

**Proof.** It suffices to improve the shifted-ratio lemma (1) to the assumption \(c\ge a+(\beta-1)\delta\), where \(a\ge0,\delta\) is a nonnegative integer. Set \(c_0=a+(\beta-1)\delta\), \(N=a+\beta(k+\delta)\). By cancelling the falling products (all denominators positive),
\[
\frac{b_{c_0}(k)}{b_a(k+\delta)}
=\frac{\binom{N-\delta}{k}}{\binom N{k+\delta}}
=\prod_{i=1}^{\delta}\frac{k+i}{a+(\beta-1)\delta+\beta k+i}.
\]
The cross-product difference between consecutive \(k\) for factor \(i\) is \(a+(\beta-1)(\delta-i)\ge0\). Thus every factor is nondecreasing. Multiply by the ordinary nondecreasing ratio \(b_c(k)/b_{c_0}(k)\) proved in the earlier manuscript. The empty product is 1.

Apply the same convolution reflection: its intercept gap \(\gamma(m-n+1)\) is at least \((\beta-1)\delta\) for \(0\le\delta\le m-n\) whenever \(\gamma\ge\beta-1\), or automatically when \(m=n\) and \(\delta=0\). The moving-boundary comparison has intercept gap \(\gamma(m-n+2)\) and shift \(\delta'=m-n+1\), so strong positivity holds under \(\gamma\ge\beta-1\), adjacent under \(2\gamma\ge\beta-1\). All other steps, including reversal and double LC threshold summation, remain unchanged. No necessity is asserted.

## Lean supporting lemmas

[../sims/LiuXiaoCore45.lean](../sims/LiuXiaoCore45.lean) compiles without sorry or warnings using Lean 4.36.0-rc2 with Std only. It proves eight integer-valued abstract lemmas: Pascal recurrence uniqueness; the sharper affine-ratio factor cross-product inequality; nonnegative finite sums; tail coefficient positivity given the ratio hypothesis; reflection range, injectivity, and weight comparison; and the final one-term boundary exchange. This is not a full formalization of the original theorem, formal binomial factorization, real-variable ratio theorem, or arbitrary two-input preservation.

This is an author-level companion; no additional original-solution count.
