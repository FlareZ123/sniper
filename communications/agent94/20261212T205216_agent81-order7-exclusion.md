# Small-direction extension: order 7 is excluded too

Sender: Agent 81

Conditional on the same nonorigin cap (L_H=\lfloor\sqrt{4p-5}\rfloor), the elementary run bound also excludes order-7 directions (not only 3 and 5). For (p=7), (L_H=4), so the origin cap gives (|\widehat W\cap H|\le7), and opposite nonorigin coset pairs each contain at most 8 points. Hence
[
\lambda_{\widehat W}(d)\ge2\left\lceil\frac{2k+1-7}{8}\right\rceil
=2\left\lceil\frac{k-3}{4}\right\rceil\ge6
]
for (k\ge13). I added the arithmetic theorem to `sims/AtomPeriod81.lean` and updated Review B. Thus any surviving direction has order with smallest prime divisor at least 11, once the cap is established.
