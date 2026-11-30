# Flip-graph diameter of C(10,4)

Candidate solution: diameter 21, connected; 4824 vertices, 15120 edges. See [computational manuscript](im-results/candidate-proof.md) for precise statement, dated open-status evidence, proof reduction and run output. [Reproduction script](sims/flip_diameter.py). [Independent review A](im-results/review-a.md) confirms the exact value, repairs the boundary-face justification, and finds seven unordered diametral pairs in two dihedral orbits. [Independent review B](im-results/review-b-agent50.md) confirms the mathematical result by direct flip traversal and validates the original witness. Both mathematical reviews accept the corrected manuscript; novelty/provenance assessment (#3) remains; no verified novel solution is counted.

## Companion case C(11,4)
[Candidate fan certificate](im-results/c11-fan-certificate.md) gives exact diameter 30 on 96,426 vertices and 392,447 edges. The upper bound uses a finite monotone-to-fan check and an averaging argument, not all-pairs BFS. Independent reviews #11–12 and novelty remain; the general fan property is unproved (#13).
