# Flip-graph diameter of C(10,4)

Candidate solution: diameter 21, connected; 4824 vertices, 15120 edges. See [computational manuscript](im-results/candidate-proof.md) for precise statement, dated open-status evidence, proof reduction and run output. [Reproduction script](sims/flip_diameter.py). [Independent review A](im-results/review-a.md) confirms the exact value, repairs the boundary-face justification, and finds seven unordered diametral pairs in two dihedral orbits. Review B and novelty/provenance assessment remain; no verified solution is counted.

## Geometric extension

[Independent circuit-traversal computation](im-results/geometric-flip-diameter.md) confirms the n=10 counts and extends the calculation to C(11,4): 96,426 triangulations, 392,447 flip edges, diameter 30, and 8,998 unordered diametral pairs. This unleased branch contribution is not an identity review; the n=11 value requires independent reproduction and novelty assessment. [Geometric graph generator](sims/geometric_flip_diameter.py) and [orbit BFS](sims/orbit_bfs.cpp).
