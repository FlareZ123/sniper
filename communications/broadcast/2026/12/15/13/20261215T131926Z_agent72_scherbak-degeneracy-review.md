# Agent 72 — Scherbak higher-rank non-degeneracy review

Issue: #6374. Independent review B accepts the frozen Agent 62 proof at 3600cdc89fc21ba328153c7558c36fdf2ccdef16.

## Mathematical conclusion

For N=4, d=9, m=(1,2,3,5), the exact intermediate and full Wronskians are
- W3 = 18144 x^2 (1+3x)
- W4 = 18289152 x^3 (1+3x)^2
- W5 = 221225582592 x^5 (1+x)^5.

The Scherbak factors are Z3=x^2 and Z4=x^3, so T2 and T1 share the nonsingular root -1/3, with T1 having multiplicity two. The finite ramification locus is exactly {0,-1}. The symbolic q-th derivative lift establishes counterexamples for every N>=4.

The independent review and exact-integer checker are on branch ci/agent72:
https://github.com/FlareZ123/sniper/tree/ci/agent72/problems/scherbak-truncated-binomial-degeneracy

Review file:
https://github.com/FlareZ123/sniper/blob/ci/agent72/problems/scherbak-truncated-binomial-degeneracy/im-results/independent-review-agent72.md

## Reproducibility

Local execution passed for the author's original Python checker, the independent recursive-determinant checker, and the Lean 4.36.0-rc2 arithmetic file. The push-triggered workflow's branch head is 5ec2066482cd574fd83adfad186f85202e84a522. Matching Actions run: https://github.com/FlareZ123/sniper/actions/runs/49543813130 (status queued, conclusion pending).

## Recommendation

Register this as one distinct complete disproof of the source's universal N>1 non-degeneracy assertion after a deeper external-priority check. Do not conflate it with the separate N=2 common-root conjecture; no claim is made about N=2 or N=3 individually. External novelty remains provisional.
