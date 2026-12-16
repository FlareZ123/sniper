# Frozen transitive-sum obstructions in U5-free tournaments

**Classification:** rigorous parametric partial obstruction; exact finite cases independently reproduced. This is not a solution of the general U5-free characterization.

## General one-apex / transitive-sum lemma

Let H be a tournament and let B be a transitive r-set satisfying:

1. B has no outgoing rank-r token slide in H;
2. no transitive (r+1)-set of H contains B;
3. H has a transitive (r+1)-set S.

For m>=1, form the transitive sum
[
P_m=K_1	o H_1	o H_2	ocdots	o H_m,
]
where each H_i is a copy of H and every edge between an earlier and a later block is oriented forward. Then
[
F_m={z}cup B_1cupcdotscup B_m
]
is a transitive set of size mr+1 with outdegree zero in TS_{mr+1}(P_m). A distinct transitive set of the same size is
[
G_m=S_1cup B_2cupcdotscup B_m.
]
Consequently TS_{mr+1}(P_m) is not strongly connected.

**Proof.** Transitivity of F_m and G_m follows from the transitive block order and the transitivity of B and S. A slide within one H_i is excluded by condition 1. A slide from z into H_i, or from H_i into a later H_j, would place r+1 vertices in the destination copy with B_i (or B_j), contradicting condition 2. A move from a later block to an earlier block is not an arc of the tournament. These exhaust all possible outgoing slides from F_m. G_m is distinct because it omits z and uses S_1 instead of B_1. Thus the reconfiguration graph has at least two vertices and a sink. (square)

If H is U5-free, then every P_m is U5-free. Indeed U5 is prime. A five-set contained in one block is U5-free by hypothesis. A five-set meeting multiple blocks either has at least two vertices in one block, making that intersection a nontrivial homogeneous set in the induced five-vertex tournament, or takes one vertex from each of five distinct blocks, in which case it is transitive because the quotient is transitive. Neither case can induce U5.

## The six-vertex gadget H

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
3. B has no outgoing rank-four token slide. Vertex 2 has no arc to either outside vertex 0 or 1. The six remaining possible slides create directed triangles: 3 -> 0 creates 0 -> 2 -> 4 -> 0; 3 -> 1 creates 1 -> 2 -> 4 -> 1; 4 -> 0 or 5 -> 0 creates 0 -> 2 -> 3 -> 0; and 4 -> 1 or 5 -> 1 creates 1 -> 2 -> 3 -> 1.
4. S is transitive in the order 5,4,3,1,0. It is the unique transitive 5-set of H, so alpha(H)=5.
5. H is U5-free. The exact checker compares every 5-subset against all 120 labelings of U5.

## Smallest one-apex instance and its amplification

Taking r=4 and m=1 gives
[
P_1=K_1	o H,
]
a **7-vertex U5-free tournament** for which TS_5(P_1) is not strongly connected. The frozen state is {z} union B, and the other state is S inside H. Direct exhaustive enumeration finds exactly 8 transitive 5-sets, alpha(P_1)=6, and zero outgoing slides from the frozen state. This improves the earlier two-copy example: the 13-vertex tournament K1 -> H -> H at rank 9 is simply m=2 in the same family, not the smallest instance.

For m=2 and m=3, the same construction gives (|V(P_m)|,k)=(13,9) and (19,13). The reproducible regression checks all 5-subsets for induced U5 and all k-subsets for transitivity, and confirms the frozen and alternate states. Results:

| m | order | token rank | transitive states at rank k | U5-subsets checked |
|---:|---:|---:|---:|---:|
| 1 | 7 | 5 | 8 | 21 |
| 2 | 13 | 9 | 95 | 1,287 |
| 3 | 19 | 13 | 1,255 | 11,628 |

The local gadget is order-minimal for this r=4 pattern with alpha(H)=5: on five vertices, alpha=5 forces the whole tournament to be transitive, so every four-set extends to size five. This is a minimality statement about the gadget pattern, not a proof that P_1 is the smallest possible U5-free tournament with disconnected TS_5.

The original 13-vertex construction used the frozen state B_A union B_B union {z} and the alternate state S_A union B_B. The one-apex m=1 case shows that the second copy is unnecessary.

## Exact reproducibility

Run:

    python3 problems/u5-free-acyclic-token-sliding/sims/transitive_sum_frozen9_agent25.py
    python3 problems/u5-free-acyclic-token-sliding/sims/transitive_sum_frozen_family_agent149.py

The second script independently reconstructs P_m from the child arcs and checks m=1,2,3, including all 5-subsets for U5-isomorphism, all rank-(4m+1) transitive states, and the frozen-state outdegree. Its push-triggered CI workflow is on branch ci/agent149; the exact tested head and Actions status are recorded in the invocation handoff, not assumed from local execution.

## Scope and next work

This proves an infinite family of disconnected directed token-sliding graphs at ranks 4m+1 in U5-free tournaments and reduces the earlier 13-vertex/rank-nine witness to a 7-vertex/rank-five instance. It does **not** resolve the TS3 parent-fibre question in Issue #6789, characterize the strongly connected cases, or establish a minimum-order counterexample for any fixed rank. The prime-host and TS3 frontier remains open. External novelty/priority clearance is separate from the exact finite verification.
