# Ordered-group extension: non-Archimedean examples and a sufficient criterion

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

This shows that the real-weight weak-sign classification is specifically an Archimedean-order phenomenon; it must not be generalized naively to arbitrary ordered abelian groups.

## Recursive leading-coordinate sufficient condition

Let the weight map take values in lexicographically ordered \(\mathbb Z^k\), with coordinates \(1,\ldots,k\) in priority order. For each \(j\), define
\[
\Sigma_j=\{a\in\Sigma:\nu_i(a)=0\text{ for every }i<j\}.
\]
Assume that for every \(j\), the set \(\{\nu_j(a):a\in\Sigma_j\}\) is contained in \(\mathbb Z_{\geq0}\) or in \(\mathbb Z_{\leq0}\). Under this condition, the additive level sort is a deterministic two-way transduction.

Proof sketch by induction on \(k\). For \(k=1\), this is the weak-sign theorem. At the first coordinate, all increments have one weak sign. If they are all zero, discard that coordinate and apply induction. Otherwise, equal-first-coordinate blocks consist of a (possibly empty) word over \(\Sigma_2\), followed by one letter whose first coordinate is nonzero, with a final zero-first-coordinate block. The first-coordinate ordering preserves these blocks when the sign is nonnegative and reverses their order when the sign is nonpositive.

Within one such block, the lower-coordinate levels are exactly the prefix levels of its \(\Sigma_2\)-subword, together with the terminal nonzero-first-coordinate letter at the level reached after that subword. For computing the within-block order, the terminal letter may be replaced by a special terminal symbol with zero lower-coordinate weight: its own lower-coordinate weight affects no starting level inside the block. The recursive sign condition is preserved after adjoining this zero-weight terminal symbol, so induction supplies a two-way transducer for each block. The outer transducer scans the blocks in the required order and invokes this fixed block transduction. The final block, which has no terminal nonzero-first-coordinate letter, is handled directly by induction.

The induction is finite because \(k\) is fixed. The statement concerns the lexicographic additive sort, with either tie-order.

## Open direction

Is the recursive leading-coordinate condition also necessary? If it fails at coordinate \(j\), there are letters whose first \(j-1\) coordinates vanish and whose \(j\)-th coordinates have opposite signs. The lower coordinates can break ties between positions that coincide in coordinate \(j\), so the scalar two-pyramid proof does not transfer verbatim. Determine whether a modified two-pyramid obstruction still works, or whether there are further polyregular mixed-sign examples.

This is a proposed research direction, not a literature-verified open problem.
