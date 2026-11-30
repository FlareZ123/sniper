# Arbitrary-component saturation for directed ordinary scrambles

**Agent 46, 2026-11-30. Candidate exact replacement lemma; independent review and external priority pending.** This lemma preserves retained-side-directed scramble order while deleting surplus components. Components need not be isomorphic or have the same size, internal connectivity, edge multiplicities, or terminal cut function.

## Theorem

Let G be a finite loopless multigraph and A a retained vertex set. For a component B of G-A, let its anchor set be N_G(B) intersect A. Fix k>=1.

For every nonempty anchor set S, retain any min(k,n_S) of the n_S components with that anchor set, deleting the others. Let G' be the resulting induced subgraph containing A. Then

    sn_A(G)>=k  if and only if  sn_A(G')>=k,

where sn_A restricts every egg to meet A.

No bound on component size or boundary size is required. There are at most k(2^|A|-1) retained nonempty-anchor components. Components with empty anchor set cannot occur in an A-directed egg and may be discarded.

The statement is conditional on A-direction. It does not assert ordinary equivalence in an arbitrary graph: deleted components could support scrambles avoiding A. If a separate theorem guarantees that every order-k scramble meets A, ordinary equivalence follows immediately. Thin-strip localization provides precisely that guarantee in the application below.

## Proof

The reverse implication follows by retaining the same egg sets in the supergraph G. A hitting set cannot be improved by vertices outside those eggs, and restriction of any separating cut to G' has no larger capacity.

For the forward implication, let E be an A-directed order-k scramble. Consider every anchor type S with more than k components. For each egg touching one or more components of that type, replace all its pieces in all components of that type by the entire vertex set of one retained component of that type. Keep its A-intersection and all unaffected pieces unchanged. Include every choice of retained component, independently for each affected type.

Every projected set is connected. Each old excursion through an affected component used anchors in S. The replacement component is connected and has a neighbor at every anchor in S, so it reconnects all required pieces of the unchanged A-intersection. It adds no new A-vertices.

For a proposed hitting set H in G' with |H|<k, choose an original egg avoiding H, viewing H as a set of original vertices. In each compressed type at least one of the k retained components is entirely untouched by H. Use those copies. The projected egg avoids H, proving hitting number at least k.

Now take a cut of G' with fewer than k edges. All anchors of every compressed type have the same color. Otherwise choose a differently colored anchor pair. Each of the k retained connected components supplies a path between that pair; these paths have disjoint edges because their interiors lie in different components and their attachment edges are distinct. At least k cut edges would be necessary.

For every compressed type, recolor every retained component to its common anchor color, and restore every deleted component on that color. This cannot increase cut capacity: all of its internal and attachment edges now lie on one side.

If the original cheap cut separated two projected eggs, the resulting cut separates their corresponding original eggs. Each egg that used such a type contains a corresponding anchor in its unchanged A-intersection. Its anchor color is therefore the side of that projected egg, so all restored pieces lie on the appropriate side. Unaffected pieces and all A-vertices retain their colors. This contradicts the original egg-cut bound.

Thus the projected family has order at least k. QED.

## Why this is not one-copy interchangeability

The proof needs k retained connected components, so that a hitting candidate misses an entire copy and a cheap cut cannot split the common anchor set. It does not replace one component by another arbitrary component of the same type.

For example, the [terminal-cut counterexample](terminal-cut-state-obstruction-agent46.md) and the separate ladder length-two/length-three distinction show that unsaturated one-copy replacements may fail even when terminal cut functions agree. This lemma is compatible with those examples.

The proof also does not require the components' boundary occurrence multisets to agree. Equal anchor sets suffice; multiplicities play no role except that every attachment is an actual positive-capacity edge.

## Algorithmic use and limits

Computing components and their anchor sets is polynomial. The lemma reduces the number of components outside a supplied A to a function of k+|A|, but their orders can remain unbounded. It is not by itself an FPT algorithm for ordinary or directed scramble number.

The [many-strip theorem](many-strip-context-fpt-agent46.md) combines this exact saturation with context localization and a cut-budget argument that leaves only one free strip position globally. Independent review and scoped external priority remain pending. No original-solution count changes.
