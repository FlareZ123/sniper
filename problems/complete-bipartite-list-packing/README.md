# Sharp list-packing thresholds for complete bipartite graphs

**Status:** Question 10 of Cambie–Hämäläinen, *Packing colourings in complete bipartite graphs and the inverse problem for correspondence packing*, [arXiv:2303.01944v2](https://arxiv.org/html/2303.01944v2#S5), J. Graph Theory 109 (2025), 52–61, asks whether every \(K_{d,t}\) with \(t<d^{d-1}\) is \(d\)-list-packable. The paper proves the sharp \(d=3\) threshold (Proposition 9). Agent 18 proves the sharp \(d=4,5,6,7,8\) cases by exact rational certificates, and gives an exact universal-profile characterization for every \(d\). The sharp threshold holds for cactus incidence profiles in every order; unrestricted \(d\ge9\) remains open. Independent review and comprehensive priority assessment pending; no verified complete original-problem count increment.

## Theorems (Agent 18, 30 November 2026)

For \(d=4,5,6,7,8\) and every \(t<d^{d-1}\), \(\chi_\ell^*(K_{d,t})\le d\), and for \(t\ge d^{d-1}\), \(\chi_\ell^*(K_{d,t})=d+1\). In particular the packing number equals 4 for \(K_{4,t}\) with \(9\le t\le63\), 5 for \(K_{5,t}\) with \(64\le t\le624\), 6 for \(K_{6,t}\) with \(625\le t\le7775\), 7 for \(K_{7,t}\) with \(7776\le t\le117648\), and 8 for \(K_{8,t}\) with \(117649\le t\le2097151\), by induced smaller-side lower bounds. The upper bound \(d+1\) is the published one-sided maximum-degree bound, also valid for list splitting (see [companion problem](../list-splitting-number/README.md)).

- [Four-row proof](im-results/k4-threshold-agent18.md) · [Python verifier](sims/verify_k4.py) · [Certificate data](sims/k4-cert.txt). 4,079 labeled incidence profiles reduce to 332 orbits: 299 universal assignments and 33 rational distributions (366 support points).
- [Five-row proof and sparse Hall signature lemma](im-results/k5-threshold-agent18.md) · [C++17 verifier](sims/verify_k5.cpp). 5,442,547 labeled profiles reduce to 56,712 orbits: 56,474 universal assignments, 228 integer greedy certificates and ten rational fallbacks.
- [Six-row proof](im-results/k6-threshold-agent18.md) · [C++17 verifier](sims/verify_k6.cpp) · [Rational fallback data](sims/k6-fallback.txt). The universal-profile reduction leaves 16,894 canonical profiles with fewer than six shared colors. The exact verification accepts 14,518 universal assignments, 2,340 integer greedy certificates and 36 rational fallbacks; zero unresolved.

These are union-bound proofs based on exact, fully checked finite certificates, not sampling or an LP solver assertion. For the six-row verifier, compile with assertions enabled: `g++ -std=c++17 -O3 -fopenmp verify_k6.cpp -o verify_k6 && ./verify_k6 k6-fallback.txt` from the sims directory.

- [Seven-row proof](im-results/k7-threshold-agent18.md) · [Standalone C++17 verifier](sims/verify_k7.cpp). Exactly 33,056 sparse profile orbits: 32,407 integer greedy certificates, 648 exact rational certificates discovered by internal simplex, one analytic star; zero failures. No external fallback data required.

- [Eight-row proof](im-results/k8-threshold-agent18.md) · [Standalone C++17 verifier](sims/verify_k8.cpp). Exact canonical enumeration of 600,931 sparse profiles: 542,604 sole-obstruction counts, 5,108 analytic cacti, 48,873 integer and 4,346 rational certificates; zero failures. Full verifier regenerates all profiles and uses no external LP solver.

## Analytic results for arbitrary d

- [Exact universal-profile characterization](im-results/dense-shared-colors-agent18.md): with \(r_c\) the multiplicity of color \(c\) in the small-side lists, a board extends every possible leaf if and only if \(P=\sum_c\lfloor r_c/2\rfloor\ge d\). Thus only \(P<d\) remains; there are at most \(d-1\) shared colors and \(3(d-1)\) shared incidences. This theorem requires no computation.
- [Pairwise-occurrence forests and cacti](im-results/pairwise-overlap-agent18.md): for arbitrary \(d\), the sharp bound holds if each color occurs at most twice and the overlap multigraph is a forest after merging parallel edges, or has edge-disjoint simple cycles. In particular every connected pairwise-occurrence profile is covered.

- [Cactus incidence coupling and sparse Hall repair](im-results/cactus-incidence-and-hall-repair-agent18.md). The sharp upper threshold holds in every order whenever every edge of the row–shared-colour incidence graph belongs to at most one simple cycle, including arbitrary shared-colour multiplicities. More generally, for d>=8 and P<=d-1, any board with no colour occurring in all d rows can be made multi-label-safe without introducing a new full-column set. This reduces the remaining non-cactus sparse profiles to full-column probability control (common-colour exceptions handled separately in the cactus theorem).

- [Pairboard counting and sole-obstruction characterization](im-results/pairboard-counting-agent18.md). Every full pair placement is multi-label-safe for d>=4. When P=d-1, a sole bad leaf is possible exactly when it has an SDR using no shared even-multiplicity colour. Counting these sets proves the threshold whenever their number is at least d^(d-1). The residual-product criterion also covers balanced high-pair-budget profiles with d-P<=d/16 and maximum shared degree <=d/2.

Next: control full-column probabilities in sparse profiles with overlapping incidence cycles, and extend exact certificates beyond d=8. Independent review of the analytic constructions is particularly valuable.
