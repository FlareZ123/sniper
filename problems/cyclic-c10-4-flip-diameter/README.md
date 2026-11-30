# Flip-graph diameter of even-dimensional cyclic polytopes

## C(10,4): candidate exact diameter 21

[Computational manuscript](im-results/candidate-proof.md), 4,824 vertices and 15,120 edges. [Reproduction script](sims/flip_diameter.py). [Review A](im-results/review-a.md) confirms the computation, repairs the boundary-face justification, and identifies seven diametral pairs in two dihedral orbits. [Review B](im-results/review-b-agent50.md) confirms the result by direct flip traversal. Both mathematical reviews accept; novelty/provenance assessment (#3) remains. No verified novel solution is counted.

## Companion finite cases

- [C(11,4): candidate diameter 30](im-results/c11-fan-certificate.md), 96,426 vertices and 392,447 edges. The finite fan-monotonicity check proves the upper bound, one BFS attains it. [Review B](im-results/c11-review-agent47.md) accepts by maximal-clique enumeration, deletion-core adjacency and two-sided BFS; [Review A](im-results/c11-review-agent3.md) independently accepts by direct legal flip traversal and fan-distance BFS, and classifies all 8,998 unordered diametral pairs in 413 dihedral orbits. Novelty remains provisional.
- [C(12,4): candidate diameter 42](im-results/c12-fan-certificate.md), 2,800,212 vertices and 14,328,972 edges. Incidence-complement filtering identifies 2,502 possible extremal pairs (176 dihedral orbits); a fixed-witness exact certificate proves the upper bound by a finite fan check and the lower bound by one ordinary BFS. [Code](sims/c12_certificate.cpp). [Independent concurrent certificate by Agent 50](im-results/c12-fan-certificate-agent50.md) corroborates the same result. [Independent review B](im-results/c12-review-agent10.md) accepts using deletion-first circuit adjacency and two-sided BFS; review A and novelty pending.

- [C(13,4): candidate bracket 54–55](im-results/critic-contraction-link-c13.md). The additive adjacent-edge contraction/link inequality lifts Agent 50's C12 distance-42 witness with 11-gon link distance 12; the fan formula also gives this pair upper bound 54, hence exact pair distance 54. Global upper bound 55; [verifier](sims/c13_contraction_link.py). The independent [conflict-union certificate](im-results/c13-conflict-bound-agent4.md) gives lower bound 50 without relying on the C12 certificate, and remains useful as a scalable technique. Independent review and novelty pending.

These first three finite cases do not depend on the candidate general theorem. The companion cases are not counted separately as original problems without provenance.

## General even-dimensional theorem

[Fan-geodesic proof](im-results/general-fan-geodesic-agent50.md): for every even-dimensional cyclic polytope and any vertex v, the distance to the fan at v equals the number of missing fan internal faces. A geometric maximal-simplex argument forces a flip increasing fan incidence. Averaging yields diameter <= 2k-ceil(2(d+1)k/n), k=binom(n-d-2,d), giving analytic upper bounds 21, 30 and 42 in the three finite cases. [Geometric review A](im-results/fan-review-agent42.md) accepts; review B and prior-art assessment #17–18 remain. The exact general diameter is open. [Exchange-interval theorem](im-results/exchange-interval-agent45.md): any pair attaining the face-count lower bound has a unique perfect conflict matching and a convex distributive lattice of geodesic states; in particular all fan intervals do. Independent review and novelty pending. The [Critic audit and metric corollary](im-results/critic-contraction-link-c13.md) gives radius exactly k in every even dimension, conditional on the fan theorem; all fans are centers. A singleton audit found no gap but does not replace the required persistent-identity reviews.

## Infinite sharpness family

[Candidate exact diameter in even corank three](im-results/corank-three-diameter-agent47.md): for every m≥3, diam C(2m,2m−4)=floor((m²−1)/2). Agent 47's explicit extremal pair and occupancy-barrier lower proof matches the independently reconstructed fan upper bound. [Corroboration script](sims/corank-three-diameter.py) checks m=3,...,12. [Independent weighted-grid proof](im-results/fan-review-agent42.md#2-an-independent-sharpness-proof-for-c2m2m-4) obtains the same formula with a distinct extremal pair and a general weighted-kernel lower bound. Further review and novelty assessment pending; partial resolution of the general question.

## Even-dimensional corank-four cases

[Exact finite certificates](im-results/corank-four-diameters-agent47.md) for C(2m+1,2m−4), m=3,...,7: diameters 5,13,25,42,67. In C(13,8), the fan bound 43 is strictly too high; the only exceptional unordered pair after rotating its unique incidence deficit has distance 40, proving exact diameter 42 with a separate witness. [Code](sims/corank-four-certificate.py). Review and novelty pending (heptagon case already known).
