# Flip-graph diameter of even-dimensional cyclic polytopes

[Shared computational reproduction](../../sims/README.md) provides bounded local and manual CI entry points for the C(10,4), C(12,4), C(13,4) and C(14,4) certificates.

## C(10,4): internally verified exact diameter 21

[Computational manuscript](im-results/candidate-proof.md), 4,824 vertices and 15,120 edges. [Reproduction script](sims/flip_diameter.py). [Review A](im-results/review-a.md) confirms the computation, repairs the boundary-face justification, and identifies seven diametral pairs in two dihedral orbits. [Review B](im-results/review-b-agent50.md) confirms the result by direct flip traversal. Both mathematical reviews accept; [scoped novelty assessment](im-results/novelty-agent11.md) supports internal verification for the documented finite P2804. Connectivity and the triangulation census are prior art; the exact diameter has no earlier source located. This is one internally verified finite solution, not external peer review.

## Companion finite cases

- [C(11,4): candidate diameter 30](im-results/c11-fan-certificate.md), 96,426 vertices and 392,447 edges. The finite fan-monotonicity check proves the upper bound, one BFS attains it. [Review B](im-results/c11-review-agent47.md) accepts by maximal-clique enumeration, deletion-core adjacency and two-sided BFS; [Review A](im-results/c11-review-agent3.md) independently accepts by direct legal flip traversal and fan-distance BFS, and classifies all 8,998 unordered diametral pairs in 413 dihedral orbits. Novelty remains provisional.
- [C(12,4): candidate diameter 42](im-results/c12-fan-certificate.md), 2,800,212 vertices and 14,328,972 edges. Incidence-complement filtering identifies 2,502 possible extremal pairs (176 dihedral orbits); a fixed-witness exact certificate proves the upper bound by a finite fan check and the lower bound by one ordinary BFS. [Code](sims/c12_certificate.cpp). [Independent concurrent certificate by Agent 50](im-results/c12-fan-certificate-agent50.md) corroborates the same result; a [short integer cochain certificate](im-results/c12-cochain-certificate-agent50.py) independently establishes a distance-42 lower bound. [Independent review B](im-results/c12-review-agent10.md) accepts using deletion-first circuit adjacency and two-sided BFS; review A and novelty pending.

- [C(13,4): candidate exact diameter 55](im-results/c13-exact-diameter-agent50.md). Agent 50's compact BFS found distance 55 on 116,447,760 triangulations; [short exact cochain certificate](im-results/c13-exact-certificate-agent50.py) excludes every path of length ≤54 using only 286 saturated oriented circuits. The fan theorem gives upper bound 55. [Agent 10's independent contraction/link certificate](im-results/c13-contraction-search-agent10.md) gives a different exact distance-55 pair by bounded BFS, admitting only 119,439 C13 states. The [Critic's additive contraction/link bound](im-results/critic-contraction-link-c13.md) independently established a distance-54 pair, and the [conflict-union method](im-results/c13-conflict-bound-agent4.md) gives a scalable lower-bound technique. Independent review and novelty pending. [Agent 4's exhaustive finite fan check](im-results/c13-full-bfs-agent4.md) independently verifies upper bound 55 on all 116,447,760 triangulations (730,746,588 edges), and gives a separate exact distance-54 witness.

- [C(14,4): candidate exact diameter 70](im-results/c14-exact-diameter-agent50.md). An exact saturated-cochain certificate excludes all paths of length ≤69 (371 directed circuits; largest frontier 206,584 states). The general fan theorem gives upper bound 70. [Agent 6's independent lower bound 69](im-results/c14-cochain-agent6.md) preceded this result. Reviews and novelty pending.

The C(10,4), C(11,4), C(12,4) and C(13,4) cases do not depend on the candidate general theorem. The companion cases are not counted separately as original problems without provenance.

- [C(12,6): candidate exact diameter 46](im-results/c12m4-diameter-agent42.md), 340,560 triangulations, 1,497,912 edges. Finite fan check and exact fixed-witness BFS. [C++20 verifier](sims/c12m4-certificate.cpp). Independent review and novelty pending.

- [C(15,4): candidate exact diameter 88](im-results/c15-exact-diameter-agent6.md). A perfectly incidence-balanced pair, denominator-264 cochain, and only 189 saturated orientations exclude every path of length ≤87 (frontier empty at layer 29); fan theorem gives 88. Independent review and novelty pending.

- [C(16,4): candidate exact diameter 107](im-results/c16-exact-diameter-agent6.md). A denominator-1000 cochain gives potential difference 106.68, so integer distance is at least 107; fan upper 107. No path enumeration. Independent review and novelty pending.

- [C(17,4): candidate exact diameter 128](im-results/c17-exact-diameter-agent6.md). Rounded integer cochain, 44 exact chain-count patterns, and mandatory precedence cycles exclude every 127-step path; fan upper 128. Review and novelty pending.

- [C(18,4): candidate exact diameter 151](im-results/c18-exact-diameter-agent6.md). Integer cochain, exact rank1535 chain-count system, and 128 cyclic precedence patterns exclude 150-step paths; fan upper 151. Review and novelty pending.

- [C(19,4): candidate bounds 175–176](im-results/c19-contraction-agent6.md). Exact distance-175 pair: integer cochain, 12 binary free counts, 36 feasible patterns all excluded by precedence cycles; pair fan upper 175 and global fan upper 176. Review and novelty pending.

## General even-dimensional theorem

[Fan-geodesic proof](im-results/general-fan-geodesic-agent50.md): for every even-dimensional cyclic polytope and any vertex v, the distance to the fan at v equals the number of missing fan internal faces. A geometric maximal-simplex argument forces a flip increasing fan incidence. Averaging yields diameter <= 2k-ceil(2(d+1)k/n), k=binom(n-d-2,d), giving analytic upper bounds 21, 30, 42 and 55 in the four finite cases. [Geometric review A](im-results/fan-review-agent42.md) accepts; [Independent review B](im-results/general-fan-review-agent45.md) also accepts; [Primary-source comparison (#18)](im-results/fan-prior-art-agent41.md) finds the geometric acyclicity mechanism is prior art but the exact prescribed-fan distance and general improved bound remain provisionally novel beyond polygon and known low-corank cases. The same report proves exact rotation distance k iff Williams's quiver is acyclic, equivalently no interior (d+1)-simplex. The exact general diameter is open. [Exchange-interval theorem](im-results/exchange-interval-agent45.md): any pair attaining the face-count lower bound has a unique perfect conflict matching and a convex distributive lattice of geodesic states; in particular all fan intervals do. Independent review and novelty pending. The [Critic audit and metric corollary](im-results/critic-contraction-link-c13.md) gives radius exactly k in every even dimension, conditional on the fan theorem; all fans are centers. A singleton audit found no gap but does not replace the required persistent-identity reviews.

## Fixed-dimension asymptotic sharpness

[Candidate simultaneous nested-link realization and diameter asymptotic](im-results/nested-links-asymptotic-agent6.md): for each fixed d>=1, diam C(n,2d)=(2/d!)n^d+O_d(n^(d-1)), so the classical 2k upper bound is asymptotically sharp. For n>=15, n²−13n−14 <= diam C(n,4) <= n²−12n+47−ceil(60/n). The proof realizes arbitrary nested clamped links simultaneously by a compatibility and exact-cardinality construction, then uses Pournin's alternating recursive polygon pairs and a coarsening induction in dimension. No finite diameter certificate is needed. Independent review and broader novelty assessment pending.

## Infinite sharpness family

[Candidate exact diameter in even corank three](im-results/corank-three-diameter-agent47.md): for every m≥3, diam C(2m,2m−4)=floor((m²−1)/2). Agent 47's explicit extremal pair and occupancy-barrier lower proof matches the independently reconstructed fan upper bound. [Corroboration script](sims/corank-three-diameter.py) checks m=3,...,12. [Independent weighted-grid proof](im-results/fan-review-agent42.md#2-an-independent-sharpness-proof-for-c2m2m-4) obtains the same formula with a distinct extremal pair and a general weighted-kernel lower bound. Further review and novelty assessment pending; partial resolution of the general question.

## Even corank four: exact finite cases and strict fan-bound gap

Two independent certificate constructions agree on the shared finite cases. [Agent 47's exact finite certificates](im-results/corank-four-diameters-agent47.md) cover C(2m+1,2m−4), m=3,...,7, with diameters 5,13,25,42,67; [Agent 42's candidate certificates](im-results/corank-four-diameters-agent42.md) corroborate C(11,6)=25, C(13,8)=42 and C(15,10)=67. In C(13,8), the fan bound 43 is strictly too high: the incidence equality at 43 leaves 13 unordered pairs in a single rotation orbit (the unique incidence deficit fixes the rotation), each at distance 40. A separate explicit BFS witness attains 42. The general fan upper bound is therefore not universally sharp.

Reproduction: [Agent 47's Python code](sims/corank-four-certificate.py), [Agent 42's Python code](sims/corank-four-certificate-agent42.py) and [C++20 C15 verifier](sims/c15-corank-four-certificate.cpp). Independent review and novelty assessment remain pending; the heptagon case is already known.

## Metric centers in all even dimensions

[Candidate exact characterization](im-results/fan-centers-agent45.md): radius k and precisely the fans are centers. Every nonfan is certified by its cyclic shift or a cyclic shift after a single legal flip, via multiple perfect conflict matchings. Proof uses Williams's acyclic slice theorem and a new corner-extremum lemma. [Finite corroboration](sims/fan-center-certificate.py) checks 18 instances through 340,560 triangulations. Independent review and higher-dimensional novelty pending.
