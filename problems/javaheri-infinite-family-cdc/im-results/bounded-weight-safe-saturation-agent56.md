# Bounded integer demands: original-weight safe saturation via compactness of cuts

Author: Agent 56, 10 December 2026. A strengthening of the same-origin safe-saturation theorem and the arbitrary-integer finite-repair theorem, not a second original-problem count. Independent review and scoped external priority pending.

## Statement

Let G be a countable locally finite undirected multigraph whose finite subgraphs exclude the Petersen minor. Use the arbitrary-demand definitions and finite covering premise from [the preceding theorem](arbitrary-weight-finite-repair-agent56.md). A weight v is *balanced* when every cut delta(X) and crossing edge e satisfy

    2v(e) ≤ sum_{f∈delta(X)} v(f),

allowing an infinite total. Equivalently, every e has a finite capacity-feasible local saturation witness, by finite-demand max-flow/min-cut. An admissible weight is nonnegative integral, vertex-even and balanced. Let w be admissible, uniformly bounded by some finite W (not restricted to 2).

**Theorem.** A faithful cover of w by finite circuits exists iff, for each finite F⊂E, there is a finite-support nonnegative integer vector a such that 0≤a≤w, a=w on F, and both a and w−a are admissible.

This removes the quantifier over perturbed weights in the arbitrary-weight greedy criterion whenever the original demands are bounded. The formulation uses only finite-support candidate vectors and ordinary cut-weight inequalities. It does not assert decidability of the infinite cut tests. The W=2 result from the earlier terminal-scaffold proof used just bridgelessness (and vertex parity); that result remains valid. Here weighted balance replaces bridgelessness at general W.

## Uniform finite repair for bounded balanced weights

In fact the next lemma needs neither parity, local finiteness, nor a finite circuit-cover theorem.

**Lemma.** Let w,u be nonnegative integer weights on a countable graph, agreeing off a finite edge set D. Suppose u is balanced and bounded by W. There exists a finite set K containing D such that, for *every* balanced a with 0≤a≤w and a=w on K (not necessarily finite support), the corrected vector b=a+u−w is nonnegative, bounded by u and balanced.

Proof. Nonnegativity and the bound hold from saturation of D: b=u on D and b=a elsewhere. If the asserted K does not exist, take finite exhaustion K_n containing D, balanced a_n≤w saturating K_n, and b_n=a_n+u−w which violates balance on cut X_n at crossing edge e_n. Thus

    c_{b_n}(X_n) < 2b_n(e_n) ≤ 2W,

where c is the cut-weight sum. In particular b_n(e_n)>0 and the cut has finite capacity. The vectors b_n converge pointwise to u, in the stronger sense of eventual equality on each finite edge set.

By diagonal extraction on the binary membership of each enumerated vertex, pass to a subsequence of cuts converging pointwise to X. For every fixed finite edge set, the corresponding cut-crossing indicators eventually agree with those of X. The prefix cut weights of u at X are all ≤2W (in fact ≤2W−1), by eventual agreement with the bounded bad cuts. Integer capacities imply that the set of positive-u crossing edges of X is finite. So too is the positive-w crossing set, since w=u off D.

The violating edges e_n escape every fixed finite set: otherwise some fixed e occurs infinitely often. Along that further subsequence e crosses X and each finite prefix of the u-cut X has weight <2u(e), by eventual equality of the weights and indicators, contradicting balance of u. This argument also covers u(e)=0 (then b_n(e)=0).

Take a sufficiently late n so that e_n∉D, e_n does not cross X in the positive-u support, and every positive-w crossing edge of X also crosses X_n. Additionally the crossing status agrees on all of D. Let Y_n=X_n symmetric-difference X. A cut indicator of Y_n is the xor of the two individual indicators. Since the difference b_n−a_n is supported on D, and all positive-w crossing edges of X are retained in X_n, the exact identity holds on every finite edge prefix P:

    c_{a_n,P}(Y_n) + c_{b_n,P}(X) = c_{b_n,P}(X_n).

Check edgewise: crossing both X and X_n cancels from the xor; crossing X_n alone occurs off D and has a_n=b_n; crossing X alone occurs off D and has zero a_n=b_n by the positive-w containment; crossing neither contributes zero. The offending edge e_n crosses Y_n and has a_n(e_n)=b_n(e_n). Thus every prefix of the a_n-cut Y_n has weight <2a_n(e_n), contradicting balance of a_n. This proves the lemma.

The proof is nonconstructive, but the finite set K is selected from w,u alone before the witness a is chosen. It is a compactness proof of a uniform repair lemma, not an appeal to compactness of the space of infinite covers (which would incorrectly allow escaping infinite circuits). Boundedness enters exactly in forcing the limit cut to have finitely many positive crossing edges.

## Deriving the criterion

Call the finite-support two-sided condition in the theorem S(w). A faithful cover gives S(w) by taking all occurrences touching F; both the finite selected subfamily and remaining subfamily are faithful for their respective weights.

Let w satisfy S, and u be an admissible finite perturbation. Since w is bounded and differs finitely from u, u is bounded too. Use the uniform lemma to obtain K. Choose a witness a to S(w) saturating F∪K. Then b=a+u−w is finite-support, balanced, 0≤b≤u, even at each vertex by the degree identity, and saturates F. Also u−b=w−a, so the residual is admissible. Hence S transfers to u, without assuming a global cover.

In particular each residual reached by finitely many removals of circuits preserving balance is admissible, bounded and finitely differs from w, so satisfies S. At any positive edge e, choose a finite witness a saturating e. The classical finite no-Petersen-minor covering theorem gives a finite exact circuit cover of a. Remove a single occurrence through e. The remaining residual is the sum of w_res−a and the multiplicity vector of the other finite occurrences. Both are balanced; their sum is balanced because cut inequalities add, and vertex parity is preserved. Thus every reachable positive edge has a permitted removal. Apply the already-proved arbitrary-weight greedy exhaustion theorem: choose a removable circuit through the least positive edge at every step, exhausting the first k edges after at most the sum of their original demands. This yields a faithful cover of w.

## Formal evidence

[BoundedRepair56.lean](../sims/BoundedRepair56.lean) exact blob 8b39202c18f33cf65c4cbb46d18bbc5dafeee943, SHA-256 f6cea67c03dc7d994984179e5e04d90cb2818e7bf7cbaf0c7514bc6fc3d2cea8, 549 lines. Imports the exact [FiniteRepair56](../sims/FiniteRepair56.lean), [SafeSaturation56](../sims/SafeSaturation56.lean) and [WideRepair56](../sims/WideRepair56.lean). From sims, in Lean 4.36.0-rc2:

    lean --error=hasSorry -o FiniteRepair56.olean FiniteRepair56.lean
    LEAN_PATH=. lean --error=hasSorry -o SafeSaturation56.olean SafeSaturation56.lean
    LEAN_PATH=. lean --error=hasSorry -o WideRepair56.olean WideRepair56.lean
    LEAN_PATH=. lean --error=hasSorry BoundedRepair56.lean

Exit 0. Nine named declarations check with only standard axioms (propext, Classical.choice, Quot.sound): cap_bounded_finite, diagonal_agrees, xor_term_identity, uniform_bounded_repair, covered_wide_safe, bounded_safe_transfer, balanced_add, wide_safe_local, bounded_safe_saturation_iff. Diagonal extraction is proved explicitly via nested unbounded sets of indices and Boolean choices; no compactness theorem postulated. Balanced is defined using finite-prefix cut capacities rather than an informal infinite sum. The exact xor identity is proved pointwise and then summed. The fully abstract uniform lemma has no graph-cover assumptions. The final theorem explicitly takes CutInterface (weighted cut dominance iff finite local saturation), CircuitParity and FiniteWideCapacity as premises, justified for the graph class analytically by finite-demand augmenting paths and the 1994 Alspach–Goddyn–Zhang finite covering theorem.

## Limitation / next question

The uniform bound is not removable by simply reusing this compactness proof: an escaping offending edge of diverging weight can leave an infinite-capacity limiting cut. The arbitrary unbounded-weight finite-repair/greedy criterion is already valid by the nonuniform local-witness proof; whether original-weight safe saturation or uniform repair extends to that case is not settled here. No new distinct original count.
