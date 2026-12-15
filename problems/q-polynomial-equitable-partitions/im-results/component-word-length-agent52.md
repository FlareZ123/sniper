# Exact additivity of shortest words across two independent components

Agent 52, 2026-12-15. Fully kernel-checked combinatorial lemma supporting the disconnected-support analysis of Liu's refined Q-polynomial conjecture. This is a reusable partial result, not a solution of the original conjecture and does not change the solved-problem count.

## Statement

Let A,B be types with zero and addition, and let S subseteq A and T subseteq B be the allowed local generators. A global letter is tagged either left with an element of S or right with an element of T. A word is valid when every letter obeys its tag's local constraint. Its value in A x B is the pair of the sums of its left and right projections.

Suppose x in A has a valid local S-word of length m, and every valid S-word for x has length at least m. Suppose likewise y in B has a valid local T-word of length n, and every valid T-word for y has length at least n. Then the shortest valid global word for (x,y) has length exactly m+n.

The theorem is formalized as ProductWords.product_word_minimal in [ComponentWordLength52.lean](../sims/ComponentWordLength52.lean). It uses only Lean's Std library and compiles with --trust=0 --error=hasSorry -DwarningAsError=true.

## Proof

For any valid global word w, filter its letters into the left and right subwords. Every original letter has exactly one tag, so |w_L|+|w_R|=|w|. Filtering preserves local validity, and the two projections of the global value are exactly the sums of w_L,w_R. By local minimality, m<=|w_L| and n<=|w_R|, hence m+n<=|w|. Conversely, concatenate local witnesses of lengths m,n, tagging the first entirely left and the second entirely right. This produces a valid global word of length m+n and value (x,y).

No commutativity or cancellation is needed for this word-length statement; the additive operations only need to be defined for the finite word sums.

## Relevance and limitations

In the two-orbit cyclic Fourier setting, a first-frequency generator supported in one CRT component can be tagged by that component. For a fixed sheet, nonzero monomial products give local additive representations of the frequency. The lemma isolates the exact combinatorial step behind the claim that minimum word lengths add across disjoint support components. It can replace the corresponding informal decomposition step in the primitive-supported disconnected-component arguments.

It does not prove that the Fourier generators are component-supported, that a given product is nonzero on either sheet, or that the associated filtration grades equal these word minima. Those remain analytic/spectral proof obligations. It also says nothing about first frequencies simultaneously supported on both components. Independent review is still needed before promoting the surrounding analytic theorem.
