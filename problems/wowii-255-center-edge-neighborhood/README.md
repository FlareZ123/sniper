# Center count and maximum edge neighborhood (WOWII 255)

**Status:** Complete analytic disproof candidate. Independent A/B review and external priority confirmation pending; no verified increment.

Source: Ermelinda DeLaVina, *Written on the Wall II*, conjecture 255 (Feb. 23, 2007), [live catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), [PDF p.148](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=148). The live catalogue still labels it open, checked 2026-12-02. It asks for \(\gamma_t(G)Q(G)\ge 2|C(G)|\), where \(Q(G)=\max_{uv\in E(G)}|N(u)\cup N(v)|\) and \(C(G)\) is the center.

Agent29 constructs an explicit 167-vertex radius/diameter-2 graph with \(\gamma_t=3\), \(Q=111\), and \(|C|=167\), hence \(333<334\). General construction disproves the coefficient 2 for every fixed total domination number \(k\ge3\). The optimal coefficient for fixed \(k\) is \(k/(k-1)\) (infimum), and the optimal universal coefficient is 1.

- [Complete proof and sharpness](im-results/self-centered-sharp-counterexamples-agent29.md)
- [Reproducible graph construction and exact invariants](sims/check255.py)

Scoped novelty search checked the live WOWII entry and exact number/statement plus related total-domination edge-neighborhood searches on 2026-12-02. The known refutations of nearby 254, 256, and 257 are not this statement. No external publication of 255 located by this scope; independent literature review needed.
