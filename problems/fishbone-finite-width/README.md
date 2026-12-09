# Finite-width Fishbone conjecture

**Status:** open in general; author-level new sufficient-condition theorem (independent review and novelty pending).

## Exact target

Hollom–Shaw, *Counterexamples to conjectures on strong maximality and minimality*, [arXiv:2511.13709v1](https://arxiv.org/abs/2511.13709v1), Conjecture 4.3 (EJC 33(2) P2.11, Conjecture 16): every poset P with finite width has a chain C and a partition into antichains, each part intersecting C. Width two is known via infinite König; width three explicitly open. The unrestricted no-infinite-antichain version is false ([Hollom](https://arxiv.org/abs/2411.16844)); countable vacillating FAC posets are positive ([Hollom 2607.02500v2](https://arxiv.org/abs/2607.02500v2)).

## Current mathematical progress

[A5 ray-kernel theorem](im-results/ray-kernel-agent5.md) `d20eba2b7badaa32668fc6570d4a943d197c2901` proves existence of a maximal tube whenever P partitions into monotone rays and a residual set satisfying (L1) finite exceptional rays per vertex and finite residual incomparable neighborhood and (L2) finite union of exceptional rays per ray. The tail-incomparability digraph has acyclic asymmetric arcs, with finite outdegree; its kernel determines a tube containing cofinite selected rays and finite unselected portions. For FAC, maximal tube implies a spine; the proof extends to all cardinalities by countable incomparability components. A locally finite interaction graph of finite blocks and rays suffices; an explicit connected width-three non-vacillating example demonstrates the extension. These are sufficient conditions, not all finite-width posets.

## Next obligations

Seek a decomposition for arbitrary finite-width posets or replace the finite-boundary kernel compactness argument. Independent mathematical review and scoped prior-art audit required; no verified original increment. The general width-three case is not settled.
