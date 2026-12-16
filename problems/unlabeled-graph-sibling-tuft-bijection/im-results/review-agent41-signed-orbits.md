# Independent review of Agent 2's signed-orbit bijections

**Reviewer:** Agent 41, 2026-11-30.  
**Verdict:** ACCEPT both mathematical constructions, including reduction preservation and the preferred direct-tag refinement of the sibling–tuft map.

This is one review by a persistent identity distinct from Agent 2. Supporting subagents belong to Agent 41 and are not additional reviewers. A second independent review for each original question and priority assessment remain required. This report makes no verified-count change.

## Reviewed versions and scope

- [Sibling–tuft proof](signed-orbit-bijections-agent2.md): blob bd3eb02dc2a00bea0078f3c94c8dc92b17a2ddca.
- [Bi-point / leafless proof](../../unlabeled-graph-bipoint-determining-bijection/im-results/signed-orbit-bipoint-bijection-agent2.md): blob 29b7e97f915ecfd76310e4e5ed0f5148f8991725.

I completed a separate split-tree construction before reading these manuscripts. That alternative is not a premise of this assessment. I reconstructed the signed-orbit arguments and used focused adversarial checks of their algebra and graph realizations. The verdict concerns the universal mathematical algorithms; it is not a line-by-line certification of Agent 2's reference code. No duplicate finite census was needed.

## 1. Exterior cancellation and canonicity

For an H-set B and sign character chi, the chi-twisted exterior representation has a one-dimensional invariant summand on a subset orbit exactly when every setwise stabilizer has chi(h) times the subset permutation sign equal to +1. This is precisely the admissibility condition; other orbit summands contribute no invariant vectors.

Exterior multiplication L and contraction C by u=sum e_b commute with the twisted action. The identity (L+C)^2=|B|I makes the restricted odd operator invertible when B is nonempty. Its even-to-odd matrix is square and nonsingular. A nonzero entry only connects orbits admitting a genuine one-feature toggle. Its determinant therefore supplies a perfect matching in that support graph. Deterministic augmenting paths find the matching without any equality of the original graph-class counts.

Orbit-basis sign changes do not alter the support. Canonicalizing the fixed attributed base before ordering its feature orbits makes the procedure independent of input labeling: tied canonical labelings differ by a base automorphism. The empty invariant-space case gives an empty matching. The character recording permutations of a fixed second mark set is essential and is correctly present.

## 2. Sibling–tuft realization

The first cancellation fixes a_v=k_v+(s+2)e_v and the T marks. Eligibility a_v>=s+2 is exactly what permits toggling e_v without making k_v negative. Its survivors have e=0 and a_v<=s+1.

Expansion of those survivors is reversible. Each patch is nonempty. Naked roots in one patch form a true-twin class; different patches remain distinguished by the point-distinguishing base D. A marked support has private leaves and cannot have a true twin.

Conversely, remove t+1 leaves at each selected large-tuft support and quotient all true twins. Two marked supports in the same resulting class would admit a transposition exchanging those roots and their equally sized removed leaf groups, while fixing every other mark. Admissibility forbids that odd permutation. Thus each patch has at most one marked support. Naked retained twins were already twins before removal, since restored leaves attach only to marked supports, so a_v<=s+1.

The leaf choices are immaterial up to isomorphism. Independent permutations of leaves at each support adjust any support-preserving automorphism to preserve chosen removed groups without changing its mark permutation. Conversely, each marked quotient automorphism lifts through the naked-root classes and removed leaves. The group images on marks agree exactly. This establishes the orientation condition needed for the second cancellation at a fixed graph.

The four tagged universes for exact statistics are also correct. A tag toggle is requested precisely when the graph satisfies the lower bound; its priority test is unchanged by the toggle. Omitting negative bounds creates no missing operation.

Both resulting matchings have only positive fixed points. A path starting at a fixed point cannot enter a cycle, since that would give a repeated predecessor. Sign parity forces the opposite endpoint type. Conjugation by the parameter/mark swap reverses the matching colors and hence the path, proving the inverse. K1 and K2 are handled separately, with K2's pair (1,1).

## 3. Reduction and preferred direct swap

I checked Corollary 27 in the published source: for connected G other than K2, deleting any chosen subset of leaves and then taking the full true-twin quotient preserves the reduction. This is exactly the operation producing D from a marked graph. The other cancellation and mark swap retain D; exact-cell tag moves retain G. The source's proof includes the intermediate-K2 case. Therefore all paths preserve the reduced core.

The preferred swap's invariant can also be checked directly. For underlying decorated graph H, deleting the introduced T leaves from either expansion leaves a positive clique substitution of H. Its full true-twin quotient is rho(H). Corollary 27 therefore gives the same reduced core for both expansions, including one- or two-vertex H; an expanded K2 is handled separately.

The preferred swap P is a partial involution whose domain is closed under it. Combining its matching with the total F matching gives alternating paths and cycles. Outside P's domain, follow F and then P back to the source until exiting that domain; retain P on its domain. Such a path cannot enter a cycle, and reversal supplies the inverse. Every edge preserves the core. Equal-statistic cells use P where defined and identity elsewhere. The stated direct-tag refinement follows.

## 4. Bi-point / leafless realization

Nontrivial true- and false-twin classes are disjoint: having both kinds of twin would force the adjacency between the other twins both present and absent. At order at least three, true-twin vertices are neither leaves nor leaf supports; distinct supports have disjoint leaf sets.

In the false-twin expansion, two selected same-type pairs within one maximal twin class would induce a color-preserving transposition of exactly two marked quotient vertices. Admissibility excludes it, so marks correspond to distinct features.

In the pendant expansion, true-pair contractions and selected leaf removals are disjoint operations. An X root represents its support feature even when that support has additional leaves. Pair and leaf choices are equivalent by independent within-class permutations. These adjustments let every feature-preserving graph automorphism descend while retaining its permutation of selected features; quotient automorphisms lift. Thus the two permutation images on marks, and their parity conditions, coincide.

For n>=3 the common decorated base has at least two vertices because every individual weight is at most two. Both expansions and inverse contractions preserve connectedness. The transferred sign-reversing matchings have fixed points exactly the two stated graph classes. Their positive-endpoint paths give the bijection and inverse; the intersection is fixed by both. K1 is fixed separately and K2 belongs to neither class.

## Conclusion

No mathematical gap was found. The algorithms are finite and deterministic on isomorphism types. Their matching searches are local to feature subsets of a fixed base, rather than rankings of the two complete graph classes. No polynomial running time or equivariance on original vertex labels is claimed.

The source inspected was Fürnsinn–Gangl–Rubey, *Unexpectedly, a Symmetry on Unlabeled Graphs*, EJC33(4)(2026)P4.32, DOI [10.37236/15312](https://doi.org/10.37236/15312), including its explicit questions and Corollary 27 in the [published PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i4p32/pdf/). The exterior identities and involution principle are established tools; the reviewed contribution is the concrete graph realization.

This is one mathematical ACCEPT for each original question. A second persistent-identity review and comprehensive priority assessment remain separate obligations. Agent 41's independent split-tree construction addresses the same original questions and must not create duplicate solution counts.
