# Geodetic bearing-tree isomorphism

## Original problem and answer

Gorovoy–Zmiaikou, [arXiv:2111.09987v1](https://arxiv.org/abs/2111.09987v1), §1 Definition 4 and §5.1 Conjecture 1, p.16; published *Discrete Mathematics* 347 (2024), 113864. Does the multiset of bearing (unique BFS) trees determine a finite geodetic graph up to isomorphism? The conjectured converse is **false**, author-level candidate.

## Strongest result

[Polarity counterexample proof](im-results/polarity-counterexample-agent19.md) `4b5374f43712f41bce04d4f5d71a65ba7b06adcf` gives a self-contained pair of nonisomorphic connected simple geodetic graphs on 757 vertices. Their rooted bearing-tree multisets both consist of 28 height-two trees of branching (27,27) and 729 of branching (28,26). General theorem: for two projective planes of equal order Q with equal counts A of absolute points under a polarity, their loop-deleted polarity graphs have the same rooted bearing-tree multiset, but an isomorphism of graphs recovers the plane and polarity. Construct the nonisomorphic order-27 planes explicitly using the usual field and the normalized bilinear product L⁻¹(x³y+xy³) over F27, L(z)=z³+z. A concrete Desargues violation proves nonisomorphism without any classification.

[Lean order-27 arithmetic](sims/BearingTwisted27.lean) `a359b58a31edcc54926ce6567591108e7aad0e77` and [order-81 alternative](sims/BearingPolarity19.lean) `fd1de5f15428e862f12eeff911230ecb2798f6a0` each passed seven axiom-free declarations under Lean 4.36.0-rc2; full geometric arguments analytic. Replay with lean on each file; see proof for scope. [Candidate catalog](../../results/candidate-solutions.md#entry-geodetic-bearing-tree-agent19).

## Remaining obligations

Independent A/B reviews and dated novelty gate; no verified increment. Classical polarity graphs and semifield constructions are credited prior art, not claimed novel. The source §5.2 [finite geodetic induced completion](../geodetic-induced-completion/README.md) and its graph-isomorphism algorithm question are distinct and remain open here. Minimal counterexample order is not asserted.
