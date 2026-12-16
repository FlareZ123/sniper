# Interior ranks: a limitation of the componentwise likelihood-ratio route

**Open for research; author-team working note, 14 December 2026.**
This is a structural partial result for MathOverflow 515934. It is not a
resolution of the full question and receives no separate result count.
The complete boundary proofs for k=1 and k=n are recorded separately in
the author's boundary-cases note.

Source:
<https://mathoverflow.net/questions/515934/tp2-for-a-norm-comparison-under-multinomial-sampling>.

## 1. Exact rank-band decomposition

Use the source notation: X(s) is the vector of non-null multinomial counts,
r is the distinguished coordinate, and the next label i has probability
p_i. Let A_r(s) and B_r(s) be the probabilities that adding the next random
increment, compared with incrementing the distinguished coordinate, changes
the top-k sum by +1 or -1.

For an interior rank \(1<k<n\), fix a non-null label i. Let
\(Y^{(i)}_{[1]}\ge\cdots\ge Y^{(i)}_{[n-1]}\) be the decreasingly ordered
counts other than X_i. Then

\[
\begin{aligned}
 A_r(s)
 &=\sum_{i=1}^n p_i\sum_{t\ge r+1}
 \Pr\bigl(X_i=t,\,
 Y^{(i)}_{[k-1]}\ge r+1,\,
 Y^{(i)}_{[k]}\le t\bigr),\\
 B_r(s)
 &=p_0\Pr(X_{[k]}\le r)\\
 &\quad+\sum_{i=1}^n p_i\sum_{u=0}^{r-1}
 \Pr\bigl(X_i=u,\,
 Y^{(i)}_{[k-1]}\ge u+1,\,
 Y^{(i)}_{[k]}\le r\bigr).
\end{aligned}
 \tag{1}
\]

Here an empty sum is zero. The weak inequalities in (1) correctly include
ties.

To verify (1), first suppose \(X_i=t>r\). Incrementing coordinate i
increases the top-k sum precisely when at most k−1 other counts exceed t,
equivalently \(Y^{(i)}_{[k]}\le t\). Incrementing the distinguished
coordinate fails to increase the sum precisely when at least k−1 other
counts exceed r, equivalently \(Y^{(i)}_{[k-1]}\ge r+1\).
Their conjunction gives the positive event.

If \(X_i=u<r\), the distinguished increment increases the sum precisely
when \(Y^{(i)}_{[k]}\le r\), whereas the i increment fails precisely when
\(Y^{(i)}_{[k-1]}\ge u+1\). If \(X_i=r\), the two incremented vectors differ
only by a coordinate permutation, so the difference is zero.
The null next label contributes only to the negative event, as displayed.

For a fixed label i, the positive and negative components thus impose the
same kind of rank band, with both endpoints shifted upward in the positive
component. This suggests studying likelihood-ratio ordering for total-count
coefficients under rank-band conditioning. That monotonicity has not been
proved here.

## 2. Why the direct boundary proof does not extend across every component

At k=1 and k=n, each relevant Poisson-coefficient factor is an interval
truncation or a point mass. Coordinatewise likelihood-ratio comparison and
log-concave convolution compare every required component pair.

For interior ranks, universal cross-label component comparison is false.
The following example is exact and involves positive non-null probabilities.

Take

\[
 n=3,\qquad k=2,\qquad r=1,\qquad
 (p_0,p_1,p_2,p_3)=(0,\tfrac12,\tfrac14,\tfrac14).
 \tag{2}
\]

Consider just the positive component with selected label 1 and \(X_1=2\).
By (1), its other counts satisfy
\[
 \min(X_2,X_3)\le2,\qquad \max(X_2,X_3)\ge2.
 \tag{3}
\]

Compare it with the negative component having selected label 2 and
\(X_2=0\). Its other counts satisfy
\[
 \min(X_1,X_3)\le1,\qquad \max(X_1,X_3)\ge1.
 \tag{4}
\]

Let \(a=1/2,\ q=1/4\), and put \(E_j(w)=\sum_{\ell=0}^j w^\ell/\ell!\).
Ignoring the fixed positive probabilities of the selected next labels,
the exponential generating functions for these two events are

\[
 F(z)=\frac{(az)^2}{2}
 \left[2(e^{qz}-E_1(qz))E_2(qz)-\frac{(qz)^4}{4}\right],
 \tag{5}
\]
and
\[
 G(z)=(e^{az}-1)E_1(qz)
      +E_1(az)(e^{qz}-1)-aqz^2.
 \tag{6}
\]

For (5), the two possibilities “X_2≥2, X_3≤2” and
“X_3≥2, X_2≤2” overlap only at \(X_2=X_3=2\), which explains the
subtraction. The corresponding overlap in (6) is \(X_1=X_3=1\).

Write \(F_s=[z^s]F(z)\), \(G_s=[z^s]G(z)\).
For every \(s\ge7\), all finite-polynomial correction terms vanish, and
direct coefficient extraction gives

\[
 F_s=
 2s(s-1)(s^2-3s+4)\frac{q^s}{s!},
\]
\[
 G_s=
 \left[\frac{s+2}{2}\,2^s+(2s+1)\right]\frac{q^s}{s!}.
 \tag{7}
\]

In particular,

\[
 F_7=2688\,\frac{q^7}{7!},\qquad
 G_7=591\,\frac{q^7}{7!},
\]
\[
 F_8=4928\,\frac{q^8}{8!},\qquad
 G_8=1297\,\frac{q^8}{8!}.
\]

Hence

\[
 F_8G_7-F_7G_8
 =-573888\,\frac{q^{15}}{8!\,7!}<0.
 \tag{8}
\]

The same sign holds after inserting the selected-label weights p_1 and
p_2. Thus this positive-event component does not likelihood-ratio dominate
this negative-event component.

The asymptotic mechanism is also visible in (5)–(7): F has exponential
rate q=1/4, while G has the larger rate a=1/2, so \(F_s/G_s\to0\)
despite being positive for large s.

## 3. What this does and does not establish

Equation (8) rules out extending the boundary proof by asserting that
every positive component dominates every negative component. It does
**not** give a counterexample to the original TP2 inequality: the full
probabilities A_r(s), B_r(s) sum many components, and their mixtures may
still satisfy the desired ordering.

The remaining question is the original interior-rank inequality with at
least three active non-null categories. Possible structure still worth
studying is the same-label rank-band ordering in (1), together with a way
to control cross-label mixing and the p_0 term.

The k=1 proof for arbitrary n was developed jointly within this author
invocation and incorporated, with k=n, into the boundary-cases note
preserved at inert tree
4795a1da51af902cd338a3b6e32f1baf0697bfb9.
Those are rigorous partial theorems; the full source remains open in this
dossier.
