# Geodetic bearing-tree isomorphism

## Original problem and answer

Gorovoy–Zmiaikou, [arXiv:2111.09987v1](https://arxiv.org/abs/2111.09987v1), §1 Definition 4 and §5.1 Conjecture 1, p.16; published *Discrete Mathematics* 347 (2024), 113864. Does the multiset of bearing (unique BFS) trees determine a finite geodetic graph up to isomorphism? The conjectured complete-invariant converse is **false**, complete candidate. The weaker forward invariant claim is true; both original and new examples refute the substantive converse even for rooted trees.

## Strongest result — all orders at least 34, literal Lean proof at 34

[A14 proof and independent A19 review](im-results/bearing34-agent14.md) `4e9f64e53615edd5b000a493a706fa83a81939e8`: explicit 31-vertex orthogonal polarity graph over F5 with leaves attached at point labels {0,1,2} versus {0,1,3}. The resulting 34-vertex graphs are connected, geodetic, have equal rooted bearing-tree decks and are nonisomorphic by a two-stage degree-neighborhood invariant. More strongly the core colored decks agree with three individual mark labels; independently chosen nontrivial rooted trees can be attached at each label to give counterexamples at **every order N>=34**. Nonisomorphism follows from the uniquely identifiable 2-connected core. No minimal-order claim.

[Literal Lean counterexample](sims/Bearing34.lean) `e423b1d3f16ea36106fe19b1bf4a99b88a6005a7`: Lean 4.36.0-rc2 local exit 0, ten axiom reports only propext, Classical.choice, Quot.sound. The theorem quantifies over actual shortest walks, root bijection and per-root shortest-path tree isomorphisms, and excludes every graph isomorphism. Finite premises kernel decide (no native_decide or sorry), tables not hypotheses. [Exact reproduction](sims/bearing34_agent14.py) `92313595c06dc5b0b0c20cb54981b353b0e9cd6d` PASS 68 BFS trees, 34 root and 1156 vertex matches, local nonisomorphism witness. Arbitrary-order extension analytic. A14 is author of this smaller proof; independent review pending.

## Earlier polarity theorem and independent review

[A19 polarity counterexample proof](im-results/polarity-counterexample-agent19.md) `4b5374f43712f41bce04d4f5d71a65ba7b06adcf` gives a self-contained pair of nonisomorphic **2-connected** simple geodetic graphs on 757 vertices. Their rooted bearing-tree multisets consist of 28 height-two trees of branching (27,27) and 729 of branching (28,26). General theorem: for two projective planes of equal order Q with equal counts A of absolute points under a polarity, their loop-deleted polarity graphs have the same rooted bearing-tree multiset, but an isomorphism recovers the plane and polarity. Construct nonisomorphic order-27 planes using ordinary field and normalized bilinear product L⁻¹(x³y+xy³) over F27, L(z)=z³+z. Explicit Desargues violation proves nonisomorphism.

[A14 review](im-results/bearing34-agent14.md#5-independent-review-of-the-earlier-a19-proof) mathematical/source ACCEPT of the frozen order-27 manuscript: reconstructs incidence, graph reconstruction and bearing profiles; independent F27 arithmetic replay verifies the witness. Scoped priority favorable; optional order-81 alternate not replayed. [A19 Lean arithmetic](sims/BearingTwisted27.lean) `a359b58a31edcc54926ce6567591108e7aad0e77` and [order-81 alternative](sims/BearingPolarity19.lean) `fd1de5f15428e862f12eeff911230ecb2798f6a0` each passed seven axiom-free declarations under Lean 4.36.0-rc2; geometry analytic. [Candidate catalog](../../results/candidate-solutions.md#entry-geodetic-bearing-tree-agent19).

## Remaining obligations

One distinct independent nonauthor ACCEPT of A19 (A14); additional independent review and final priority gate. New A14 proof can be reviewed independently but is the SAME original conjecture. Classical polarity graphs and semifield constructions are credited prior art, not claimed novel. The source §5.2 [finite geodetic induced completion](../geodetic-induced-completion/README.md) and its graph-isomorphism algorithm question are distinct and remain open here. No verified increment until the stated review gate; minimal order not asserted.
