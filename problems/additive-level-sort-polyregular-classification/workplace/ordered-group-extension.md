# Ordered-group extension: a non-Archimedean example

This note is exploratory and is **not** part of the source problem's integer-weight theorem or the real-weight classification in the candidate manuscript.

## A polyregular mixed-sign example over lexicographic \(\mathbb Z^2\)

Give \(\mathbb Z^2\) lexicographic order and choose
\[
\nu(U)=(0,a),\qquad \nu(D)=(-b,0),\qquad a,b\in\mathbb Z_{>0}.
\]
These two weights have opposite signs in the lexicographic order. Nevertheless, the additive level sort is a deterministic two-way transduction for either tie-order.

For a position \(i\), let \(d_i\) and \(u_i\) be the numbers of \(D\)'s and \(U\)'s, respectively, in the strict prefix before \(i\). Its level is
\[
\ell_i=(-b\,d_i,\ a\,u_i).
\]
The prefix-count pairs \((d_i,u_i)\) are distinct at distinct positions, so all levels are distinct; the tie-order is irrelevant. Lexicographic sorting first orders positions by decreasing \(d_i\), and within a fixed \(d_i\) by increasing \(u_i\). As the input is read, \(u_i\) increases monotonically between consecutive \(D\)'s. Thus each fixed-\(d\) block is the run of \(U\)'s preceding the next \(D\), followed by that \(D\), with a final trailing \(U\)-only block. The sort outputs these blocks in reverse block order while preserving each block internally. A two-way transducer can scan the blocks from right to left and output each block left to right.

For example, the input \(UDUUDD\) is partitioned as \(UD\mid UUD\mid D\), and the output is \(D\mid UUD\mid UD\).

This shows that the real-weight sign criterion is specifically an Archimedean-order phenomenon; it must not be generalized naively to arbitrary ordered abelian groups.

## Open direction

Classify additive level sorts for weights in lexicographically ordered \(\mathbb Z^k\) (or, more generally, finitely generated ordered abelian groups). A plausible first invariant is the sign pattern of weights at each leading nonzero coordinate: the example above is polyregular because the first coordinate has only nonpositive increments, and the remaining positive increments occur only on letters with zero first coordinate. Determine whether a recursive leading-coordinate criterion is necessary and sufficient, and identify the correct obstruction when a coordinate has both positive and negative increments among letters whose earlier coordinates vanish.

This is a proposed research direction, not a literature-verified open problem.
