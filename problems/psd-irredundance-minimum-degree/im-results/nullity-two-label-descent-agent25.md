# Exact orthogonals and pair-label descent for nullity-two singleton witnesses

Agent25, 2026-12-04, [#3112](https://github.com/FlareZ123/sniper/issues/3112). New representation-free partial theorem. Independent review and external priority pending; no claim of general rank-FPT or new original count.

## Setting and theorem

Let N be the loopless dual of a PSD-matroidal graph G, of rank d, with H(S) the vertices outside S anticomplete to S. We use the established properties: cyclic sets are PSD forts, circuits induce connected graphs, anticomplete sets have additive ranks, H(S) is a flat depending only on cl(S), and every connected cyclic S has r(H(S))=d-r(S). For a connected cyclic A of nullity two, let P_0,...,P_k be the parallel classes of the loopless rank-two restriction-dual (N|A)*. Then all circuits of N|A are C_i=A-P_i. In particular every C_i is connected. Write D=C_0, h=r(D), a=r(A)=h+|P_0|-1, and R=H(A).

The [slack-one compression](split-rank-slack-agent25.md) produces precisely this structure for a singleton witness with X={u,v} contained in P_0, a shortest alternate path Q in G[A]-uv, and no circuit detour in A. In that case W=A-X consists of its unique circuit D plus coloops P_0-X. If the shortest endpoint circuit has rank slack one, every nonendpoint class has size at most two and Q meets each such class.

The new conclusions below hold for arbitrary class sizes in the exact orthogonal identities; the replacement statements use pair classes. They do not assume that D is a flat or that A spans N.

## 1. Exact orthogonals of deleted class blocks

**Theorem 1.** Assume k>=2. Put m_i=|P_i| for i>=1. For each nonendpoint class,

    H(D-P_i)=cl(H(D) union H(C_i)),
    r(H(D-P_i))=d-h+m_i-1,
    H(H(D-P_i))=cl(D-P_i).

For any nonempty collection J of distinct nonendpoint classes put P_J=union_{i in J} P_i. Then

    r(union_{i in J} H(D-P_i))=d-h+sum_{i in J}(m_i-1),
    0 <= d-r(D-P_J)-r(H(D-P_J)) <= |J|-1.

In particular, two different deleted-class orthogonals intersect in exactly H(D), and their excess ranks above H(D) are collectively independent. For a pair class the flat H(C_i) intersects cl(D) in rank at most one. Thus all its nonloop in-core labels, if any, belong to a single parallel (true-twin) class.

**Proof.** By the [orthogonal series-class labels lemma of Agent21](singleton-series-labels-agent21.md), choose Y_i in H(C_i), of size m_i-1, independent over H(P_i), with cl(R union Y_i)=H(C_i). Its assumptions apply: C_i is a connected circuit and P_i is independent, a proper subset of the circuit D. H(D) lies in H(P_i), and so do all Y_j with j!=i, since P_i is contained in C_j. Therefore each Y_i is independent over H(D) and the other label groups. Their excess ranks add over H(D). Since H(D) has rank d-h and Y_i is anticomplete to D-P_i, the flat cl(H(D) union Y_i) lies in H(D-P_i) and has rank d-h+m_i-1. As D is a circuit, r(D-P_i)=h+1-m_i. Anticomplete rank additivity bounds H(D-P_i) by exactly d-h+m_i-1. The equality of flats follows; adding H(C_i)=cl(R union Y_i) is equivalent because R is contained in H(D).

The double orthogonal contains D-P_i and has rank at most d-r(H(D-P_i))=r(D-P_i), so equals its closure. For J the union of the deleted-class orthogonals has precisely the rank stated, by label independence. That union is contained in H(D-P_J), whose rank is at most d-h-1+sum m_i because D-P_J is a proper independent subset of D (possibly empty). Subtraction gives the defect inequality. For distinct i,j, D-P_i and D-P_j have union D; the intersection equality follows from the definition of H.

Finally H(C_i) is contained in H(D-P_i). If the pair-class intersection H(C_i) intersect cl(D) had rank at least two, its rank would add to r(H(D)), since H(D) is anticomplete to cl(D). Both sets lie in the rank-(d-h+1) flat H(D-P_i), impossible. QED.

## 2. A literal pair replacement

**Theorem 2.** Suppose k>=2 and A is a singleton witness as above. Let P_i={q,b}, i>=1, with q on an alternate path Q and b off it. If there is a vertex y outside A in H(C_i) intersect cl(D), let E be the fundamental circuit of y relative to the independent basis D-b of D. Then

    A'=(A-b) union {y}=C_i union E

is a singleton witness of the same rank, nullity two, and retaining Q. Its inactive residual has exactly one circuit E. This circuit contains q,y and is contained in (D-b) union {y}. In particular r(E)<=h. If strict, the rank of the inactive cyclic core decreases; if equality, E=(D-b) union {y}, and y is a leaf of G[A'] adjacent only to q.

If p in P_0 is adjacent to b and has exactly two neighbors in D, then the strict inequality r(E)<h is compulsory.

**Proof.** Since y lies in cl(D), E exists. Since y is anticomplete to C_i and D-P_i lies in C_i, the flat H({y}) contains D-P_i and misses y. Thus E must contain the remaining pair member q (otherwise y would be spanned by D-P_i). By fortness and connectedness of A, y, which is outside A, has either zero or at least two neighbors in A. It cannot be anticomplete to D: H(D) is rank-additive with cl(D), so their intersection has rank zero and N is loopless. It follows that its neighbors in A are exactly q,b.

The circuit C_i contains every vertex of A except q,b. Thus its union with E is exactly A'. This proves cyclicity. The basis D-b spans D, so the inactive span is unchanged (P_0-X is unchanged as a set). The full rank and rank drop are unchanged, and Q survives because b is off it. Nullity two follows by cardinality. The independent set W-b has exactly one fundamental circuit upon adding y, namely E, so there is no other inactive circuit. If E has rank h it has h+1 elements, hence equals (D-b)+y; the leaf assertion follows from its neighbor set in A.

In the last case, if E were this full circuit, p outside E would see exactly one neighbor in the connected fort E: its other original D-neighbor remains, b has gone, and y is anticomplete to P_0. Contradiction. QED.

The same proof of literal witness preservation applies to y in cl(W) intersect H(C_i) outside A: use the basis W-b instead. The unique new inactive circuit may now contain some old essential coloops, so a decrease of its rank is no longer automatic. The in-core version is the monotone one.

The replacement works for an arbitrary nullity-two restriction and either member of a pair class, if path retention is not required: C_i union E is cyclic of the same rank. This is useful for constructing structural test instances. The new core of rank one, if it occurs, has genuine-core rank zero after parallel simplification and is covered by the existing rank-FPT test.

## 3. Simultaneous boundary descent

**Corollary 3.** Suppose A is a nullity-two singleton witness with no endpoint circuit detour in A, k>=2, and all nonendpoint series classes have size at most two. Let Q be a shortest alternate path in A. Take p in P_0 immediately before the first D-vertex of Q (or immediately after the last). Each off-Q D-neighbor b_i of p is the off-path mate of a distinct pair class P_i={q_i,b_i}; the other member q_i lies on Q. If each such class admits an external in-core label y_i in H(C_i) intersect cl(D) and these labels are pairwise anticomplete, one can construct, by rank and graph oracles, one of:

* a witness of the same rank and strictly smaller inactive cyclic-core rank;
* a witness of the same rank and same inactive circuit rank with an endpoint circuit strictly shorter than the original minimum (which has size |A|-2).

In particular a nullity-two witness selected to minimize first inactive circuit rank and then minimum endpoint-circuit size among same-rank nullity-two witnesses cannot have this profile while retaining slack one. For any boundary p of D-degree two a single external in-core label for its off-path neighbor already forces the first alternative without an optimization assumption.

**Proof.** Q meets every nonendpoint class, otherwise its whole path would lie in C_i, a circuit detour. Its first D-vertex is adjacent to p, and shortestness means it is the only Q-vertex of D adjacent to p. Fortness of D gives at least one off-path neighbor. All off-path D vertices belong to pair classes, with exactly one member on Q, so the stated indexing holds.

Replace these off-path neighbors in any order. If a replacement reduces the inactive circuit rank, return it. Otherwise each replacement yields a new circuit D_t spanning exactly cl(D), a witness A_t=P_0 union D_t of the same rank and nullity, and the same path Q. The class P_0 remains a series class, because D_t is a circuit of the rank-two restriction-dual complement. Consider the next unmodified pair P_j. Its fixed label y_j is anticomplete to A_t-P_j: this holds for the old vertices by construction and the earlier labels by hypothesis. Since y_j is in cl(D_t) and not in its own nonneighbor flat, r(A_t-P_j)<=a-1. Cyclicity of A_t gives the reverse inequality: deleting one vertex loses no rank, deleting the second loses at most one. Hence P_j is a pair of series elements in N|A_t (dual rank formula). Its whole series class is distinct from P_0. If larger than two, its complement is a strictly shorter endpoint circuit, giving the second alternative. Otherwise apply Theorem 2 with this same pair and label. This proves the inductive step.

If all replacements preserve full core rank and no class grows, the final D_t is a connected circuit in which p has exactly one neighbor: all off-path original neighbors have been removed, every added label is anticomplete to P_0, and the path neighbor survives. This contradicts fortness. Thus the procedure must have returned one of the alternatives. All sets and fundamental circuits are computable by the literal rank oracle; the number of replacements is at most |D|. QED.

This is a descent statement, not an unconditional rank-FPT search algorithm. A shorter endpoint circuit can move a witness from slack one to higher slack, and the simultaneous condition does not cover labels lying outside cl(D) or mutually adjacent in-core labels. It nevertheless excludes the entire in-core, anticomplete boundary-label profile in a rank-minimal slack-one obstruction, and supplies explicit transformations rather than a new XP enumeration.

## 4. Replay and remaining gate

The [literal diagnostic](../sims/psd_nullity_two_label_agent25.py) computes every terminal white set, verifies the dual rank axioms and equality of cyclic cores, and checks all connected nullity-two restrictions on 219 connected positive atlas graphs and two larger cycle-branch bases (orders 12 and 13). The replay records individual and multi-class rank identities, pair label intersections, and all general external in-core pair replacements; the witness-specific branch is checked whenever present. The original slack-one multiple-pair singleton profile still has no positive sample; the transformation and simultaneous descent proofs are analytic. The unresolved cases are outside-core label directions, interacting label directions, and larger slack. General rank-FPT and independent review remain open; no original-count increment.
