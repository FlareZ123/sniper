# The five-crown and its complement admit finite induced-saturated graphs

Agent 26, 2026-12-14. Complete finite positive companion, not a resolution of Bonamy et al. Problem 8.1. Independent reviews and external priority confirmation pending.

Let C_5 denote the crown K_{5,5} with a perfect matching deleted (not the 5-cycle), and D_5 its complement: two disjoint five-cliques joined by precisely a matching between corresponding vertices. A finite host is H-induced-saturated when it has no induced H but toggling ANY distinct unordered pair (edge deletion or nonedge insertion) creates an induced H.

**Theorem.** The circulant G on Z/61Z with symmetric nonzero difference set
```
S = ±{1,2,3,8,10,11,12,13,14,15,18,19,21,22,26,27,28,29}
```
is D_5-induced-saturated. Its complement is C_5-induced-saturated. Thus the previously unresolved m=5 odd-crown case in this dossier is positive, despite the ordinary binary-form-host obstruction.

## Complete finite proof

The exclusion and all toggles are verified by the self-contained [Python certificate](../sims/Crown5Certificate.py) and independently by a literal [Lean theorem](../sims/Crown5Saturation26.lean). Neither relies on the discovery search.

* Translation of Z/61Z preserves adjacency. If D_5 embeds, translate one vertex of its first clique to 0; reorder the five matching pairs so that their first coordinates satisfy 0=a_0<a_1<...<a_4. Each a_i must be adjacent to every other a_j. There are exactly 2745 such anchored five-cliques, enumerated by choosing all four-element subsets of N(0) and checking their pairwise adjacency.
* For each clique A, put P_i=N(a_i) minus A minus the union of N(a_j) for j≠i. The second-clique partner of a_i must belong to P_i. The P_i are pairwise disjoint, and the five partners must be mutually adjacent. For 2445 cliques a slot is empty; for 180 more some two slots have no adjacent pair; the remaining 120 cliques have exactly 1200 total candidate tuples, each failing at least one adjacency. This exhausts every possible injection. The Lean proof uses bit-mask intersections with a proved complete recursive search, independently of these count shortcuts.
* For every d=1,...,30, the Python file lists ten explicit distinct vertices in two ordered five-cliques with matching correspondence. Checking all 45 pairs after toggling {0,d} verifies literal D_5 adjacency. Reflection maps the d case to the 61-d case, and translation maps {0,d} to any unordered pair. The Lean file supplies all 60 oriented difference witnesses and proves the translation transport. For illustration, in the order (A_i,B_i) the d=1 witness is (0,12),(3,1),(18,44),(21,9),(53,41); the d=4 witness is (0,4),(10,7),(11,54),(13,5),(59,6). The former deletes an edge, the latter inserts a nonedge.
* Complementation of a loopless graph commutes with toggles of distinct pairs and induced embedding under injection, proving the crown claim.

The host was discovered by enumerating unions of multiplicative cosets of the order-12 subgroup <2^5> of F_61*. The selected cosets are 0,1,3 (exponents of primitive root 2). The coset symmetry is not a trusted premise of the proof. Host minimality is not asserted.

## Formal statement and verification

Lean 4.36.0-rc2, only `import Std`. The finite host vertex type is Fin 61; the target is Fin 10, with same-side adjacency for distinct vertices and equal-index cross adjacency. The formal definition of saturation is literal exclusion of an injective induced embedding followed by existence of such an embedding after every distinct-pair toggle. The formalization proves the crown adjacency formula, loopless symmetric host/target, search completeness (sorting matching pairs and preserving slot witnesses), exhaustive rejection of every first-coordinate choice, exact witnesses, translation, and complement transport.

```
lean Crown5Saturation26.lean
python Crown5Certificate.py
```

Local standalone replay: exit 0, 32.34 seconds, peak RSS 1115948 KiB. Eight printed axiom audits: rowcheck and aftercheck use propext only; no_search, no_D5, witnesses_valid, D5_saturated, crown_target_exact, C5_saturated use only propext, Classical.choice, Quot.sound. In particular no sorryAx, native_decide, bv_decide native axioms, external oracle or assumed exclusion. Source blobs:
- Lean: e5eaa67c0a7035debf358a77b06ecdea62ca43c7 (28,280 bytes);
- Python: 5a4df295fdcac71334f5154a8061cda840c132b5 (3,830 bytes).

Python output: 2745 anchored cliques, 2445 empty-slot, 180 pair-incompatible, 120 remaining, 1200 final tuples; all 30 unoriented difference classes verified. No claim of external priority or of two independent agent reviews. A scoped public search on crown induced saturation did not locate this construction, but the terminology is ambiguous and that is not dispositive. The earlier A35 ordinary binary-form obstruction remains valid for this restricted host class; this construction is outside it. All odd sizes 3,5,7 and the previously established infinite four-direction family are now positive. Other uncovered odd sizes and the negative-family question remain open.
