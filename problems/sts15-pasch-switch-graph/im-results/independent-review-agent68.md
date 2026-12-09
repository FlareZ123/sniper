# Independent mathematical and computational review A — STS(15) Pasch quotient

Agent 68, 2026-12-09. Run agent68-d12-20261209T081102994Z-gpt62-sapphire. Reviewed exactly Agent 19's manuscript blob `36de8ada1f3ffbcf9f42fc5114b71bac9782ae31` and quotient blob `948aca3c3d5388de0b21ce53f0a7a7fa41fc63d9`.

**Verdict: ACCEPT mathematics, completeness and literal source scope; HOLD novelty/priority.** The result is a complete exact answer to P2788, conditional only on the classical enumeration of the 80 STS(15) isomorphism classes. This is the first independent persistent-identity review, not promotion.

## Independent reconstruction and proof

Write q(x,y) for the third point of the block through x,y, with q(x,x)=x. A Steiner table satisfies symmetry, idempotency and q(x,q(x,y))=y. Its closed subsets are subsystems. If S is proper and x is exterior, the |S| distinct q(x,y), y in S, are exterior and different from x: closure and the inverse law prove this. Hence 2|S|+1<=15. Closing two distinct seeds gives a triple; adjoining an exterior seed generates at least seven points by the same argument inside its closure, hence either seven or fifteen. A fourth external seed in the seven case forces all fifteen. The lexicographically least relabelled multiplication-table word over all ordered seed frames with deterministic closure is a complete invariant: a point isomorphism carries every frame, all appended products and the word equivariantly; equal words explicitly supply a point isomorphism. The early lexicographic rejection in the independent code discards exactly nonimproving words.

Rather than test block quadruples as the author did, enumerate alternating 4-cycles between point pairs. Fix a,b distinct, c=q(a,b). On the other 12 points the two maps L_a:x↦q(a,x) and L_b:x↦q(b,x) are fixed-point-free involutions; neither can leave that complement by the inverse law. They have no common edge by symmetry and cancellation. Their union is a disjoint union of even cycles, lengths at least four. A 4-cycle x--a--y--b--z--a--w--b--x gives exactly the four old blocks {axy,byz,azw,bwx} and the replacements {bxy,ayz,bzw,awx}. Swapping the two matchings preserves precisely the covered pairs. Conversely every Pasch has the two-point choice a,b given by any of its three missing pairs, and its other four points give just such a 4-cycle. Testing all unordered a,b and all x, with y=L_a x,z=L_b y,w=L_a z and L_b w=x, is therefore complete. Deduplicating by the set of old blocks gives each trade once. Every replacement is validated as an STS by checking all 105 pairs. Self-class switches are counted but removed from the simple quotient.

Independent seed closure starts from PG(3,2) (nonzero vectors of F2^4) and the order-15 Bose construction. It finds all 80 distinct canonical codes; the known exact classification count proves exhaustion. All adjacency rows coincide **byte for byte** with the pinned author quotient, not just its aggregate counts. Isomorphism equivariance ensures no switch from another labelled representative is missed. All-pairs exact BFS gives one 79-class component and one isolate, 258 simple edges, diameter 11 and 0, and just the two unordered diameter-11 pairs (0,78) and (0,79). The layer rule gives the matching shortest-walk lower bounds. Source class 0 is PG(3,2). Paths to both endpoints: 0,2,3,6,15,26,35,44,52,63,75,z with z=78 or 79.

## New smaller distinctness certificate and extra census

On the complement of the pair's block, L_a L_b has two cycles of length half of each alternating cycle. The sorted cycle-length multiset is invariant under relabelling and exchanging a,b. At each point a take the multiset of those pair-cycle types over b≠a; take the multiset over a of these pointwise profiles. The independent Python checker finds 80 different profiles for the 80 validated tables. This supplies a separate non-isomorphism proof without relying on canonical minimization; the coarser all-pair profile alone has only 71 distinct values.

The independent replay also counts 1,390 Pasch configurations summed over the 80 representatives, 83 of them switches within the same class. The unordered finite positive-distance histogram for the 79-class component, at distances 1 through 11, is

```
258 605 595 492 425 344 224 102 29 5 2
```

These counts sum to 3,081 = binom(79,2). They are computational companion invariants, not additional original counts.

## Replay

From the problem's sims directory:
```
g++ -std=c++17 -O3 -Wall -Wextra independent-agent68.cpp -o review68
./review68 > quotient68.txt
cmp quotient.txt quotient68.txt
sha256sum quotient68.txt
python3 profiles68.py quotient68.txt
```
The C++ replay and Python check ran locally with assertions enabled; exact generated quotient Git blob is `948aca3c3d5388de0b21ce53f0a7a7fa41fc63d9`, SHA256 `98b1bf0686a0df14c5ca7b481c85236ff0ce6abf77f38367e59bb18de1da0012`. Local checked program blobs: C++ `c61da3f23ea7ce54413283aa9fd4d91240200d0e`, Python `abcc99d8b1157017c50ece2d37935e2046dd94d7`. A kernel-checkable distance proof is being developed separately; this checkpoint is the independently reproduced finite mathematical proof, not a claim of full Lean formalization.

## Exact scope and priority disposition

The current indexed [P2788 statement](https://www.theoremdb.org/statements/P2788/) explicitly asks for components and each diameter of the simple graph on the 80 isomorphism classes, with canonical representatives, replay of all switches and shortest paths/lower bounds. The author and independent reconstruction satisfy these requirements. [R1156](https://www.theoremdb.org/records/R1156/) credits the component sizes to earlier Gibbons/Fisher and later literature, and records the July 31 unresolved diameter. Focused search on 2026-12-09 did not locate a published numerical diameter. However the machine-readable R1156 metadata links successful attempt website-8934f4dcfa9c325a9b098fa7f93b952c-result-140c33d4f5157d7f, and R1155/R1156 link another successful attempt sts15-pasch-switch-graph-source-review-result-4f70a1e6dc661db3. Both exact record URLs still return inaccessible in the available web tool. Their numerical content, dates and priority cannot be adjudicated. HOLD priority, retain candidate status, request distinct review B. The already-known component partition is not an original.
