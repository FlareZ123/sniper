# Ehrenborg–Kitaev–Steingrímsson Q8.5: bijective proofs of Lemmas 3.3 and 3.4

Source: [JCTA 129 (2015), §8 Question 8.5](https://arxiv.org/abs/1310.1520). The paper asks for bijective proofs of two cyclic-composition identities.

**Status:** proposed target; only Lemma 3.4 has a candidate combinatorial proof here. The source documents the question as open in 2015; current literature status and priority are not established. No complete solution claim.

## Candidate progress

[Candidate proof of Lemma 3.4](im-results/lemma34-cyclic-forest.md) interprets the Catalan decorations as rooted plane trees, converts cyclic compositions to cyclically ordered plane forests with a distinguished vertex, and counts them using the generalized cycle lemma for preorder outdegree sequences. The argument is self-contained modulo the standard preorder encoding, which is proved in the note.

[Exact finite regression](sims/cycle_lemma_regression25.py) exhaustively checks the cycle-lemma rotation count and ordered-forest count for every k and every weak composition through d=8. It is finite corroboration, not a proof of the unrestricted statement.

Lemma 3.3, which has an additional singleton decoration, remains open in this target. Independent review of the Lemma 3.4 argument and a separate novelty/status search are required.
