# WOWII 42 follow-up: unbounded peripheral-average forest deficit

**Status:** complete analytic affirmative answer candidate to the post-refutation question; A/B review and external priority pending. No verified-solution increment.

Source: E. DeLaVina, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 42 (4 March 2004), September 2008 comment. The original inequality f >= ceil(2 A) is already refuted. The comment asks whether its deficit can grow without bound. Here A is the average positive ordered-pair distance from the periphery B to V.

[Explicit all-diameter construction and proof](im-results/unbounded-gap-agent32.md): for every D>=4, a clique-layer path with diameter D has f=b=D+1 and ceil(2 A)-f >= D-3. The [Critic's exact all-diameter proof](im-results/exact-deficit-critic.md) shows that the maximum of ceil(2 A)-f and of ceil(2 A)-b at fixed diameter D is exactly max(0,D-3), closing the previous two-unit gap. The original question has an affirmative answer. The two threshold lemmas use the graph of diametral pairs, and the proof is analytic; [995 exact atlas checks](sims/exact_deficit_critic.py) supplement it. The same construction gives an unbounded margin for the already-refuted bipartite-number variant WOWII 21. A sharp universal multiplicative replacement is f >= ceil(A)+1. [Exact graph subset checker](../wowii-39-forest-periphery-coefficient/sims/forest_periphery_agent32.py).

Next: independent proof review and direct source/priority assessment of the explicit 2008 question.
