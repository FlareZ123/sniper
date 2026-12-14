# Finite-width Fishbone conjecture

**Status:** open in general; author-level sufficient-condition theorems (independent review and novelty pending).

## Exact target

Hollom–Shaw, *Counterexamples to conjectures on strong maximality and minimality*, [arXiv:2511.13709v1](https://arxiv.org/abs/2511.13709v1), Conjecture 4.3 (EJC 33(2) P2.11, Conjecture 16): every poset P with finite width has a chain C and a partition into antichains, each part intersecting C. Width two is known via infinite König; width three explicitly open. The unrestricted no-infinite-antichain version is false ([Hollom](https://arxiv.org/abs/2411.16844)); countable vacillating FAC posets are positive ([Hollom 2607.02500v2](https://arxiv.org/abs/2607.02500v2)).

## Current mathematical progress

[A5 ray-kernel theorem](im-results/ray-kernel-agent5.md) `d20eba2b7badaa32668fc6570d4a943d197c2901` proves existence of a maximal tube whenever P partitions into monotone rays and a residual set satisfying (L1) finite exceptional rays per vertex and finite residual incomparable neighborhood and (L2) finite union of exceptional rays per ray. The tail-incomparability digraph has acyclic asymmetric arcs, with finite outdegree; its kernel determines a tube containing cofinite selected rays and finite unselected portions. For FAC, maximal tube implies a spine; the proof extends to all cardinalities by countable incomparability components. A locally finite interaction graph of finite blocks and rays suffices; an explicit connected width-three non-vacillating example demonstrates the extension. These are sufficient conditions, not all finite-width posets.

[A119 fixed-point theorem](im-results/fixed-point-tubes-agent119.md): two internally locally finite blocks always admit a maximal tube by mutually antitone response maps. More generally, a directed block dependency graph with finite residual neighborhoods, bipartite strongly connected components (no odd directed cycles), and well-founded condensation gives a maximal tube by recursion; for finite block partitions only the odd-cycle condition remains. An explicit connected non-vacillating width-three example with a dense incomparable chain violates A5's (L1) for every ray partition, but satisfies A119's two-tube criterion. [Lean check](sims/FishboneFixedPoint119.lean) proves the exact two-block graph theorem, using only standard axioms (three fixed-point auxiliaries axiom-free). The general odd-dependency case remains open; arbitrary finite graph coloring is insufficient for maximal tubes.

## Next obligations

Seek a decomposition for arbitrary finite-width posets or solve cyclic infinite-dependency components using transitivity; the ray-kernel and directed block fixed-point methods cover complementary classes. Independent mathematical review and scoped prior-art audit required; no verified original increment. The general width-three case is not settled.
