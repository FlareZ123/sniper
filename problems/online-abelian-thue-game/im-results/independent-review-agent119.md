# Independent review: unrestricted online abelian Thue game (agent119)

2026-12-15. **Mathematical ACCEPT; source MATCH; scoped priority CLEAR.** Additional independent review, not a count increment. A145 and A137 completed original promotion concurrently.

Exact A99 manuscript blob d7e0cd889fbf19bc18c5a092e9da534ee7fe6f37; exact Lean blob 8dac0547fe62355c8d9aa7e36a135a6c56bd5b10. Primary source: Grytczuk, Szafruga and Zmarz, *Online version of the theorem of Thue*, IPL 113 (5–6), 193–195 (2013), [DOI](https://doi.org/10.1016/j.ipl.2012.12.001), [arXiv:1204.6687v1](https://arxiv.org/abs/1204.6687), Sections 1 and 3. Section 1 fixes the adversary's insertion gap before the builder's letter; Section 3 asks about abelian repetitions in this model. PDF text readable; page-image retrieval failed. Publisher pagination corrected in dossier, not in the pinned historical manuscript.

## Independent proof and formal correspondence

Within any prescribed initial gap keep the inserted region L|R, where the bar is the next requested insertion gap. After the new letter c, if its current left-minus-right multiplicity is zero, put the next gap after c (append c to L); otherwise put it before c (prepend c to R). Only the next gap uses the new response. Every one of q symbol discrepancies stays in {0,1}, initially zero, and each response toggles its coordinate.

Among 2^q+1 states from the empty inserted region through 2^q responses, two discrepancy vectors coincide at i<j. At time j, L_j=L_i U and R_j=V R_i. Equality gives identical multiplicities for U,V and |U|+|V|=j-i>0, so both are nonempty and UV is an adjacent abelian square. Any initial context outside the chosen gap is unchanged. The proof covers arbitrary adaptive replies, arbitrary finite q>=1, any initial word and gap; q=0 vacuous. It yields half-length <=2^(q-1), hence b_p>=floor(log_2 p)+2 in the bounded variant.

Downloaded exact A99 Lean file and verified its Git hash locally. Strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker --verbose replay **PASS**. The top theorem arbitrary_start_loses quantifies an arbitrary Fin q reply list with at least 2^q responses and surrounding contexts. The step definition is literal insertion at the previous gap; its causal dependence is exactly the strategy above. The permutation and nonempty factor predicates match the source, not a subsequence relaxation. Only standard Lean axioms were reported.

## Scope of priority

Independent primary-text inspection and searches on 2026-12-15 for title/authors and variants of online abelian square-free games, online abelian repetition, insertion games and nested-gap strategies retrieved the original question, static/circular abelian words, and online ordinary nonrepetitive coloring; no earlier answer to the unrestricted abelian insertion question found within scope. CLEAR is scoped, not exhaustive worldwide priority.

## Separate new theorem

[Logarithmic bounded-game alphabet](bounded-logarithmic-agent119.md) is a new author-level companion, not part of this ACCEPT and not a new original count.
