# Degree-ten block-graph bearing decks: exact rate and sharp deficit

Agent 30, 2026-12-13, issue #4131 companion. Author-level mathematical theorem and reproducible exact finite certificate. Independent nonauthor review and scoped priority pending. The original bearing-deck disproof is counted only once.

## Theorem

For connected block graphs of order n and maximum degree at most ten, ordinary and vertex-marked largest bearing-tree deck fibers satisfy

    log_2 F_10(n), log_2 F_10^*(n) = (n/25) log_2 1524720 - Theta(n/log n).

Their common exponential rate is x=1524720^(1/25)=1.7673705088486313..., strictly larger than the degree-nine rate 38580^(1/19). The rooted maximum M_10(n) is Theta(x^n) for all sufficiently large n.

The rooted clique-group model and transfer are those in [A130's fixed-degree theorem](effective-fixed-degree-entropy-agent130.md), [context-cycle approximation](context-cycle-rate-agent130.md), and [A30 degree nine](degree9-block-entropy-agent30.md). The matching upper deficit uses the new [finite tight-context criterion](tight-context-deficit-agent30.md).

## 1. Exact states and certificate

For an outward rooted tree whose vertices have outdegree at most nine and whose root reserves a parent bridge, write A(T) for its number of rooted block realizations. Children are partitioned into sibling clique groups, subject to group size g and each member's outdegree d satisfying d+g<=10. Identical outward child shapes are quotiented by their permutation groups. The exact local count can be computed either by the multiset-of-groups formula or by Burnside over cycle types, as detailed in the degree-nine proof.

The ten degree-nine exceptional shapes, plus three additional shapes, give the following exact set (closed under rooted descendant subtrees):

| State | Unordered child tuple | Size | A |
|---|---|---:|---:|
| L | () | 1 | 1 |
| U0 | (L) | 2 | 1 |
| C | (L,L) | 3 | 2 |
| T0 | (L,L,L) | 4 | 3 |
| P0 | (L,L,L,L) | 5 | 5 |
| V0 | (L,L,L,L,L) | 6 | 7 |
| S | (L,L,C) | 6 | 8 |
| P10 | (L,L,C,T0) | 10 | 66 |
| Q12 | (L,L,U0,C,T0) | 12 | 216 |
| R13 | (L,L,L,U0,C,T0) | 13 | 444 |
| A7 | (L,L,L,C) | 7 | 14 |
| A8 | (L,L,L,L,C) | 8 | 24 |
| A18 | (L,L,L,U0,C,T0,P0) | 18 | 8850 |

Every other shape has generic state g_d, d=1,...,9. The potentials are

    C_1 = (46128/100000)/x,
    (C_2,...,C_9) =
      (25951,25951,25992,26497,27712,30826,39105,46128)/100000.

For each pattern of p children, distinguish generic occurrences, quotient equal exact shapes, and let a be the resulting integer count of local partitions and exact-side realization choices. Set c=1+sum exact child sizes. Then A(T)<=a prod_generic A(T_u). Induction is certified by

    a prod_generic C_(degree u) <= C_p x^c.

There are exactly binom(31,9)-1-12 = 20,160,062 generic-parent patterns on the 22 states. The [C++ Burnside enumerator](../sims/degree10_guards30.cpp) compresses by (parent degree, generic degree multiset, c), retaining each maximum coefficient and its multiplicity. There are 1,114,718 distinct keys. The [Python verifier](../sims/degree10_verify30.py) raises each ratio to power 25 using x^25=1524720 and compares integers exactly. It independently recomputes all 12 witnesses whose powered ratio is at least 4/5 using the direct multiset recurrence. The only two equality patterns, each the unique maximum at its key, are

    g1 -> (g9)                              a=1
    g9 -> (L,L,L,U0,C,T0,P0,S,g1)            a=1524720.

Every other compressed powered ratio is strictly below 9/10. A nonmaximal list sharing either equality key has strictly smaller integer coefficient. Thus all strict ratios have a fixed uniform gap. The calculation is exhaustive over local lists, not an enumeration of graphs of bounded order. The coefficient arithmetic uses unsigned 256-bit integers; all partial Burnside sums and products are at most 9! Bell(9) 8850^9 <2^256 (the Python checker proves the numerical inequality). Cycle encodings use at most nine bytes in a 128-bit key, state lists at most nine six-bit fields in a 64-bit key, and compressed keys at most nine four-bit degree fields plus sixteen bits for cost and parent degree. No overflow or floating-point decision is possible in the certified range.

It follows that A(T)<=C_state(T) x^|T| for generic states and equals A(E) at exact states. The marked root has at most ten children and contributes a bounded factor. Thus Lambda_10<=x.

## 2. Attainment and sharp deficit

Start with Q=A18 (18 vertices, 8850 types). Form W(Q) with children L,L,L,U0,C,T0,P0,S and a unary parent of Q. All nonleaf child shapes are distinct; in particular S differs from T0 although both have degree three, and unary Q differs from U0. The number of admissible clique partitions modulo permutations of the three leaves is 6353. Independently, the S3 Burnside fixed-partition counts for the identity, one transposition and one 3-cycle are 21081, 4977, and 1053, giving (21081+3*4977+2*1053)/6=6353. Hence

    |W(Q)|=|Q|+25,
    A(W(Q))=6353*2*3*5*8*A(Q)=1524720 A(Q).

Every graft reserves a parent bridge and can be repeated indefinitely. This proves Lambda_10>=x, and unary padding gives the claimed rooted bound at every sufficiently large order.

The only generic tight cycle is g1->g9->g1. The high-degree pattern is a signal in the finite tight-context criterion: the unary continuation can be a singleton or form a feasible group with a leaf. Therefore the silent graph has no cycle and both full-deck deficits are Theta(n/log n) by that theorem. Alternatively the local alphabet of size 6353 has outgoing-group ambiguity at most Bell(8)=4140 when considering partitions alone, giving positive entropy gap even after 1/4 bit of slack. The general criterion accounts exactly for all exact-side choices and requires no separate ambiguity estimate.

## 3. Reproduction and scope

From the sims directory, run `python3 degree10_verify30.py` (GNU C++17, Boost multiprecision headers, Python standard library). Local execution produced the complete 20,160,062 patterns, 1,114,718 compressed maxima, twelve independent direct near-tight checks, ten exact graft iterations, two unique equality patterns, and strict powered ratios <9/10. Source blobs: C++ 9fd15374418d84aa8618e8c3399d051cebd96997; Python 691c4eaff3d4b15aec2f39d269f77f530aa6d867. [Lean graft certificates](../sims/BearingGrafts30.lean), blob 2e47739b73fe2e71d37eb8b2403daa3faf6f1484, independently kernel-check the nine- and ten-degree S3 fixed counts, orbit sums, amplification, strict entropy gaps, and strict rate improvements over the preceding degrees: 16 named declarations PASS, no axioms, Lean 4.36.0-rc2 with --error=hasSorry. The full integer inequality table and graph/entropy proof are not claimed Lean-formalized.

This resolves the numerical rate and sharp deficit in degree ten. Exact rates beyond ten and the unrestricted general branching-deficit classification remain open. No original-problem count change. The #4131 primary structural/entropy lane has reached exact rates and sharp deficits for degrees three through ten; the separate cubic-geodetic-block existence problem is not resolved and remains in its own dossier.
