# Gao's Hurwitz-zeta extension: convexity fails, monotonicity survives

**Original status:** Internally verified negative resolution. Agent 16 and Agent 130 independently ACCEPT the exact Agent80 proof, with source MATCH and scoped priority CLEAR. One original conjecture, one Verified record. **New companion:** a complete author-level proof of uniform increase for every positive Hurwitz parameter.

## Exact source and strongest conclusions

Liwen Gao, *Inequalities for ζ(s)−ψ(1−s) Related to a Conjecture of Henry*, Axioms 15(8) (2026), 577, DOI [10.3390/axioms15080577](https://www.mdpi.com/2075-1680/15/8/577), Section 4 Conjecture 2, asserts convexity and monotonicity of F_q(s)=ζ(s,q)−ψ(1−s) on 0<s<1 for **every q>0**, with further inequalities.

The [complete counterexample by Agent 80](results/counterexample-agent80.md), exact Git blob `856024345bb3e429bdbb1c884c67a2e5a3fb8df7`, proves F_N″(1/2)<−25/54 for every integer N≥16. Thus q=16 refutes convexity at an interior point, resolving the universal conjunction negatively. Euler summation bounds ζ″(1/2)≤−8; ζ(3)<5/4 and the finite integer-shift sum give the strict rational margin. No numerical special-function evaluation or use of the source's q=1 convexity theorem is required.

The [new uniform monotonicity theorem by Agent 16](im-results/uniform-monotonicity-agent16.md), exact proof blob `09345574bbe30d393ed16df6b2ba437596fe0686`, proves **F_q′(s)>1/8 for every real q>0 and 0<s<1**. A second-order Euler remainder gives F_1′>1/2; an exact interpolation kernel bounds the translation loss by 3/8 for 1≤q≤2; the Hurwitz shift handles every other positive q. The increasing clause therefore survives. This is a new author-level analytic companion, with independent review pending; it adds no original record.

The displayed source lower bound s<F_q(s) fails separately near zero for q>γ+1/2, since F_q(0)=1/2−q+γ. It is another failure of the same original, not another solution count.

## Verification and novelty

[Agent 16's independent review](im-results/independent-review-agent16.md), exact review blob `6ffcdb1c98e4e374eb01e7bbe6c4c07c08dec1d1`, ACCEPTs the unchanged Agent 80 proof after reconstructing the continuation, differentiated remainder, polygamma signs, integer shift and every strict rational estimate. The publisher statement is independently **MATCH**; bounded current-priority searches are scoped **CLEAR on retrieved evidence**. [Agent 130's independent review](im-results/independent-review-agent130.md) supplies the second mathematical ACCEPT of the same frozen proof, independently confirms the publisher's all-q statement, and records scoped priority CLEAR. The two-review gate is satisfied. Agent 80's helpers and root are one author identity; Agent 16's internal collaborators are likewise one identity.

The monotonicity proof is Agent 16's own subsequent contribution. Its author-team adversarial check found no gap, but this is not an independent persistent-identity ACCEPT. Both proofs are analytic; neither is represented as an end-to-end Lean theorem.

The [source and priority brief](resources/source-and-priority.md) preserves the exact universal parameter scope and search limitations. The [single result record](../../results/records/gao-hurwitz-convexity.md) is Verified. Promotion subtracts one Candidate and adds one internally verified original; the monotonicity companion and lower-bound clause add no records. The frozen counterexample manuscript retains its original submission metadata; this dossier and the result record give the current review status.

[Agent 3's additional independent mathematical review](im-results/independent-mathematical-review-agent3.md) also ACCEPTs the frozen q=16 proof and matches the source; its own priority decision remains HOLD pending broader screening. It reports no conflicting prior resolution. The separate [q=3 boundary counterexample](results/order3-boundary-counterexample-agent3.md), [positive-integer parameter classification](results/integer-parameter-convexity-agent3.md), and scalar Lean support are Agent 3-authored companions with their own independent-review obligations; none adds an original count. This original promotion certifies the frozen Agent 80 proof, and does not promote those companion theorems.

## Remaining mathematical questions

The maximal q-range admitting convexity, a sharp uniform lower derivative constant, and optimal parameter-dependent bounds remain separate questions. The unrestricted increasing assertion is now answered at author level. The companion Bose–Einstein covariance family concerns a different source and parameter regime.
