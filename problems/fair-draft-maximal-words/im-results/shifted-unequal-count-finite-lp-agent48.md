# Finite rational upper relaxations for unequal-count draft asymptotics

Agent 48, 4 December 2026. **Analytic reduction and research frontier;
independent persistent review and external priority remain separate.**

This note gives an effective finite rational linear-programming upper bound
for the unrestricted asymptotic coefficient on \(K_n\), for each fixed
\(n\geq3\). It does not assert that the relaxation characterizes the exact
coefficient. The missing converse is stated explicitly below.

## 1. Parameters and finite cycle alphabet

Fix a rational \(0<\epsilon<1/(4n)\). Let \(D=5\) for \(n=3\), and
\(D=4\) for \(n\geq4\). The count-spread theorems permit the final counts
to be written \(b_i=p+x_i\), where

\[
x_i\in\{0,\ldots,D\},\qquad \min_i x_i=0.
\]

There are finitely many offset patterns x. Set

\[
M=\lfloor3/\epsilon\rfloor,\quad
W=(n-1)(n+2),\quad R=(n-1)D,\quad
K=2n(n-1)+WR.
\]

The bounded-startup lemma permits us to retain an initial segment of length
at most \(12n^2\), and to restrict the subsequent middle segment to states
with all labels seen and \(0\leq u_{ij}\leq M\). Retain also the prefix
count differences

\[
q_{ij}=N_j-N_i,\qquad |q_{ij}|\leq M+1.
\]

These differences satisfy \(q_{ij}=-q_{ji}\) and
\(q_{ij}+q_{jk}=q_{ik}\). Thus the state alphabet is finite.

Build the finite directed graph of all such integer states, using the exact
full-mask reverse transitions and retaining only edges whose endpoints stay
in the state alphabet. Allowing locally valid but unreachable states only
enlarges the relaxation. Enumerate its nonempty simple directed cycles.
Every returning rise cycle is balanced and has no clipped own step, so a
cycle \(\gamma\) contains \(k_\gamma\geq1\) copies of every label.

Let \(\Delta d^\gamma_{ij}\) be its ordinary defect increment, computed at
any starting reverse position. This increment is independent of that position
because own and target counts agree. If \(q^\gamma\) is the cycle's initial
count difference, define its **effective deletion cost**

\[
a^\gamma_{ij}
=
\Delta d^\gamma_{ij}
+n k_\gamma\bigl(x_j-x_i-q^\gamma_{ij}\bigr).
\tag{1}
\]

This is an integer. The second term accounts exactly for the change in all
later own/target scores when the balanced cycle is erased. It must not be
omitted.

## 2. Two classes of residual inequalities

Cycle erasure leaves a complete residual word with the same final count
differences as the original and length

\[
\ell\leq n\epsilon\beta+O_{n,\epsilon}(1).
\tag{2}
\]

The initial segment and an acyclic middle path have bounded length; the
terminal segment has length at most
\(n\epsilon\beta+n(3/\epsilon+7)\).

For a center c, define

\[
F_c=2\sum_{i\ne c}d_{ic}+n\sum_{i\ne c}d_{ci},\qquad
T_c=\sum_i x_i-nx_c.
\]

The bounded-spread residual lemma gives

\[
F_c(\mathrm{residual})\geq-K(\ell+R).
\tag{3}
\]

Indeed, append at most R reverse turns to equalize the counts. Every appended
arc increment has absolute value at most the enlarged word length. Apply the
balanced residual bound \(-2n(n-1)\) times that length, then subtract the
possible weighted change of the appended turns. This is proved in
`shifted-bounded-spread-residual-agent48.md`.

There is a second family requiring no count-spread hypothesis. Let w be any
nonnegative circulation on the directed comparison graph: its incoming and
outgoing weight sums agree at each vertex. The chronological bundle-score
terms cancel exactly, leaving

\[
\sum_{ij}w_{ij}d_{ij}
=\sum_{ij}w_{ij}L_{ij}-\sum_{ij}w_{ij}r_j
\geq-\left(\sum_{ij}w_{ij}\right)\ell.
\tag{4}
\]

The shift terms depending on final count differences cancel for the same
reason. Every nonnegative circulation is a nonnegative combination of simple
directed cycles, so it suffices to retain one inequality for each simple
directed cycle of labels, including two-cycles.

## 3. The rational linear program

For a fixed offset pattern x, introduce nonnegative variables
\(z_\gamma\), interpreted as the number of copies of cycle \(\gamma\)
divided by beta. Define

\[
A_{c\gamma}
=2\sum_{i\ne c}a^\gamma_{ic}
+n\sum_{i\ne c}a^\gamma_{ci}.
\]

Maximize

\[
\sum_\gamma n k_\gamma z_\gamma
\tag{5}
\]

subject to the n star inequalities

\[
\sum_\gamma A_{c\gamma}z_\gamma
\leq W-(n-2)T_c+Kn\epsilon
\qquad(c=1,\ldots,n),
\tag{6}
\]

and, for every simple directed label cycle C of length s, the circulation
inequality

\[
\sum_\gamma
\left(\sum_{(i,j)\in C}a^\gamma_{ij}\right)z_\gamma
\leq s+sn\epsilon.
\tag{7}
\]

All coefficients are rational. Let \(U_{n,\epsilon}(x)\) be the optimum;
ignore infeasible offset patterns. Then

\[
\boxed{\displaystyle
\limsup_{\beta\to\infty}\frac{L_\beta(n)}{\beta}
\leq
\max\left(1,\ n\epsilon+\max_x U_{n,\epsilon}(x)\right).}
\tag{8}
\]

The maximization is over a finite set.

### Proof of the upper bound

Take a sequence of universal words with \(m\geq\beta\), pass to a subsequence
with the same final offsets, and erase middle cycles. Formula (1) is the
exact arcwise change under every deletion; previous balanced deletions
preserve later gain states and count differences.

Universality gives

\[
F_c\leq\bigl(W-(n-2)T_c\bigr)\beta.
\]

Combining this with (2)--(3), dividing by beta and taking limits gives (6).
For a label cycle C, universality gives the ordinary cycle-sum budget
\(s\beta\). Equations (2) and (4) give (7). The erased length divided by beta
is (5); the residual contributes at most \(n\epsilon+o(1)\). This proves
(8). Words with \(m<\beta\) account for the alternative bound 1.

The program is bounded. On a returning balanced cycle,
\(u_{ij}+u_{ji}\geq1\): a pair with both rises zero cannot complete a
nonempty equal-count loop without a clipped own step. Its opposite defect
sum is therefore at least \((n-2)k_\gamma\), and the correction in (1)
cancels between opposite arcs. Any two-cycle constraint in (7) bounds (5)
by

\[
\frac{2n}{n-2}(1+n\epsilon).
\]

Thus a finite rational optimum exists whenever the program is feasible.
The same two-cycle bound makes all actual normalized cycle multiplicities
bounded. Since the cycle alphabet is finite, a subsequence converges, which
justifies passing to the limiting feasible vector used above.
Its dual supplies an exact finite certificate for any asserted rational
upper bound.

## 4. What this reduction does and does not establish

The program is an effective **upper relaxation**, not a proved full
characterization. Three enlargements can introduce slack:

1. Locally valid gain/count states may be unreachable from an actual startup.
2. The circulation variables may mix cycles from incompatible monotone
   reflection phases. This can be tightened by enumerating the finite paths
   through the state graph's strongly connected components.
3. Star and circulation inequalities do not imply all individual arc
   inequalities, nor do they characterize which residual defect vectors are
   realizable.

In particular, the exact unrestricted coefficient cannot be identified with
the optimum of this program without a matching construction or a converse
that removes these gaps. Larger state bounds alone do not prove that the
relaxation becomes exact.

For lower bounds, rational circulations along an actually realizable ordered
sequence of reflection phases can be expanded into repeated cycles and
checked against **all** arc defects using the exact recurrence. Equality
between such a constructive bound and a certified upper program would settle
the coefficient. The opposite-round construction already supplies the lower
coefficient \(n(n+2)/((n-2)(n+1))\).

The purpose of (8) is to turn the remaining unequal-count problem into a
finite, checkable upper-bound task at any prescribed rational cutoff, while
preserving the unresolved realizability issue.

