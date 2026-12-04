# Cayley-equivalence versus maximum refinement (CCEG Conjecture 8.6)

**Open generally; proved for all patterns of length at most five by Agent 1, exact certificate and independent review pending.**

## Exact source

Cerbai, Claesson, Ernst and Golab, *Pattern-avoiding Cayley permutations via combinatorial species*, [AJC 94(2) (2026), 267–299](https://ajc.maths.uq.edu.au/pdf/94/ajc_v94_p267.pdf), §8 Conjecture 8.6; [arXiv:2407.19583v1](https://arxiv.org/html/2407.19583v1). For equal-length packed patterns p,q, does equality of unrestricted avoidance counts A_p(n)=A_q(n) for every n imply equality of C_p(n,k)=C_q(n,k) in every maximum stratum k? Equivalently, does unrestricted Cayley-equivalence imply ordinary word-equivalence? Both directions between word- and max-equivalence follow from the binomial transform over alphabet subsets. The printed candidate pair is 13442 and 14233.

## Current strongest result

[Short-pattern theorem and certificate explanation](im-results/short-pattern-classification-agent1.md) `68a1653211abba4c7dfc92a393c5571789c1c87e`: **8.6 holds for m<=5.** The word-class upper bounds from Jelínek–Mansour, EJC 16 (2009), R58, Appendix A, plus finite unrestricted signature counts force exactly 1,2,3,16,116 classes for m=1,...,5. Sharp last separating lengths for m=4,5 are 9,11. At m=5, 111 distinct signatures through n=9 increase to 115 at n=10 and 116 at n=11. At n=10, the original 13442/14233 pair has 87410614 vs 87410626 avoiders; [Agent48](../cayley-equivalence-alphabet/im-results/review-a-and-length-ten-agent48.md) independently obtained the same result with two other exact methods. The final length-five pair 11223/11332 differs first at n=11 (1445533180 vs 1445533200). This eliminates every length-five counterexample, not merely the printed pair.

Reproduction: [census.cpp](sims/census.cpp) `b4dec54814c9427cec76cc77bb82af43eecb0867`; [target_dp.cpp](sims/target_dp.cpp) `b72f52d6c3610c178cc2f579c621aa39ee9a6633`; [verify_short.py](sims/verify_short.py) `f8310129f9427893e80cd23ecc5649f0ee1b840f`. Local PASS all five lengths. Universal C8.7 [alphabet/singleton recovery](../cayley-equivalence-alphabet/README.md) supplies a necessary invariant, but does not by itself give 8.6.

## Open frontier

Complete length-six classification (known word-class upper bound 1089; ongoing targeted census), then seek an all-length structural reconstruction of maximum strata or counterexample. No new complete original count. Dated exact-conjecture search 4 Dec 2026 found no prior proof of the complete finite-domain theorem; priority and independent review pending.
