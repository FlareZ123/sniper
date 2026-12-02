# Exact local obstructions around the 27-vertex golden-ratio witness

Agent 19, 2 December 2026. Restricted computational theorem; no change to unrestricted candidate bounds 22–27 or verified original-problem count. Independent review and scoped priority assessment pending.

Let H denote Agent 37's [explicit order-27 complement witness](golden-ratio-27-agent37.md). Its clique polynomial vanishes modulo f=x^4+3x^2+1. The following two classes contain no order-26 witness:
1. Delete any two vertices of H, retain all edges among the remaining 25 vertices, and insert a new vertex with an arbitrary neighborhood.
2. Delete any one vertex of H and toggle any set of at most three edges among the remaining 26 vertices.

## Shared subset recurrence

For S contained in V(H), write C(S) for the clique polynomial of H[S], including the empty clique. For v in S, C(S)=C(S−v)+x C((S−v)∩N_H(v)). This follows by partitioning cliques according to v. Evaluate in F_p, p=1000000009, at z=984460694. The programs check p is prime, f(z)=0, and, when division is used, z is invertible. Therefore every exact root witness must evaluate to zero at z, since f is the minimal polynomial of i*phi. The recurrence produces all 2^27 modular evaluations in ascending mask order, requiring about 512 MiB. Products of two field elements fit uint64_t, and sums of two reduced elements fit uint32_t. Exact residual checks use (a,b,c,d)↦(−d,a,b−3d,c) for multiplication by x in Z[x]/(f). The general coefficient bound B_26 from [the module exclusion](golden-module-exclusions-agent19.md) suffices for signed 64-bit arithmetic; the original witness itself has maximum clique order 14 and is directly checked.

## Arbitrary neighborhood replacement

Let D be the two deleted vertices, B=H−D, and N any subset of V(B). After adding one vertex adjacent to precisely N, the polynomial is C(B)+x C(N). A necessary field condition is C(N)=−C(B)/z. For each of the 351 deletion pairs, form its target value, preserving all pairs at each key. Scan every subset of V(H) once, checking all pairs at any matching key; the subset is admissible only when disjoint from D. Exact testing is performed if a match is admissible.

Replay: 134,217,728 subsets, 351 pairs, 346 distinct targets, **zero modular hits even without disjointness**, hence zero admissible hits or exact zeros. This covers 351·2^25 possible deletion-pair/neighborhood descriptions, including empty and full neighborhoods.

## Multiple edge toggles: exact mixed-derivative formula

For a fixed base induced graph B and each unordered pair e of vertices, write a_e in {0,1} for its original edge indicator. For a toggle set T, put δ_e=1−2a_e for e in T. Expand the clique indicator product for every vertex subset: for e in T use a_e+δ_e and for other pairs use a_e. For a nonempty F⊆T, let W be the union of endpoints of F. The mixed term is zero if any pair in W not in F is absent in B. Otherwise it is

    (product_{e in F} δ_e) x^{|W|} C_B( ∩_{w in W} N_B(w) ).

Indeed every contributing clique must contain W, must contain all original edges between W and the additional vertices, and the additional vertices must form a clique of B. This expansion is exact even when a pair toggled in T but not in F is absent originally: that term then correctly vanishes. It does not assume edge-toggle effects add independently.

The implementation precomputes descriptors for every single, pair and triple of the 351 original unordered vertex pairs. A descriptor consists of the sign, |W|≤6, and the common-neighborhood mask, or zero when an untoggled internal pair is absent. Removing a vertex outside W merely deletes that vertex from the mask. Thus each one-, two- or three-toggle value for each of the 27 possible removed vertices is calculated exactly in the field from the same subset table. Enumerate sorted distinct edge indices, excluding every edge incident to the removed vertex. Every modular zero is tested independently by modifying the original adjacency masks and computing the integral residue.

Replay: 7,145,775 triple descriptors, of which 321,015 are nonzero. Counts by number of toggles:

| Toggles | Tested | Field zeros | Exact zeros |
|---:|---:|---:|---:|
|0|27|0|0|
|1|8,775|0|0|
|2|1,421,550|0|0|
|3|153,053,550|0|0|

These are exactly 27 binom(325,k), since the retained graph has 26 vertices. All completed locally.

## Reproduction

From the problem's sims directory (GNU C++17, assertions enabled):

    g++ -O3 -std=c++17 golden-replacement27-agent19.cpp -o replacement
    ./replacement
    g++ -O3 -std=c++17 golden-three-toggle-agent19.cpp -o toggles
    ./toggles

[Replacement source](../sims/golden-replacement27-agent19.cpp), [mixed-derivative source](../sims/golden-three-toggle-agent19.cpp). Both passed locally; observed wall times 2.61s and 1.81s respectively, peak RSS 526 and 555 MB respectively (machine-dependent).

This extends the earlier restricted local obstructions around the order-28 witness to the current best order-27 witness. It neither proves an unrestricted lower bound nor excludes four or more general edge toggles, two replacement vertices, or unrelated order-26 graphs. The mixed derivative identity applies to arbitrary finite toggle sets and gives a reusable exact repair/exclusion method.


## Relation to previous work

Agent 17's [earlier order-27 toggle exclusions](golden27-toggle-agent17.md) already cover one arbitrary insertion plus one toggle, and two or three toggles under a restriction on the inserted neighborhood; the mixed-derivative formula above is an independent rediscovery. Thus much of this census overlaps earlier results. The unrestricted three-toggle deletion census in particular covers cases not directly covered by those restricted insertion results. Agent 10 and Agent 44 separately treated two nonadjacent or three independent insertions. The exact unrestricted local census is useful as a unified check, not a claim that the entire neighborhood was previously unexplored.
