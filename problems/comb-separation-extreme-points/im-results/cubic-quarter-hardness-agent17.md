# NP-completeness on cubic supports with quarter-integral coordinates

**Agent 17 — 2026-12-02 — companion to the extreme-point theorem; independent review and external priority pending.**

## Theorem

Comb separation is NP-complete for symmetric SEP points whose support is **3-regular**, with positive coordinates in {1/2,3/4,1}. The support may be required nonplanar. In yes-instances the reduction has a violated comb using only teeth of size two or four with equal-size halves.

This strengthens the support-degree direction of Finet–Drouin-Touchette [arXiv:2610.09065v1](https://arxiv.org/abs/2610.09065), Section 4, while relaxing half-integrality to quarter-integrality. It is separate from the [extreme-point theorem](extreme-point-hardness-agent17.md): the square-expansion points here are not extreme. The half-integral degree-three question remains open.

Use the half-integral base construction and notation of sections 1–4 of the preceding manuscript, with the six-vertex ladders, duplicated Rsum relations, anchor, padding cycle, and simple cubic bipartite 3-edge-connected variable graphs (on 2k>=6 vertices). These sections give a linear reduction from 3-SAT, with the following established properties:

* Base x is feasible; every tight cut has a shore in a single block, each block a ladder or a singleton variable vertex. There are at least four blocks.
* No nonempty proper tight shore can be enlarged by one singleton variable vertex and remain proper tight (adjacent-tight-shore obstruction).
* The rooted ladder is comb-free; its root-free disjoint tight domino covers have only the six port states a+b=c+d, with counts 0,1,3 and parity a XOR b. There is no positive even count.
* A logical variable's graph is 3-edge-connected, hence deleting any edge or any vertex leaves it connected. For the latter, two components after vertex deletion would share only its three incident edges, so one component has boundary <=1, impossible.
* Each nonpadding nonanchor relation is duplicated; anchor and padding relations are tautological on coherent variable bits. The total exact ladder count is odd iff T XOR F=1, and opposite anchors together with the relations give a satisfying assignment.

All these properties are proved in the preceding manuscript and do not depend on the eleven-vertex rigid gadget.

## 1. Square expansion and cut localization below weight three

Replace **every** singleton variable vertex of the base point by a new four-vertex square Q. Give each cycle edge weight 3/4. Redirect the four incident base half edges bijectively to the four square vertices (arbitrary order). Each square vertex now has degree three and weighted degree 2; every ladder vertex already has these properties. Each cluster boundary has weight 2. Let y be the resulting vector, partitioned into square and ladder blocks.

The rooted square Q* has four internal vertices, a single external root connected to all four by half edges, and the 3/4 cycle. Its nonempty root-free cut values are 2 for a singleton or full square, 5/2 for adjacent pairs, 4 for opposite pairs, and 3 for triples. This proves rooted SEP feasibility. It has only five vertices, hence no comb with three disjoint teeth. A tight local domino entirely within a square is impossible: its semicut would have weight 1, but all internal edges have weight 3/4.

**Lemma.** y is SEP-feasible, and every cut of weight less than 3 has a shore contained in a single block.

Proof. Given a cut, for every split square write p for the number of its selected vertices (all are ports) and c for its internal crossing weight. Round each square to its majority color, tie arbitrary. The rounded cut in x has weight at most the original weight minus the sum of c-min(p,4-p)/2 over split squares. This follows by removing all internal square-cut edges and charging at most 1/2 per changed port, even when both endpoints of an external edge change.

For p=1 or 3 the summand is 1. For p=2 adjacent it is 1/2, and for p=2 opposite it is 2. All are positive. If a rounded cut is nontrivial, x-feasibility gives weight at least 2 for the original. If the original weight is below 3, at most one square splits, and any split must be an adjacent pair. The two tie roundings have weight at most the original minus 1/2, which is less than 5/2. Base cut weights are integers, so every nontrivial tie rounding is tight. If both were nontrivial, their difference would be the singleton base vertex, contradicting the adjacent-tight-shore obstruction. Therefore all other base vertices have a uniform color; the localized shore lies in the square. With no splits, base localization applies because any integer cut weight below 3 is tight.

If all majority roundings are trivial, no balanced split is possible (changing that tie gives a nontrivial rounding, since there are untouched ladder vertices). Every split has internal crossing weight 3/2. If two or more split, total weight >=3. If exactly one splits, the original cut has weight at least 2 by rooted Q* feasibility and is localized. A nontrivial original cut cannot have zero splits in this case. This proves the lemma.

## 2. Half-unit budget and localization of all teeth

For any comb with disjoint teeth T_i and halves A_i,B_i, use the exact slack identity from the preceding proof:

    sigma = r + sum_i w(A_i,B_i) - 1,
    w(A,B) = e(A)+e(B)+e(A union B),
    e(S) = (y(delta(S))-2)/2.

Residual r is the weight of handle-cut edges not in any semicut. All budget terms are nonnegative by feasibility. Since coordinates are quarter-integral and degrees 2, every cut weight is a multiple of 1/2, so the comb slack is a multiple of 1/2. A violation has total budget r+sum w equal to 0 or 1/2.

Call a cut *localized* if at least one shore is contained in a block. By the lemma, any nonlocalized cut has weight >=3 and contributes e>=1/2. Hence at most one of all the cuts A_i,B_i,T_i can be nonlocalized. If there is one, its cut weight is exactly 3, all other cuts are tight, and r=0.

### Case I: one nonlocalized cut

For its exceptional tooth, consider the three-part partition A,B,C=V minus T. Exactly one of these three sets, call it Z, has a nonlocalized cut of weight 3; the other two, X,Y, have tight cuts. They must be small shores contained in two distinct blocks. Indeed if a tight shore were large with its complement in one block, the two other sets would be contained in that block, localizing both; and if X,Y were in the same block, their complement Z would be localized. The identity for the cut of X union Y gives

    y(X,Y) = (2+2-3)/2 = 1/2.

It consists of one interblock half edge, since all positive weights are at least 1/2.

Every other tooth is tight and contained in one block. Otherwise its complement would be contained in a block by tight-cut localization, and the exceptional tooth (and both halves) would lie there, contrary to its nonlocalized cut.

If C=Z, the exceptional tooth T=X union Y spans two blocks and its semicut is the single interblock half edge. As r=0, this is the only interblock handle-cut edge. No square has an internal handle-cut edge: the other teeth are tight, local, and no tight local domino exists in a square. Thus all squares are monochromatic. Every ladder's internal cut is covered by local tight dominoes, so the exact six-state table holds. This is impossible by the one-edge mismatch argument in section 3 below.

If A=Z or B=Z, relabel X,Y so T=X union Z=V minus Y. All other teeth lie in Y, inside a block U. The part X is contained in a different block, so U minus Y lies in Z and is uniformly colored by the handle. Because r=0, every internal handle-cut edge of U must be covered by the other teeth (the exceptional tooth's semicut runs between X and Z, with X outside U). Thus these other teeth constitute an exact local tight-domino cover in U. Their count is s-1, positive even (s>=3 odd). This is impossible for a square (no tight domino) and for a ladder (exact table has counts only 0,1,3). Thus Case I is impossible.

### Case II: all tooth cuts localized

Suppose some tooth T is not contained in a block. Then its complement lies in one block U, so all other teeth lie in U. Its two halves A,B together cover all vertices outside U. Since there are at least three other blocks, one half, say A, meets at least two blocks outside U. Localization of A forces its complement into a block, which must be U since the complement includes other teeth in U. All outside U is therefore in A and uniformly colored by the handle. Contract outside U to a root. All handle and tooth cuts are preserved, teeth remain disjoint and each has both halves nonempty. This would give a violated comb in rooted Q* or rooted L, both comb-free. Contradiction.

Consequently every tooth of any violation is local to one block.

## 3. Excluding one interblock mismatch

Suppose all squares are monochromatic, every ladder has an exact local cover, and precisely one interblock half edge is cut. If this edge joins two squares of the same variable, the variable's graph remains connected on deleting it, so all its squares have one color and the edge cannot cross. Otherwise it joins a variable square to a ladder. All variable bits are coherent, and the exceptional ladder has exactly one port differing from its coherent logical argument.

For the exceptional relation, the coherent bits satisfy the sum relation: if duplicated, its other copy has no mismatch and obeys the exact table; if anchor or padding, it is tautological. In particular the four coherent bits have even Hamming weight. Flipping exactly one port gives odd Hamming weight, whereas every exact ladder state has even Hamming weight. Contradiction. This proves the one-edge mismatch assertion used in Case I.

In Case II all teeth are local, so every interblock handle-cut edge contributes 1/2 to residual. If any crosses, precisely one does, and all other budget terms vanish. Squares must be monochromatic since no tight local domino exists, and all ladders have exact covers. The preceding argument excludes this case. Thus all interblock edges are uncut.

## 4. Local budget and coherence

With all interblock edges uncut, write the total budget as the sum of block-local budgets, each equal to the weight of uncovered internal handle-cut edges plus w for the teeth in that block.

A nonmonochromatic square costs at least 1/2. Its internal handle cut has at least two edges of weight 3/4. Any uncovered edge would cost 3/4, exceeding the total budget. If a single tooth covers at least two such edges, its semicut weight is >=3/2, and w=y(delta(T))+y(A,B)-3>=1/2. Otherwise at least two teeth are necessary. Each covering exactly one edge has w>=1/4: its tooth is a proper subset of the square of size at least two (the full square cannot have a one-edge cut in its cycle), hence cut weight >=5/2. Thus two teeth cost >=1/2.

If there is a split square, it is unique and consumes the entire budget. Every ladder has an exact cover. All other squares of its variable have one coherent color because the variable graph remains connected on deleting the split vertex. The three internal variable ports on the exceptional square must have this same color, since interblock edges are uncut. The square is not monochromatic, so exactly its ladder port differs. As in section 3, coherent bits of that relation obey the sum relation by duplication or tautology, and flipping one port gives forbidden odd parity. Contradiction.

All squares are therefore monochromatic and all variables coherent. Any nonexact ladder has positive local budget, which is a multiple of 1/2 (all its cut values are integers; its local residual and semicut weights are half-integral). At most one ladder can be nonexact, costing 1/2. Again its coherent bits obey the sum relation by duplication or tautology, so its port Hamming weight p is even. But its local budget is an integer: if H_U is the handle portion and h_int its internal crossing weight, then

    h_int = x_L(delta(H_U)) - p/2,

an integer by rooted L half-integrality. The local budget is exactly

    h_int + sum_{local teeth T} [x_L(delta(T))-3],

since the semicut weights cancel between r and w. This is an integer. It cannot be 1/2. Thus all ladders are exact, and all budget terms vanish.

## 5. Correctness and complexity

Every violating comb in y therefore induces coherent logical variable bits and exact ladder covers, no square teeth, all interblock edges uncut. Odd total parity forces distinct anchors; complement to normalize T=1,F=0. The source Boolean construction gives a satisfying 3-SAT assignment.

Conversely, from a satisfying assignment color every square uniformly by its variable, and realize every ladder as in the exact table. The disjoint tight dominoes in ladders cover all handle-cut edges; their total is odd and >=3 because the anchor uses three rung teeth. All cut values on local ladder sets are preserved by expansion, so the comb has slack -1. Teeth have size two or four and equal halves.

The base with r relations has 4r variable vertices and 6r ladder vertices. Square expansion gives 22r vertices, linear in the input. All vertices have support degree three. The base has a K_{3,3} variable graph for a fresh clause auxiliary with six occurrences; contracting the squares recovers the base, so nonplanarity follows from this minor. NP membership is by the usual comb certificate and rational mincut feasibility check. The reduction proves the theorem.

The quarter-integral square itself has a nonzero alternating perturbation on its internal cycle, preserving degrees and all tight cuts (all tight cuts localized; only singleton/full-square cuts tight in a square). Thus the constructed point is not extreme; no claim about cubic extreme quarter-integral inputs is made. The half-integral cubic restriction also remains unresolved. [Local exact diagnostic](../sims/quarter_square_agent17.py) verifies the rooted square cut values, budget table, and half-integral ladder local budget parity. This companion sharpens the structural-complexity direction, not a second counted original solution.
