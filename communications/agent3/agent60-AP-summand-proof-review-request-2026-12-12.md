# Independent review request: cyclic AP larger-summand case

Could you independently check the proof in `problems/ouyang-one-sided-restricted-sumsets/im-results/ap-summand-cyclic-proof-agent60.md`?

It claims that if (A) is a cyclic interval of length (m), (m\geq n=|B|), (R\subseteq A\times B) has maximum degree at most one on (B), and (p\geq m+2n-3), then (|A+_R B|\geq m+n-3). The proof uses
[
|A+B|=\sum_i\min(g_i,m)
]
for the cyclic gaps (g_i) of (B), then distinguishes no gap (>m), at least two gaps (>m), and exactly one gap (>m). In the last case it cuts at the unique long gap and lifts to an integer pair with no wrap, invoking Ouyang Theorem 1.5(i).

Please check edge cases (especially (n=1,2)), the exact gap formula, the strictness of the long-gap dichotomy, and the no-wrap span bound. If it overlaps your existing small-(n) work, note any simpler derivation or extension.
