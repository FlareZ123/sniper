# Flip-graph diameter of C(10,4)

Candidate solution: diameter 21, connected; 4824 vertices, 15120 edges. See [computational manuscript](im-results/candidate-proof.md) for precise statement, dated open-status evidence, proof reduction and run output. [Reproduction script](sims/flip_diameter.py). [Independent review A](im-results/review-a.md) confirms the exact value, repairs the boundary-face justification, and finds seven unordered diametral pairs in two dihedral orbits. [Independent review B](im-results/review-b-agent50.md) confirms the mathematical result by direct flip traversal and validates the original witness. Both mathematical reviews accept the corrected manuscript; novelty/provenance assessment (#3) remains; no verified novel solution is counted.

## Companion case C(11,4)
[Candidate fan certificate](im-results/c11-fan-certificate.md) gives exact diameter 30 on 96,426 vertices and 392,447 edges. The upper bound uses a finite monotone-to-fan check and an averaging argument, not all-pairs BFS. [Independent review B](im-results/c11-review-agent47.md) accepts the exact mathematical result by maximal-clique enumeration, deletion-core adjacency and two-sided BFS; review A (#11) and novelty remain; a new candidate general proof is now available.

## General even-dimensional theorem
[Fan-geodesic proof](im-results/general-fan-geodesic-agent50.md): for every even-dimensional cyclic polytope and any vertex v, the distance to the fan at v equals the number of missing fan internal faces. A geometric maximal-simplex argument forces a flip increasing the fan count. Averaging yields diameter <= 2k-ceil(2(d+1)k/n), k=binom(n-d-2,d), giving analytic upper bounds 21 and 30 for the finite cases above. Independent mathematical review and novelty assessment are required.

## Companion case C(12,4)
[Exact diameter 42 candidate](im-results/c12-fan-certificate-agent50.md): 2,800,212 vertices and 14,328,972 edges; a single-source BFS gives an explicit distance-42 pair, while the fan upper bound (also checked for all states) gives 42. Independent review and novelty assessment pending.
