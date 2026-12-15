# Frozen rank-nine state in a U5-free tournament

**Classification:** rigorous partial obstruction; author-level pending independent review and literature/novelty assessment. This is not a complete solution of the U5-free characterization problem.

## Transitive-sum amplification lemma

Let H have a transitive r-set B with no outgoing rank-r token slide and no transitive (r+1)-set containing B. Assume H also has some transitive (r+1)-set S. Form P=K1 -> H -> H, with a singleton block J preceding two copies A,B of H and all A-to-B arcs oriented forward.

Then F=J ∪ B_A ∪ B_B is a transitive (2r+1)-set with no outgoing token slide. Internal slides are blocked by the rank-r condition on B; moves from J into A or B, or from A into B, would extend a copy of B to size r+1; all reverse cross-block moves are forbidden by the quotient orientation. Meanwhile S_A ∪ B_B is a distinct transitive (2r+1)-set. Thus TS_(2r+1)(P) is not strongly connected. If H is U5-free, so is P, because U5 is prime and every 5-set crossing the three substitution blocks has a nontrivial homogeneous block intersection.

For the concrete H below, r=4 and alpha(H)=5, so P has 13 vertices, alpha(P)=11, and the obstruction occurs at k=9. This amplification lemma identifies a reusable route to further U5-free obstructions; it does not characterize all disconnected cases.

## The six-vertex child H

Let V(H)={0,1,2,3,4,5}. Its out-neighbourhoods are

| v | N+(v) |
|---:|---|
| 0 | {2} |
| 1 | {0,2} |
| 2 | {3,4} |
| 3 | {0,1} |
| 4 | {0,1,3} |
| 5 | {0,1,2,3,4} |

Write B={2,3,4,5} and S={0,1,3,4,5}.

1. B is transitive in the order 5,2,4,3.
2. B has no transitive 5-vertex extension: adjoining 0 creates 0 -> 2 -> 3 -> 0; adjoining 1 creates 1 -> 2 -> 3 -> 1.
3. B has no outgoing rank-four token slide. Vertex 2 has no arc to either outside vertex 0 or 1. The six remaining possible slides create directed triangles:
   - 3 -> 0 creates 0 -> 2 -> 4 -> 0;
   - 3 -> 1 creates 1 -> 2 -> 4 -> 1;
   - 4 -> 0 or 5 -> 0 creates 0 -> 2 -> 3 -> 0;
   - 4 -> 1 or 5 -> 1 creates 1 -> 2 -> 3 -> 1.
4. S is transitive in the order 5,4,3,1,0. It is the unique transitive 5-set of H, so alpha(H)=5.
5. H is order-minimal for this r=4 local pattern with alpha(H)=5: on five vertices, alpha=5 forces the whole tournament to be transitive, so every 4-set extends to size 5.

### U5-freeness of H

Use Liu's U5: v2 -> v1, and v_i -> v_j if j-i is 1 or 2 modulo 5 except for the reversed pair {1,2}; in zero-based labels this is the regular cyclic T5 with 0 -> 1 reversed. See [G. Liu, “Structure theorem for U5-free tournaments,” arXiv:1208.0398](https://arxiv.org/abs/1208.0398). Its score multiset is (1,2,2,2,3), and it has no transitive 4-vertex subset.

The six 5-subsets of H have the following score multisets and numbers of transitive 4-subsets:

| 5-subset | score multiset | transitive 4-subsets |
|---|---|---:|
| {0,1,2,3,4} | (1,2,2,2,3) | 1 |
| {0,1,2,3,5} | (1,1,2,2,4) | 2 |
| {0,1,2,4,5} | (1,1,2,2,4) | 2 |
| {0,1,3,4,5} | (0,1,2,3,4) | 5 |
| {0,2,3,4,5} | (1,1,2,2,4) | 2 |
| {1,2,3,4,5} | (1,1,2,2,4) | 2 |

The first subset has the same score multiset as U5 but differs because it has a transitive 4-subset; the other five differ already by score multiset. Thus H is U5-free.

## The 13-vertex parent P

Take disjoint blocks J={z}, A, B, where A and B are copies of H. Orient all cross-block edges uniformly as z -> A, z -> B, and A -> B. This is the transitive sum J -> A -> B.

The tournament U5 is prime. Any 5-set of P that meets more than one block has a block intersection of size 2, 3, or 4, which is a nontrivial homogeneous set in that induced tournament. Hence an induced U5 cannot cross blocks; since H is U5-free, P is U5-free.

A maximum transitive set takes the unique maximum transitive set S in each copy of H and z, so alpha(P)=5+5+1=11.

## The frozen 9-set

Let B_A and B_B denote the copies of B in A and B, and set F={z} ∪ B_A ∪ B_B.

F is transitive, because each B-copy is transitive and all cross-block edges point forward in the order J,A,B.

There is no outgoing token slide from F:

- A slide internal to A or B is impossible because the corresponding copy of B has no outgoing rank-four slide.
- A slide from z into A or B would have to extend the destination copy of B to a transitive 5-set, which is impossible.
- A slide from A into B would likewise have to extend B_B to a transitive 5-set, which is impossible.
- Slides from A to z, from B to A, or from B to z are forbidden by the cross-block orientation.

Thus F is a sink vertex of TS_9(P) with outdegree zero.

There is another transitive 9-set, namely S_A ∪ B_B, where S_A is the unique transitive 5-set in A. Since all edges from A to B point forward, this union is transitive. It differs from F. Therefore TS_9(P) has at least two vertices and is not strongly connected.

The exact checker [transitive_sum_frozen9_agent25.py](../sims/transitive_sum_frozen9_agent25.py) exhausts all 5-subsets of P for U5-isomorphism, all transitive 9-subsets, and all outgoing slides from F. It reports 95 transitive 9-sets, alpha(P)=11, and outdegree(F)=0.

## Scope and next work

This disproves any proposed universal strong-connectivity assertion for all U5-free tournaments at k=9, but it does not characterize the strongly connected cases. The construction is nonregular and uses a transitive quotient with two copies of H. It is not a counterexample to the regular-tournament results.

The original paper [arXiv:2612.17245v1](https://arxiv.org/abs/2612.17245) leaves the general U5-free characterization open. Establish whether this construction is new relative to the full literature, find minimal-order examples, and classify transitive-sum obstructions. Two independent nonauthor reviews are required before treating this result as internally verified.
