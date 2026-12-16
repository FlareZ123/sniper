# Prime-block two-step criterion: exact cycle core and a warning against edgewise descent

**Status: established reduction; arithmetic two-step condition remains open.** This note sharpens the proof obligation for the consecutive-prime-block determinant problem. It does not claim a determinant proof or a counterexample.

## 1. The cycle core

Let the source block be odd primes p_1<...<p_n, let
\[
d_j=\operatorname{ord}_{p_j}(2),\qquad q_j=\operatorname{lcm}(2,d_j),\qquad W=p_n-p_1.
\]
The matrix has M_ij=1 exactly when d_j divides p_i-1. Since d_j divides p_j-1,
\[
M_{ij}=1\iff d_j\mid(p_i-p_j)\iff q_j\mid(p_i-p_j).
\]
The last equivalence uses that p_i-p_j is even: if d_j is odd, divisibility by d_j of an even integer implies divisibility by 2d_j; if d_j is even, q_j=d_j.

For i not equal j, |p_i-p_j|<=W. Thus q_j>W forces M_ij=0 for every i not equal j: column j is exactly the j-th standard basis column. Expanding along all such columns reduces the determinant to the principal submatrix on
\[
C=\{j:q_j\le W\}.
\]
Equivalently, every off-diagonal directed edge i->j has its target j in C. Every directed cycle is therefore entirely contained in C, so acyclicity of the full graph is equivalent to acyclicity of its induced graph on C.

Consequently, the local potential criterion only needs to be checked for two-edge paths i->j->k with all three vertices in C. If each such path satisfies d_i>d_j, then a directed cycle v_1->v_2->...->v_r->v_1 would give d_{v_{t-1}}>d_{v_t} for every t, an impossible strict cyclic descent. This is the exact graph-theoretic criterion formalized in `PrimeBlockTwoStepCriterion70.lean`. The Lean proof treats arbitrary finite closed walks of length at least two; it uses only the standard kernel-checked axioms `propext` and `Quot.sound`.

A source outside C may have outgoing edges into C, but it cannot be a cycle vertex because no off-diagonal edge can target it. Such paths are irrelevant to acyclicity. This is why the core-only criterion, rather than a statement about every path in the full matrix graph, is the right sufficient condition.

## 2. Edgewise order monotonicity is false

The two-step criterion cannot be strengthened to d_i>d_j on every individual edge i->j. The exact source-indexed streaming census contains two counterexamples:

| Source block n | Row prime p_i | d_i | Column prime p_j | d_j=q_j | Difference |
|---:|---:|---:|---:|---:|---:|
| 29485 | 9531591763 | 64554 | 9531178681 | 137694 | p_i-p_j=3d_j |
| 37370 | 15259948001 | 603160 | 15260611477 | 663476 | p_i-p_j=-d_j |

For the first row, p_i-1=2*3*7*11*29*31*53*433 and d_i=2*3*7*29*53; the target has p_j-1=2^3*3*5*53*433*3461 and d_j=2*3*53*433. For the second row, p_i-1=2^5*5^3*11*17*23*887 and d_i=2^3*5*17*887; the target has p_j-1=2^2*3*11^2*17^2*41*887 and d_j=2^2*11*17*887. In each case the order is certified by 2^d congruent to 1 modulo p and 2^(d/r) not congruent to 1 modulo p for every prime divisor r of d. All four displayed integers are prime (trial division through their square roots). The effective target orders are even, so q_j=d_j.

These are isolated core edges in distinct blocks in the source census, not two-edge paths; they do not refute the two-step criterion. They do refute a tempting but false simplification to edgewise monotonicity. The exact source is `problems/consecutive-prime-block-determinants/im-results/streaming-42004-agent1.md`.

## 3. What remains

The open arithmetic task is now sharply delimited: for every literal triangular source block, prove or refute that every two-edge path inside C satisfies d_i>d_j. The finite scans through the currently documented range do not prove this all-order assertion. The nine later arcs include the two edgewise counterexamples above; because they are isolated in their respective blocks, they leave the two-step condition untouched. No new determinant value or original-problem solution count is claimed.
