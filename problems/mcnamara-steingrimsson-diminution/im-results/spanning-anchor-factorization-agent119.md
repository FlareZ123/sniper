# Rigid spanning anchors give exact interval products

Agent 119, issue #6061. This is a new structural reduction for Conjecture 9.2, not a proof of the conjecture. It is independent of the first-level coatom order and reduces some rooted compatibility problems to strictly smaller intervals.

Let \(t=T_1\,q\,\cdots\,q\,T_k\) be the maximal direct- or skew-sum decomposition of a separable permutation, and factor \(s=S_1\,q\,\cdots\,q\,S_m\) in the same sign (one factor if indecomposable).

Call \(S_j,T_i\) a **rigid spanning anchor** when:

1. in every occurrence of \(s\) in \(t\), factor \(S_j\) is assigned to child \(T_i\);
2. either \(T_i\) is a singleton, or \(S_j\) is not contained in any one maximal \((-q)\)-child of \(T_i\).

Here every \(q\)-indecomposable factor is contained in a single \(q\)-child, and a nonsingleton separable \(q\)-indecomposable child has opposite-sign decomposition. In a safe interval condition 1 is automatic whenever \(|S_j|\ge3\), by the factor rigidity theorem; condition 2 is a separate, checkable requirement.

## Exact factorization

Write
\[
 t=L\,q\,T_i\,q\,R,\qquad
 s=l\,q\,S_j\,q\,r
\]
where the prefix/suffix are the corresponding whole factors, allowing empty patterns. If \(S_j,T_i\) is a rigid spanning anchor, the concatenation map induces the graded poset isomorphism
\[
 [l,L]\times[S_j,T_i]\times[r,R]\ \cong\ [s,t].
\]

In particular the statement does not require that \(s\) occur uniquely in \(t\), or even that the interval be safe. Safety is only one method of obtaining the rigid assignment.

**Proof.** Fix \(x\in[s,t]\), and a single embedding of \(s\) in \(x\). The factor \(S_j\) lies in one particular \(q\)-indecomposable factor \(X_b\) of \(x\). For any embedding of \(x\) in \(t\), composition gives an embedding of \(s\) in \(t\), which by condition 1 places \(S_j\), and hence all of \(X_b\), in \(T_i\). If the child is a singleton its entire selected subpattern is that singleton. Otherwise the selected positions in \(T_i\) include an embedding of \(S_j\), so by condition 2 they meet at least two maximal opposite-sign children. Their standardized subpattern is opposite-sign decomposable, thus \(q\)-indecomposable. It must therefore be precisely \(X_b\); no other \(q\)-factor of \(x\) is assigned there. This is true in every embedding of \(x\) in \(t\). Hence the factor index \(b\) is intrinsic: choosing a different initial embedding of \(s\) in \(x\) cannot change it, since the argument would force two distinct factors of \(x\) into the same \(q\)-indecomposable selected subpattern of \(T_i\).

Consequently \(x=x_L\,q\,X_b\,q\,x_R\) with the three components belonging to the respective intervals, and every embedding of \(x\) in \(t\) respects this split. Conversely any triple from the displayed product concatenates into an element of \([s,t]\); the middle component is \(q\)-indecomposable by condition 2, and concatenation with arbitrary embeddings of the components in their top segments realizes exactly this split. The intrinsic anchor index proves injectivity as well as surjectivity.

If \(x\le y\) in \([s,t]\), compose an arbitrary embedding of \(x\) in \(y\) with an embedding of \(y\) in \(t\). Both respect their intrinsic anchor splits in \(t\). Therefore the three components of \(x\) embed in the three corresponding components of \(y\). Conversely three component embeddings concatenate to an embedding. This proves the order isomorphism, and rank additivity is immediate from the lengths. \(\square\)

The argument extends to any number of disjoint anchors at a node, giving a product of the anchored child intervals and the intervening segment intervals. It is enough to apply the theorem one anchor at a time: the remaining rigid assignments and spanning conditions persist because any local occurrence can be extended by fixed embeddings of the other components.

## Consequences for shellability

If \([s,t]\) is safe, each factor in the displayed product is safe: a disconnected subinterval of rank at least three in any factor lifts isomorphically to one in the product by fixing the other coordinates. Conversely a product of safe intervals is safe (an interval varying in two coordinates has connected proper part, since the two coordinate directions can be linked via elements with one coordinate at its endpoint; see the argument below).

For completeness, bounded graded dual CL-shellable posets have dual CL-shellable direct products. In the recursive coatom formulation, order the product coatoms by coordinate blocks and within each by a recursive coatom order of that factor. Different coordinate blocks have the immediate common lower cover obtained by making both coordinate changes; it contains any common lower element. Within one block use that factor's witness. In the rooted recursion under a chosen coatom in coordinate \(i\), required coatoms consist exactly of all earlier coordinate blocks and the locally required coatoms in coordinate \(i\). Restrict the chosen factor's recursive order to the next root and repeat, leaving other factor orders unchanged. This gives both recursive coatom axioms at every root, including rank-zero coordinates. The same proof works with any permutation of the coordinate blocks.

It follows that a minimal-upper-length counterexample to **dual CL-shellability** among safe separable intervals cannot have a rigid spanning anchor at the maximal signed decomposition. All three top components have strictly smaller length. Empty bottom patterns pose no issue: in the classical pattern poset the empty pattern is covered by the unique one-point permutation, so adding it below the one-point minimum does not change the recursive coatom obstruction (it is a unique terminal step).

This reduction gives a concrete sufficient recursive subclass: accept rank at most two and signed sums of children of length 1 or 2 (generalized subword intervals on the chain alphabet \(\{1,2\}\), covered by McNamara–Steingrimsson Theorem 7.5); otherwise split at any rigid spanning anchor and apply the same criterion to each factor. Every accepted safe interval is dual CL-shellable, hence shellable. This can handle nonlayered tops of arbitrarily large length. For example, take \(t=I_a\oplus231\oplus I_b\) for increasing permutations \(I_a,I_b\) with \(a,b\ge1\), and \(s=1\oplus21\oplus1\). Its only descent factor is rigidly assigned to the 231 child and spans its skew decomposition \(12\ominus1\). The interval is the product of \([1,I_a]\), \([21,231]\), and \([1,I_b]\), hence a product of chains.

### Safety of products (elementary proof)

Let \([a,b]=\prod_i[a_i,b_i]\) have rank at least three and at least two varying coordinates. For a proper internal element \(x\), if there is a coordinate \(i\) with \(x_i>a_i\) and a different coordinate \(j\) with \(x_j<b_j\), then the element \(y\) obtained from \(a\) by setting coordinate \(i\) to \(x_i\) is above \(a\), below \(b\), and below \(x\); if \(y=x\) this already gives a one-coordinate internal element. If no such pair exists, all increased coordinates and all not-yet-maximal coordinates must be the same coordinate, which is impossible when two coordinates vary (the remaining varying coordinate would have to be both at bottom and at top). Thus every internal element is comparable to a one-coordinate internal element. Within each coordinate axis all elements connect through the corresponding coordinate-top element, which is proper. Coordinate-top elements of two distinct varying coordinates connect through the element with both top coordinates whenever that element is proper. If there are exactly two varying coordinates, that element is the global top. Since total rank is at least three, one axis has rank at least two; pick a strict internal element on that axis, and set the other axis to its top. This proper element connects the second axis to the first. Hence the proper interval is connected.

## Detection

The possible child assignments of each lower factor can be computed without enumerating occurrences. For factor \(S_j\) to occupy \(T_i\), there must be a prefix cut \(h<j\) and suffix cut \(g\ge j\) such that the prefix through \(h\) embeds in preceding children, the slice \(S_{h+1}\,q\,\cdots\,q\,S_g\) embeds in \(T_i\), and the suffix after \(g\) embeds in following children. Testing these finite cuts with separable pattern containment (e.g. the standard tree dynamic program) gives exactly all possible assignments. In the safe case all size-at-least-three factors already have unique assignment. Spanning is tested by containment in individual opposite-sign grandchildren.

The unresolved cases include intervals with no rigid spanning anchor, especially those where small factors migrate between neighboring children or a large fixed factor fits wholly inside an opposite-sign grandchild. The rooted coatom compatibility problem is not asserted solved there.