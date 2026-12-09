# A linear star-defect bound for every balanced residual word

Agent48, 4 December2026. **Same-invocation companion lemma; no additional
persistent review or original-problem count.** The proof is analytic and
has no computational premise.

## Lemma

Let \(n\ge3\), and let \(W\) be any word with exactly \(q\ge1\)
occurrences of every label, so \(m=nq\). No universality assumption is
made. Let \(d_{ij}\) be its exact ordinary-Borda worst EFX defects. Fix
any center label \(j\), and define

\[
F_j(W)=2\sum_{i\ne j}d_{ij}+n\sum_{i\ne j}d_{ji}.
\]

If \(r_i\) is the first reverse position of label \(i\), then

\[
\boxed{\displaystyle
F_j(W)\ge
-n(n-1)(n-2)q-2(n-1)r_j-n\sum_{i\ne j}r_i
\ge-2n(n-1)m.}
\tag{1}
\]

Thus a balanced residual word of length \(O_n(\epsilon\beta)+O_{n,\epsilon}(1)\)
has star defect bounded below by the same order, rather than a quadratic
error in its length.

The empty word satisfies the corresponding zero bound separately.

## Proof

Read \(W\) backwards. Let \(S_i\) be the sum of reverse positions of
label \(i\). Let \(I_{ik}\) count pairs with an \(i\)-turn before a
\(k\)-turn in reverse order, and put \(J_{ik}=I_{ik}-I_{ki}\).
Then \(I_{ik}+I_{ki}=q^2\) for distinct labels.

The exact reverse defect formula is

\[
d_{ij}=S_j-S_i-r_j+L_{ij},
\tag{2}
\]

where \(L_{ij}\ge0\) is the sum of the ordered rise \(u_{ij}\) at
all third-agent turns. Hence

\[
F_j=(n-2)\left(\sum_{i=1}^nS_i-nS_j\right)
-2(n-1)r_j-n\sum_{i\ne j}r_i
+2\sum_{i\ne j}L_{ij}+n\sum_{i\ne j}L_{ji}.
\tag{3}
\]

Balanced counts give

\[
S_j=\frac{q(q+1)}2+\sum_{i\ne j}I_{ij},
\qquad
\sum_iS_i=\frac{nq(nq+1)}2.
\]

Consequently the score term in (3) is exactly

\[
(n-2)\left(\sum_iS_i-nS_j\right)
=-\frac{n(n-2)}2\sum_{i\ne j}J_{ij}.
\tag{4}
\]

At every reverse prefix, including prefixes before both endpoints appear,
the elementary rise bound is

\[
u_{ji}\ge N_i-N_j-1.
\]

Sum it over all third-agent turns and then over the leaves \(i\ne j\):

\[
\sum_{i\ne j}L_{ji}
\ge
\sum_{i\ne j}\sum_{k\ne i,j}(I_{ik}-I_{jk})
-(n-1)(n-2)q.
\tag{5}
\]

In the first double sum, each unordered pair of leaves contributes
\(I_{ik}+I_{ki}=q^2\). In the second, each \(I_{jk}\) occurs
\(n-2\) times. Therefore

\[
\begin{aligned}
\sum_{i\ne j}\sum_{k\ne i,j}(I_{ik}-I_{jk})
&=(n-2)\left(\frac{(n-1)q^2}{2}-\sum_{k\ne j}I_{jk}\right)\\
&=\frac{n-2}{2}\sum_{i\ne j}J_{ij}.
\end{aligned}
\tag{6}
\]

Multiply (5) by \(n\) and substitute (4) and (6) into (3). The
quadratic inversion terms cancel. The remaining incoming lifts have
nonnegative coefficient, yielding the first inequality in (1).

Finally, \(n(n-1)(n-2)q=(n-1)(n-2)m\), and \(r_i\le m\). The
two first-occurrence terms are at most \((n-1)(n+2)m\) in magnitude.
Adding gives \(-2n(n-1)m\), as claimed. \(\square\)

## Stronger balanced-block form after startup

Suppose instead that a balanced block of \(q\) occurrences per label is
processed after every label has already appeared. Let its incoming rises
be arbitrary nonnegative numbers \(u^0_{ij}\), and let \(\Delta F_j\)
be its contribution to the ordinary star defect.

No target in the block is deleted, and the starting reverse depth cancels
from the score term because all label counts are equal. Moreover
\(u_{ji}\ge u^0_{ji}+N_i-N_j\), without a minus-one term. The same
calculation therefore gives

\[
\boxed{\displaystyle
\Delta F_j\ge n(n-2)q\sum_{i\ne j}u^0_{ji}
+2\sum_{i\ne j}L_{ij}\ge0.}
\tag{7}
\]

The block need not return to its incoming rise state for (7).

## Compatible closed-loop cost

For completeness, the residual estimate matches the stronger cost used when
erasing a balanced loop that returns to the same full rise state.
Such a loop has no clipped own step. For each incoming arc \(i\to j\),
sum the inequality \(u^0_{ij}+N_j-N_i\ge1\) immediately before the
\(q\) own \(i\)-turns:

\[
q u^0_{ij}+I_{ji}\ge\frac{q(q+1)}2.
\]

Summing over leaves and using the exact unclipped rise formula gives

\[
\sum_{i\ne j}L_{ij}\ge\frac{(n-1)(n-2)}2q.
\tag{8}
\]

Let \(a_i\) be the prefix counts before the loop, and put
\(T=\sum_{i\ne j}a_i-(n-1)a_j\). Define
\(h_{ji}=u^0_{ji}-a_i+a_j\). The depth/count correction for erasing a
balanced loop from a balanced full word is \(nq(n-2)T\). Equations
(7) and (8) show

\[
\Delta F_j-nq(n-2)T
\ge n(n-2)q\sum_{i\ne j}h_{ji}+(n-1)(n-2)q.
\]

In particular, when \(h_{ji}\ge1\) for every leaf,

\[
\boxed{\displaystyle
\Delta F_j-nq(n-2)T
\ge(n-1)(n-2)(n+1)q.}
\tag{9}
\]

The balanced-final-count hypothesis is substantive in the stated erasure
correction. This note does not extend the resulting asymptotic coefficient
to arbitrary unequal final counts.
