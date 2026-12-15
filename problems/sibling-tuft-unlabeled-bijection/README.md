# Sibling–tuft symmetry: explicit bijection

**Status:** Open for research. The enumerative symmetry is known; the explicit bijection is not.

## Precise problem

For an unlabeled finite simple connected graph G, define

- s(G) = max over v of the number of other vertices u with closed neighborhoods Nbar(u)=Nbar(v) (the sibling number);
- t(G) = max over v of the number of leaves adjacent to v (the tuft number).

Fürnsinn, Gangl and Rubey prove that, for every fixed n, the joint distribution of (s(G),t(G)) is symmetric over isomorphism classes of connected n-vertex graphs. The open problem is to exhibit an explicit bijection on those isomorphism classes that exchanges the two statistics. Their Section 10 proposes the stronger approach of an involution that preserves the reduction R(G), obtained by repeatedly deleting leaves and contracting maximal sibling classes.

The exact definitions and theorem statements are in the source paper. The primary problem here is the explicit bijection; reduction-equivariance is a stronger target motivated by the paper, not an additional assumption silently imposed on every possible solution.

## Original source and open-status evidence

Florian Fürnsinn, Moritz Gangl, Martin Rubey, “Unexpectedly, a Symmetry on Unlabeled Graphs,” *Electronic Journal of Combinatorics* 33(4) (2026), #P4.32, published 2026-11-06, DOI 10.37236/15312; arXiv:2505.03665v2 (2026-10-17). The abstract explicitly says that exhibiting a bijection interchanging the parameters remains open. Section 10 develops decorated graphs and explains why direct tag exchange is not valid. Source checked 2026-12-15.

## Established results from the source

- Theorem 1: the sibling and tuft numbers have joint symmetric distribution on unlabeled connected graphs of each fixed order.
- Theorem 3: the same joint symmetry holds inside every fixed reduction fiber.
- Theorem 4: a related enumerative equality holds between connected bi-point-determining graphs and connected leafless point-distinguishing graphs; the authors also note the absence of a bijective proof.
- Proposition 32 characterizes the decorated graphs arising from connected graphs other than K2.

These are prior results, not results newly proved in this dossier.

## New partial result

The naive tag exchange is valid exactly on the swap-closed subfamily characterized by (i) every sibling pair has an S-tagged endpoint and (ii) there are no untagged leaves. This is proved in the abstract Lean module `sims/TagSwap45.lean` and independently exhaustively checked over 83,016 abstract one- and two-vertex instances. The precise theorem, scope limitations, and proof obligations are consolidated in [the partial-result note](im-results/tag-swap-domain-agent45.md).

This does not solve the open bijection problem. The graph-atlas implementation checks all 994 connected unlabeled graph classes through order seven (excluding K2): 824 lie in the swap-closed subfamily, 170 fail the criterion, and the two minimal defect witnesses are P4 and the diamond K4-e. These are finite checks, not a general proof. The result identifies the exact obstruction to the simplest proposed operation and gives a rigorously characterized subfamily on which that operation is an involution.

## Research direction

The next useful step is to construct reversible repairs for the two obstruction types, not to repeat the global species enumeration. A candidate must preserve the number of vertices, exchange the two maxima, be independent of arbitrary label choices, and be invertible on isomorphism classes. Preferably it should preserve the reduction fiber as in Theorem 3. Formalize the graph-level construction in Lean only after the combinatorial map is precise.
