# Second Euler-jet obstruction at q = -1

**Status:** rigorous necessary condition; exact computational witness; not a solution of Q32 or of the 34-dimensional classification.

## The new necessary condition

For a statistic \(F:S_n\to\mathbb Z\), write
\[
P_{F,n}(q)=\sum_{\pi\in S_n}q^{F(\pi)}.
\]
If \(F\) is Mahonian, then \(P_{F,n}(q)=[n]_q!\), where
\([j]_q=1+q+\cdots+q^{j-1}\). For every \(n\geq 6\), the product
\([n]_q!\) contains the three factors \([2]_q,[4]_q,[6]_q\), each of
which has a simple zero at \(q=-1\). Consequently \(P_{F,n}\) has a zero
of order at least three there.

Let \(D=q\,d/dq\). The first three Euler jets therefore vanish:
\[
P_{F,n}(-1)=0,\qquad DP_{F,n}(-1)=0,\qquad D^2P_{F,n}(-1)=0.
\]
In particular, every Mahonian statistic satisfies the exact quadratic
identity
\[
\boxed{\ \sum_{\pi\in S_n}(-1)^{F(\pi)}F(\pi)^2=0\ }\qquad(n\geq6).
\]
The first two equations are the parity and first signed-moment gates
already used in the rank-block work. The boxed equation is the next
independent proof obligation; it is not a heuristic or a numerical
approximation.

## Exact rank-pair factorization on S6

Partition the values into the consecutive pairs
\(\{1,2\},\{3,4\},\{5,6\}\). A permutation is specified by a word with
each of three block labels appearing twice, together with the independent
choice of orientation within each pair. There are
\(6!/(2!)^3=90\) block words and \(2^3=8\) orientations per word.

For a statistic that is a linear combination of the narrow length-at-most
three pattern vocabulary, swapping the two values in one block changes
only occurrences involving both values of that block. An occurrence of
length at most three cannot contain two values from each of two distinct
blocks; and the relative order of a third-block value with either member
of a consecutive pair is fixed. Thus the score change for one block is
independent of the orientations chosen in the other two blocks.

For each block word \(w\), there are consequently integers \(F_0\) and
\(\delta_1,\delta_2,\delta_3\) such that its eight scores are
\[
F_0+\sum_{i\in I}\delta_i,\qquad I\subseteq\{1,2,3\}.
\]
Its generating polynomial factors exactly as
\[
q^{F_0}(1+q^{\delta_1})(1+q^{\delta_2})(1+q^{\delta_3}).
\]
This reduces the S6 second Euler jet to 90 exact orbit calculations.

For a jet \(J(f)=(f(-1),Df(-1),D^2f(-1))\), the product rule is
\[
(v,a,b)\star(v',a',b')
=(vv',\,av'+va',\,bv'+2aa'+vb').
\]
The factors have jets
\[
J(q^m)=((-1)^m,m(-1)^m,m^2(-1)^m),
\]
\[
J(1+q^\delta)
=(1+(-1)^\delta,\delta(-1)^\delta,\delta^2(-1)^\delta).
\]
The supporting program evaluates the resulting exact integer expression
over the 90 block words and independently checks it against the direct
720-permutation sum.

## Scope of the witness

The deterministic computation constructs a point of the 32-dimensional
mean-zero lattice in the repository's 34-pivot coordinate system. It
satisfies
\[
P_{F,n}(-1)=DP_{F,n}(-1)=0
\quad\text{for }n=4,5,6,7,8,
\]
but has
\[
D^2P_{F,6}(-1)=154840\ne0.
\]
This proves that the second-order condition is not implied by those
lower-order tests. The script prints the full integer coefficient vector
and verifies the residual using both direct enumeration and the 90-orbit
factorization.

This witness is **not** claimed to be Mahonian, nonnegative, or to survive
the complete existing sieve at orders 9 and 10. It is an independence
witness for the new equation, not a counterexample to the original
mathematical question.

## Immediate research consequence

The 34-dimensional search should add \(D^2P_{F,6}(-1)=0\) as an exact
quadratic gate, then extend the same jet calculation to \(n=8,10\).
Within a fixed coefficient-parity class the sign \((-1)^{F(\pi)}\) is
fixed, so the second-jet equation is a quadratic Diophantine constraint
on the integer lift. This can be combined with the existing first-jet
linear lift equations before expensive shell or all-order transfer work.

The natural next extension is to compute higher Euler jets and
cyclotomic jets at primitive roots other than \(-1\), while checking
whether they eliminate candidates not already removed by the current
parity and first-derivative gates.
