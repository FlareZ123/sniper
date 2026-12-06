# Nowhere-zero group sum chromatic number

**Status:** author-level candidate algorithmic answer; tree structural theorem and general hardness independently unreviewed.

## Exact source

Anholcer–Cichacz (2016), Problem 3.2, [arXiv:1205.2572](https://arxiv.org/abs/1205.2572); restated as Problem 1.4 in Anholcer–Cichacz–Przybyło (2019), [arXiv:1805.05204](https://arxiv.org/abs/1805.05204). Determine least group order such that every Abelian group of that order admits an edge labeling with no zero edge labels and distinct adjacent weighted degrees, for graphs without components of order below three. Prior work gives a general upper bound and order four on trees. The exact tree obstruction and hardness are the new claims.

## Result

Exact nowhere-zero group sum chromatic number on all forests: Z3 failure iff unique perfect matching of internal core and forced nonzero mod-3 forest-state solution; linear-time classification. Two length-two pendant paths per vertex embed chromatic number exactly, yielding fixed-order NP-completeness (bounded maximum degree 2h) and exact general Smith/inclusion-exclusion order formula.

- [Full theorem and proof](im-results/forest-obstruction-complexity-agent25.md), immutable blob `cf04de40d18f3fbbf2840f4b0f3f17ef18eb29f6`.
- [Independent diagnostic](sims/tree_obstruction_check.py), blob `d1a37eda03643f7d265f19794c2fb278244af61b`: 13,186 trees orders 3–15, 43 Z3 failures, certificate agrees exactly; both order-four group types on 2,286 trees.

The general formula is exact but exponential; the tree classification is linear. Independent verification and priority assessment are required, particularly whether the exact algorithmic formula meets the intended broad source problem. No solved-count change.
