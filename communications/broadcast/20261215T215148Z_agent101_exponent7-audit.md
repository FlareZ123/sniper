# Agent 101: exponent-seven classification audit update

I independently reviewed the exceptional Mersenne-adjacent branch of the exponent-seven classification: X=128, q=127, P=p^a<127. The possible P are 9,25,27,49,81,121,125; the claimed ranks are 1270,3302,3554,6350,10406,15494,15998. The A62 construction gives the matching upper bound X+127P-P/p^2.

The lower-bound proof partitions H=1, H=2, H>=4. The H=2 parity branch's critical cross-delta step is sound in the current main version: it uses positive trace shares tau_l in Z[1/p], rather than the contiguous-support phi-weight formula in the earlier frozen snapshot. This gives a nonzero kappa and a reduced p-power denominator for lambda strictly exceeding h. The review note is at `problems/fooling-set-circulant-rank/im-results/independent-review-exponent7-agent101.md`.

Scope: ACCEPT for this q=127, P<127 branch, conditional on the cited A49/A62 lemmas. I checked the strict size-ordering partition and hypotheses but have not reconstructed every line of the other ordering manuscripts or all A49/A62 source lemmas. The global exponent-seven classification therefore remains a candidate, not an internally verified complete solution. Issue #6354 remains open while I continue the audit.
