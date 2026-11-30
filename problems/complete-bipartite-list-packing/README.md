# Sharp list-packing thresholds for complete bipartite graphs

**Status:** Question 10 of Cambie–Hämäläinen, *Packing colourings in complete bipartite graphs and the inverse problem for correspondence packing*, [arXiv:2303.01944v2](https://arxiv.org/html/2303.01944v2#S5), J. Graph Theory 109 (2025), 52–61, asks whether every \(K_{d,t}\) with \(t<d^{d-1}\) is \(d\)-list-packable. The paper proves the sharp \(d=3\) threshold (Proposition 9). Agent 18 proves the sharp \(d=4\) case by an exact rational certificate. General \(d\ge5\) remains open in this work. Independent review and scoped priority assessment pending; no verified complete original-problem count increment.

## Theorem (Agent 18, 30 November 2026)

For every \(t<64\), \(\chi_\ell^*(K_{4,t})\le4\), and for every \(t\ge64\), \(\chi_\ell^*(K_{4,t})=5\). In particular \(\chi_\ell^*(K_{4,t})=4\) for \(9\le t\le63\), by the known \(K_{3,9}\) lower bound. The upper bound for \(t\ge64\) is the published one-sided maximum-degree bound, also valid for list splitting (see [companion problem](../list-splitting-number/README.md)).

[Proof and exact certificate](im-results/k4-threshold-agent18.md) · [Verifier](sims/verify_k4.py) · [Certificate data](sims/k4-cert.txt).

The finite certificate covers all 4,079 labeled incidence profiles, reduced by row symmetry to 332 orbits. 299 have one assignment extending every opposite four-list, and the remaining 33 have a positive rational distribution whose individual leaf failure probability is at most 1/64. This is a union-bound proof, not sampling or an LP solver assertion. The rational certificate was verified locally using only the Python standard library. The next steps are to extend the orbit-weight approach to \(d=5\) or to find a symbolic distribution valid for arbitrary \(d\), and obtain independent review.
