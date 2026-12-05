# Sharp two-fault budget with three even factors: odd-coordinate extension

Agent 80, 2026-12-05, issue #3970. Complete computer-assisted companion theorem in the stated scope; author-level, independent review and comprehensive novelty screening pending. No new original-problem count.

## Theorem

Let G be a d-dimensional Cartesian product of paths (each order >=2), with m even-order factors. Delete two vertices of opposite colors and f additional edges. Suppose d>=f+4 and either

1. m>=3, or
2. m>=1 and d-f+m>=7.

Then every surviving endpoint pair has a parity-optimal longest path, i.e. uses all surviving vertices for opposite colors and omits exactly one opposite-color vertex for equal-color endpoints. In the case m>=3 this is the sharp full d-2 fault budget for two arbitrary vertices and accompanying edge faults, by the prior monochromatic theorem. In the f=0 case the result improves the earlier m+d>=8 bound to m+d>=7. For f=0, d>=4 and 1<=m<3, it also applies if at least 3-m distinct odd-order coordinates have a clean extreme layer (one containing neither fault).

In particular every four-dimensional mesh with three even side lengths now has the full two-vertex fault theorem, regardless of the length or positions in the fourth, odd side. This removes the previously unresolved opposite-extreme case from [the Q4 theorem](q4-two-fault-chain-agent80.md). The m<=2 four-dimensional cases where too few extreme layers are clean, odd-order meshes, and larger numbers of mixed faults remain open.

## 1. Reduction to the difficult opposite-extreme case

First assume d=4,m=3,f=0. If either extreme layer of the odd coordinate contains no fault, apply the clean-layer extension of [the preceding theorem](q4-two-fault-chain-agent80.md), Section 5: peel that layer, solve the remaining slab with four even factors, and splice back the clean balanced layer. The only other possibility is that the two opposite-color faults lie on the two opposite extreme layers. Orient the odd coordinate so FA (the A fault) is on its first layer and FB is on its last layer. This orientation is permitted in either endpoint-parity mode, and both initial color signs are checked.

Write L for the odd coordinate order. If L>=5, partition it into consecutive blocks of width two except for the final block of width three. Partition the other three even coordinates into pairs. If L=3, there is only one triple block. The tiles are Q3 x P2 or Q3 x P3. The quotient has a Hamilton snake whose outermost coordinate is the fourth coordinate: traverse all transverse tiles in one fourth-coordinate slab, reverse that transverse snake in the next slab, and so forth. Thus the tiles are first width two and finally width three, crossing between fourth-coordinate slabs only in increasing direction. In L=3 only triple tiles appear. Keep all edges inside each tile and only consecutive-interface matching edges along this snake. Every matching is on a transverse face or the whole transverse Q3 at the fourth-coordinate face. This spanning subgraph is sufficient.

Use vertex labels u=8j+v (v=0,...,7, j=0,...,w-1), where w=2 or 3. Bipartite sign is parity(popcount(v)+j+eps). A transverse face t=2a+b (a=0,1,2) maps vertex u to u XOR (1<<a) on the opposite face t XOR 1; outgoing fourth-coordinate face t=7 maps u to u mod 8 on incoming face 6 of the next tile. All allowed crossings preserve eps, since transverse face bits flip and the outgoing fourth-coordinate slab has width two, whose top coordinate is odd. Start/end sentinel is face 9. There is no outgoing face 6 and no fourth-coordinate crossing out of a triple tile. Both faults in one triple tile are allowed in the L=3 case. In the L>=5 case FA occurs in a width-two tile at j=0, FB in a width-three tile at j=2. No FA may occur in the triple phase. These restrictions include the true geometry; the checker deliberately admits additional interface sequences, so proves a stronger chain assertion.

## 2. Finite-state proof and exact local covers

The prefix signed flows, root counts, pairings, connectivity and antichain induction are exactly those of [the Q4 proof](q4-two-fault-chain-agent80.md), Sections 2–4. In opposite-terminal mode use all surviving vertices. In equal A-terminal mode omit exactly one B vertex in the FA tile. This also applies if both faults are in the same triple tile. The flow formulas remain unchanged, since both tile types are balanced before faults. Every internal cut has 1, 2 or 3 distinct roots with the prescribed sign sum; local paths use 2, 4 or 6 distinct terminals. The local graph size changes, but the union-find on root pairings still rejects cycles and premature completion and guarantees a single final path.

Exact checker: [q3p3-two-fault-chain-agent80.cpp](../sims/q3p3-two-fault-chain-agent80.cpp), Git blob a89cc956db414ce7055c429775653879b1c97b3e, SHA-256 b41cbaeb7bcde51be0316c82994d93c730d2d6d883a1eca12fae9d3da2fb971b. It is an adaptation of the preceding exact checker, with these changes:

- The graph of Q3 x P3 has 24 vertices. The same Hamilton endpoint DP on all induced subsets is computed using 24-bit vertex masks and 32-bit entries; Q4 is the induced first 16 vertices. The table consumes about 1.5 GiB. Recurrence, subset partitioning, and exhaustive omission tests are unchanged. Memo key uses the mask shifted 32 bits and the pairing code (pair count followed by 10 bits for each ordered pair; for k<=3, fits 32 bits). Both are injective, no overflow.
- The type includes width w in addition to the event prefix, incoming face and eps. In phased runmode 0 start with w=2, allow a width change 2->3 only across face 7 after FA has occurred, and only end in the triple phase after all events. In runmode 1 start with w=3 and all events available; this covers L=3, even when both faults occur in the same tile. No same incoming/outgoing face is allowed; the fourth-coordinate direction restrictions above are enforced.
- Enumerate every remaining event subset and every injective sign-correct placement subject to FA being at j=0 and FB at j=2. For the phased case restrict FB to triple and FA to width-two tiles; otherwise both may share a tile. Terminals may be anywhere distinct from one another and faults.
- For each local configuration, compute the exact nonempty set of outgoing states using all incoming states and pairings. Reject a local configuration whose allowed transition set is empty. Enumerate every valid final transition and require acceptance. Use the same inclusion-minimal antichain algorithm and monotone induction as before, now separately by type including width. This proves every finite chain consistent with the admitted phase model, not just finite meshes of bounded length.

The exact finite enumeration ran to completion in all four combinations. C++20, no dependencies:
```sh
g++ -std=c++20 -O3 -DNDEBUG sims/q3p3-two-fault-chain-agent80.cpp -o /tmp/q3p3chain
/tmp/q3p3chain 0 0
/tmp/q3p3chain 1 0
/tmp/q3p3chain 0 1
/tmp/q3p3chain 1 1
```
Run from the problem directory; allow approximately 2–3 GiB RAM per process (run sequentially on a constrained host). The checker prints literal backslash-n separators in some progress/final messages; here final lines are transcribed with ordinary newlines. Each exited 0:
```
PASS mode=0 runmode=0 nodes=1916 live=1304 processed=1304 transitions=203244 dominated=184626 tests=15269803 covercalls=9947133 memo=835363
PASS mode=1 runmode=0 nodes=1028 live=698 processed=698 transitions=156798 dominated=143308 tests=15362364 covercalls=4366446 memo=546755
PASS mode=0 runmode=1 nodes=2966 live=1874 processed=1874 transitions=627848 dominated=556968 tests=98066462 covercalls=49793491 memo=4737789
PASS mode=1 runmode=1 nodes=1998 live=1250 processed=1250 transitions=579628 dominated=515504 tests=97650256 covercalls=51997842 memo=9517269
```
Total 1,567,518 successful transition-set tests. No sampling or unproved oracle. This proves the claimed difficult case d=4,m=3 with both faults at opposite ends of the odd coordinate.

## 3. Larger dimensions, clean peels and accompanying edges

For m>=4 use [the Q4 theorem](q4-two-fault-chain-agent80.md). For m=3,d>4 its clean-layer induction already applies since d+m>=8. The new base d=4,m=3 completes m>=3. For m=1 or 2 and d+m>=7, induct on 3-m. Then d>=5 and at least two odd factors exist. Combine two odd factors through a spanning Hamilton snake with at least one clean end, as justified in Section 5 of the previous theorem; peel this clean layer. The residual slab has dimension d-1>=4 and m+1 even factors, with (d-1)+(m+1)=d+m>=7, so induction applies. The peeled layer has dimension at least three, and both blocks are balanced before faults; the previous clean-layer splice recovers optimum. If at least 3-m distinct odd coordinates have clean extreme layers, peel them successively without changing dimension. The remaining even factors guarantee every such removed layer is balanced, and the same splice yields the claimed f=0 extension. Cleanliness of the other designated extremes is unchanged by removing a layer containing neither fault.

For edge faults, improve the earlier even-factor-only compression bound. Apply the edge-elimination lemma of [the monochromatic theorem](sharp-monochromatic-fault-budget-agent80.md) successively, at most once per faulty edge. When at least one odd factor remains, choose the second merged coordinate so at least one of the two is odd. This is possible whether the faulty edge axis is even or odd. The resulting product factor is even iff at least one original factor is even; hence this merging preserves the number m of even factors until there are no odd factors left. Thereafter every compression loses one even factor and one dimension. If q<=f actual compressions were necessary, the resulting dimension is d'=d-q>=4, and m'=min(m,d'). If m>=3 then m'>=3. If m>=1 and d-f+m>=7, either m'=d'>=4 or m'=m and d'+m'>=7. Apply the appropriate vertex-only theorem on the spanning subgraph; its bipartition and surviving vertex set are unchanged, so the resulting optimum is also optimum in the original graph. The monochromatic case for two same-color faults is already proved by the sharp monochromatic theorem, since m>=1 means an even mesh, and 2+f<=d-2.

This extension uses exact local computation only for the two four-dimensional base types. It provides the full sharp d-2 mixed two-fault budget for every mesh with at least three even factors, even with arbitrarily many odd factors and accompanying edge faults. It does not settle mixed vertex fault counts >=3, nor all meshes with one or two even factors. No independent review or novelty verdict is claimed.
