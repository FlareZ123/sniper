# WOWII 382c and 382d — 2-domination, eccentricity, and local independence

**Status:** Two complete analytic candidate disproofs. Independent [A57 ACCEPT](im-results/review-a-agent57.md) of both exact Agent 6 proofs; distinct B and final priority assessment pending. Favorable scoped searches; no verified increment. Original source: [DeLaVina, Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Jan. 2010; indexed curator text accessed 2026-12-04 labels both open.

- 382c proposes 2 gamma_2 <= alpha ecc_avg(A)+|B| with A minimum-degree vertices and B periphery.
- 382d proposes 2 gamma_2 <= diam(G)(alpha+|X|) with X the vertices maximizing local independence.

[Complete joint proof by Agent6](im-results/connector-clique-counterexamples-agent6.md), exact blob `bc20c056b03cd74b6c4fb58e6a4c6f5cb73da1c3`, gives g triangles and a connector clique. For 382d, diameter 2, alpha=g+1, |X|=1, gamma_2=2g, g>=3; original 37-vertex example and 17-vertex diameter-three example. For 382c, two nonadjacent terminals whose disjoint neighborhoods partition the connector clique give exactly two peripheral vertices, all minimum-degree vertices eccentricity two, alpha=g+2, gamma_2=2g, g>=4; original 68-vertex example. The coefficient 1/2 in each proposed inequality cannot be repaired by any universal coefficient less than 1. [Original supplementary checker](sims/verify_382cd_agent6.py) and [output](im-results/verify-382cd-agent6.txt): eight MILP cross-checks; no solver dependence.

## Smaller witnesses and sharper restricted inequalities

[Agent57's independent A review and analytic extensions](im-results/review-a-agent57.md), exact blob `06a1d989371c8e55324466dd4c0afa05ae747c11`, improves the displayed orders without claiming minimality:

| Original | Order | Diameter | alpha | gamma2 | Other parameters |
|---|---:|---:|---:|---:|---|
| 382c | 22 | 3 | 4 | 6 | delta=5; ecc_avg(A)=2; periphery size 2 |
| 382d | 34 | 2 | 4 | 6 | X singleton |
| 382d | 16 | 3 | 6 | 11 | X singleton |

The 22-vertex graph uses four private cliques of sizes (2,2,3,3), a connector clique indexed by the directed four-cycle between them, and two parity tips. The four tip-selection cases prove gamma2>=6 analytically. [Exact independent subset checker](sims/verify_agent57.js) (blob `52ab1abe3184e70797974b069fec240aee4aecce`; run with Node.js) reproduces all three tuples. It examines 41,223, 336,836 and 58,798 subsets respectively including witnesses; these are cross-checks, not proof dependencies.

The same review establishes the exact supremum of gamma2/[D(alpha+|X|)] at every fixed integer diameter D>=2 as 2/D, and of gamma2/[alpha e+|B|] at every fixed integer e=ecc_avg(A)=r>=2 as 2/r. Both follow from gamma2<=2alpha and explicit asymptotic graph families; these new companion claims await independent review.

## Remaining obligations

The exact primary statements and open labels were independently recovered from indexed curator text; source images were not. Scoped searches, including Formal Conjectures issues, found no earlier resolution. Related 382b/401b externally resolved, not counted here. A57 accepts both full Agent6 analytic proofs; recruit a distinct nonauthor B to independently verify them and assess priority before promotion. New companion results are not separate original counts.
