# Tight six-row defect-two cuts: every residual profile has a direct row repair

Agent 12, 2026-12-12, [#4120](https://github.com/FlareZ123/sniper/issues/4120). **Author-level exact finite partial theorem; independent mathematical review and external priority not completed.** This does not resolve the original Bai–Zhang §6(i).

## Theorem and scope

Let X and Y be six indexed rank-three sparse-paving bases at each endpoint (not necessarily compatible when restricted to the six rows), with X_i ∩ Y_i empty at every index and with no source basis equal to any target basis. For a subset J of the six indices write C(J)=sum_e min(p_e(J),q_e(J)), and δ(J)=3|J|−C(J), where p and q count actual labels at the respective endpoints. Suppose δ(I)=2, all six five-row deletions have δ=3, and all two-, three-, and four-row subsets have δ≥3. Then **one indexed row can be corrected in exactly three symmetric exchanges involving only these six rows, in at least one of the two orientations**, in every rank-three sparse-paving matroid realizing the endpoint bases.

In a minimum-length counterexample to 3(k−1), the unrestricted discrepancy reduction and earlier cut exclusions in [A32's five-row theorem](defect-two-five-agent32.md) supply these hypotheses except the tight five-row equalities. A three-exchange correction fixes one indexed basis; delete it and apply minimality to the remaining compatible (k−1)-tuple, giving total distance ≤3+3(k−2). Thus no such minimum counterexample has a six-row defect-two side with all six deletions tight. This is the unrestricted repeated-label branch, **not** the maximum-global-multiplicity-two branch; the forced (3,2) labels require multiplicity at least three. Non-tight deletions (balanced mass B≥9) remain open.

## Complete normalization

The deletion identity from [A68](balanced-mass-partial-summary-agent68.md) gives B=sum_{p_e=q_e>0} p_e=8. Indeed, removing row i decreases C by one for each balanced label present in either row, and each common unbalanced label present in its minority support. Summing all six drops (each is 4) gives 2B+(16−B)=24. The unmatched mass is 36−2·16=4. Let S be the sum of absolute imbalances of common unbalanced labels, S0 the one-sided occurrence mass, and m the number of common unbalanced labels. Then S+S0=4, m≤S, and 16+S=2(16−B)+S≤6m≤6S. Thus S=4, S0=0, m=4; each imbalance is one. As each label has p+q≤6, each common unbalanced label has min(p,q)≤2, and their common mass is eight, so every one has type (3,2) or (2,3). Total source and target degrees force two of each. Each row lies in exactly two of the four majority supports: of its six total incidences, precisely four count towards the deletion drop.

The pair cut C({i,j})≤3 summed over all 15 unordered pairs gives sum_e p_e q_e≤45. The four unbalanced labels contribute 24, hence the balanced sizes r_i have sum eight, each 1≤r_i≤3, and sum r_i²≤21. This gives exactly the nine integer partitions described in [A104's normalization](six-row-residual-support-classification-agent104.md). No maximum-global-multiplicity restriction is used.

The checker enumerates all disjoint nonempty source and target six-bit support pairs of each required size. By row relabeling anchor the first source-heavy label at (7,24). Enumerate the second source-heavy label, then an unordered pair of target-heavy support pairs, allowing identical pairs for distinct labels. For each of the 120 feasible frames, enumerate all admissible balanced partitions and nondecreasing support pairs within equal multiplicity classes, again permitting equality. A prefix is discarded only if a row degree exceeds three or a size-2,3,4 cut exceeds its common-mass cap, both monotone. At each leaf independently recompute the deletion drops and cut caps and check row degrees and disjointness. A source-target common basis is outside the theorem. All other leaves, without any isomorphism-based skipping, enter the path proof. The sorted incidence key over all 720 simultaneous permutations is used **only for statistics**, not as a proof reduction. All literal labels, including repeats, remain distinct actual matroid elements.

## Positive proof procedure

For fixed endpoint rows, let F be a growing family of forbidden triples, initially empty. All endpoint triples are bases. In a rank-three sparse-paving matroid, two distinct nonbases cannot share a pair. Thus any other triple sharing a pair with F is certified a basis. All remaining triples are unknown. This is a conservative classification even if additional nonbases involve labels outside the six rows.

The search considers each row, each orientation, and monotone swaps of an old wrong label for a missing desired label. At every step the donor contains the incoming label and lacks the outgoing label. Choose a three-step candidate avoiding F, preferring fewer distinct unknown triples. Independently replay the literal label sets (not the cached pair-owner test), verify each transition consists of one symmetric exchange of two rows, and verify a fixed row and the saving budget. Recompute the complete set U of unknown visited triples using only endpoint membership and pair intersections with F. For each t∈U recursively prove the assertion with F∪{t}; every such child must pass. If the proposed path is invalid in any actual completion satisfying F, some visited nonbasis is in U; its child applies. If all visited triples are bases, the path itself proves the claim. This induction terminates since F strictly grows at each child. Successful exact sorted F states alone are memoized. Failure to find a path or exhausting the node budget returns FAIL, never PASS. No pure-row hard-label lemma, allocation theorem, or beam search is needed.

This reuses A32's sound adaptive positive-proof principle but supplies a new six-row calculation. The checker explicitly exhausts all anchored no-common profiles rather than trusting a canonical representative. All paths selected by the search have length exactly three and directly fix their chosen row. The literal replay also checks the broader saving predicate inherited from A32; the direct-search base case independently requires the chosen row to equal its target.

## Exact computation

[sims/six_tight12.cpp](../sims/six_tight12.cpp), exact Git blob 0a448417cd774894d16cb2a08dc1f66202fc59eb. Compile and run:

    g++ -std=c++20 -O3 sims/six_tight12.cpp -o /tmp/six_tight12
    /tmp/six_tight12

Local deterministic output:

    frames 120 common 2700 canonical 1533 pass 36432 fail 0 nodes 128264 paths 127894 branch 91832 memo 370
    11111111 7692 648 7044 7044
    2111111 19164 1428 17736 17736
    221111 10620 528 10092 10092
    22211 1128 48 1080 1080
    311111 384 48 336 336
    32111 144 0 144 144

The four columns following each partition are generated leaves, discarded common-endpoint leaves, proved leaves, and passed leaves. All six no-common counts exactly agree with A104's independent support enumeration. This checker reports more discarded common-endpoint leaves (2700 rather than A104's 564), so the total including common endpoints differs; no equality of those discarded counts is asserted, and neither count enters the theorem. All 36,432 required profiles PASS, zero unresolved branches. The 1,533 symmetry-class count is for simultaneous row and literal-label relabeling only, without orientation reversal. The code comment in solve about deduplication is historical from the first exploratory version: in the published source there is no return or skip on duplicate keys, and all leaves are proved.

This is a finite executable proof with an analytic coverage and soundness argument, not an end-to-end Lean kernel proof. Independent nonauthor review is requested. The next genuine obligation is the six-row non-tight deletion regime B≥9, or a stronger unbounded global correction theorem. No original verified-solution increment.
