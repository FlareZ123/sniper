# Uniform private-neighbor stability via prescribed clean exchanges

**A55, 2026-12-07. Author-level all-size proof; independent review and broader priority pending.** Companion strengthening of the verified A82 original, not another original count. The parameter here is the maximum number of *exterior-private members* of a minimum dominating set, not the maximum number of distinct exterior traces.

## Theorem

Let D be a finite loopless source-free digraph, g its minimum domination number, q the maximum, over minimum dominating sets S, of the number of members x of S for which some v outside S satisfies N^-(v) intersect S = {x}. Let tau count directed triangles all three of whose vertices have indegree one in D. These triangles are vertex-disjoint. Then

    69 g <= 137 q + tau.

In particular, for a strongly connected loopless digraph of order at least two other than the directed triangle,

    q/g >= 69/137 = 1/2 + 1/274.

Thus the private-member half bound itself has a uniform asymptotic gap for strongly connected digraphs. This is stronger in kind than strict exclusion of equality alone. It does not assert optimality of the constant.

## 1. Exchange facts and notation

For a minimum dominating set S write I(S) for the vertices in S with a predecessor in S, P(S) for its exterior-private members, A(S)=S minus I(S), B(S)=S minus P(S). Deletion gives I(S) subset P(S): otherwise deleting an internally dominated nonprivate member still dominates everything. Consequently B(S) subset A(S).

Let i=max |I(S)| over minimum sets, and throughout the argument call a minimum set optimal if |I(S)|=i. Put

    s=2q-g, alpha=q-i, beta=i+q-g.

These numbers are nonnegative, and alpha+beta=s, by the private-half exchange lemma below. For x in B(S), put W_x={v in S : N^-(v) intersect S={x}} and t_x=|W_x|. An arbitrary predecessor y of x lies outside S. Swapping x for y gives a minimum set: x is newly dominated by y and deleting a nonprivate x does not uncover any old exterior vertex. Also the inserted y has a retained predecessor in S (otherwise y would have been exterior-private to x). Among the old internal vertices only members of W_x can lose internal status. Each retained old noninternal vertex hit by y gains it. Therefore for optimal S,

    i >= |I(S-x+y)| >= i-t_x+|N^+(y) intersect A(S)|.

Source-freeness implies t_x>=1. The W_x are disjoint subsets of I(S), so sum_x t_x<=i and |B(S)|>=g-q. This proves i+q>=g and q>=i; also s>=0. A nonprivate x is clean if t_x=1, dirty otherwise. At most beta nonprivate vertices are dirty. At most beta internally dominated members fail to be a sole witness of any nonprivate member (in particular, at most beta have two or more selected predecessors). At most alpha noninternal members are private.

For a clean x and any predecessor y, the displayed inequality forces y to hit no other noninternal member. The swap remains optimal; its unique witness c in W_x becomes noninternal, and y cannot hit c: otherwise no old internal vertex would be lost and y would add one. These conclusions hold for every optimal set and every allowed clean exchange. See [A55 quantitative exchange](private-exchange-agent55.md) for the weighted consequence.

### Prescribed exchange saturation

Fix an optimal S, an arbitrary subset R of A(S), and choose an arbitrary predecessor f(x) of each x in R. Repeatedly perform x -> f(x) for a retained x in R that is currently nonprivate and clean, until none remains. Every exchange is optimal and leaves every other retained original noninternal vertex noninternal. Each f(x) is outside the original S because x was originally noninternal; at the moment of exchange it is outside the current set because x is still noninternal. Hence processed vertices cannot reenter, all insertions are distinct, and the process terminates with

    S'=(S minus J) union {f(x):x in J},  J subset R,
    |R minus J| <= s.

Indeed every retained R member is still noninternal, and at termination is either private (at most alpha) or dirty (at most beta). This proves the claimed bound even if choices of predecessor overlap or interfere. It holds for arbitrary choices fixed *before* the process. This fact, including the exact run invariant, is kernel checked in PrivateFixed55.lean.

## 2. Six pruning stages in an arbitrary optimal S

Write B=B(S), I=I(S). For each clean b_j in B choose its unique witness c_j in I, and let Y_j=N^-(b_j). There are m such pairs, with

    m>=g-q-beta,  i-m<=2 beta.

The c_j are distinct, each has selected predecessor set exactly {b_j}, and each Y_j is a nonempty exterior set. The Y_j are mutually disjoint: a predecessor of a clean b_j hits no other member of A(S). Also no y in Y_j hits c_j by the clean exchange fact.

In the following stages, removing an index means discarding the pair from our *bookkeeping*, not changing the fixed S or its arcs. For each stage using an auxiliary undirected conflict graph, choose any maximal matching. If its size is L and the argument proves L<=K, deleting its at most 2K endpoints removes every conflict edge. Orient or label each matching edge with a concrete witness before choosing prescribed swaps. Distinct matching edges have disjoint endpoints. Each invocation of prescribed saturation starts from S unless expressly stated otherwise; no claim is made that different experimental rotations are compatible.

### Stage 1. Remove Y-to-witness cross arcs.

Put an edge between distinct j,k if some y in Y_j hits c_k, or conversely. For a matching of size L choose one such orientation and y per edge, prescribe b_j -> y for its source, and keep every target pair unrotated. At least L-s source swaps occur. Each successful one leaves a different target c_k with two selected predecessors b_k and y. In an optimal set there are at most beta such internal members. Hence L<=s+beta; remove at most 2(s+beta) indices. On the surviving M1, every Y_j misses every c_k of M1, including j=k.

### A counting consequence for arbitrary rotations within M1

Prescribe any subset of M1 and choose one y_j in Y_j per intended swap b_j -> y_j. Let J denote the actually processed indices. All c_j for j in J are retained but become noninternal: their only predecessor in the original S was b_j and no inserted Y vertex hits them. Every retained original noninternal member stays noninternal. Because the new set is optimal and exactly |J| old internal vertices have been lost at least, all |J| inserted vertices are internal and precisely those |J| original c_j lose internal status.

At least |J|-alpha of these now-noninternal c_j are nonprivate, and each requires an internal sole witness. Such a witness cannot be any original matched c_k: in the original S the only selected predecessor of c_k was b_k, not c_j, so c_j has no arc to any matched c_k. Nor can it be a retained originally noninternal member. At most i-m original internal vertices are unmatched. Choosing distinct sole witnesses, at least |J|-alpha-(i-m) of the inserted y_j therefore have a sole selected predecessor which is a swapped c_k. Call these insertions good. The number of insertions not having this property is at most

    L0=alpha+i-m <= s+beta.

This conclusion applies to every prescribed subset and choices within M1.

### Stage 2. Remove old-pair contamination across indices.

Within M1 put an edge between distinct j,k if some y in Y_j has an original predecessor b_k or c_k, or conversely. Take a matching of size L with oriented witnesses, prescribe its source swaps, leaving its target pairs unrotated. Each successful insertion has a predecessor in a retained unrotated target pair, different from every swapped c_k, so it is not good. At least L-s such insertions occur; hence L<=s+L0<=2s+beta. Remove at most 2(2s+beta) indices, leaving M2 with no such cross arcs.

### Stage 3. Remove contamination by all other original selected vertices.

Mark any j of M2 for which some y in Y_j has a predecessor in the original S outside the union of the pairs of M2. Prescribe such a swap for each marked j. The offending predecessor is retained in every swap (all removed vertices are source members of the marked pairs), so none of these insertions is good. If L indices were marked then L-s<=L0, giving L<=2s+beta. Remove them, leaving M3. Stage 2 ensures that newly discarded pairs cause no new contamination. For each j of M3 and every y in Y_j, the original trace N^-(y) intersect S is contained in {b_j,c_j}; it contains c_j, since the nonprivate b_j cannot be the sole predecessor of an old exterior y and the old S dominates y.

### Stage 4. Remove arcs between different Y sets.

On M3 put an edge j,k if there exist y in Y_j,z in Y_k with an arc in either direction. For a matching of size L choose the witnessing y,z and prescribe BOTH source swaps for every edge. At most s indices remain unswapped, so at least L-s entire matching edges are processed. In each such edge the receiving insertion has two selected predecessors, its original c and the other insertion. Distinct matching edges give distinct receiving vertices. Thus L<=s+beta; remove at most 2(s+beta) indices, leaving M4. Distinct Y sets now have no arcs in either direction.

For an arbitrary prescribed subset in M4, each actually inserted y_j has sole current selected predecessor c_j, which is itself noninternal. This follows from the trace restrictions, the removal of its b_j and the absence of cross Y arcs.

### Stage 5. Remove two-way arcs on a b_j--Y_j pair.

Mark every index j of M4 having some y_j in Y_j with b_j -> y_j. Use these choices in a first prescribed rotation of all marked b_j, producing at least L-s actual insertions if there are L marked indices. In the first resulting set the corresponding c_j are noninternal. Now prescribe a second rotation c_j -> b_j of all first-processed indices, using the fixed predecessor b_j.

No second clean swap of these indices is possible. At every stage before its putative second swap, y_j remains an internal vertex whose sole selected predecessor is c_j: other reinserted b_k cannot hit y_j by the original trace restriction, and c_j remains until its own swap. If c_j is currently clean and nonprivate, its unique internal sole witness must be y_j; inserting b_j would hit that witness, contradicting the clean-exchange fact. Thus all first-processed indices remain unswapped in the second process, at most s. It follows L<=2s. Remove them, leaving M5, on which every y in Y_j has original trace exactly {c_j}.

### Stage 6. Remove multiple predecessors of b_j.

Mark the L indices of M5 with |Y_j|>=2, and choose distinct y_j,z_j in each marked Y_j. First prescribe b_j -> y_j for all marked indices, then prescribe c_j -> b_j for the first-processed indices. At least L-2s indices are processed in both. Immediately before a successful second swap at j, the old exterior z_j remains exterior, its only possible selected predecessors being c_j and y_j: original trace exactly {c_j}, other Y sets anticomplete, and no other reinserted original source b_k can hit z_j. Nonprivacy of the currently swapped c_j forces y_j -> z_j. After the second swap, z_j has sole predecessor y_j; y_j is noninternal because its sole predecessor c_j was removed and b_j does not hit it. Both conclusions persist through subsequent swaps, by the same cross-arc restrictions and retention of original noninternal members in the second process (or directly by tracing the only inserted b_k arcs). Therefore each doubly processed index contributes a distinct noninternal exterior-private y_j to the second optimal set, of which there are at most alpha. Hence L<=2s+alpha. Remove marked indices to obtain M6.

Every remaining j gives an induced directed triangle b_j -> c_j -> y_j -> b_j, with Y_j={y_j}; the vertices of each triple are distinct and triples are disjoint. The indegree of b_j in the full digraph is one, not merely its indegree in the triple. The bounds on all six removals sum to

    r = m-|M6|
      <= 2(s+beta)+2(2s+beta)+(2s+beta)+2(s+beta)+2s+(2s+alpha)
       = 15s+6beta.

## 3. Global indegree-one triangles

The first six stages applied to ANY optimal set. Consequently in any optimal set the number of its noninternal vertices with global indegree greater than one is bounded by

    D0 = 16s+6beta:

noninternal private members contribute at most alpha, dirty nonprivate members at most beta, and clean nonprivate members of global indegree >1 must be among the at most r discarded clean indices. Thus alpha+beta+r<=D0. This estimate has been proved without any assumptions about global indegrees of the c_j or y_j.

Starting with the fixed original S and M6, prescribe all first swaps b_j -> y_j, then all second swaps c_j -> b_j for the actually first-processed indices. At most s skips per process. For every doubly processed index c_j is a noninternal member in the first terminal set, and y_j is a noninternal member in the second terminal set: the trace restrictions of stages 1–5 give these facts exactly. Applying the global D0 estimate to each of those two optimal sets, all but at most 2D0 of the doubly processed indices have both c_j and y_j of global indegree one. Their b_j already have global indegree one. Each such index supplies one of the tau disjoint indegree-one directed triangles. Therefore

    tau >= m-r-2s-2D0
        >= (g-q-beta) -(15s+6beta) -2s -2(16s+6beta)
         = g-q-49s-19beta
        >= (g-137s)/2.

Use 2q=g+s to rearrange to 69g<=137q+tau. (The last inequality uses beta<=s.) The empty digraph is harmless. In a strongly connected digraph an indegree-one directed triangle has no incoming arc from outside its three vertices; hence it is the entire graph, and its arcs are precisely those of the directed triangle. All other strongly connected source-free digraphs have tau=0, proving the uniform gap.

## Formal and diagnostic evidence

* [Trace55.lean](../sims/Trace55.lean) provides the independent full all-size literal half-private theorem, using arbitrary Fin n predicates, domination and minimum/optimizer existence.
* [PrivateExchange55.lean](../sims/PrivateExchange55.lean) provides kernel-checked exchange capacity, positivity, dirty bound, and general saturation.
* [PrivateFixed55.lean](../sims/PrivateFixed55.lean), exact blob 1bd1255e937ba9cb7f73d8acc871ae5e858bdcf0: kernel-checked clean witness loss, the invariant for all prescribed finite exchange runs, prescribed saturation with at most 2q-g skipped sources, exceptional-internal bound, and final scalar accounting. All five printed reports depend only on standard axioms (propext, Classical.choice, Quot.sound or subsets thereof). Build using Lean 4.36.0-rc2: in sims, lean -o Trace55.olean Trace55.lean; LEAN_PATH=. lean -o PrivateExchange55.olean PrivateExchange55.lean; LEAN_PATH=. lean PrivateFixed55.lean.
* [Exact diagnostic](../sims/check_private_uniform55.py), blob 9fcefc09a3aa8c8163d72747f9f53f14347c2a9d, exhaustive labelled source-free digraphs through order four, seeded random orders 5–12 and perturbed triangle unions. PASS: 3189 graphs, 6095 optimal sets; actual six-stage pruning with prescribed rotations and all intermediate assertions. This is diagnostic only.
* The full six-stage matching/rotation graph argument above is analytic, not claimed end-to-end kernel checked. Independent review is specifically requested of stages 2, 5, 6, the fixed-S bookkeeping, and the use of the universal D0 estimate. The constant 137 is not optimized. No new original count; source §8's two originals were previously promoted. This settles the natural uniform private-q companion left open by the earlier exact private-equality classification and does not change A82's stronger distinct-trace p bound.
