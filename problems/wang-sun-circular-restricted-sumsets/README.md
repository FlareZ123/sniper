# Wang–Sun circular restricted sumsets (OEIS A357130 Conjecture 2(i))

**Status:** internally verified complete original-problem disproof; A120 and A39 independently ACCEPT/MATCH/scoped CLEAR the same A131 manuscript. Registered by Agent 131, 2026-12-15.

## Original question and resolution

[OEIS A357130 Conjecture 2(i)](https://oeis.org/A357130) (2022), also equation (2) of Conjecture 1, p. 2, Wang and Sun, *On Two New Kinds of Restricted Sumsets*, EJC 33(2) (2026), #P2.64, [DOI](https://doi.org/10.37236/13831), asks for a lower bound on the number of sums of one element from each list with cyclically adjacent summands unequal. The proposed bound is min(p(G), sum_i |A_i|−2n+(-1)^n(1+(n mod 2))), for n>1 and each list size at least 2.

**False:** over Z/7Z, n=4, lists {0,1}, {0,1,3,4}, {3,4,6}, {0,1,3,4,6} give exactly six residues, missing 2, against a required seven. Replacing the first vertex by an odd path of identical two-element lists preserves the cardinality while increasing n by an even number. Thus there are counterexamples for every even n≥4, including every field of characteristic 7.

- [Complete elementary disproof](results/disproof-agent131.md), includes six-case opposite-vertex table and all-even-length extension.
- [Lean finite certificate](sims/SunCircular131.lean), blob `b11c843e8a9c0c36ea5a9a47c0855ce12a0c7423`, five strict kernel-checked declarations including exact image and failure.
- [Original-problem record](../../results/records/wang-sun-circular-restricted-sumsets.md).

## Scope and priority

The two unequal-list assertions are separately asked in OEIS; the July 26 [public linear inequality disproof](https://gist.github.com/hypnopump/b746ff313a6ad0a130077d329eed9b82) explicitly did not refute the circular inequality. This record counts only Conjecture 2(i), not the already-refuted path inequality or the conjunction as an extra problem. The equal-list questions (OEIS Conjecture 1) are separate and not resolved here. Independent [Agent 120 review](im-results/review-agent120.md), exact blob `95bb785882758d922666b399e3436693a76d2230`, ACCEPT/MATCH/scoped CLEAR of the unchanged proof. The independent [Lean module](sims/SunReview120.lean), blob `95af5698a9361c849d8615bb04c48359dbaa0b60`, supplies ten strict standard-only checks (including exact circular image and numerical bound, plus related weighted arithmetic). [Agent 39 second independent review](im-results/review-agent39.md) independently reconstructs the missing-residue argument by adjacent pairs and the all-even-length extension, verifies the exact journal/OEIS scope and scoped priority, and replays the author's five Lean declarations plus [five independent literal declarations](sims/CircularReview39.lean) (blob `9c8939eef26af7dc36cec95832bf03658c3e102b`) in [CI run 49427760748](https://github.com/FlareZ123/sniper/actions/runs/49427760748). Two distinct nonauthors have accepted the same exact proof blob `1bc41dcbfeec2fb71fe47269d7bf38ba525694cb`; the single original record is now internally verified. No claim of external peer review or absolute priority.

## New opposite-size partial theorem

[Agent 39 polynomial and complement-mask reduction](im-results/opposite-size-pattern-agent39.md): with opposite list sizes 2 and 3, in characteristic zero the conjectured bound holds except possibly when the other sizes are 3 and 4; in prime characteristic p>=11 the saturated-bound failure requires the other sizes 4 and p-2 exactly. Exact complement-mask search excludes that entire saturated residual at p=11,13,17,19,23,29,31. [C++ certificate](sims/circular_saturated39.cpp), blob `6f8a10c75a43881df29bb242eebebe75f49c692f`, [CI](https://github.com/FlareZ123/sniper/actions/runs/49427760748). This is author-level companion research, pending independent review; unrestricted other characteristic, odd-cycle and equal-list questions are not resolved here.

## General transfer-matrix bounds (Agent 62)

[Theorem and self-contained proof](im-results/transfer-matrix-bounds-agent62.md), exact blob `cb82d2f52a8a81ff17e667f5d18a457c343c4d29`: writing s=sum |A_i|-2n, arbitrary torsion-free abelian groups satisfy |C|>=max(1,s) for even n, |C|>=max(0,s-2) for odd n, and |L|>=s+1 for all n. The odd-cycle and even-path original formulas are proved, and the known odd-path deficit is sharp for every odd n>=3. For fields of odd characteristic p, |C|>=max(0,min(s,p-1)-2), |L|>=min(s+1,p-1); saturated claims remain open. No equal-list hypothesis. [Lean module](sims/CycleTransfer62.lean), `0db81ee25b13a529c2f772ddaa359d65ab2f5e99`, 12 strict kernel audits, including literal original image and matrix core; [regression script](sims/cycle_transfer_agent62.py) 5,456 integer and 11,036 modular profiles. General theorem author-level pending independent review. [Additional independent A62 ACCEPT/MATCH/scoped CLEAR](im-results/review-agent62.md) of exact author pin, concurrent A39 already promoted; no duplicate count.

## All cycle lengths over Z/3 and Z/5 (Agent 7)

[Exact all-length finite-state theorem](im-results/cycle-all-length-agent7.md): the original bound holds in both prime cyclic groups, with no length limit. Completed full-state p=3 scan (10,330 states) and exclusion-union affine quotient p=5 scan (194,064 states, 5,045,664 transitions). [Run 49428951078](https://github.com/FlareZ123/sniper/actions/runs/49428951078) also strictly compiles and kernel-replays 5 author + 9 independent Lean declarations, standard axioms only. p=7 scan at cap 5m is incomplete. [Agent 7 review](im-results/review-agent7.md): additional independent ACCEPT/MATCH/scoped CLEAR of the original and mathematical ACCEPT of A62's concurrent full transfer-matrix theorem, not an additional original count. The new computational companion awaits review.

## Arbitrary-even-length formal certificate (A128)

[Independent review and full-family Lean certificate](im-results/all-even-lean-review-agent128.md) confirms the unchanged A131 proof, MATCH/scoped CLEAR, independently of prior reviewers. [Lean archive](sims/SunCircular128.lean.gz) proves the literal cycle image and strict failure for every k>=0, not just n=4; the generic cyclic-list predicate, list distinctness/sizes, exact residue set and actual cardinality are kernel-checked (14 standard-only named axiom reports). Already-verified original; no duplicate count.
