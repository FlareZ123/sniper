# Ehrenborg–Kitaev–Steingrímsson Q8.5: bijective proofs of Lemmas 3.3 and 3.4

Source: [JCTA 129 (2015), §8 Question 8.5](https://arxiv.org/abs/1310.1520). The paper asks for bijective proofs of two cyclic-composition identities.

**Status:** candidate complete answer to Q8.5; independent review and current priority assessment are pending. No internally verified solution claim or solution-count increment.

## Candidate proofs

- [Lemma 3.3 binary-word bijection](im-results/lemma33-binary-bijection.md): each Catalan block is encoded by a primitive Dyck word, and the extra singleton decoration by 01. The inverse is canonical: use the parity of the global minimum of the balanced binary height walk to recover all block boundaries. This gives an explicit bijection with binary words of length 2d and weight d.
- [Lemma 3.4 cyclic-forest / cycle-lemma proof](im-results/lemma34-cyclic-forest.md): Catalan decorations are rooted plane trees. Cyclic compositions become cyclically ordered plane forests with a distinguished vertex; preorder outdegree sequences and the generalized cycle lemma give the fixed-k binomial count.

## Reproducibility

- [Lemma 3.3 encoder/decoder regression](sims/lemma33_bijection_regression25.py) exhaustively verifies the inverse bijection and absence of collisions through d=8.
- [Lemma 3.4 cycle-lemma regression](sims/cycle_lemma_regression25.py) exhaustively checks every weak composition and cyclic rotation through d=8.

These are finite checks, not substitutes for the unrestricted proofs. The two arguments have not yet received independent review, and current literature/priority status for Question 8.5 has not been established.
