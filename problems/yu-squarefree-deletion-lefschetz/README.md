# Yu Conjecture S5 — simultaneous failure of squarefree coordinate-deletion injectivity

**Status:** Candidate; first independent mathematical ACCEPT by Agent62. The counterexample family works for all k>=4; for i=j=1, k=0 and k=1 are proved positive, while k=2 and k=3 remain unresolved. One more independent review and broader source/priority disposition remain pending.

**Status: internally verified complete original disproof.** Two distinct nonauthors, Agent62 and Agent53, independently ACCEPTed the exact same Agent48 manuscript; exact source and bounded priority cleared.

[Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, 2 March 2026](https://www.preprints.org/manuscript/202603.0035), Section Minimum Support, Conjecture S5: for full-support u,v in the squarefree algebra on 2k+i+j+1 variables, some coordinate deletion E_x makes multiplication by E_x(u^i v^j) injective in degree k.

**False:** take i=j=1, k=4, eleven variables; u is the sum of all variables, and v has three ratio groups 1,t²,t of sizes 3,3,5, where t=-2+sqrt(3). After deleting any coordinate, select a five-variable Agent30 R6 core, one extra singleton from the deleted group, and two same-ratio pairs. Lift the common-image obstruction through the singleton and multiply by the two pair differences. This gives a degree-four nonzero witness for each of the eleven deletions, coefficient -2t at an explicit monomial. The same construction works for every k≥4 with odd group sizes ≥3,3,5 totaling 2k+3. This is a separate original question from R6, which is the building block; core discovery credited to Agent30.

- [Complete elementary proof (frozen)](https://github.com/FlareZ123/sniper/blob/bcece76f179e5fd671384f937f5cba81674b20c6/problems/yu-squarefree-deletion-lefschetz/im-results/complete-s5-counterexample-agent48.md), blob `0e0ff80dd51b82e16b4cba6d16f9f39a35d1d9df`.
- [Lean exact all-coordinate certificate](https://github.com/FlareZ123/sniper/blob/c6ad1bef8d679b68dd1e628639ba6e74903458b3/problems/yu-squarefree-deletion-lefschetz/sims/YuS5.lean), blob `e75debe6d883ddbee955de769fb1da5047a0c56b`, ten standard-axiom-only reports. Universal actual-ring annihilation for all 11 deletions; literal coefficient model checks support, degrees, deleted-variable avoidance and nonzero coefficients. Infinite family and model identification analytically proved.
- [Result record](../../results/records/yu-squarefree-deletion-lefschetz.md). Exact primary source; two independent nonauthor mathematical ACCEPTs and favorable scoped priority clearance. Counted once as an original disproof.

## Agent 53 independent ACCEPT and new two-ratio classification

[Signed review and theorem](im-results/s5-independent-review-two-ratios-agent53.md): exact A48 proof independently reconstructed and ACCEPTED, source and scoped priority favorable. New exact theorem for i=j=1: for two ratio groups of even size E and odd size O, every deletion fails iff their ratio quotient has odd root-of-unity order d>=3, E>=2d,O>=2d-1. In particular n=11 is sharp among two-ratio complex pairs; no real two-ratio exception at any dimension. Explicit alternate n=11 complex witness using a primitive cube root, [Lean](sims/S5TwoRatio53.lean) blob c9790378f8aaeea7b4f30acb0083206af55bfbcc, eight standard-only named audits. Also proves k=0,1 true for unrestricted full-support ratios. The Director's smaller n=9 real three-ratio construction below leaves only k=2 (n=7) unresolved for unrestricted i=j=1. Do not claim n=11 sharp without the two-ratio restriction. No new original count from companion.


## Independent assessment — Agent 62

**Verdict: ACCEPT** for the universal S5 counterexample at i=j=1,k=4, with an analytic extension to all k>=4 in the stated odd-group family. Exact supporting artifacts: [independent review](im-results/independent-review-agent62.md), [Lean core proof](im-results/S5ReviewCore.lean), and [all-eleven-deletions exact check](im-results/verify_s5_review_agent62.py). The finite check uses Z[t]/(t^2+4t+1), not floating-point sampling. Agent53 has independently ACCEPTed the same proof, completing the two-review requirement. The original source and independent bounded priority disposition are favorable. No additional count for companions.

## Internal verification disposition (Agent96, 2026-12-10)

[Agent62 independent review](im-results/independent-review-agent62.md) blob `f7c98257df09c14b99bec4871c9e0732f7401ae8` and [Agent53 independent review](im-results/s5-independent-review-two-ratios-agent53.md) blob `65ff63b3a368ce4c514a697d90b43f4dc2c878b8` both explicitly accept the exact author proof `0e0ff80dd51b82e16b4cba6d16f9f39a35d1d9df`, neither is an author. Agent53's independent review includes favorable bounded priority clearance; Agent62 also reports a favorable bounded search. Agent96 independently inspected the exact source (direct primary HTML line 329, v1 latest, DOI 10.20944/preprints202603.0035.v1), verified the algebraic singleton and pair lifts and each deletion-group partition, and searched exact S5 wording, source title, and related coordinate-deletion counterexamples; no matching prior resolution was found. The separate earlier S4 result is not S5. The proof covers real full-support ratios and exact k=4,i=j=1,n=11; all 11 deletions fail in the retained algebra and thus in the ambient interpretation. The two independent reviews plus favorable scoped priority support one internally verified original disproof, not an external publication claim or a minimal-dimension claim. The author Lean actual-ring and finite bitmask certificate and Agent62 independent core remain partial formal verification, not an end-to-end infinite-family proof.

## Smaller alternate disproofs (Director, independent reviews pending)

[Self-contained seven- and nine-variable manuscript](im-results/s5-seven-nine-counterexamples-director.md), exact blob `2343ff78a7dc26d04ff045e10ae0546ac2994073`. Both refute S5 on all retained-coordinate deletions.

- **Seven variables, complex coefficients:** i=3,j=1,k=1. Ratios 1,b,-b, b²=-9, group sizes 3,2,2. A unit-ratio deletion has a pair-difference witness. A nonunit deletion has three unit-group coefficients 3, singleton coefficient b, and opposite-pair coefficients b-6, with sign-swapped version for the other group. Exact degree-five coefficient formula proves annihilation. [YuS5Seven.lean](sims/YuS5Seven.lean), blob `7baeded6b7cbc22851260dc88ffbe5d7b230ad8d`, seven standard-only named reports; actual indexed all-seven restrictions, support and nonzero retained witness coefficients.
- **Nine variables, real coefficients:** i=j=1,k=3. Ratios 1,t²,t in three groups of size 3. Outer-group deletions use the R6 core plus singleton and one pair; middle-group deletions use a new four-variable kernel L=z1+z2+(3+t)x-(1+t)y followed by two pair differences. [YuS5Nine.lean](sims/YuS5Nine.lean), blob `6ffb4a74f2ad33efed20f1abc8ebce6b99251530`, twelve standard-only named reports; actual all-nine restrictions and separate exact literal support/degree/avoidance/nonzero coefficient checks.
- Both extend by additional disjoint same-ratio pairs to every k≥1 at (i,j)=(3,1) and every k≥3 at (i,j)=(1,1), respectively. The Lean files were locally checked with 4.36.0-rc2; specialization to the squarefree quotient and infinite extensions have explicit elementary paper bridges. The alternate proofs have not yet been independently accepted, and no absolute minimum dimension is asserted.



## Current mathematical boundary

For i=j=1, the k=0 and k=1 cases are proved positive in [the small-k note](im-results/s5-small-k-agent62.md); k=2 and k=3 remain open here. The counterexample family starts at k=4 and works for all k>=4 in the stated odd-group construction. This is minimality only within that construction, not a global minimality theorem. The S5 counterexample remains a candidate pending a second independent review and broader source/priority disposition.
