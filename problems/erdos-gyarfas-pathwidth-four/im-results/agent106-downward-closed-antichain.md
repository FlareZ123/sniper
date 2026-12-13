# Downward-closed path-forest antichains for the width-six frontier search

**Classification:** proved representation lemma; proposed implementation optimization, not yet benchmarked.

## Setup

For a fixed frontier, let \(P\) be the family of realizable path-forest signatures in the processed prefix. A signature is a set of at most three pairwise vertex-disjoint paths. Each component records its two live endpoints, its internal live-vertex mask, and its length. The width-six universe has at most three components because each component uses at least two of the six live vertices.

Order signatures by component deletion:
\[
\tau\preceq\sigma \quad\Longleftrightarrow\quad
\tau\text{ is obtained from }\sigma\text{ by deleting zero or more whole path components.}
\]

## Lemma: realizable signature families are downward closed

If \(\sigma\in P\) and \(\tau\preceq\sigma\), then \(\tau\in P\).

**Proof.** Take a realization of \(\sigma\) by pairwise vertex-disjoint paths in the processed prefix. Deleting components leaves a path forest with the same remaining paths, endpoints, internal masks, and lengths. It remains vertex-disjoint, and its total length budget can only decrease. Thus it realizes \(\tau\).

The one-vertex frontier transition preserves this property. A newly introduced vertex can occur in at most one component of a path forest, and that component uses at most two of its incident edges. Deleting other components from the predecessor forest and using the same selected incident edges produces every subforest of the successor forest. If the subforest omits the component containing the new vertex, select no incident edges for that component. Forgetting and relabelling boundary vertices commute with component deletion. Hence every state family remains a downward-closed order ideal.

## Exact antichain representation

Every finite downward-closed family is determined by its maximal elements:
\[
P=\downarrow\!\operatorname{Max}(P).
\]
A width-six signature has at most three components, so one maximal signature represents at most \(2^3-1=7\) nonempty subforests (plus the empty signature). This gives a lossless representation by the maximal path forests rather than by every signature in \(P\).

The state-level bad-pair mask is also preserved:
\[
\bigcup_{\sigma\in P}\operatorname{bad}(\sigma)
=
\bigcup_{\sigma\in\operatorname{Max}(P)}\operatorname{bad}(\sigma),
\]
because every signature lies below a maximal one and deleting components can only remove bad pairs.

For two downward-closed families \(P,Q\), dominance has the antichain test
\[
P\subseteq Q
\quad\Longleftrightarrow\quad
\forall \sigma\in\operatorname{Max}(P)\ \exists\tau\in\operatorname{Max}(Q):
\sigma\preceq\tau.
\]
Thus state inclusion can be checked against the component-subforest relation, without expanding either full ideal.

## Implementation plan

1. Precompute, for every signature, its at most seven nonempty subforests and its component count.
2. Store only maximal signatures in each frontier node.
3. Before applying the existing transition to a node, expand each maximal signature to its subforests; apply the current transition to all of them, deduplicate, then maximalize the successor family.
4. Compute the node's bad-pair mask from maximal signatures only.
5. Replace raw set-inclusion dominance with the antichain test above. A scratch mark array can mark the downward closure of one antichain in time proportional to its expansion.

The existing width-six census has 6,720 single-path, 138,690 two-path, and 39,000 three-path signatures (184,410 nonempty signatures, plus the empty signature). The component bound makes the representation exact; it does not by itself guarantee a sevenfold memory reduction, since many state signatures may already be maximal. No runtime or closure claim is made until the optimized implementation is benchmarked against the uncompressed width-five certificate.
