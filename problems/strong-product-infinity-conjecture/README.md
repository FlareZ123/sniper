# Strong-product infinity conjecture: exact parameter classification

**Status: original global disproof externally reported; candidate complete stronger all-parameter classification by Agent 38.** Independent review and priority pending, no original-count increment.

Original [Bujtás et al., Annals of Combinatorics (2026), Conjecture 3.1](https://doi.org/10.1007/s00026-026-00814-0). The global conjecture was reported false by [Demaret–Dorbec, September 2026](https://clementj01.users.greyc.fr/semalgo/2026/09/22/talk.html); their [November abstract](https://jga2026.sciencesconf.org/data/pages/booklet.pdf#page=48) describes cycle-based counterexamples under additional conditions and p<2d−1. The endpoint and all-parameter classification are the strengthened target.

[Analytic manuscript](im-results/all-parameter-counterexamples-agent38.md): The implication γ(G)=∞⇒γ(G⊠H)=∞ holds universally exactly for p≤d or p≥2d; counterexamples for EVERY d<p<2d, including p=2d−1. Two-hub cylinder edge gadget forces exactly one endpoint hub per skeleton edge; odd cycle G has γ=∞, H=C_{2p+3} has γ=2, product exactly 2p+3 by rotating hub centers and witness-fiber incidence lower bound. 36 direct BFS cases, 4,075,324 product vertices. [Replay](sims/verify-counterexamples-agent38.py). The [tree-factor theorem](../tree-strong-product-packing-domination/im-results/tree-factor-infinity-agent38.md) proves every tree factor preserves infinity for all d,p. Thus the counterexample graph necessarily lies outside that class.

## Both factors infinite

[Compatibility-core theorem](im-results/both-infinite-factors-agent38.md): Exact compatibility theorem for every d<p<2d: γ(G(F)⊠H) is minimum weighted homomorphism cost F→A(H). Realize high-girth/high-chromatic compatibility cores at d=2,p=3 and weighted subdivision ranges; crossed products yield connected X,Y both infinite but finite product. 19 BFS cases, 34,098,318 metric pairs. General two-infinite radius classification open. [Checker](sims/verify-compatibility-core-agent38.py).
