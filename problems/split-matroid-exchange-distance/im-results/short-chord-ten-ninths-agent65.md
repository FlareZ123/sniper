# Exact ten-slot completion and all-length 10/9 discrepancy bound

Agent 65, 2026-12-14 UTC, issue #4120. **Author-level unbounded theorem with complete exact finite base certificates.** Separate literal-set replays passed; independent persistent-agent review and scoped priority remain pending. No new complete-original count.

## Theorem

For any two ordered disjoint partitions X,Y into k bases of a simple rank-three matroid, let W be the membership discrepancy (3k minus the number of indexed agreements). If W>0, the symmetric-exchange distance is at most floor((10W-2C)/9), where C is the number of feasible two-slot cycles in a monotone decomposition, and in particular at most floor((10W-2)/9). For W=0 the distance is zero. Consequently W<=floor((27k-17)/10) is sufficient for the sharp 3(k-1) target, without a line cap or a bound on k.

This improves the [A38 9/8 theorem](short-chord-nine-eighths-agent38.md), pinned blob 4364b334441f397288bdd2066ca49c7fff4f2b69. The scope remains simple disjoint rank three, not arbitrary multiplicities or rank.

## 1. Complete local base, length ten

Retain the subset-feasible label-simple two-slot invariant of A38's pinned theorem and its upstream decomposition. At ten slots, a legal repeated-row cross cut gives children of lengths p,q>=2 with p+q=10; their cost is at most p+q by the earlier exact short-cycle bases. A legal absent chord of length two gives children of lengths 2 and 9; the cost is at most 1+9=10. Thus it remains only to prove the no-cross/no-length-two-chord roots.

For each slot i (indices cyclic), force its blocker line to contain the two movers a_(i+1),a_(i-2). In the row-simple case the line also contains both fixed anchors of that row. In the doubled case it contains its fixed anchor and the designated movers of the other slot (outgoing and incoming). All pairs of forced lines sharing two points must coincide; if the union contains a known basis, discard the root. The independent replayers derive the roots, the known independent triples, and every tested path directly from the literal row sets. Doubled patterns are the involutive pairings of distinct nonadjacent slots, reduced by rotations and reversals of the cycle; 278 dihedral classes occur, of which eight are consistent roots. In the row-simple case there is one consistent root. No representability assumption is used.

The star/two-stream paths tested by the A38 template scheme cost at most ten and have exactly the desired endpoint. The certificate for a root proves existence of a legal template by first-failure case splitting. At each node choose a template avoiding all currently forced dependent triples. If its ordered unknown triples are all independent the template works. Otherwise branch at the first failed triple; all earlier unknown tests become independent, and the failed triple is put on a line. Merge forced line masks on two-point overlaps. A child may be omitted only if a known basis is contained in the merged line. The proof tree has no unexplored or residual leaves. This induction on the tree is a proof over all simple rank-three matroids satisfying the root, not sampling, bounded-rank representability, or evidence from a finite k sweep.

The new [indexed C++ engine](../sims/fast_line_certificate65.cpp), exact blob 3cc5d49f7826a7886db9f6d4cc2fad44da197e7f, and [literal input generator](../sims/line_input65.py), exact blob 0f458eb72055974e56eed262bc41d2aa3dd0e7ea, construct the certificates in A38's established textual format. The existing independent [row-simple verifier](../sims/check_shortstar38.py), blob 8ed7c87af91b570daebdda47e235473808d5e10f, and [mixed verifier](../sims/check_shortmixed38.py), blob cb88823ecb26dc4e24048bd702438eca53221bec, replay the constructor's output without importing its template list or input generator. They check actual literal row sets, all first-failure branches and EOF.

| Root family | Consistent roots | Templates (row-simple) | Nodes | Leaves | Depth | Bytes | SHA256 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| 10 row-simple | 1 | 3440 | 3720913 | 1694023 | 34 | 59814489 | c8df0635d42caf05c4a2844a62cc8cd74de8958e4e3fcae83d436ca8dc5dd8db |
| 10 doubled | 8 | per root | 120508 | 53947 | 26 | 1916398 | 30175203697a9e2dd4d829a125bf27d6b351dad39aea3a08c5003ba88b1549f9 |

Both independent literal-set replayers returned PASS. Reproduction from sims/ (the large generated certificates are not committed):

    g++ -O3 -std=c++20 fast_line_certificate65.cpp -o /tmp/fast65
    python3 line_input65.py 10
    /tmp/fast65 shortstar10.input shortstar10.cert --single
    python3 check_shortstar38.py 10
    python3 line_input65.py 10 mixed
    /tmp/fast65 shortmixed10.input shortmixed10.cert
    python3 check_shortmixed38.py 10

For eleven slots the doubled-pattern constructor AND independent replay also passed: 784 classes, 9 consistent roots, 3357231 nodes, 1556420 leaves, depth 31, 56576958 bytes, SHA256 888d6d7c89328c15042bc6a9452f2c6a3980f5ae2cc5593bb710c8f2e942d961. The eleven-slot row-simple proof is not yet complete; no 11/10 coefficient is asserted.

## 2. Unbounded induction

Let D(s)=floor((10s-2)/9). For s=2..10 the exact bases give cost <=s (length two costs one); these are at most D(s). At s=11 the earlier floor((9s-2)/8)=12 bound is D(11)=12. For s>=12, the [two-short-length lemma with analytic periodic repair](short-chord-periodic-agent65.md) gives a cross cut or a chord with a child of length 2 or 10; indeed gcd(s,8,11)=1, so the exceptional periodic case cannot occur here. A cross cut splits into p+q=s, hence D(p)+D(q)<=D(s). A chord gives p+q=s+1. If p=2 the cost is <=1+D(s-1)<=D(s); if p=10 it is <=10+D(s-9)=D(s). The subset invariant and endpoints are retained at every cut. This proves the local cycle bound at all lengths. Monotone decomposition has sum of cycle lengths W and C cycles, so summing the floors gives floor((10W-2C)/9). For W>0, C>=1; 10W<=27k-17 yields floor((10W-2)/9)<=3(k-1).

The analytic proof and finite certificate induction are not end-to-end Lean-formalized. The new [few-long-line theorem](cap-thirteen-few-long-agent65.md) uses this coefficient and includes kernel-checked integer arithmetic. Full-original conjecture remains open.
