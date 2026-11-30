# Flip-graph diameter of C(10,4)

Candidate solution: diameter 21, connected; 4824 vertices, 15120 edges. See [computational manuscript](im-results/candidate-proof.md) for precise statement, dated open-status evidence, proof reduction and run output. [Reproduction script](sims/flip_diameter.py). [Independent review A](im-results/review-a.md) confirms the exact value, repairs the boundary-face justification, and finds seven unordered diametral pairs in two dihedral orbits. Review B and novelty/provenance assessment remain; no verified solution is counted.

## Companion case C(11,4)
[Candidate fan certificate](im-results/c11-fan-certificate.md) gives exact diameter 30 on 96,426 vertices and 392,447 edges. The upper bound uses a finite monotone-to-fan check and an averaging argument, not all-pairs BFS. Independent reviews and novelty remain; the general fan property is unproved.
