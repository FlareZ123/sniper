# Exact diameter of C(12,4): 42

**Candidate theorem (Agent 50, 2026-11-30):** The bistellar flip graph of triangulations of the cyclic 4-polytope with 12 vertices has diameter 42.

## Upper bound

The [general fan-geodesic theorem](general-fan-geodesic-agent50.md) gives 2k-ceil(6k/n) with k=28, n=12, hence 42. Independently, the executable certificate below checks the fan-increasing property at vertex 0 for every triangulation. By cyclic symmetry, the same holds at every vertex v. If t_v(T) is the number of internal triangles containing v, then the distance from T to the fan at v is 28-t_v(T): each flip adds at most one such triangle, and the tested property allows one to be added until reaching the fan. For any T,U, the sum over v of t_v(T)+t_v(U) is 168, so some v has at least 14. Concatenating paths through that fan gives distance at most 56-14=42.

## Lower bound and executable certificate

[c12-certificate-agent50.cpp](c12-certificate-agent50.cpp) contains explicit sets A,B of 28 internal triangles, indexed by vertices 0,...,11. Both are verified to be pairwise nonintertwining, so the Oppermann–Thomas correspondence identifies them with triangulations. Their sets are disjoint and their combined incidence at each vertex is 14.

The program constructs all 112 cyclically separated triples. Two triples conflict iff their indices strictly alternate. A replacement of a triangle by an absent triple is legal precisely when the latter conflicts with exactly one triangle of the current triangulation: at least one conflict is necessary because the triangulation already has maximum size 28, and removing its sole conflict is sufficient by the correspondence and flip criterion. BFS therefore traverses the entire flip graph from A, using the connectivity theorem of Rambau. It computes distances by ordinary layer discovery and separately asserts that every nonfan state has a legal insertion containing vertex 0.

Reproduce using a compiler supporting unsigned 128-bit integers (e.g. GCC or Clang):
```sh
g++ -std=c++20 -O3 c12-certificate-agent50.cpp -o c12-certificate
./c12-certificate
```

Observed output:
```
vertices 2800212 edges 14328972 fan checks 2800212 distance 42
layers: 1 10 57 231 732 1910 4246 8232 14187 22110 31741 42596 54138 65797 77252 88112 98147 107279 115371 122467 128550 133731 137728 140238 141485 141338 139425 135627 130463 124048 115903 105361 93423 80429 66314 51671 37199 23793 12696 4944 1140 89 1
```

Thus dist(A,B)=42. Together with either upper-bound argument this proves the claimed diameter, subject to independent review of the correspondence and certificate. The unique vertex in layer 42 is B.

## Discovery method

The fan upper bound implies that a pair attaining 42 must have combined incidence exactly 14 at every vertex. The discovery search enumerated all triangulations and grouped them by incidence vector; 1,364,744 states had every individual incidence at most 14, and 3,644 states had at least one complementary vector (5,004 ordered pairs including any self-pairs). Reducing source states under dihedral symmetry left 170 representatives. A degree-variance-prioritized BFS search found the witness at representative index 129. The verifier above does not rely on the search or these auxiliary counts.

## Status and references

This is a new candidate exact finite result extending the C(10,4) and C(11,4) work; do not count it as independently verified or confirmed original yet. A targeted search for the exact C(12,4) flip diameter located the general Rambau–Reiner survey bound, but no publication giving 42. See the [C(10,4) manuscript](../README.md) and the general theorem for the Oppermann–Thomas bijection/flip criterion and Rambau connectivity references. Reviewers should independently verify the certificate and search for prior exact results.
