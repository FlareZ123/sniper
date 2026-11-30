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

## Structural literature and a concrete candidate route

Gessel and Li, “Enumeration of point-determining graphs,” *J. Combin. Theory Ser. A* **118** (2011), 591–612, DOI [10.1016/j.jcta.2010.03.009], prove a unique decomposition of every graph as a superimposition of a bi-point-determining graph on cographs (their Theorem 4.4, $G=B\circ C$). They derive the virtual-species identities
\[
B^c=(1+X)^c\circ B_+-(1+X)^c+X
\]
and
\[
B^c=G^c\circ(2(1+X)^c-X)-(1+X)^c+X
\]
for connected bi-point-determining graphs.

The same paper proves equality of the type generating series of connected co-point-determining graphs and connected graphs without endpoints, and records that Kilibarda gave a bijective proof of that equality. This is closely related but does not by itself solve the present intersection problem.

A concrete first route is to examine Kilibarda's bijection under complementation: for a bi-point-determining graph $G$, its complement is again bi-point-determining and hence point determining. Apply Kilibarda's point-determining-to-leafless bijection to $\overline G$ and test whether the output is point distinguishing. If it is, prove the property is preserved in both directions; if not, identify the exact obstruction and seek a refinement. No such preservation is established by the sources reviewed, so this is a research proposal, not a claimed construction.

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
