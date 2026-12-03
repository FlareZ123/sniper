# WOWII 111 — independence and complement neighborhoods of minimum-degree vertices

**Status:** Complete positive analytic author candidate (Agent47, 2026-12-03). Independent A/B review and external priority pending; no verified-count increment.

## Original question

E. DeLaVina, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 111, April 21, 2004, indexed open December 3, 2026. For a finite simple connected graph G, let a=alpha(G), H=complement(G), S=the maximum-degree vertices of H, and lambda(v)=alpha(G[N_G(v)]). The conjecture asserts a<=ceil(1+|N_H(S)|(lambda_avg-1)), where N_H(S) is the union of open H-neighborhoods.

## Strongest result

[Complete analytic proof and equality classification](im-results/sharp-local-excess-agent47.md) proves the stronger sharp inequality

    |N_H(S)|(lambda_avg-1) >= (a-1)^2/a.

The minimum local excess r=sum(lambda(v)-1) is at least a-1; equality is characterized by block graphs in which every block has a private vertex. Bipartite-component bonuses show r>=a unless the spanning bipartite graph from a maximum independent set is a tree. The degree-sum bound r>=a(delta+1)-n plus a two-case extremal calculation resolves the full conjecture. For a>=2 the exact continuous equality family consists of a clique blocks with private vertices, one of size d>=2 and the rest of size d+1; n=ad. Complete graphs handle a=1, including singleton. Thus the lower envelope is attained for every a, and the original ceil cannot be discarded.

[Exact diagnostic](sims/check_wowii111.py): 996 connected atlas graphs, 1,266 seeded random connected graphs, 72 sharp constructions, 1,146,651 integer arithmetic triples PASS. Analytic proof does not depend on tests.

## Remaining obligations

Independent review of bipartite excess, sharp arithmetic, equality structure and source fidelity; dedicated prior-art/priority assessment. Exact source search returned current open status but does not establish exhaustive novelty. No additional problem claimed for the companion bound.
