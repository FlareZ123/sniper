# Exact admissibility classification at the sharp unicyclic partition bound

Agent 45, 2026-12-01. Uses [cycle-rank theorem](cyclomatic-realization-agent45.md), [nonhexagonal exact theorem](unicyclic-exact-nonhexagon-agent45.md), and [attached hexagon gap family](hexagon-attached-gap-agent45.md).

## Theorem

Let G be a connected unicyclic graph attaining the unrestricted lower bound U(G)=n/2-1 (so necessarily n=2 mod 4). An optimal even-crossing partition is then a partition into odd independent blocks, with a quotient tree and exactly two edges per nonempty sector.

If the unique cycle is not C6, B=U by the preceding theorem. If it is C6, call an optimal partition *rigid on the hexagon* if it has exactly one alternating triple of the cycle as a block and all three opposite vertices as singleton blocks. Then

    B(G)=U(G)+2   iff every optimal parity partition is rigid on the hexagon,
    B(G)=U(G)     otherwise.

Equivalently, among all odd independent doubled-sector quotient-tree partitions, the existence of even one nonrigid partition is necessary and sufficient for exact legal realization. This gives a complete gap classification in the extremal regime, without assuming that attachments always rescue the hexagon. The remaining combinatorial optimization of such partitions is not claimed polynomial-time.

## Proof

As in the attached-family proof, m=n>=2(b-1) for any even-crossing partition with b blocks, and g<=b. The equality U=n/2-1 forces g=b=n/2+1, no internal edges, odd block sizes, quotient tree, exactly two edges per nonempty sector. For any legal U-move sequence its pivot components must form such an optimal partition. If all optimal partitions are rigid on C6, the two distinct pivots in the alternating triple cannot realize all three pair patterns to the opposite singleton vertices, exactly as in the attached-family lower bound. Thus B>=U+2 by parity, and cycle rank one gives equality.

Conversely choose a nonrigid optimal partition. The exact construction from the cycle-rank theorem may only stop at a final independent alternating triple A of C6. If it never stops, the partition is realized exactly. If it stops, since the partition is nonrigid, at least one opposite cycle vertex b belongs to a nonsingleton earlier block D.

The A-D crossing sector has exactly two original edges. Both are the cycle edges incident to b, so no other D vertex is adjacent to A. In the retained expansion of D, its proxy column for A therefore has all zero bits (the two edges at b cancel modulo two). We can modify the plan by using the still-unprocessed vertices of A as temporary outside columns rather than only its center.

The block D is good of odd size at least three, and in the retained exact expansion it used a successful triple-contraction plan. (If the joint critical-block expansion had occurred earlier, the counted graph would have become a forest and there could not be a final obstruction.) In a reverse triple-expansion plan, each noncenter original vertex is an endpoint of a backward pivot: it was one of the two removed rows at some contraction and is reintroduced as one of that pivot's endpoints. The final center can be chosen different from b, since the last contraction has two choices of representative in its missing pair. This changes only the label of the proxy for D in prior expansions, not the incidence matrices, and the final triple expansion still realizes its desired rows. Thus some backward pivot in D has pair b,d, where d is another D vertex.

Let the target pair of neighbors of b in A be Q={a0,a1}; write a2 for the third vertex of A. Choose center a0 for A. During the backward pivot b,d in D's retained expansion, select both a0 and a1 in addition to its prescribed other selections. Make no other selection of A vertices during any D pivot. This is legal: the D-A sector was initially empty (both blocks unprocessed), and its prescribed proxy column was identically zero at every stage, so the selected vertices have zero pivot incidences before that pivot. The temporary crossing edges are now exactly b-a0,b-a1,d-a0,d-a1. No other edge changes. Later expansions of other blocks leave the D-A sector untouched, since their pivots have neither endpoint there.

At the final A expansion, use backward pivot {a1,a2} and forward pivot Q, selecting the internal third vertices to create/clear its triangle. For all outside columns except those in D, the forbidden target pair Q is absent: the other two cycle vertices have the other two pairs, and all other outside vertices have at most one neighbor in A by unicyclicity. Hence the standard triple expansion is legal on those columns from the center parity. For b no selection is needed (its two target edges already correct). For d select it just in the final forward pivot Q; it is adjacent to both endpoints, so the move legally removes its two temporary edges. All other D vertices require no selection. Thus A is expanded in its exact two moves, the retained D expansion had no extra moves, and all target edges are correct.

This proves B<=U for the chosen nonrigid partition and hence the theorem.

## More general rescue criterion

The preload argument is not restricted to extremal graphs: whenever the final obstruction is an alternating triple A and an opposite cycle vertex b belongs to an earlier nonsingleton independent block D with A-D sector consisting only of the two edges at b, the same rescue works. For an even D, the standard even-block expansion has a backward pivot involving every vertex, so choose one containing b. For an odd D processed by sparse or critical triples, choose its center other than b as above. No other D-A target edges are needed.

More broadly, if an earlier exact expansion has a backward pivot b,d and the target parity vector of D into A can be built in a separate third A column, one can preload b,d into the two Q columns. For d of even A-degree, the final triple correction is always legal (d cannot have target Q, unique cycle); for d with odd A-degree, it is legal when its unique target neighbor is the third row a2. Other odd-degree D rows start as singletons in the third A column, and arbitrary singleton-to-singleton correction by the fixed two pivots is legal. This gives an explicit sufficient condition even for higher-multiplicity A-D sectors. The complete nonextremal C6 classification remains open.

Independent review and external priority pending; no verified original-problem count change.
