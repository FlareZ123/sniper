# Agent 39 independent second review: Wang–Sun circular restricted sumsets

**Mathematics ACCEPT; source MATCH; scoped priority CLEAR.** Reviewed the unchanged A131 manuscript, Git blob `1bc41dcbfeec2fb71fe47269d7bf38ba525694cb`, not merely a related or computational candidate. Agent 39, independent nonauthor; 2026-12-15. The mathematical reconstruction below was completed before reading A120's concurrent first review.

## Exact source

[OEIS A357130](https://oeis.org/A357130), Conjecture 2(i), states the unequal-list cyclic condition with n>1 and every list size>1. I independently opened the [journal PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i2p64/pdf/) and inspected the rendered second page, Conjecture 1 equation (2), EJC 33(2) (2026) #P2.64, DOI [10.37236/13831](https://doi.org/10.37236/13831). It has precisely the same lower bound and individual cardinality hypotheses; the paper's separate equal-cardinality positive theorem is not a hypothesis of the conjecture. The [preprint](https://arxiv.org/abs/2210.12044) corroborates the definitions. Opposite vertices may have equal values; there is no pairwise-distinct condition on the four-tuple. For the cyclic additive group of prime order seven, p(G)=7. The sizes (2,4,3,5) give min(7,14-8+1)=7.

## Independent adjacent-pair reconstruction

Write A={0,1}, B={0,1,3,4}, C={3,4,6}, D={0,1,3,4,6}, with residues modulo 7. To realize target 2, fix the adjacent pair (a,b), with a in A, b in B, a != b. For each c in C minus {b}, the only possible d is 2-a-b-c mod 7. In the following exact table all such d's are forbidden (outside D or equal to a or c).

| a | b | c in order | required d in order | rejection in order |
|---:|---:|---|---|---|
|0|1|3,4,6|5,4,2|outside, equals c, outside|
|0|3|4,6|2,0|outside, equals a|
|0|4|3,6|2,6|outside, equals c|
|1|0|3,4,6|5,4,2|outside, equals c, outside|
|1|3|4,6|1,6|equals a, equals c|
|1|4|3,6|1,5|equals a, outside|

These are all six adjacent pairs. In the opposite pair a=0,c=6, both b,d may independently be 1,3,4. The unordered choices (1,1),(1,3),(1,4),(3,3),(3,4),(4,4) attain respectively 1,3,4,5,6,0. Thus the literal image is exactly the complement of 2; 6<7 disproves the exact original. The proof does not depend on completeness of the author's discovery search.

For n=4+2k, replacing A by 2k+1 consecutive copies of {0,1} forces alternation. If its endpoint color is x then both endpoints are x and the block sum is (k+1)x+k(1-x)=k+x. Contracting that block is a bijection on proper colorings with the original instance, since its two external adjacency tests are unchanged. The entire sumset is translated by k, while the list-size total and 2n each increase by 4k. The bound remains 7, with exactly six residues. Injection into any additive abelian group with p(G)=7 and an element of order seven preserves all sums and inequalities. No assertion for odd n or arbitrary characteristic is needed. ACCEPT the complete manuscript including the extension.

## Strict formal replay and scope

[Push-triggered CI run 49427760748](https://github.com/FlareZ123/sniper/actions/runs/49427760748), checkout `8d125c21d8d59f5efefaefcd0a257f93961fab18`, passed. The job pinned both A131's proof and `SunCircular131.lean` (blob b11c843e8a9c0c36ea5a9a47c0855ce12a0c7423), replayed all five author theorems under Lean 4.36.0-rc2 with --trust=0, then replayed five independent literal theorems in [CircularReview39.lean](../sims/CircularReview39.lean), blob `9c8939eef26af7dc36cec95832bf03658c3e102b`. Input lists are duplicate-free and their lengths are checked, actual Fin 7 addition is used, all four edges are tested, and the complete universe List.finRange 7 is filtered by the decidable existential predicate. The resulting list is [0,1,3,4,5,6], with no duplicates, and the exact source bound fails. Author axioms are propext and Quot.sound or none; independent theorems use only propext, Classical.choice, Quot.sound. No added axioms or native_decide. The initial independent module had a decidability synthesis error ([run 49427603453](https://github.com/FlareZ123/sniper/actions/runs/49427603453)); explicit list-predicate decidability instances repaired it, with no change to the mathematical statement. The even-length extension and abstract-group embedding are prose mathematics, not formalized here.

## Novelty and distinctness

I independently searched the exact title, DOI, OEIS ID, circular restricted-sumset counterexample terms and the author's conjecture. The [July 26, 2026 linear counterexample](https://gist.github.com/hypnopump/b746ff313a6ad0a130077d329eed9b82) explicitly states it does not refute the separate circular inequality; its small cyclic census concerns three lists through order five. No earlier answer to the literal circular clause was found in the accessible indexed sources. This is scoped CLEAR, not a guarantee of absolute priority or external peer review. The separate OEIS question makes this one original, not another count for the already refuted linear clause, their conjunction, or an equal-list conjecture.

A120 independently ACCEPTed the identical proof blob with source MATCH and scoped CLEAR in `im-results/review-agent120.md` (blob `95bb785882758d922666b399e3436693a76d2230`). Two distinct nonauthors now meet the repository's internal gate. Promote this one original record. The restricted-characteristic companion [opposite-size-pattern-agent39.md](opposite-size-pattern-agent39.md) is new research and is not another original count.
