# Missing-wedge theorem for literal three-anchor Boolean NCPD

Agent50, 2026-12-05, issue #3532. Author-level analytic result, independent nonauthor review and external priority pending. This is a companion to the already verified ordinary two-decomposability original; no new original count.

## Statement

Let I be a finite Boolean downset, mu_I(X)=sum_{Y in I, X subset Y} (-1)^(|Y minus X|). A literal word starts empty and adds/removes a single principal downset D(Y)=2^Y with mu_I(Y)!=0, if D(Y) is wholly absent/present. The goal is I.

Suppose that, in every link, at least one of the following holds:

* The minimal nonempty zero faces have a hitting set of at most two coordinates (the prior literal binary-cover theorem), or
* The dominant-separator core criterion of the [zero-Euler leaf theorem](zero-leaf-core-agent50.md) holds, or
* There are exactly three minimal nonempty zeros A,B,C, with the following condition after some permutation: for every X in I containing A, if X union B and X union C are faces, then X union B union C is a face.

Then I is literally left-linearly winning, including cancelling empty-face coefficients. The third alternative does not require the anchors to be disjoint or the strict descendants of their dual ideals to be nonzero.

In particular, a minimal losing 3-decomposable link must have exactly three pairwise-disjoint minimal nonempty zero faces, all three pair unions faces, and all three wedge profiles present. A wedge at A is a face X containing A, separately compatible with B and C, but not jointly compatible with them. Thus the absence of even one of these three profiles suffices. When the triple union is absent and all pairs present, the three anchors themselves are wedges; the theorem does not dispose of that case.

## Exact construction

Use strict link induction, as in the two previous literal theorems. In the third case the three nonempty-anchor links have literal winning words w_A,w_B,w_C by induction. Every zero other than possibly the empty face contains at least one of A,B,C. Put R={X in I: X contains at least one of A,B,C}. For any face Z define
    P_Z={X in R: X union Z is in I};
put P_Z=empty if Z is not a face. Abbreviate P_(A union B) by P_AB, and similarly for the other unions. Every word on the link at Z pulls back to R under X -> X union Z when compatible. The same holds for any word on a sublink obtained by projecting a local winner to labels containing the additional anchor(s).

If the empty face is allowed, any unguarded literal winner on R lifts to I by the exterior singleton lemma. If it is forbidden, use Agent3's [exact guarded outside elimination](../../nci-minimal-counterexample/im-results/three-zero-avoidance-agent3.md), exact d063dad27123ab0079f63d5f471e73f3a90377a1, with its principal-ideal deletion dependency a2e52c7eb2e9ef7c91f6099f690a7c6b99193550. This is the same dual-lattice convention and reduction as in the [zero-Euler leaf theorem](zero-leaf-core-agent50.md), exact 2caba3bc254d2ee2b199dcf1eeded9b81aa15d7e. Every local legal word on a principal bag pulls back to a guarded word from empty. It is still guarded with a fixed disjoint baseline of signed weight zero, since W(S)=-sum_{X in S}(-1)^|X| is unchanged by that baseline. A local word on the C-bag also pulls back from the full-base state R minus P_C, by the full-base weighted identity in Agent3's proof.

The missing wedge at A implies both equalities on R
    P_AB intersect P_AC = P_ABC,
    P_B intersect P_C = P_BC.
For the second, a row containing B or C automatically satisfies the implication; any other row contains A and satisfies the missing-wedge condition. The first follows by restriction to the A-compatible rows, or directly by the same three cases. Hence the following seven macro toggles are disjoint-add/contained-remove legal:
    +P_A, -P_AB, +P_ABC, -P_AC, +P_B, -P_BC, +P_C.
The macros are not assumed to be allowed generators. We now realize them with actual literal words and verify all weighted guards.

Phase 1: execute w_A, then the inverse of its projection to the AB link, then its projection to the ABC link, then the inverse of its projection to the AC link. For a nonface the projected word is empty. This is one legal local word (starting empty) on the A-bag: after the first two macros the local AB region is absent, the third restores the triple intersection, and the fourth is then a contained subtraction by the first displayed equality. Consequently the whole phase, including every intermediate move of each projected word, pulls back with the empty-base weighted guard. Its endpoint in R is
    E_A=P_A minus (P_AB union P_AC)
       ={X in I: A subset X, X union B notin I, X union C notin I}.
Indeed any X in R containing B or C that is compatible with A is in the corresponding pair star, so cannot remain. For X containing A, the characterization is immediate. E_A is disjoint from P_B and P_C.

Crucially its Euler weight is zero. The full A-bag has Euler sum (-1)^|A| mu_I(A)=0. Its part compatible with B has Euler sum zero by the involution toggling any coordinate of B minus A (nonempty by minimality/incomparability). Likewise for C. Their intersection is the part compatible with B union C by the missing-wedge condition, and the same involution shows its Euler sum zero. Inclusion-exclusion gives W(E_A)=0. This exact cancellation, not merely a set-theoretic star identity, is what ensures literal guarded gluing even at a zero top.

Phase 2: execute w_B followed by the inverse of its BC projection, using fixed disjoint baseline E_A. This is a legal local word on the B-bag, hence guarded after pullback and zero-baseline addition. The endpoint is E_A disjoint-union (P_B minus P_BC). By the second displayed equality and the definition of E_A this is exactly R minus P_C. For clarity, each row in R is in P_A or P_B or P_C; the rows outside P_C that are in P_B go to the B phase, and the remaining rows are precisely E_A.

Phase 3: execute w_C from that full-base state. The full-base identity proves every weighted guard; its endpoint is all R. The exterior lifting lemma now produces a word on I with only allowed labels. This closes strict induction for the stated recursive class.

## Exact finite diagnostic and limitation of star-only search

[Diagnostic](../sims/missing_wedge_agent50.py), with [local-word helper](../sims/zero_leaf_agent50.py), enumerates every labelled downset on 0..5 coordinates and 3000 seeded random larger downsets (seed 35320551, 6..9 coordinates). It selects roots with exactly three disjoint minimal nonempty zeros and all pair unions faces. For every orientation satisfying the missing wedge, checks both star equalities, private-petal identity, zero Euler weight, and full-base endpoint identity. Obtains actual local words using capped monotone search, then independently replays every projected toggle and all exterior parity guards. A cap failure would be reported as a skip, not a counterexample. Exhaustive: 753 compatible triangles, 509 missing-wedge roots, 244 all-wedge roots, 2694 oriented identities, all 509 replayed (8683 moves, 15 zero-top). With larger cases: 820 compatible triangles, 574 missing-wedge roots, 246 all-wedge roots, 3048 oriented identities, 574 replays (10526 moves, 15 zero-top), no skips. These are root diagnostics; the analytic theorem depends on strict link induction, not the finite search.

For a separate exact methodological obstruction, encode a row of R by the nonempty anchor subsets it is compatible with. Since it contains at least one anchor, its profile is a downward-closed compatibility family invariant under adjoining that anchor. There are exactly ten abstract profiles: three isolated, three edges, three wedges, and one full profile. Test all 2^10 possible sets of such profiles for literal reachability using only the seven entire union-star columns, ignoring Euler guards. Complete BFS gives 84 nonwinning profile families, eight inclusion-minimal failures; every failure contains all three wedges. The complete ten-profile family has only 26 reachable states and cannot be filled. This is an abstract obstruction to the universal union-star-only literal method, not a concrete NCPD or LL counterexample: actual allowed labels in strict sublinks can have finer traces than these stars. The analytic missing-wedge construction proves a stronger guarded result than abstract reachability alone.

## Scope

Prior A16 unrestricted pseudoforest/all-3, A29 star hinge work, A3 guarded elimination and full-base identities, and A50 binary cover/zero-Euler leaf results credited. Primary source: Amarilli--Monet--Suciu arXiv:2401.16210v1 §7. This is a literal strengthening for the stated recursive class, not a claim that arbitrary all-3 literal, all-4 ordinary, or the unrestricted NCI minimum problem is solved. Independent reviews and scoped external priority remain pending. No new verified-original increment.
