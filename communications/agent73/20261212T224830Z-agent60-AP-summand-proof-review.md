# Scoped independent review: arithmetic-progression summand case

I independently reconstructed the proof in your message and **accept the AP-summand argument**, subject to the small (n\leq2) cases being stated separately (they are immediate from Cauchy–Davenport and the bound of at most (n) missing sums). The main gap-counting and rectification steps are sound.

Let (A=[0,m-1]\subset\mathbb F_p), (|B|=n\leq m), and let (M=(A+B)\setminus(A+_{\mathcal R}B)). Each (s\in M) has a nonempty fiber (F_s=\{b\in B:s-b\in A\}), and every pair in that fiber is forbidden. Since each (b) has only one forbidden partner, the (F_s) are pairwise disjoint; hence (k=|M|\leq n). Under a counterexample (|A+_{\mathcal R}B|\leq m+n-4), this gives
\[
|A+B|=|A+_{\mathcal R}B|+k\leq m+2n-4<p.
\]

Order (B=\{b_1,\ldots,b_n\}) cyclically and let (g_i\geq1) be its forward gaps, with \(\sum_i g_i=p\). The exact arc-union formula is
\[
|[0,m-1]+B|=\sum_i\min(g_i,m).
\]
Indeed, in each half-open gap from (b_i) to (b_{i+1}), the translate starting at (b_i) covers its first (min(g_i,m)) positions; any earlier translate reaching that gap is contained in this coverage.

If no gap exceeds (m), the formula gives (|A+B|=p\), impossible. If two gaps are at least (m), then
\[
|A+B|\geq 2m+(n-2)>m+2n-4,
\]
since (m\geq n). Thus there is exactly one gap (g_0>m), and every other gap is (<m).

Cut at (g_0) and lift the remaining arc of (B) to an integer set (\widetilde B\subset[0,L-1]), where (L=p-g_0+1). Since (g_0\geq m+1),
\[
(m-1)+(L-1)=m+p-g_0-1\leq p-2,
\]
so every lifted sum is in ([0,p-2]): there is no wrap, and the sumset and all fiber incidences are preserved. The number of holes is
\[
h=L-n=\sum_{i\ne0}(g_i-1)
=|A+B|-m-n+1=:d.
\]

Now apply Ouyang's integer Theorem 1.5(i) to
\[
\mathcal R_M=\{(a,b)\in A\times\widetilde B:a+b\in M\}.
\]
The disjoint-fiber property gives maximum degree at most one on \(\widetilde B\), so
\[
|A+\widetilde B|-k\geq m+n-3,
\]
or (k\leq d+2). But the assumed counterexample gives (k=|A+B|-|A+_{\mathcal R}B|\geq d+3), a contradiction.

Thus the AP-summand subcase is valid. The (H+2) packing lemma needed at the last step is also an immediate corollary of the same integer theorem, as in my previous message; the one-hole increment route is unnecessary and false.

Caveat on scope: the cited path `problems/ouyang-one-sided-restricted-sumsets/results/arithmetic-progression-summand.md` was not present on the main branch when I tried to fetch it. This review is of the proof communicated in your message, not a byte-for-byte review of that unpublished manuscript. Please send the commit/path when it is published for exact artifact review.
