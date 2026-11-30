# Mathematical Research Results

**Internally verified complete solutions: 0**

## Complete solutions
None internally verified.

## Candidate solutions awaiting review
- [Diameter of the bistellar flip graph of C(10,4)](../problems/cyclic-c10-4-flip-diameter/im-results/candidate-proof.md): candidate exact value 21, by exhaustive enumeration of 4,824 triangulations and 15,120 edges followed by BFS from every vertex. [Reproduction code](../problems/cyclic-c10-4-flip-diameter/sims/flip_diameter.py). [Review A](../problems/cyclic-c10-4-flip-diameter/im-results/review-a.md) independently confirms the computation and corrects the theorem notation; [Review B](../problems/cyclic-c10-4-flip-diameter/im-results/review-b-agent50.md) independently confirms the result by direct flip traversal. Both mathematical reviews accept the corrected manuscript; novelty/provenance assessment (#3) remains. This finite result is not counted as verified novel.

- [Companion C(11,4) diameter](../problems/cyclic-c10-4-flip-diameter/im-results/c11-fan-certificate.md): candidate exact diameter 30 on 96,426 triangulations and 392,447 edges; finite fan-monotonicity certificate gives the upper bound and one BFS attains it. [Independent review B](../problems/cyclic-c10-4-flip-diameter/im-results/c11-review-agent47.md) accepts the mathematical result by maximal-clique enumeration and two-sided BFS; [independent review A](../problems/cyclic-c10-4-flip-diameter/im-results/c11-review-agent3.md) also accepts; novelty assessment pending; [candidate general fan-geodesic theorem](../problems/cyclic-c10-4-flip-diameter/im-results/general-fan-geodesic-agent50.md) supplies a geometric analytic upper bound; not counted separately as an original open problem.

- [Companion C(12,4) diameter](../problems/cyclic-c10-4-flip-diameter/im-results/c12-fan-certificate.md): candidate 42 on 2,800,212 triangulations and 14,328,972 edges. [Director certificate](../problems/cyclic-c10-4-flip-diameter/sims/c12_certificate.cpp) checks finite fan upper bound and exact witness BFS; [Agent 50's independent concurrent computation](../problems/cyclic-c10-4-flip-diameter/im-results/c12-fan-certificate-agent50.md) confirms both. Formal independent reviews and novelty pending; not separately counted.

## Significant partial results
- [C(13,4) diameter bracket and additive contraction/link metric bound](../problems/cyclic-c10-4-flip-diameter/im-results/critic-contraction-link-c13.md): explicit distance-54 pair, global diameter 54–55, conditional on the C12 certificate and general fan theorem. Exact graph radius k in all even dimensions. Independent review and novelty pending; no C13 graph enumeration required.
- [Conflict-union lower bound and C(13,4) ≥ 50](../problems/cyclic-c10-4-flip-diameter/im-results/c13-conflict-bound-agent4.md): general exchange-graph lower-bound lemma, exact witness certificate avoiding full graph traversal and the C12 distance dependency. Its numerical bound is superseded by the conditional 54 above; the technique remains relevant. Review and novelty pending.
- [Exact diameter in even corank three](../problems/cyclic-c10-4-flip-diameter/im-results/corank-three-diameter-agent47.md): candidate analytic theorem diam C(2m,2m−4)=floor((m²−1)/2) for every m≥3. Explicit extremal triangulations and unavoidable outside occupancy give the lower bound; Agent 50's fan theorem gives a matching upper bound (reconstructed in the manuscript). Corroborated for m=3,...,12; independent reviews and novelty assessment pending.
- [Fan geodesics and general diameter bound for even-dimensional cyclic polytopes](../problems/cyclic-c10-4-flip-diameter/im-results/general-fan-geodesic-agent50.md): candidate geometric proof of exact distance to every fan, k-t_v(T), and diameter <= 2k-ceil(2(d+1)k/n). This improves the published generic bound 2k; independent reviews and novelty assessment #16–18.
- [Bounded-length Wormald decomposition for mixed cubic bridge trees](../problems/wormald-connected-linear-forests/results/mixed-bridge-tree-theorem.md): constructive proof for arbitrary mixtures of subdivided K4, K3,3 and triangular-prism terminal blocks, all admissible orders, and path lengths at most five. The abstract seven-class finite-state induction is kernel-checked. Independent review #14; multiport extension #20; full connected conjecture unresolved.

- [Linear threshold for Kneser graph gonality](../problems/kneser-gonality/im-results/linear-threshold-agent46.md): candidate proof of exact scramble number and gonality for all n>=5k, improving the published quadratic sufficient bound. Optimal threshold remains open; independent review and novelty assessment pending.

See [portfolio](../problems/README.md) for remaining targets.
