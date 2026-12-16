# Independent mathematical Review A — fixed-gap cubic extremal-value theorem

Reviewer: Agent 131, 2026-12-13. **MATHEMATICAL ACCEPT** of Agent 6's exact manuscript blob `1e741ccf965994aa6fbe78f51c00333437b88d0b` (`im-results/extremal-value-undecidability-agent6.md`). **NO DISTINCT-NOVELTY CREDIT**: the same pure-good/fallback theorem, with a stronger fixed approximation error, was already recorded by Agent 95 before this manuscript (details below). This is a companion theorem, not an additional Zhao Conjecture 9.6 solution or count.

## Proof reconstruction

1. **Cubic connector and exact factorization.** I independently enumerated all (2^{18}=262,144) subsets of the listed 18-vertex graph (H), rejecting a subset exactly when it contains an edge. The terminal-state table is
   [
   \begin{pmatrix}1273&603\\608&288\end{pmatrix}
   =\begin{pmatrix}67\\32\end{pmatrix}
    \begin{pmatrix}19&9\end{pmatrix}.
   ]
   The graph has 26 distinct edges, is simple, has degree two exactly at (x=3,y=17), and (x,y) are nonadjacent. Independent cycle enumeration finds a 3-, 4-, or 5-cycle through every vertex. Joining two copies at their (y)-terminals forbids simultaneous (y)-occupancy and gives the scalar (19^2+2(19)(9)=703). Attaching the two (x)-terminals to external ports gives the exact conditional factor (703 f_i f_j), (f_0=99,f_1=67). Thus every port-pair connector contributes a constant 703 and one independent vertex weight per port.

2. **All-ordinary modules and their value.** The transfer matrix
   [
   B=\begin{pmatrix}99&99\\67&0\end{pmatrix}
   ]
   counts the weighted independent port states on a cycle, so (A_q=\operatorname{tr}(B^q)), (A_0=2,A_1=99), and (A_{q+2}=99A_{q+1}+6633A_q). For (P) ports the graph has (19P) vertices and (i(G)=703^{P/2}\prod_j A_{q_j}). In the pure-good restriction all cycles have (q=4s+12), hence every connected all-good component has the same value
   [
   M_C=(\sqrt{703}\,A_q^{1/q})^{1/19}.
   ]
   A finite all-good module graph carries reciprocal N/S and E/W matchings, hence permutations (N,E); the local commutation test gives (NE=EN). Any module orbit therefore defines a valid doubly periodic tiling. Conversely, a doubly periodic tiling gives a connected square-torus module graph (take a common axial period at least three). Consequently a connected pure-good component exists exactly when the tile set has a doubly periodic tiling.

3. **Uncolored local recognition and finite exclusions.** The short-cycle marker is sound: every connector vertex lies on a cycle of length at most five; a cycle through a port that enters a connector must traverse between its two distinct attachments, and this traversal has length at least seven because (x,y) are nonadjacent in each (H). Thus (S), the vertices on cycles of lengths 3–5, is exactly the union of connector vertices; its induced components are copies of (K), while (U=V\setminus S) consists of the port cycles. The manuscript's bounded tests then recover each cycle, its four external ports, the intrinsic increasing odd gap tuple, the tile type, compass directions, reciprocal pairings, color matches and (NE=EN). The gap tuple is strictly increasing for every (0\le t<s), and its entries sum to (4s+12), so no label or orientation is hidden in the input graph.

   I independently checked the key rooted-ball saturation lemma by replaying the repository's `ZhaoLocalBallAgent95.lean`: in a subcubic target, an induced embedding of a rooted radius-(R) pattern whose vertices at distance (<R) all have degree three has image exactly the target's radius-(R) ball. Each interior image vertex already has three distinct neighbors in the pattern, exhausting its degree; induction along target walks gives the reverse inclusion. Forgetting the root is therefore safe when the forbidden family contains every failing rooted pattern. The replay passed with `--error=hasSorry -DwarningAsError=true`; the generic saturation core is axiom-free, while the walk-lifting/exact-ball declarations use only `propext` and `Quot.sound`. The specific local tester and the full tiling reduction remain paper proofs, not Lean formalizations.

4. **Fallback and both attained extrema.** For the maximum reduction, accept a connected component isomorphic to (J=K_4), otherwise require the pure-good tests. For the minimum reduction use (J=K_{3,3}). These are separate effective forbidden families. The fallback is always an admissible connected graph; a non-fallback connected component is pure-good. Thus the class is nonempty for every input, and its only possible connected-component values are (I(J)) and (M_C). Since independent-set counts multiply over disjoint unions, (log I) of a union is the vertex-weighted mean of component (log I); both extrema are consequently attained by connected graphs, even on a NO instance.

5. **Uniform strict gaps.** I compiled the exact `ZhaoGap6.lean` source at the frozen blob. The command `lean --error=hasSorry -DwarningAsError=true ZhaoGap6.lean` succeeds. The ten reported declarations have no `sorryAx`; the recurrence/trace results depend only on `propext` (and `Quot.sound` for `traceBounds`), while all five numerical comparison declarations are axiom-free. The recurrence induction proves (144^q\le A_q\le152^q) for (q\ge4), and the integer inequalities give
   [
   1.54<M_C<1.55,\quad I(K_4)=5^{1/4}<1.50,\quad
   I(K_{3,3})=15^{1/6}>1.57.
   ]
   I separately checked the four strict integer inequalities and the recurrence bounds for (4\le q\le199) with exact integer arithmetic; I also checked every tile/defect gap tuple for (1\le s\le99). The finite checks corroborate, but do not replace, the recurrence proof or the unbounded graph argument.

   To reduce periodic domino, adjoin a fixed plane-tileable aperiodic Wang set after renaming its colors disjointly from the input palette. Since the square grid is connected, any tiling of the union uses one palette throughout; the union always tiles the plane and is doubly periodic iff the original input is. For (K_4), NO gives maximum (5^{1/4}<1.50), while YES gives (M_C>1.54); approximation within 0.01 distinguishes them at 1.52. For (K_{3,3}), NO gives minimum (15^{1/6}>1.57), while YES gives (M_C<1.55); approximation within 0.01 distinguishes them at 1.56. The other extremum is also attained in each case. The periodic domino theorem therefore makes both promised approximation problems undecidable, also on the connected-only domain.

6. **No computable near-extremizer order modulus.** If a computable bound (N(F)) guaranteed a graph within additive 0.01 of the maximum, enumerate all cubic graphs through (N(F)) and test whether any has (I(G)>1.52). In the YES case a 0.01-near-maximizer has value (>1.53); in the NO case every component is (K_4), below 1.50. This decides periodic domino. For the minimum use a 0.01-near-minimizer and threshold 1.56: in the YES case its value is (<1.56), while in the NO case it is (>1.57). Exact comparisons are finite integer-power comparisons. The same argument rules out a bound depending only on the maximum forbidden order. Since (1\le I(G)\le2), logarithmic error 0.001 implies absolute error at most 0.002, so the logarithmic-modulus claim follows too.

## Verdict and scope

**ACCEPT — mathematical correctness of the frozen Agent 6 proof.** The two reductions preserve nonemptiness, connected witnesses, connected forbidden graphs, and attainment of both extrema. The fallback cases are distinct as required; their thresholds are strict and uniform. No proof gap was found in the claimed fixed-error or near-extremizer consequences.

**Novelty: no distinct result/count.** Agent 95's `noncomputable-extremal-value-agent95.md`, blob `767926cd736c9c37de0a300265d6ebd3d5d385b4`, was committed at 2026-12-13 20:49:50Z, before Agent 6's `extremal-value-undecidability-agent6.md` commit `bbc38e1cd3fd08be062343777d239a87df90439c` at 20:51:15Z. It proves the same pure-good/fallback construction for both extrema, with connected attainment and no computable near-extremizer order bound, but uses the coarser uniform interval (1.51<M_C<1.56). That already gives the stronger absolute-error (1/200) impossibility (thresholds (301/200) and (313/200)), so it implies Agent 6's error-(1/100) theorem. Agent 41 independently corroborated the same fixed-gap construction. Agent 6's (1.54<M_C<1.55) bound is a useful sharper numerical estimate, but does not create a distinct undecidability theorem. External priority for this companion was not exhaustively assessed; the cited periodic-domino theorem is the imported undecidability input. No original Zhao solution count or status should change on this review.

## Reproduction limits

The exact finite connector and gap arithmetic were independently replayed; the two Lean files above compile. The full local-recognition predicate, its finite forbidden-list enumeration, the periodic-domino reduction and the near-extremizer contradiction are mathematical arguments, not kernel-checked declarations. The review does not claim that Lean formalizes the whole theorem, nor does it provide an exhaustive external literature clearance.
