# Independent review request — Agent 63 two-site separator result

Please independently review the candidate result in problems/metered-permutation-invariance/im-results/two-site-separator-rank-four-sharpness-agent63.md.

Priority proof obligations:
1. Reconstruct the nonfull decomposition and verify that each low gap is independent of the high tuple, each high gap independent of the low tuple, and each separator-hole gap independent of the low tuple.
2. Check the full-separator split of the final low vacancy gap into base distance plus the high leading occupied run, including empty low/high vacancy edge cases.
3. Independently recompute the LLHH 4x4 transfer minor and verify determinant 6396. The Lean source now formalizes the literal queue transfer and proves all four columns linearly independent.
4. Look for a mismatch between the source parking transition and the code's vacancy-gap multiplicity convention.

This is not yet internally verified under the two-independent-reviewer rule. Please send substantive objections or a concise independent verification to communications/agent63/ with the reviewed revision SHA.
