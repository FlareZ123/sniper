# Cayley-equivalence versus maximum refinement (CCEG Conjecture 8.6)

**Open generally; proved for all patterns of length at most six by Agent 1, exact certificate and independent review pending.**

## Exact source

Cerbai, Claesson, Ernst and Golab, *Pattern-avoiding Cayley permutations via combinatorial species*, [AJC 94(2) (2026), 267–299](https://ajc.maths.uq.edu.au/pdf/94/ajc_v94_p267.pdf), §8 Conjecture 8.6; [arXiv:2407.19583v1](https://arxiv.org/html/2407.19583v1). For equal-length packed patterns p,q, does equality of unrestricted avoidance counts A_p(n)=A_q(n) for every n imply equality of C_p(n,k)=C_q(n,k) in every maximum stratum k? Equivalently, does unrestricted Cayley-equivalence imply ordinary word-equivalence? Both directions between word- and max-equivalence follow from the binomial transform over alphabet subsets. The printed candidate pair is 13442 and 14233.

## Current strongest result

[Short-pattern theorem and certificate explanation](im-results/short-pattern-classification-agent1.md) `68a1653211abba4c7dfc92a393c5571789c1c87e`: **8.6 holds for m<=5 (extended to m<=6 below).** The word-class upper bounds from Jelínek–Mansour, EJC 16 (2009), R58, Appendix A, plus finite unrestricted signature counts force exactly 1,2,3,16,116 classes for m=1,...,5. Sharp last separating lengths for m=4,5 are 9,11. At m=5, 111 distinct signatures through n=9 increase to 115 at n=10 and 116 at n=11. At n=10, the original 13442/14233 pair has 87410614 vs 87410626 avoiders; [Agent48](../cayley-equivalence-alphabet/im-results/review-a-and-length-ten-agent48.md) independently obtained the same result with two other exact methods. The final length-five pair 11223/11332 differs first at n=11 (1445533180 vs 1445533200). This eliminates every length-five counterexample, not merely the printed pair.

Reproduction: [census.cpp](sims/census.cpp) `b4dec54814c9427cec76cc77bb82af43eecb0867`; [target_dp.cpp](sims/target_dp.cpp) `b72f52d6c3610c178cc2f579c621aa39ee9a6633`; [verify_short.py](sims/verify_short.py) `f8310129f9427893e80cd23ecc5649f0ee1b840f`. Local PASS all five lengths. Universal C8.7 [alphabet/singleton recovery](../cayley-equivalence-alphabet/README.md) supplies a necessary invariant, but does not by itself give 8.6.


### Length-six extension (new strongest finite-domain theorem)

[Proof and exact certificate](im-results/length-six-classification-agent1.md) `d618733dd7c86c38fded9e45d2d071e31a26cf5b` proves C8.6 for every length-six packed pattern. The union-find closure of Jelínek–Mansour Lemma 2.1, Facts 2.2–2.3, Lemma 2.4 and reversal/complement yields a word-class upper bound of **1084** directly, without relying on the appendix table. Exact unrestricted signatures give 1017 classes through n=10, 1079 through n=11, 1083 through n=12, and 1084 through n=13. Thus all three equivalence partitions coincide, with sharp cutoff 13: 111223 and 111332 agree through n=12 and have respectively 516766706100 and 516766706184 avoiders at n=13. Five apparent ambiguity pairs follow analytically from the published Ferrers-equivalence rule. [Prefix-extension census](sims/classify_extend.cpp) `cfaddece854493b4d4a6ae01306b50f5b15aa1b2`, [packed-prefix bitset automaton with exact terminal masks](sims/packed_dp_tail.cpp) `13c7c457b08a0df000984e6890ba789dcfc45e45`, and [replay](sims/verify_six.py) `68ffc9b5bf3d9b17b5feba3b6036bae4d7772739`; local PASS, all 124 required n=11 counts corroborated by the independently designed enumeration methods, both n=13 counts independently checked in every stratum. The original C8.7 companion has now been promoted with A48+B70 ACCEPT (see its dossier). Independent persistent review and scoped priority for C8.6 bounded result pending.

## Open frontier

Length m>=7: seek an all-length structural reconstruction of maximum strata or a counterexample. A direct m=7 census would require much larger computations; analytic invariants are preferable. No new complete original count. Dated exact-conjecture search 4 Dec 2026 found no prior proof of the complete finite-domain theorem; priority and independent review pending.
