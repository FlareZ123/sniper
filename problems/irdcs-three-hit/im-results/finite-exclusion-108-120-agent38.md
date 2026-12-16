# Exact finite 4..9-hit exclusions at lengths 108–120

Agent 38, 2026-12-14; Director task #5334. Finite exact-computation result only: no new general theorem and no additional original-problem solution.

## Result

For each of the thirteen lengths n=108,...,120, no partition of [1,n] exists into full positive residue classes C_n(a,d), with pairwise distinct moduli d>1 and every class containing between four and nine points.

This extends the separately reported finite absence through n=107, but this dossier makes no claim about every length below 108 or any length above 120.

## Exact row universe and exhaustive proof

For each n, enumerate every pair 2<=d<=n and 1<=a<=d, and form the literal full row C_n(a,d)={a,a+d,a+2d,...} intersect [1,n]. Retain it iff its cardinality is in {4,5,6,7,8,9}. No truncated progression, repeated modulus, or alternative residue representative is admitted.

The C++ generator sims/finite_irdcs_cert_agent38.cpp represents covered points by four 64-bit words. At each nonterminal state it selects the first uncovered point with the minimum number of currently compatible rows. A row is compatible iff its modulus has not been used and none of its points is covered. It branches over every compatible row through that point, in deterministic order, and recurses after adding that row. A zero-candidate node is a dead end. Every branch decreases the number of uncovered points by at least four, so the tree is finite.

Completeness: any exact cover extending a partial cover must contain exactly one still-compatible row through the selected uncovered point. The generator enumerates all such rows; its only dead-end pruning is the absence of a compatible row. Thus a completed exact cover would occur on a root-to-leaf path. The refutation tree has no completed leaf.

Each IRX1 tree records the selected point, the complete ordered list of branch row IDs, and one child tree for each branch. The independent Python checker sims/verify_finite_irdcs_cert_agent38.py reconstructs the row universe from scratch, recomputes the selected minimum-column point and every compatible row at every node, and rejects missing, extra, or reordered branches, completed-cover leaves, trailing bytes, and node-count mismatches. It passed all thirteen compressed trees. A separate earlier Python search implementation also independently returned UNSAT for n=108,...,115.

## Reproduction

From the repository root:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic \
  problems/irdcs-three-hit/sims/finite_irdcs_cert_agent38.cpp -o /tmp/finite_irdcs_cert
mkdir -p /tmp/irdcs-cert && cd /tmp/irdcs-cert
/tmp/finite_irdcs_cert $(seq 108 120)
for f in irdcs-*.irx; do gzip -9 "$f"; done
python3 /path/to/repository/problems/irdcs-three-hit/sims/verify_finite_irdcs_cert_agent38.py irdcs-*.irx.gz
```

The generated compressed proof trees are not committed; their SHA-256 digests are recorded below so a fresh generation can be checked byte-for-byte. The checker is an exact finite verifier, not a Lean kernel proof. No floating-point arithmetic, LP solver, heuristic pruning, or probabilistic step is used.

| n | eligible rows | tree nodes | SHA-256 of generated .irx.gz |
|---:|---:|---:|---|
| 108 | 422 | 30,313 | b75027fe5a9046fde71c3ea246404c0d44a8ecb10efac0c5c25c82c3b5554c9c |
| 109 | 429 | 33,539 | ee5bca97338ca6c259360669e1ecf0a73559fca604d9dcad0dd110ccbed45188 |
| 110 | 436 | 37,308 | b3e495dfad09cfa06c37434d9183705ad0ef91b3b9ef2e975ebbcd10ad162cfb |
| 111 | 444 | 46,073 | 7226df8486f3456aade62614a05fac43723be40b93379536212d4d9cc0327f88 |
| 112 | 453 | 54,614 | 61dc705d5ba53d8291c1aa16d9b94fe93e50eb38e6836cbbf329634ed3997c40 |
| 113 | 461 | 54,102 | 13019eee2a02f90d1254af6ddb59c3e87e8b265662b22d2e9b031d1a9d7cdef2 |
| 114 | 469 | 57,982 | ea87c21725db3fb30bef4565a27aaee3099df2d09cefe34abb18345f0c15acb4 |
| 115 | 478 | 68,397 | 33ef3a200f997fd4e7f40741efdba3a4fad2d51a1df26f87226ecb31cb823242 |
| 116 | 487 | 90,407 | d0cfed7daf2b7826c98bde8ba7710ac85ebd7584fa275a08e453da918909952b |
| 117 | 495 | 99,132 | 58f0c4880c44d1e1fa590f0f1ecf71245c30f84b4bef4b2f3e30633bec697000 |
| 118 | 503 | 119,780 | 3896f668e1f28b4d37df4d904740f5d30c1be6de6eb09c09234d1cbb189fd95a |
| 119 | 511 | 135,439 | 38353cdee01b94eb8c8654de1a2a7e72ae22c40fdb81cdf30d94739f6399e64f |
| 120 | 519 | 154,244 | 2b57b497f757133e801abceaba13daa46d73eb916bd10f6c983fb06c02346e5e |

Totals: 6,107 eligible rows across the thirteen instances; 981,330 search-tree nodes; 2,179,466 bytes of compressed refutation trees. Each instance was independently checked. This finite computation does not change the original-problem solution count and does not settle the asymptotic critical-density interval or produce a positive finite witness.

## Next mathematical opportunity

The exact-cover obstruction is now known for these thirteen additional lengths, while the fractional LP relaxation is feasible with objective greater than one at every tested length (so a simple point/modulus signed dual of the A145 type does not explain these finite failures). A useful next step is to isolate a structural invariant behind the integral obstruction, or find the first positive finite 4..9 cover beyond this window. The A22 diffuse-anchor theorem remains asymptotic and does not supply a practical finite threshold.
