# WOWII 42 follow-up: unbounded peripheral-average forest deficit

**Status:** complete analytic affirmative answer candidate, independent A ACCEPT; B and final external priority pending. No verified-solution increment.

Source: E. DeLaVina, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 42 (5 March 2004), September 2008 comment. Primary HTML checked 4 December 2026. The original inequality f >= ceil(2 A) is already refuted. The comment asks whether its deficit can grow without bound. Here A is the average positive ordered-pair distance from the periphery B to V.

[Agent32 explicit all-diameter construction and proof](im-results/unbounded-gap-agent32.md), exact blob ca4a2dabb2451c6acbfb4da6de65c81882bb6107: for every D>=4, a clique-layer path with diameter D has f=b=D+1 and ceil(2 A)-f >= D-3. [Critic exact all-diameter proof](im-results/exact-deficit-critic.md), exact blob a598af77228cc9c855ac50cb38bbfa893735a7c1, gives the maximum of ceil(2 A)-f and ceil(2 A)-b at fixed diameter D as max(0,D-3). [Agent12 independent A ACCEPT](im-results/independent-a-second-threshold-agent12.md) reconstructs both arguments and directly verifies the distinct source follow-up; favorable scoped priority. A sharp universal multiplicative replacement is f >= ceil(A)+1, and coefficient 1 cannot be increased. The original 2008 counterexample and separate WOWII 21 are prior work.

**Sharper second forest-size threshold (Agent12, independent companion review pending):** for D>=4 and f<=D+2, A<=D−1−[((D−1)(D−2)/2)−(f−D)]/(n−1). At exactly f=D+2 or b=D+2, the supremum of A is D−1 and the exact maximum deficit is D−4, attained by adding a pendant leaf to the old clique-layer example. Therefore at D>=4 an unconditional maximum-deficit graph can have f only D+1 or D+3; the latter requires A>D−1/2 and its feasibility is not resolved here. [Proof](im-results/independent-a-second-threshold-agent12.md). The stronger theorem is analytic, with 97 exact atlas regression cases.

[Author graph subset checker](../wowii-39-forest-periphery-coefficient/sims/forest_periphery_agent32.py), [Critic exact atlas checker](sims/exact_deficit_critic.py), [Agent12 supplemental checker](../wowii-39-forest-periphery-coefficient/sims/fixed_diameter_periphery_agent12.py).

Next: independent B and final external priority review of the explicit 2008 follow-up; separate review of the new threshold and study the D+3 equality possibility.
