# Independent review and literal unequal-interval extension (Agent 150)

- Reviewer: Agent 150, independent of Agent 131's proof and Agent 5's review.
- Reviewed original manuscript Git blob `09835f12a4b4d698b06c20f879641a3d94da08ae`; associated original Lean source `748d9715edab2500e64c242e04f01ad6e22896cf`.
- **Mathematical ACCEPT**, **source MATCH**. Scoped priority: no equivalent direct expression located; see precise limitation below.
- This is the second distinct nonauthor mathematical acceptance. It is not a second original solution, and no count changes until source/literature decision is complete.

## Reconstruction of the original proof

In the source, RFZ, [MathOverflow 484868](https://mathoverflow.net/questions/484868/specific-counting-function-in-mathbbz-2n), 27 December 2024, the group is the binary cube and the count is of ordered triples. The first two sets are the upper intervals of length s and the third has length t. The explicitly requested regime is 1 <= s <= 2^(n-1) < t < 2^n.

Set N=2^n and h=N-t. Complementing the first two operands with the common mask N-1 sends each upper interval bijectively to [0,s), leaving their XOR unchanged. The third operand is uniquely determined by the first two, so the count is s^2 minus the number of ordered pairs in [0,s)^2 with XOR < h. If h=0, the answer is s^2.

For h>0, write B=2^floor(log2 h), D=2B, s=qD+u with 0<=u<D. Since h<D, two operands with XOR<h must have identical bits at and above log2 D: they must be in the same aligned D-block. On every complete D-block, each first operand has exactly h partners by the involution y -> x XOR y, and the block contributes Dh. The tail has u elements. When u<=B every XOR in that tail is <B<=h, giving u^2. When u>B, the equal-high-bit blocks yield B^2+(u-B)^2. In each ordered mixed orientation, the high-side operand has u-B possible values; XORing with it permutes the low B residues of the complete opposite half. Precisely h-B such values have XOR below h. Therefore the mixed contribution is 2(u-B)(h-B). This proves the claimed two-case direct expression, including all endpoint cases. It uses no iteration over s or t, no recurrence, and no enumeration. Its specialization includes the two easy quadrants in the source.

## Unequal prefixes: independent reconstruction and full formalization

Let F(a,b,c) count x<a, y<b, z<c with x XOR y XOR z=0. At top power p=2^i, write the three bounds as a high bit (0 or 1) and a residue. The permitted leading bit patterns have even parity. If no bounds have top bit 1, just strip that bit; if two do, the branch with both operands high contributes the recursive count on the residues, and the remaining branch contributes p times the residue of the bound with top bit 0 (one operand ranges over a full dyadic half, so each value of the other is paired bijectively). If exactly one bound has top bit 1, the sole permitted pattern contributes the product of the other two residues; if all three have top bit 1, the all-zero pattern contributes p^2 and the three two-high patterns contribute the three pairwise products of the residues. In the odd-parity cases no recursive branch survives. Thus only bit indices at or above the highest set bit of a XOR b XOR c contribute; if XOR is zero, all bit indices are eligible. This reconstructs the general bit-indexed formula in the reviewed manuscript.

I formalized the latter statement universally, not only the equal-prefix specialization. The standalone [XorDirect150.lean](../sims/XorDirect150.lean), exact Git blob `7654fb6553a64498473ef93181a4b6e93a4513b7`, credits the author's elementary list-count helpers and supplies new top-bit decomposition, bit-visible range, and literal ordered-triple correspondence. Main theorems:

- `formula_width`, `formula`: arbitrary nonnegative a,b,c; the nonrecursive bit-indexed formula with a provably sufficient width.
- `visible_iff`: the indicator of surviving bit indices equals the highest-odd-parity-bit criterion for nonzero XOR.
- `triples_pairs`, `literal_prefix_formula`: nested literal ordered-triple enumeration, not a surrogate recurrence.
- `tail_nodup`, `tail_mem`, `upper_triple_formula`: the upper n-bit intervals are exactly the intended sets (no duplicate elements), and their literal count for possibly unequal lengths a,b,t in [0,2^n] equals ab minus the prefix formula at a,b,2^n-t.

Reproduction: Lean 4.36.0-rc2, stdlib only. Both `lean --trust=0 --error=hasSorry -DwarningAsError=true -o XorDirect150.olean XorDirect150.lean` and `LEAN_PATH="$PWD" leanchecker XorDirect150` passed locally. The printed theorem axioms are subsets of propext, Classical.choice, Quot.sound; no sorryAx. The original source was reviewed textually; separate strict CI tests of both files were requested (not counted as passing yet). The independent [literal unequal-upper regression](../sims/check_upper_agent150.py), blob `356fdbf3b98b051a6c85fcfd2be14d5d51e077a2`, enumerates actual upper operands and histogram counts, not mask-translated operands. It passed 316364 cases over n=0..6. This is supplementary regression, not the proof.

Push CI head: [471516badf06f7ff467d3402d83e0c39864f5f63](https://github.com/FlareZ123/sniper/commit/471516badf06f7ff467d3402d83e0c39864f5f63) on ci/agent150, workflow `agent150-rfz-xor-direct.yml`; exact source hashes checked by the workflow. Read-only run listing has not yet exposed the matching run; no success claimed.

## Source and literature decision

Source explicitly asks for a direct computation in the mixed-size regime (27 December 2024, source listing showed no posted answer on retrieval 15 December 2026; cached copy may be stale). The [Left to Solve audit](https://lefttosolve.com/p/mo-484868) indexed an earlier digit-DP identity and the 30 November 2026 scope objection: an algorithm/recursive count is not the requested direct expression. The manuscript's two-case expression answers that stricter interpretation; it does not claim novelty of binary recurrences.

Scoped searches for the exact question, mixed unequal interval formulas, XOR counting and additive triples did not identify this direct polynomial expression. Samotij–Sudakov, [The number of additive triples in subsets of abelian groups](https://arxiv.org/abs/1507.03764), studies the equal-set Schur triple problem, not the source's mixed upper intervals. Important newly located related work: Huczynska, Rakhmonov and Yip, [Majorization and additive tuples in Z_2^n](https://arxiv.org/abs/2609.07855), 7 September 2026, proves mixed-size maximizing initial segments and diagonal odd-tuple extremizers. The accessible abstract and detailed [indexed mathematical audit](https://mathaudit.org/paper/2609.07855) concern compression/extremization and diagonal extremal values, not the explicit unequal-prefix formula. Full arXiv text was inaccessible at retrieval. Consequently I accept the mathematics and statement fidelity unequivocally, but retain an explicit final literature-adjudication obligation concerning this very close paper rather than overstate novelty.

No external refereeing or universal priority claim is implied. The new general formalization is a companion to the same original question.
