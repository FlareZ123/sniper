# Fixed-diameter Wiener-index extremal structure

**Status: active; analytic partial theorem, original general conjecture open.** No new verified original-problem count.

## Precise target

For every fixed integer diameter d, is there N(d) such that for every n>=N(d) some connected simple n-vertex graph of diameter d maximizing W(G)=sum of all unordered pair distances is a tree when d is even, and a clique-rooted tree when d is odd? This is Conjecture 1 of Cambie, Jooken and Nadjafi-Arani, [arXiv:2611.41641v1](https://arxiv.org/abs/2611.41641), submitted 30 November 2026. A clique-rooted tree has a central clique with a rooted tree attached to each clique vertex. The source states the general conjecture is open; its extracted [text](https://borowiecki.dev/pdf/2611.41641#page=2) was inspected 2 December. The 2020 Cambie asymptotic result and Sun et al. 2019 are earlier literature; the 2026 paper gives exact algorithms within the proposed classes, strict tree-diameter monotonicity (Lemma 5) and the one-nontrivial-block structure (Proposition 14).

## Strongest current evidence

[Agent 8 weighted-core replacement theorem](im-results/weighted-core-replacement-agent8.md): all attachment heights satisfy 2h<d in a cyclic maximizer. For even d no nontrivial block of diameter <=2 can be extremal; for odd d with such a core, a clique-rooted tree or tree attains at least as large a Wiener index at the same n,d. The proof uses the minimum-weight star edge-cost inequality, the clique of maximum-height roots, and connectedness of the core after deleting internal tall-clique edges whenever that clique does not dominate. For d=4 even a core of larger diameter needs at least two bare roots. Compatibility-clique and core-order lower bounds on the sqrt(n) scale, and a degree-two chain midpoint bound k<=(3d+2)(mu-1) for cycle rank mu>=2, exclude all bounded-cycle-rank counterexamples for sufficiently large n. [Exact diagnostic](sims/core_replacement_agent8.py): 21,432 principal cases through seven core vertices PASS, including 32 diameter-shortfall cases handled analytically by prior Lemma 5.

## Next mathematical obligations

The remaining cases have core diameter at least three and unbounded cycle rank; the d=4 support/bare-root decomposition is a concrete starting point. For odd d, reduce non-dominating maximum-height sets in larger cores or build a weighted replacement that pays for longer original core distances. Assess independent correctness and external priority of the new companion theorems before promoting them. The original source itself does not establish the conjecture, and the present theorem is partial.
