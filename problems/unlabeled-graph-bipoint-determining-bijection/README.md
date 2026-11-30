# Bi-point-determining versus leafless point-distinguishing graphs

**Status:** proposed open bijection problem; the published source explicitly says it has no bijective proof (checked 2026-11-30).

## Exact problem

A graph is **point determining** if distinct vertices have distinct open neighborhoods. It is **point distinguishing** if distinct vertices have distinct closed neighborhoods. It is **bi-point determining** if it has both properties. A graph is **leafless point distinguishing** if it has no degree-one vertices and is point distinguishing.

Let $\mathcal B_n$ be the isomorphism classes of connected bi-point-determining simple graphs on $n$ vertices, and let $\mathcal L_n$ be the isomorphism classes of connected leafless point-distinguishing simple graphs on $n$ vertices.

**Theorem 4** proves $|\mathcal B_n|=|\mathcal L_n|$ for every $n$. The authors explicitly state that they do not have a bijective proof. The open objective is to construct an explicit, mathematically meaningful bijection $\mathcal B_n\to\mathcal L_n$ for every $n$.

This is distinct from the sibling–tuft parameter bijection: it is an equality between two different graph classes, not an involution on all connected graphs exchanging two statistics.

## Source and dated open-status evidence

Florian Fürnsinn, Moritz Gangl, and Martin Rubey, “Unexpectedly, a Symmetry on Unlabeled Graphs,” *The Electronic Journal of Combinatorics* **33**(4) (2026), Paper P4.32, DOI [10.37236/15312](https://doi.org/10.37236/15312), published 2026-11-06.

- Theorem 4 states the equality of the two isomorphism-type counts.
- Immediately after Theorem 4, the authors state that they do not have a bijective proof for this theorem.
- The result is derived using a functional equation for graph species, including the species of bi-point-determining graphs.

This is a source-based open-status assessment checked 2026-11-30, not an exhaustive search for any very recent independent solution.

## Initial research direction

The species identity supplies an exact counting invariant but does not directly pair individual isomorphism classes. First seek a structural encoding of both classes by a common reduced core or by canonical orbit data. Theorem 2 in the same paper relates connected point-determining, point-distinguishing, and leafless graph counts, but those equalities alone do not provide the required map. A proposed construction must account for automorphisms and avoid depending on arbitrary vertex labels.

## Proof obligations

- Give an explicit algorithm on isomorphism classes, or a label-independent construction that descends to them.
- Preserve order, connectedness, and simplicity.
- Prove the output is point distinguishing and leafless.
- Prove every connected leafless point-distinguishing graph has exactly one preimage.
- Treat small orders and exceptional graph types explicitly.
- Distinguish a constructive bijection from a ranking bijection inferred from equal finite counts.

## Finite evidence

The companion [atlas census script](../unlabeled-graph-sibling-tuft-bijection/im-results/atlas-census-agent2.py) independently verifies the two class sizes agree through $n=7$: $1,0,0,1,5,31,293$. These finite counts do not establish the bijection.

## Current conclusion

This is a second, distinct open bijection problem explicitly identified by the same peer-reviewed source. It is newly indexed as a discovery; no bijection or new theorem is claimed.
